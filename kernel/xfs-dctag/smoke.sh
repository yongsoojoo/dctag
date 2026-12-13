#!/bin/bash
# dctag host-side smoke on a dm-linear "tag-stripping" device.
#
# The dctag contract device strips the top 8 address bits before its L2P
# lookup.  Emulate that with a dm-linear table that maps all 256 tag aliases
# onto the same 1 GiB window of a loop device: mkfs (untagged) and the armed
# mount (tagged) then see the same bytes.
#
# Geometry: fs = 2^18 blocks (1 GiB, 4k blocks), agcount=4 => agsize 2^16,
# W = 16+2 = 18; advertised device = 2^(18+8) blocks = 2^29 sectors.
# In the daddr (512B) domain the tag therefore starts at bit W+blkbb_log = 21.
#
# Arms (each on a fresh mkfs, so no arm inherits another's on-disk state):
#   [S1] negative: bad geometry (agcount=3) refuses the armed mount, and the
#        refusal reason is the dctag geometry check -- not some other failure
#   [S2] arming: dmesg "DCTAG: armed at fsbno bits [18,26)"
#   [S3] armed data path (dctag,dctag_name,dctag_leaf): name tag, leaf cohort,
#        key field intact, md5 round trips, no oops, and the *expected*
#        xfs_repair complaint (the tag is on disk in the bmbt, and vanilla
#        xfs_repair does not know to mask it)
#   [S4] vanilla identity: mount without -o dctag => no arming, plain ops OK
#   [S5] armed identity: -o dctag alone leaves unlabelled files untagged, and
#        such a filesystem is still clean to vanilla xfs_repair
#   [S6] NON-power-of-two agsize (fs = 262140 blocks => agsize 65535): the
#        geometry every measurement cell actually runs (d60/kafka agsize
#        3932160, gate/pf 393216) is not a power of two, yet S1-S5 all use
#        65536 and therefore cannot exercise it.  The daddr decoders divide
#        by sb_agblocks rather than shifting, so a power-of-two agsize makes
#        a tag-stripping bug and a correct decoder indistinguishable.  This
#        is a COVERAGE gate: it proves the geometry arms and round-trips.
#        The arithmetic itself is gated by decoder-sweep.py, which is what
#        actually separates strip-before-divide from divide-then-mask.
#   [S7] metadata channel: a REMOTE symlink target must go out under its owning
#        inode's cohort, not the META_DYN default.  xfs_symlink() writes the
#        target before ->symlink() captures, so the capture has to happen inside
#        xfs_symlink() itself; a regression is invisible to xfs_bmap, because the
#        target block is XFS_BMAPI_METADATA and its fsbno is therefore never
#        tagged (xfs_dctag_compose rejects !USERDATA).  The tag rides
#        xfs_buf.b_dctag, which xfs_buf.c ORs into the daddr at submission, so
#        the only observable is the sector of the issued write.
#
# Structural invariants (abort, exit 2 -- never reported as a check result):
#   the dctag module is the loaded xfs, every mount that must succeed did,
#   and $MNT is a real mountpoint before a single byte is written.  Without
#   these the suite happily "passes" against the root filesystem.
set -uo pipefail

# Under sudo, $HOME is /root: deriving TREE/WORK from it silently points the
# run at a nonexistent tree.  Resolve the invoking user's home instead.
_invoking_home() {
	local u h
	u=${SUDO_USER:-$(id -un)}
	h=$(getent passwd "$u" | cut -d: -f6)
	echo "${h:-$HOME}"
}
UHOME=$(_invoking_home)

TREE=${TREE:-$UHOME/linux-src/linux-6.14-dctag/fs/xfs}
WORK=${WORK:-$UHOME/dctag-smoke}
MNT=/mnt/dctag
DM=dctag-strip
ARMED_OPTS=dctag,dctag_name,dctag_leaf
# daddr-domain tag shift: W(18) + blkbb_log(3).  Fixed by the geometry above.
TAGSHIFT=21
# Name tag for the ".dc42" suffix.  xfs_dctag_fold(hash_32('4'<<8|'2')) is a
# compile-time constant of the kernel hash, so this is a regression anchor:
# a change here means the name-tag derivation moved.
NAMETAG42=231
PASS=0; FAIL=0
LOOP=""; CARRIER_UP=0

ck() { if eval "$2"; then echo "PASS: $1"; PASS=$((PASS+1)); else echo "FAIL: $1"; FAIL=$((FAIL+1)); fi; }
die() { echo "ABORT: $*" >&2; exit 2; }

teardown() {
	mountpoint -q "$MNT" && umount "$MNT"
	# udev probes the dm device when its opener closes it; a remove during the probe fails busy
	[ "$CARRIER_UP" = 1 ] && { udevadm settle; dmsetup remove --retry $DM 2>/dev/null || echo "smoke: could not remove $DM" >&2; }
	[ -n "$LOOP" ] && losetup -d "$LOOP" 2>/dev/null
	echo 0 > $TRACE/tracing_on 2>/dev/null
	echo 0 > $BIOQ 2>/dev/null
	return 0
}
trap teardown EXIT

# dmesg watermark instead of `dmesg -C`: keeps the ring buffer intact so a
# failed run stays forensically readable.  The window is materialised to a
# file rather than piped into `grep -q`: under `pipefail` grep -q exits on the
# first match, the producer takes SIGPIPE, and the pipeline reports failure
# even though the pattern was there.
DMESG_MARK=0
DWIN=""
dmesg_mark() { DMESG_MARK=$(dmesg | wc -l); }
dmesg_since() { dmesg | tail -n +$((DMESG_MARK + 1)) > "$DWIN"; }

# The metadata channel never reaches the on-disk extent record, so S7 reads the
# sector of each issued write instead; on this carrier the 256 aliases make
# sector >> TAGSHIFT the tag.  DMDEV is filled in once the carrier exists.
TRACE=/sys/kernel/debug/tracing
BIOQ=$TRACE/events/block/block_bio_queue/enable
DMDEV=""
trace_start() { echo 0 > $TRACE/tracing_on; : > $TRACE/trace; echo 1 > $BIOQ; echo 1 > $TRACE/tracing_on; }
trace_stop()  { echo 0 > $TRACE/tracing_on; grep block_bio_queue $TRACE/trace | grep " $DMDEV " > "$1"; echo 0 > $BIOQ; }
# One tag per queued write, as a sorted count.
wire_tags()   { awk -v s=$TAGSHIFT '{for(i=1;i<=NF;i++) if($i ~ /^[0-9]+$/ && $(i+1)=="+"){print int($i/2^s); break}}' "$1" | sort -n | uniq -c; }

# --- preconditions ---------------------------------------------------------
[ "$(id -u)" = 0 ] || die "run as root"
for t in mkfs.xfs xfs_bmap xfs_repair dmsetup losetup mountpoint modinfo; do
	command -v "$t" >/dev/null || die "missing tool: $t"
done
[ -f "$TREE/xfs-nobtf.ko" ] || die "module not built: $TREE/xfs-nobtf.ko (run build.sh)"
[ -w "$BIOQ" ] || die "block_bio_queue tracing unavailable ($BIOQ) -- S7 reads the wire, mount debugfs"
mountpoint -q "$MNT" && die "$MNT is already a mountpoint"
if [ -d "$MNT" ] && [ -n "$(ls -A "$MNT")" ]; then
	die "$MNT is not empty and not mounted -- stale data on the root filesystem; clean it first"
fi

# --- module swap -----------------------------------------------------------
if [ -d /sys/module/xfs ]; then
	umount "$MNT" 2>/dev/null
	rmmod xfs || die "xfs module busy -- reboot or unmount first"
fi
insmod "$TREE/xfs-nobtf.ko" || die "insmod $TREE/xfs-nobtf.ko failed"

# The running kernel ships its own xfs.ko (a foreign build may even be
# auto-modprobed on a mount attempt).  Prove the loaded module is this tree's.
KO_SRCV=$(modinfo -F srcversion "$TREE/xfs-nobtf.ko")
LD_SRCV=$(cat /sys/module/xfs/srcversion 2>/dev/null)
[ -n "$KO_SRCV" ] && [ "$KO_SRCV" = "$LD_SRCV" ] || \
	die "loaded xfs is not the dctag build (loaded srcversion='$LD_SRCV', expected '$KO_SRCV'; kernel's own module: $(modinfo -n xfs 2>/dev/null))"
echo "module: $TREE/xfs-nobtf.ko srcversion=$KO_SRCV (verified loaded)"

# --- carrier ---------------------------------------------------------------
mkdir -p "$WORK" "$MNT"
DWIN="$WORK/dmesg.win"
dmsetup remove $DM 2>/dev/null
losetup -j "$WORK/img" | cut -d: -f1 | xargs -r losetup -d
rm -f "$WORK/img"; truncate -s $((2**21 * 512)) "$WORK/img"
LOOP=$(losetup -f --show "$WORK/img") || die "losetup failed"
for t in $(seq 0 255); do echo "$((t*2097152)) 2097152 linear $LOOP 0"; done | dmsetup create $DM || die "dmsetup create failed"
CARRIER_UP=1
DEV=/dev/mapper/$DM
DMDEV=$(dmsetup info -c --noheadings -o major,minor $DM | tr ':' ',')
[ -n "$DMDEV" ] || die "cannot read $DM major:minor -- S7 could not filter the trace"

fresh_fs() { # $1 = agcount (default 4), $2 = size in blocks (default 2^18)
	mkfs.xfs -f -q -d size="${2:-262144}"b,agcount="${1:-4}" "$DEV" ||
		die "mkfs (agcount=${1:-4} size=${2:-262144}b) failed"
}

# Every mount that must succeed is fatal on failure: a silently unmounted
# $MNT turns the rest of the suite into root-filesystem tests.
must_mount() { # $1 = mount opts ("" for vanilla), $2 = label
	if [ -n "$1" ]; then mount -o "$1" "$DEV" "$MNT"; else mount "$DEV" "$MNT"; fi \
		|| die "$2: mount failed"
	mountpoint -q "$MNT" || die "$2: $MNT is not a mountpoint after mount"
}

# First extent's start, in 512B units, straight out of FIEMAP.
bmap_bb() { xfs_bmap -v "$1" | awk 'NR==3{split($3,a,".");print a[1]}'; }
tag_of()  { echo $(( $1 >> TAGSHIFT )); }                       # daddr -> tag
res_of()  { echo $(( ($1 & ((1 << TAGSHIFT) - 1)) / 8 )); }     # daddr -> fsbno within the fs

# [S1] negative: agcount=3 gives agblklog+agno_bits != W, which the arming
# path must reject.  Assert the refusal reason, not merely that it refused.
fresh_fs 3
dmesg_mark
if mount -o dctag "$DEV" "$MNT" 2>/dev/null; then
	umount "$MNT"
	ck "S1 bad-geometry refused" false
else
	dmesg_since
	ck "S1 bad-geometry refused (agblklog+agno bits != W)" \
	   "grep -q 'host and device disagree on the key width' $DWIN"
fi

# [S2] arming
fresh_fs
dmesg_mark
must_mount "$ARMED_OPTS" "S2"
dmesg_since
ck "S2 armed [18,26)" "grep -q 'DCTAG: armed at fsbno bits \[18,26)' $DWIN"
ck "S2 mount opts shown" "grep -q 'dctag_name' /proc/mounts"

# [S3] armed data path -- continues on the S2 mount
mountpoint -q "$MNT" || die "S3: $MNT is not a mountpoint"
chmod 777 "$MNT"; mkdir -p "$MNT/d"
dd if=/dev/urandom of="$MNT/d/tagged.dc42" bs=1M count=4 status=none
dd if=/dev/urandom of="$MNT/d/plainfile"   bs=1M count=4 status=none
dd if=/dev/urandom of="$MNT/d/plainfile2"  bs=1M count=4 status=none
md5sum "$MNT"/d/* | awk '{print $1}' > "$WORK/md5.before"
sync

T_BB=$(bmap_bb "$MNT/d/tagged.dc42")
P1_BB=$(bmap_bb "$MNT/d/plainfile")
P2_BB=$(bmap_bb "$MNT/d/plainfile2")
[ -n "$T_BB" ] && [ -n "$P1_BB" ] && [ -n "$P2_BB" ] || die "S3: xfs_bmap returned nothing"
T_TAG=$(tag_of "$T_BB");   T_RES=$(res_of "$T_BB")
P1_TAG=$(tag_of "$P1_BB"); P1_RES=$(res_of "$P1_BB")
P2_TAG=$(tag_of "$P2_BB"); P2_RES=$(res_of "$P2_BB")
echo "  tags: tagged.dc42=$T_TAG(fsbno $T_RES) plainfile=$P1_TAG($P1_RES) plainfile2=$P2_TAG($P2_RES)"

ck "S3 name tag on .dc42 (= $NAMETAG42)" "[ $T_TAG -eq $NAMETAG42 ]"
ck "S3 leaf cohort: same-dir plain files share a tag ($P1_TAG)" \
   "[ $P1_TAG -eq $P2_TAG ] && [ $P1_TAG -ne 0 ]"
ck "S3 name tag overrides leaf tag ($T_TAG != $P1_TAG)" "[ $T_TAG -ne $P1_TAG ]"
# The tag must sit strictly above the key field: the low W bits still have to
# be a valid fsbno, or the tag has eaten address bits.
ck "S3 key field intact under tagging (all fsbno < 2^18)" \
   "[ $T_RES -lt 262144 ] && [ $P1_RES -lt 262144 ] && [ $P2_RES -lt 262144 ]"

echo 3 > /proc/sys/vm/drop_caches
md5sum "$MNT"/d/* | awk '{print $1}' > "$WORK/md5.after"
ck "S3 md5 read-back" "cmp -s $WORK/md5.before $WORK/md5.after"
umount "$MNT" || die "S3: umount failed"
must_mount "$ARMED_OPTS" "S3 remount"
md5sum "$MNT"/d/* | awk '{print $1}' > "$WORK/md5.remount"
ck "S3 remount round-trip md5" "cmp -s $WORK/md5.before $WORK/md5.remount"
# metadata exercise: many small files + dirs + journal traffic
mountpoint -q "$MNT" || die "S3 burst: $MNT is not a mountpoint"
for i in $(seq 1 200); do mkdir -p "$MNT/m/$i"; echo x > "$MNT/m/$i/f.dc$( printf '%02d' $((i%100)) )"; done
sync
dmesg_since
ck "S3 no oops after metadata burst" "! grep -qE 'BUG:|Oops|Call Trace' $DWIN"
umount "$MNT" || die "S3: final umount failed"
# Known consequence, not a regression: file-data tags persist in the bmbt, so
# vanilla xfsprogs reads a tagged extent as a bad start block.  Gate on it so
# the day it stops happening (or starts happening in S5) is visible.
xfs_repair -n "$DEV" > "$WORK/repair.armed" 2>&1
ck "S3 xfs_repair flags tagged extents (expected: tag persists in bmbt)" \
   "grep -q 'bad extent starting block number' $WORK/repair.armed"

# [S4] vanilla identity (no -o dctag), on its own fresh fs
fresh_fs
dmesg_mark
must_mount "" "S4"
dmesg_since
ck "S4 unarmed: no DCTAG line" "! grep -q 'DCTAG: armed' $DWIN"
echo y > "$MNT/v"; sync; umount "$MNT" || die "S4: umount failed"

# [S5] armed identity: arming without a label source must be a no-op on disk
fresh_fs
must_mount "dctag" "S5"
mkdir -p "$MNT/d"
dd if=/dev/urandom of="$MNT/d/tagged.dc42" bs=1M count=4 status=none
dd if=/dev/urandom of="$MNT/d/plainfile"   bs=1M count=4 status=none
sync
U_T=$(bmap_bb "$MNT/d/tagged.dc42"); U_P=$(bmap_bb "$MNT/d/plainfile")
[ -n "$U_T" ] && [ -n "$U_P" ] || die "S5: xfs_bmap returned nothing"
ck "S5 unlabelled files untagged (tag $(tag_of "$U_T")/$(tag_of "$U_P") == 0)" \
   "[ $(tag_of "$U_T") -eq 0 ] && [ $(tag_of "$U_P") -eq 0 ]"
umount "$MNT" || die "S5: umount failed"
xfs_repair -n "$DEV" > "$WORK/repair.identity" 2>&1
ck "S5 xfs_repair clean on an armed-but-unlabelled fs" \
   "! grep -q 'bad extent starting block number' $WORK/repair.identity"

# [S6] non-power-of-two agsize.  262140 blocks / 4 AGs => agsize 65535, so
# agblklog is still 16 and W still 18 (dblocks 262140 <= 2^18), but
# sb_agblocks is no longer a power of two -- which is the case the measured
# cells run and the case where do_div() stops being a shift.
fresh_fs 4 262140
R_AGS=$(xfs_db -r -c "sb 0" -c "p agblocks" "$DEV" | awk '{print $3}')
# Guard the guard: if mkfs ever rounds this to 65536 the arm silently
# degrades into a duplicate of S2 and stops testing anything.
ck "S6 agsize $R_AGS is NOT a power of two" \
   "[ $(( R_AGS & (R_AGS - 1) )) -ne 0 ]"
dmesg_mark
must_mount "$ARMED_OPTS" "S6"
dmesg_since
ck "S6 armed on non-power-of-two agsize" "grep -q 'DCTAG: armed at fsbno bits \[18,26)' $DWIN"
mkdir -p "$MNT/d"
dd if=/dev/urandom of="$MNT/d/np2.dc42" bs=1M count=8 status=none
dd if=/dev/urandom of="$MNT/d/np2plain" bs=1M count=8 status=none
sync
md5sum "$MNT"/d/* | awk '{print $1}' > "$WORK/md5.np2"
N_BB=$(bmap_bb "$MNT/d/np2.dc42"); P_BB=$(bmap_bb "$MNT/d/np2plain")
[ -n "$N_BB" ] && [ -n "$P_BB" ] || die "S6: xfs_bmap returned nothing"
echo "  tags: np2.dc42=$(tag_of "$N_BB")(fsbno $(res_of "$N_BB")) np2plain=$(tag_of "$P_BB")($(res_of "$P_BB"))"
ck "S6 name tag survives non-power-of-two agsize (= $NAMETAG42)" \
   "[ $(tag_of "$N_BB") -eq $NAMETAG42 ]"
# The key field must still be a valid fsbno: if the tag had eaten address
# bits, or the decoders had folded it into the key, this is where it shows.
ck "S6 key field intact (both fsbno < 262140)" \
   "[ $(res_of "$N_BB") -lt 262140 ] && [ $(res_of "$P_BB") -lt 262140 ]"
# fstrim and GETFSMAP are the two callers that hand a daddr straight to
# xfs_daddr_to_agno()/-agbno() from outside the buffer cache.
fstrim "$MNT" || die "S6: fstrim failed"
xfs_spaceman -c "freesp -s" "$MNT" > /dev/null || die "S6: GETFSMAP failed"
echo 3 > /proc/sys/vm/drop_caches
md5sum "$MNT"/d/* | awk '{print $1}' > "$WORK/md5.np2.after"
ck "S6 md5 read-back after fstrim + GETFSMAP" "cmp -s $WORK/md5.np2 $WORK/md5.np2.after"
umount "$MNT" || die "S6: umount failed"
must_mount "$ARMED_OPTS" "S6 remount"
md5sum "$MNT"/d/* | awk '{print $1}' > "$WORK/md5.np2.remount"
ck "S6 remount round-trip md5" "cmp -s $WORK/md5.np2 $WORK/md5.np2.remount"
dmesg_since
ck "S6 no oops on non-power-of-two agsize" "! grep -qE 'BUG:|Oops|Call Trace' $DWIN"
umount "$MNT" || die "S6: final umount failed"

# [S7] metadata channel on a remote symlink target.  HASH_BASE is 4, so a tag
# >= 4 is a hashed cohort and 0-3 are the reserved classes (xfs_buf.h).
fresh_fs
must_mount "$ARMED_OPTS" "S7"
mkdir -p "$MNT/s"
# 900 chars cannot fit the literal area, so both targets are out of line.
S7T=$(printf 'x%.0s' $(seq 1 900))
trace_start
ln -s "$S7T" "$MNT/s/link.dc42" || die "S7: symlink link.dc42 failed"
ln -s "$S7T" "$MNT/s/linkplain" || die "S7: symlink linkplain failed"
sync
S7_NB=$(stat -c %b "$MNT/s/link.dc42"); S7_PB=$(stat -c %b "$MNT/s/linkplain")
# The target is a logged metadata buffer: sync commits the log, but xfsaild
# writes the buffer itself later, so the window has to span the unmount.
umount "$MNT" || die "S7: umount failed"
trace_stop "$WORK/s7.trace"
echo "  wire tags: $(wire_tags "$WORK/s7.trace" | awk '{printf "%s x%s  ", $2, $1}')"
# Guard the guard: an inline target allocates nothing and tests nothing.
ck "S7 both symlink targets are out of line (blocks $S7_NB/$S7_PB)" \
   "[ $S7_NB -gt 0 ] && [ $S7_PB -gt 0 ]"
ck "S7 remote target carries the name cohort (= $NAMETAG42)" \
   "wire_tags $WORK/s7.trace | awk '{print \$2}' | grep -qx $NAMETAG42"
ck "S7 neither target fell back to META_DYN (two cohort tags >= 4)" \
   "[ \$(wire_tags $WORK/s7.trace | awk '\$2 >= 4' | wc -l) -eq 2 ]"

# --- teardown --------------------------------------------------------------
udevadm settle; dmsetup remove --retry $DM 2>/dev/null && CARRIER_UP=0
losetup -d "$LOOP" && LOOP=""
echo "== smoke: PASS=$PASS FAIL=$FAIL =="
[ "$FAIL" = 0 ]
