#!/bin/bash
# Attribution cells on a tag-stripping carrier (which tag each XFS path
# composes), plus the merge side-effect counters of the tagged queue.
#
# Built on smoke.sh's carrier for a machine whose nvmev device is
# busy capturing: it never touches /mnt/dctag, never swaps the xfs module (it
# asserts the loaded one IS this tree's build), and never drops caches.
#
# Carrier, bottom-up:
#   img (8 GiB sparse)  ->  loop  ->  dm-linear, 256 aliases of the same 8 GiB
#   -> loop again on top of the dm strip.
# The dm strip is what strips the tag (all 256 aliases land on the same bytes,
# so an untagged mkfs and a tagged mount see one filesystem).  The loop ON TOP
# restores a request queue with the tag still in the address: it emits
# per-request issue (D) events for blktrace, and its queue merges in the TAGGED
# address space -- so its /proc/diskstats wr_merges is the real merge counter
# (see the tools/ftlsim/blktrace2rec.py header).  Below the
# strip the aliases are already folded and merging is blind to the tag.
#
# Geometry: fs = 2^21 blocks (8 GiB), agcount 4 => agsize 2^19, W = 19+2 = 21;
# the advertised device is 2^(21+8) blocks = 2^32 sectors (2 TiB, virtual).
# Tag starts at daddr bit W+3 = 24; the ftlsim replay uses the same W and AS.
#
# Each scenario runs on a fresh mkfs, once armed (dctag,dctag_name,dctag_leaf)
# and once unarmed (vanilla), with blktrace on the top loop for the window and
# diskstats snapshots around it.  Armed windows are converted to 16 B records
# and replayed through ftlsim (LC 8 GiB, pool 384 lines: slack 128 lines,
# reservation/slack 0.078 as in the full-scale grid) to read PU routing:
# promotions and tag_tiers.
#
# Rows:
#   varmail      type "flat dir, many files": stock varmail.f, 60 s
#   leaf256      leaf explosion: churn over 256 dirs = one logical cohort
#   leaf1        its contrast: same churn in one dir
#   shard-leaf   32 sibling dirs, leaf mode -> 32 tags
#   shard-projid same tree after `project -s` projid 7 -> one tag (= 73)
#   dcname       .dc42 name tag: 231, overrides leaf, survives rename
# The journal row is read from every window (tag 1 == internal log range).
#
# n=1 per cell unless stated otherwise: counts, not timings.
set -uo pipefail

_invoking_home() { local u h; u=${SUDO_USER:-$(id -un)}; h=$(getent passwd "$u" | cut -d: -f6); echo "${h:-$HOME}"; }
UHOME=$(_invoking_home)
TREE=${TREE:-$UHOME/linux-src/linux-6.14-dctag/fs/xfs}
HERE=$(cd "$(dirname "$0")" && pwd)
FTLSIM=${FTLSIM:-$HERE/../../tools/ftlsim}
WORK=${WORK:-$UHOME/dctag-cells/$(date +%F)-t3-attribution}
MNT=/mnt/dctag-t3
DM=dctag-strip-t3
ARMED_OPTS=dctag,dctag_name,dctag_leaf
FS_BLKS=2097152; AGCOUNT=4; W=21; TAGSHIFT=$((W+3))
ALIAS_SEC=$((1 << TAGSHIFT))                 # 2^24 sectors = 8 GiB per alias
AS=$((FS_BLKS * 4096)); LC=$AS; SP=8208; TT=384
POOL=$((TT * SP * 4096))
NAMETAG42=231; PROJID=7; PROJTAG=73          # fold(hash_32(7)), model checked against NAMETAG42
CHURN_MB=${CHURN_MB:-2048}
VARMAIL_F=/usr/local/share/filebench/workloads/varmail.f
PASS=0; FAIL=0
LOOP0=""; UP=""; CARRIER_UP=0; BTPID=""
ck() { if eval "$2"; then echo "PASS: $1" | tee -a "$WORK/checks.txt"; PASS=$((PASS+1)); else echo "FAIL: $1" | tee -a "$WORK/checks.txt"; FAIL=$((FAIL+1)); fi; }
die() { echo "ABORT: $*" >&2; exit 2; }
log() { echo "[$(date +%H:%M:%S)] $*" | tee -a "$WORK/console.txt"; }

teardown() {
	[ -n "$BTPID" ] && kill -INT "$BTPID" 2>/dev/null
	mountpoint -q "$MNT" && umount "$MNT"
	[ -n "$UP" ] && { losetup -d "$UP" 2>/dev/null; for i in 1 2 3 4 5 6 7 8 9 10; do losetup "$UP" >/dev/null 2>&1 || break; sleep 0.5; done; }
	# udev probes the dm device when its opener closes it; a remove during the probe fails busy
	[ "$CARRIER_UP" = 1 ] && { udevadm settle; dmsetup remove --retry $DM 2>/dev/null || echo "attrib: could not remove $DM" >&2; }
	[ -n "$LOOP0" ] && { losetup -d "$LOOP0" 2>/dev/null; for i in 1 2 3 4 5 6 7 8 9 10; do losetup "$LOOP0" >/dev/null 2>&1 || break; sleep 0.5; done; }
	[ -n "${ASLR:-}" ] && echo "$ASLR" > /proc/sys/kernel/randomize_va_space
	return 0
}
trap teardown EXIT

# --- preconditions ---------------------------------------------------------
[ "$(id -u)" = 0 ] || die "run as root"
for t in mkfs.xfs xfs_bmap xfs_db xfs_io xfs_quota dmsetup losetup mountpoint modinfo blktrace blkparse filebench python3; do
	command -v "$t" >/dev/null || die "missing tool: $t"
done
[ -f "$TREE/xfs-nobtf.ko" ] || die "module not built: $TREE/xfs-nobtf.ko"
[ -f "$VARMAIL_F" ] || die "varmail.f not found: $VARMAIL_F"
mkdir -p "$WORK" "$MNT"
mountpoint -q "$MNT" && die "$MNT is already a mountpoint"
[ -n "$(ls -A "$MNT")" ] && die "$MNT is not empty and not mounted"
: > "$WORK/checks.txt"; : > "$WORK/console.txt"

# --- module: assert, never swap (the nvmev capture on /mnt/dctag holds it) --
KO_SRCV=$(modinfo -F srcversion "$TREE/xfs-nobtf.ko")
LD_SRCV=$(cat /sys/module/xfs/srcversion 2>/dev/null)
[ -n "$LD_SRCV" ] || die "xfs not loaded -- this harness does not insmod while another cell may be live; load $TREE/xfs-nobtf.ko first"
[ "$KO_SRCV" = "$LD_SRCV" ] || die "loaded xfs srcversion=$LD_SRCV is not this tree's ($KO_SRCV)"
log "module: xfs srcversion=$LD_SRCV (verified = $TREE/xfs-nobtf.ko), not swapped"

# --- carrier ---------------------------------------------------------------
dmsetup remove $DM 2>/dev/null
losetup -j "$WORK/img" | cut -d: -f1 | xargs -r losetup -d
rm -f "$WORK/img"; truncate -s $((ALIAS_SEC * 512)) "$WORK/img"
LOOP0=$(losetup -f --show "$WORK/img") || die "losetup img failed"
for t in $(seq 0 255); do echo "$((t*ALIAS_SEC)) $ALIAS_SEC linear $LOOP0 0"; done | dmsetup create $DM || die "dmsetup create failed"
CARRIER_UP=1
# --direct-io=on is load-bearing: without it the top loop goes through the dm
# device's page cache, where the 256 aliases are 256 DIFFERENT pages.  An
# armed mount then writes the log at tag 1 while the mount-time log reads
# (xlog_do_io, untagged) hit the stale alias-0 page: "Metadata has LSN ahead of
# current LSN" on the second mount.
UP=$(losetup -f --show --direct-io=on /dev/mapper/$DM) || die "losetup on top of the dm strip failed"
UPN=$(basename "$UP")
[ "$(cat /sys/block/$UPN/loop/dio)" = 1 ] || die "top loop is not in direct-io mode (alias pages would be cached separately)"
[ "$(blockdev --getsz "$UP")" = $((256 * ALIAS_SEC)) ] || die "top loop size != 2^(W+11) sectors"
# Block-layer merge settings: kernel defaults, RECORDED not forced.
{
	echo "top loop: $UP over /dev/mapper/$DM over $LOOP0 ($WORK/img)"
	echo "scheduler: $(cat /sys/block/$UPN/queue/scheduler)"
	echo "nomerges: $(cat /sys/block/$UPN/queue/nomerges)"
	echo "nr_hw_queues: $(ls /sys/block/$UPN/mq | wc -l)"
	echo "nr_requests: $(cat /sys/block/$UPN/queue/nr_requests)"
	echo "max_sectors_kb: $(cat /sys/block/$UPN/queue/max_sectors_kb)"
	echo "dio: $(cat /sys/block/$UPN/loop/dio)"
} | tee "$WORK/carrier.txt"
log "carrier up: $(head -1 "$WORK/carrier.txt")"

# --- helpers ---------------------------------------------------------------
fresh_fs() { mkfs.xfs -f -q -d size=${FS_BLKS}b,agcount=$AGCOUNT "$UP" || die "mkfs failed"; }
must_mount() { # $1 opts ("" = vanilla) $2 label
	if [ -n "$1" ]; then mount -o "$1" "$UP" "$MNT"; else mount "$UP" "$MNT"; fi || die "$2: mount failed"
	mountpoint -q "$MNT" || die "$2: not a mountpoint after mount"
	chmod 777 "$MNT"
}
# Internal log range in the key (untagged daddr) domain, from the superblock.
log_range() { # sets LOG_START_SEC LOG_LEN_SEC
	local ls ab lb
	ls=$(xfs_db -r -c "sb 0" -c "p logstart" "$UP" | awk '{print $3}')
	ab=$(xfs_db -r -c "sb 0" -c "p agblocks" "$UP" | awk '{print $3}')
	lb=$(xfs_db -r -c "sb 0" -c "p logblocks" "$UP" | awk '{print $3}')
	local agblklog=0; while [ $((1 << agblklog)) -lt "$ab" ]; do agblklog=$((agblklog+1)); done
	local agno=$((ls >> agblklog)) agbno=$((ls & ((1 << agblklog) - 1)))
	LOG_START_SEC=$(( (agno * ab + agbno) * 8 )); LOG_LEN_SEC=$((lb * 8))
}
one_per_dir() { find "$1" -mindepth 2 -type f -printf "%h %p\n" | sort -u -k1,1 | cut -d" " -f2; }
bmap_first_bb() { xfs_bmap -v "$1" | awk 'NR==3{split($3,a,".");print a[1]}'; }
bmap_last_bb()  { xfs_bmap -v "$1" | awk 'NR>=3{split($3,a,".");v=a[1]} END{print v}'; }
tag_of() { echo $(( $1 >> TAGSHIFT )); }
diskstat() { awk -v d="$UPN" '$3==d{print $8, $9, $10}' /proc/diskstats; }   # wr_ios wr_merges wr_sectors

# scenario NAME ARM(armed|vanilla) FRESH(1|0) WORKLOAD-FUNCTION
scenario() {
	local nm=$1 arm=$2 fresh=$3 fn=$4 opts=""
	local o=$WORK/$nm.$arm bt=$WORK/$nm.$arm.bt
	[ "$arm" = armed ] && opts=$ARMED_OPTS
	mkdir -p "$o" "$bt"
	[ "$fresh" = 1 ] && fresh_fs
	log_range
	echo "log_start_sec=$LOG_START_SEC log_len_sec=$LOG_LEN_SEC" > "$o/log_range.txt"
	# blktrace armed BEFORE mount so mount-time log writes are in the window
	blktrace -d "$UP" -a issue -D "$bt" -o t -b 8192 -n 8 > "$bt/bt.out" 2> "$bt/bt.err" &
	BTPID=$!; sleep 1
	must_mount "$opts" "$nm/$arm"
	grep " $MNT " /proc/mounts > "$o/mounts.txt"
	local ds0 ds1; read -r -a ds0 <<< "$(diskstat)"
	log "$nm/$arm: workload start"
	CUR=$o
	"$fn" "$arm" 2>&1 | tee "$o/workload.log" | grep -E "PASS:|FAIL:|churn:|IO Summary|tags" || true
	sync; umount "$MNT" || die "$nm/$arm: umount failed"
	read -r -a ds1 <<< "$(diskstat)"
	kill -INT "$BTPID"; wait "$BTPID" 2>/dev/null; BTPID=""
	# A1: wr_ios wr_merges wr_sectors deltas on the tagged-domain queue
	local dio=$(( ds1[0]-ds0[0] )) dmg=$(( ds1[1]-ds0[1] )) dsc=$(( ds1[2]-ds0[2] ))
	echo "wr_ios=$dio wr_merges=$dmg wr_sectors=$dsc merge_rate=$(python3 -c "print(f'{$dmg/max(1,$dio+$dmg):.4f}')")" > "$o/a1.txt"
	local drop; drop=$(grep -oE 'Dropped [0-9]+' "$bt/bt.out" | awk '{s+=$2} END{print s+0}')
	echo "blktrace_dropped=$drop" >> "$o/a1.txt"
	[ "$drop" = 0 ] || log "  WARNING $nm/$arm: blktrace dropped $drop events -- window VOID"
	blkparse -D "$bt" -i t -q -f "R|%a|%d|%S|%n\n" > "$o/bp.txt" 2> "$o/blkparse.err"
	python3 "$HERE/attrib-hist.py" --tagshift $TAGSHIFT --log-start "$LOG_START_SEC" --log-len "$LOG_LEN_SEC" \
		--json "$o/hist.json" < "$o/bp.txt" > "$o/hist.txt"
	log "  $(cat "$o/a1.txt" | tr '\n' ' ')"
	log "  $(grep -E '^writes|^distinct|^journal|^merge' "$o/hist.txt" | tr '\n' ' ')"
	local jv
	if [ "$arm" = vanilla ]; then
		jv=$(python3 -c "import json;d=json.load(open('$o/hist.json'));print(','.join(sorted(d['cmds'])))")
		ck "$nm/vanilla: every write untagged (tags seen: $jv)" "[ '$jv' = '0' ]"
	else
		jv=$(python3 -c "import json;d=json.load(open('$o/hist.json'));print(d['tag1_outside'], d['log_ok']>0)")
		ck "$nm/armed: tag 1 appears only inside the log range and the log is written (outside,seen = $jv)" "[ '$jv' = '0 True' ]"
		log "  journal leak (in-log writes NOT tag 1 = xlog_do_io path): $(python3 -c "import json;d=json.load(open('$o/hist.json'));print(d['log_tag_bad'],'cmds',d.get('log_bad_pgs','?'),'pages of',d['log_ok']+d['log_tag_bad'],'in-log cmds')")"
	fi
	rm -f "$bt"/t.blktrace.*                      # raw per-cpu buffers, bp.txt is the record
	if [ "$arm" = armed ]; then
		python3 "$FTLSIM/blktrace2rec.py" --out "$o/conv.trace" < "$o/bp.txt" > "$o/conv.stat" 2> "$o/conv.err"
		replay "$nm" "$o"
	fi
}

replay() { # ftlsim PU routing readout for an armed window
	local nm=$1 o=$2
	local bin=$FTLSIM/build-SKHYNIX_P31_128G-l$TT/ftlsim
	mkdir -p "$o/replay"
	"$bin" --trace "$o/conv.trace" --out "$o/replay" ns_logical_size=$AS lc_capacity=$LC phys_pool_size=$POOL \
		dctag_w=$W pu_p_open=8 pu_p_active=8 > "$o/replay/run.log" 2>&1 || { log "  ftlsim failed for $nm (see replay/run.log)"; return; }
	local hp_conv hp_sim
	hp_conv=$(sed -n 's/^host_wr_pgs //p' "$o/conv.stat"); hp_sim=$(sed -n 's/^host_wr_pgs: //p' "$o/replay/final.ftl")
	ck "$nm identity: converted pages ($hp_conv) == ftlsim host_wr_pgs ($hp_sim)" "[ '$hp_conv' = '$hp_sim' ]"
	grep -E '^(pu_policy|tag_tiers|tag_hist|gc_execs|host_wr_pgs):' "$o/replay/final.ftl" > "$o/routing.txt"
	log "  routing: $(grep -oE 'promotions [0-9]+ demotions [0-9]+' "$o/routing.txt")  promoted tags: $(awk '/^tag_tiers:/{for(i=2;i<=NF;i++){split($i,a,":"); if(a[3]==1) printf "%s(%s‰) ", a[1], a[2]}}' "$o/routing.txt")"
}

# --- workloads (run with $MNT mounted; $1 = arm; $CUR = cell dir) -----------
w_varmail() {
	mkdir -p "$MNT/vm"
	sed "s|^set \$dir=.*|set \$dir=$MNT/vm|" "$VARMAIL_F" > "$CUR/varmail.f"
	filebench -f "$CUR/varmail.f" 2>&1 | grep -E "IO Summary|successfully loaded|error|Error" || true
	# attribution: all data files of the single flat dir share one leaf tag
	if [ "$1" = armed ]; then
		local tags; tags=$(find "$MNT/vm" -type f -size +0 | head -64 | while read -r f; do tag_of "$(bmap_first_bb "$f")"; done | sort -u | tr '\n' ' ')
		echo "varmail file tags (64 sampled): $tags"
		ck "varmail: one leaf tag across the flat dir" "[ $(echo $tags | wc -w) -eq 1 ] && [ '$tags' != '0 ' ]"
	fi
}
w_leaf256() { python3 "$HERE/attrib-churn.py" "$MNT/c" 256 "$CHURN_MB"
	if [ "$1" = armed ]; then
		local n; n=$(one_per_dir "$MNT/c" | while read -r f; do tag_of "$(bmap_first_bb "$f")"; done | sort -u | wc -l)
		echo "leaf256: distinct tags over 256 dirs (FIEMAP) = $n"
		ck "leaf256: 256 dirs over 251 hash values -> distinct tags (FIEMAP) = $n, expected ~161 by birthday collision, gate >= 140" "[ $n -ge 140 ]"
	fi; }
w_leaf1() { python3 "$HERE/attrib-churn.py" "$MNT/c" 1 "$CHURN_MB"; }
w_shard_leaf() { python3 "$HERE/attrib-churn.py" "$MNT/shard" 32 "$CHURN_MB"
	if [ "$1" = armed ]; then
		local n; n=$(one_per_dir "$MNT/shard" | while read -r f; do tag_of "$(bmap_first_bb "$f")"; done | sort -u | wc -l)
		echo "shard-leaf: distinct tags over 32 sibling dirs = $n"
		ck "shard-leaf: 32 sibling dirs get >= 28 distinct leaf tags" "[ $n -ge 28 ]"
	fi; }
w_shard_projid() {
	# Explicit label with zero new code: XFS project quota id on the subtree.
	echo "$PROJID:$MNT/shard" > "$CUR/projects"; echo "shard:$PROJID" > "$CUR/projid"
	if ! xfs_quota -x -D "$CUR/projects" -P "$CUR/projid" -c "project -s shard" "$MNT" > "$CUR/xfs_quota.log" 2>&1; then
		echo "xfs_quota project -s failed, falling back to xfs_io chproj -R + chattr +p"
		xfs_io -c "chproj -R $PROJID" -c "chattr -R +p" "$MNT/shard" || echo "FAIL: projid install"
	fi
	echo "projid on shard dir: $(xfs_io -c 'lsproj' "$MNT/shard")"
	rm -rf "$MNT"/shard/d*/*                    # old extents carry leaf tags; new files get the projid tag
	python3 "$HERE/attrib-churn.py" "$MNT/shard" 32 "$CHURN_MB"
	if [ "$1" = armed ]; then
		local tags; tags=$(one_per_dir "$MNT/shard" | while read -r f; do tag_of "$(bmap_first_bb "$f")"; done | sort -u | tr '\n' ' ')
		echo "shard-projid: tags over 32 dirs = $tags"
		ck "shard-projid: 32 sibling dirs fold onto ONE tag" "[ $(echo $tags | wc -w) -eq 1 ]"
		ck "shard-projid: that tag is fold(hash_32($PROJID)) = $PROJTAG" "[ '$tags' = '$PROJTAG ' ]"
	fi; }
w_dcname() {
	python3 "$HERE/attrib-churn.py" "$MNT/n" 1 256 --suffix .dc42 --keep 64
	python3 "$HERE/attrib-churn.py" "$MNT/n" 1 256 --keep 64
	if [ "$1" = armed ]; then
		local d="$MNT/n/d000" nt pt f
		nt=$(for f in "$d"/*.dc42; do tag_of "$(bmap_first_bb "$f")"; done | sort -u | tr '\n' ' ')
		pt=$(find "$d" -type f -name 'f*' ! -name '*.dc42' | while read -r f; do tag_of "$(bmap_first_bb "$f")"; done | sort -u | tr '\n' ' ')
		echo "dcname: .dc42 tags = $nt ; plain tags = $pt"
		ck "dcname: every .dc42 file carries the name tag $NAMETAG42" "[ '$nt' = '$NAMETAG42 ' ]"
		ck "dcname: plain files in the same dir share one leaf tag != $NAMETAG42" "[ $(echo $pt | wc -w) -eq 1 ] && [ '$pt' != '$NAMETAG42 ' ] && [ '$pt' != '0 ' ]"
		f=$(ls "$d"/*.dc42 | head -1); mv "$f" "$d/renamed.plain"
		xfs_io -c "pwrite -b 1m 1m 4m" -c fsync "$d/renamed.plain" > /dev/null
		ck "dcname: extents written AFTER rename keep the create-time name tag ($NAMETAG42)" "[ $(tag_of "$(bmap_last_bb "$d/renamed.plain")") -eq $NAMETAG42 ]"
	fi; }

# --- ftlsim build for the pool ---------------------------------------------
if [ ! -x "$FTLSIM/build-SKHYNIX_P31_128G-l$TT/ftlsim" ]; then
	log "building ftlsim l$TT"
	( cd "$FTLSIM" && make -s SSD_PROFILE=SKHYNIX_P31_128G NVMEV_BLKS_PER_PLN=$TT ) > "$WORK/ftlsim-build.log" 2>&1 || die "ftlsim build failed"
fi

# filebench wants ASLR off
ASLR=$(cat /proc/sys/kernel/randomize_va_space); echo 0 > /proc/sys/kernel/randomize_va_space

# --- run ---------------------------------------------------------------------
for arm in armed vanilla; do
	scenario varmail      $arm 1 w_varmail
	scenario leaf256      $arm 1 w_leaf256
	scenario leaf1        $arm 1 w_leaf1
	scenario shard-leaf   $arm 1 w_shard_leaf
	scenario shard-projid $arm 0 w_shard_projid
	scenario dcname       $arm 1 w_dcname
done
# ck() inside a workload function runs in the tee pipeline's subshell, so the
# counters there never reach this shell: count the record instead.
PASS=$(grep -c '^PASS' "$WORK/checks.txt"); FAIL=$(grep -c '^FAIL' "$WORK/checks.txt")
log "== attrib: PASS=$PASS FAIL=$FAIL  (results in $WORK) =="
[ "$FAIL" = 0 ]
