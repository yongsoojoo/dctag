#!/bin/bash
# Re-establish the cell for one arm: reload the device and the filesystem module,
# make a fresh filesystem, mount it, and verify every contract channel.  A check
# that cannot read its value is a VOID, never a pass.
#
# The geometry is one set of values for both arms; only the dctag mount options
# differ between them.
set -e
ARM=${1:?usage: reload_arm.sh vanilla|dctag}

: "${PC_G:?}" "${LC_G:?}" "${FS_BLKS:?}" "${AGCOUNT:?}" "${LOG_BLKS:?}" "${TRACE_MB:?}"
: "${MEMMAP_START:?}" "${MEMMAP_SIZE:?}" "${NVMEV_CPUS:?}" "${NVMEV_KO:?}" "${XFS_KO:?}"
# Realized GC-unit size, asserted by channel 6.
: "${PGS_PER_LINE:=}"
MP=/mnt/dctag
MODEL=CSL_Virt_MN_01      # the controller model NVMeVirt reports (kernel/nvmevirt-dctag/admin.c)

# DSM contract: one variable for both arms, discard | nodiscard.
: "${DSM:=nodiscard}"
case "$DSM" in discard|nodiscard) ;; *) echo "DSM must be discard|nodiscard" >&2; exit 1 ;; esac
case "$ARM" in
	vanilla) MNT="$DSM" ;;
	dctag)   MNT="$DSM,dctag,dctag_name,dctag_leaf" ;;
	*) echo "unknown arm $ARM" >&2; exit 1 ;;
esac

die(){ echo "VOID(reload): $*" >&2; exit 1; }

# The namespace of the one NVMeVirt controller; nothing unless there is exactly one.
nvmev_dev(){ local c n=0 dev=
	for c in /sys/class/nvme/nvme*; do
		[ -r "$c/model" ] || continue
		[ "$(tr -d ' ' < "$c/model")" = "$MODEL" ] || continue
		n=$((n + 1)); dev=/dev/$(basename "$c")n1
	done
	[ "$n" = 1 ] && [ -b "$dev" ] && echo "$dev"; }

# W = agblklog + ceil(log2(agcount)).  A wrong W silently mis-decodes every
# fsbno, so it is derived from the intended geometry here and re-checked
# against the realized geometry after mkfs.
clog2(){ local v=$1 n=0; while [ $(( 1 << n )) -lt "$v" ]; do n=$((n+1)); done; echo "$n"; }
AGSIZE=$(( FS_BLKS / AGCOUNT ))
DCTAG_W=$(( $(clog2 "$AGSIZE") + $(clog2 "$AGCOUNT") ))

umount "$MP" 2>/dev/null || true
rmmod xfs 2>/dev/null || true
rmmod nvmev 2>/dev/null || true
for c in /sys/class/nvme/nvme*; do
	[ -r "$c/model" ] && [ "$(tr -d ' ' < "$c/model")" = "$MODEL" ] && die "an NVMeVirt controller is still present ($c)"
done

# LC is the filesystem plus 128 KiB: mkfs.xfs zeroes the last 128 KiB of the
# device, the end of the advertised namespace, which is outside the filesystem.
# Those pages count toward LC and nodiscard never returns them, so with LC equal
# to the filesystem the device refuses a write (Capacity Exceeded) once the
# filesystem has written nearly all of its blocks.
LC_K=$(( LC_G * 1048576 + 128 ))
insmod "$NVMEV_KO" memmap_start="$MEMMAP_START" memmap_size="$MEMMAP_SIZE" cpus="$NVMEV_CPUS" \
	ns_logical_size=${PC_G}G lc_capacity=${LC_K}K phys_pool_size=${PC_G}G \
	dctag_w="$DCTAG_W" trace_bufmb="$TRACE_MB" pu_share_promote_pm="${PROMOTE_PM:?}"
insmod "$XFS_KO"

DEV=
for i in $(seq 1 30); do DEV=$(nvmev_dev) && break; sleep 1; done
[ -n "$DEV" ] || die "no single $MODEL namespace after loading the device -- nothing is formatted"
echo "-- device --  $DEV (model $MODEL)"
findmnt -S "$DEV" >/dev/null && die "$DEV is already mounted"

# The log size is pinned as one value for both arms: the mkfs default is derived
# from the device size and would differ between arms.
mkfs.xfs -f -q -K -d size=${FS_BLKS}b,agcount=${AGCOUNT} -l size=${LOG_BLKS}b "$DEV"
mkdir -p "$MP"
mount -o "$MNT" "$DEV" "$MP"
chown "${SUDO_USER:-root}:${SUDO_USER:-root}" "$MP"

echo "=== arm=$ARM dsm=$DSM  PC=${PC_G}G LC=${LC_G}G+128K fs=${FS_BLKS}b ag=${AGCOUNT} W=${DCTAG_W} ==="

# --- channel 1: realized mount options -----------------------------------
REAL=$(grep " $MP " /proc/mounts) || die "mountpoint not in /proc/mounts"
echo "-- realized mount options --"; echo "$REAL"
# Field 4 only: the mount point path itself contains "dctag".
OPTS=,$(awk -v mp="$MP" '$2==mp{print $4}' /proc/mounts),
case "$ARM" in
	vanilla) case "$OPTS" in *,dctag,*) die "vanilla arm carries a dctag mount option" ;; esac ;;
	dctag)   case "$OPTS" in *,dctag,*) ;; *) die "dctag arm lost its dctag mount options" ;; esac ;;
esac

# --- channel 2: DSM contract -----------------------------------------------
# nodiscard is the default and is not visible in /proc/mounts, so the realized
# option string is checked for discard, and the device counter is the second
# channel: it must be 0 at mount time either way; run.sh re-checks it after the
# churn (nodiscard => still 0, discard => > 0).
case "$DSM" in
	discard)   case "$OPTS" in *,discard,*) ;; *) die "discard contract declared but the realized mount options lack discard" ;; esac ;;
	nodiscard) case "$OPTS" in *,discard,*) die "nodiscard contract declared but the realized mount options carry discard" ;; esac ;;
esac
DSMP=$(sed -n 's/^dsm_trim_pgs: //p' /proc/nvmev/ftl)
echo "-- dsm contract: $DSM --  dsm_trim_pgs at mount=$DSMP (post-churn check in run.sh)"
[ "$DSMP" = 0 ] || die "fresh device but dsm_trim_pgs=$DSMP"

# --- channel 3: realized log size ----------------------------------------
# xfs_info prints "log ... blocks=N"; an unparsed value is a VOID.
INFO=$(xfs_info "$MP")
R_LOG=$(echo "$INFO" | sed -n 's/^log .*blocks=\([0-9]*\),.*/\1/p')
echo "-- realized log size --  logblocks=${R_LOG:-<unparsed>} (pinned $LOG_BLKS)"
[ -n "$R_LOG" ] || die "log size unparsed -- the check would be blind"
[ "$R_LOG" = "$LOG_BLKS" ] || die "log size $R_LOG != pinned $LOG_BLKS"

# --- channel 4: realized AG geometry must reproduce W --------------------
R_AGC=$(echo "$INFO" | sed -n 's/.*agcount=\([0-9]*\),.*/\1/p')
R_AGS=$(echo "$INFO" | sed -n 's/.*agsize=\([0-9]*\) blks.*/\1/p')
R_W=$(( $(clog2 "$R_AGS") + $(clog2 "$R_AGC") ))
echo "-- realized AG geometry --  agcount=$R_AGC agsize=$R_AGS => W=$R_W (loaded $DCTAG_W)"
[ "$R_W" = "$DCTAG_W" ] || die "realized W $R_W != loaded dctag_w $DCTAG_W"

# --- channel 5: trace capture armed --------------------------------------
echo "-- trace capture --"
grep -E '^enabled|^capacity|^dropped|^dctag_w' /proc/nvmev/trace_stat
[ "$(sed -n 's/^enabled //p' /proc/nvmev/trace_stat)" = 1 ] || die "trace capture not armed"

# --- channel 6: realized compile-time geometry ---------------------------
# SSD_PROFILE and NVMEV_BLKS_PER_PLN are compile-time flags that srcversion does
# not hash: a module built with the wrong profile loads cleanly, accepts every
# parameter and reports the right pool_pages, lc_pages and W while running a
# different device.  pgs_per_line = luns x pages per block catches a wrong die
# count and a wrong block size at once.
R_PPL=$(sed -n 's/^pgs_per_line: //p' /proc/nvmev/ftl)
echo "-- realized line size --  pgs_per_line=${R_PPL:-<unparsed>} (expected ${PGS_PER_LINE:-<unset>})"
[ -n "$R_PPL" ] || die "pgs_per_line unparsed -- the check would be blind"
[ -n "$PGS_PER_LINE" ] || die "PGS_PER_LINE not declared -- geometry unasserted"
[ "$R_PPL" = "$PGS_PER_LINE" ] || die "pgs_per_line $R_PPL != expected $PGS_PER_LINE (wrong SSD_PROFILE / NVMEV_BLKS_PER_PLN?)"

# --- channel 7: realized module banner (unit count and promotion gate) ----
# The line count and the promotion gate are not in /proc/nvmev/ftl at load time,
# but both are printed by the load banner.
BAN=$(dmesg | grep 'NVMeVirt: DCTAG:' | tail -1); CAPB=$(dmesg | grep 'NVMeVirt: Total Capacity' | tail -1)
echo "-- module banner --"; echo "$CAPB"; echo "$BAN"
case "$CAPB" in *" lines=${TT_LINES:?} "*) ;; *) die "banner lines != expected TT_LINES=$TT_LINES" ;; esac
case "$BAN" in *"PUs=${TT_LINES} "*) ;; *) die "banner PUs != $TT_LINES" ;; esac
case "$BAN" in *"promote_pm=${PROMOTE_PM} "*) ;; *) die "banner promote_pm != $PROMOTE_PM" ;; esac

echo "-- device geometry --"
grep -E '^pgs_per_line|^host_wr_pgs|^gc_execs' /proc/nvmev/ftl
sed -n 's/^pool_pages /pool_pages /p;s/^lc_pages /lc_pages /p' /proc/nvmev/capadv
