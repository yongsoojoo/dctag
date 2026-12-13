#!/bin/bash
# Host-side cost (Figure 9) -- the host patch's wall-clock cost, on a carrier
# where the device is a constant.  Same stacked strip carrier as
# attrib.sh (img -> loop -> dm 256-alias -> loop --direct-io), so both arms
# write the same backing bytes; only the mount options differ.
#
#   BACKING=ram   img on a tmpfs (device I/O removed: the patch's CPU cost is
#                 the only thing left to see -- maximum sensitivity)
#   BACKING=ssd   img on the root filesystem (as-deployed contrast)
#
# Workloads, FIXED WORK, wall observed:
#   data   churn 8 GiB as 1 MiB files over 256 dirs, fsync per file (resident 1 GiB)
#   meta   200,000 x 4 KiB files over 256 dirs, fsync every 100 (create-time
#          capture, buffer stamping, journal stamping are all on this path)
# n=REPS per arm, arms alternate within a rep (ABAB...), fresh mkfs each run
# with the log pinned (-l size=32768b) and nodiscard explicit; realized
# logblocks, mount options and the top loop's queue contract are recorded.
# Per run: wall (s), generator user/sys (s), system-wide CPU busy (s) from
# /proc/stat around the run, sectors written on the top loop.
#
#   sudo env XFS_KO=<xfs-nobtf.ko> BACKING=ram|ssd [REPS=5] [WORK=<dir>] ./a2wall.sh
#
# The dctag xfs module must already be loaded (experiments/live/fig9/run.sh
# loads it); XFS_KO is the file it was loaded from, checked by srcversion.
# Results go to <WORK>/<BACKING>/runs.tsv (WORK defaults to ~/dctag-live/fig9).
set -uo pipefail
_invoking_home() { local u h; u=${SUDO_USER:-$(id -un)}; h=$(getent passwd "$u" | cut -d: -f6); echo "${h:-$HOME}"; }
UHOME=$(_invoking_home)
XFS_KO=${XFS_KO:?set XFS_KO to the xfs-nobtf.ko built by build.sh}
HERE=$(cd "$(dirname "$0")" && pwd)
BACKING=${BACKING:-ram}; REPS=${REPS:-5}
WORK=${WORK:-$UHOME/dctag-live/fig9}/$BACKING
MNT=/mnt/dctag-a2; DM=dctag-strip-a2
ARMED_OPTS=nodiscard,dctag,dctag_name,dctag_leaf; VANILLA_OPTS=nodiscard
FS_BLKS=2097152; AGCOUNT=4; LOG_BLKS=32768; W=21; TAGSHIFT=$((W+3)); ALIAS_SEC=$((1 << TAGSHIFT))
DATA_MB=${DATA_MB:-8192}; META_FILES=${META_FILES:-200000}
LOOP0=""; UP=""; CARRIER_UP=0; TMPFS=0
die() { echo "ABORT: $*" >&2; exit 2; }
log() { echo "[$(date +%H:%M:%S)] $*" | tee -a "$WORK/console.txt"; }
teardown() {
	mountpoint -q "$MNT" && umount "$MNT"
	[ -n "$UP" ] && { losetup -d "$UP" 2>/dev/null; for i in 1 2 3 4 5 6 7 8 9 10; do losetup "$UP" >/dev/null 2>&1 || break; sleep 0.5; done; }
	# udev probes the dm device when its opener closes it; a remove during the probe fails busy
	[ "$CARRIER_UP" = 1 ] && { udevadm settle; dmsetup remove --retry $DM 2>/dev/null || echo "a2wall: could not remove $DM" >&2; }
	[ -n "$LOOP0" ] && { losetup -d "$LOOP0" 2>/dev/null; for i in 1 2 3 4 5 6 7 8 9 10; do losetup "$LOOP0" >/dev/null 2>&1 || break; sleep 0.5; done; }
	[ "$TMPFS" = 1 ] && { rm -f "$WORK/tmpfs/img"; for i in 1 2 3 4 5; do umount "$WORK/tmpfs" 2>/dev/null && break; sleep 1; done
		mountpoint -q "$WORK/tmpfs" && echo "a2wall: $WORK/tmpfs is still mounted" >&2; }
	return 0
}
trap teardown EXIT
[ "$(id -u)" = 0 ] || die "run as root"
mkdir -p "$WORK" "$MNT"; : > "$WORK/console.txt"
mountpoint -q "$MNT" && die "$MNT is already a mountpoint"
KO=$(modinfo -F srcversion "$XFS_KO"); LD=$(cat /sys/module/xfs/srcversion 2>/dev/null)
[ "$KO" = "$LD" ] || die "loaded xfs srcversion=$LD != $XFS_KO $KO"
log "module xfs srcversion=$LD  backing=$BACKING reps=$REPS"
# carrier
case $BACKING in
	ram) mkdir -p "$WORK/tmpfs"; mount -t tmpfs -o size=9G tmpfs "$WORK/tmpfs" || die "tmpfs"; TMPFS=1; IMG=$WORK/tmpfs/img ;;
	ssd) IMG=$WORK/img ;;
	*) die "BACKING=ram|ssd" ;;
esac
dmsetup remove $DM 2>/dev/null; losetup -j "$IMG" | cut -d: -f1 | xargs -r losetup -d
rm -f "$IMG"; truncate -s $((ALIAS_SEC * 512)) "$IMG"
# ssd: the bottom loop is direct-io too, so writes reach the device instead of
# the img file's page cache (which would make "ssd" a second RAM carrier).
# ram: tmpfs has no O_DIRECT; buffered is the RAM path by definition.
if [ "$BACKING" = ssd ]; then LOOP0=$(losetup -f --show --direct-io=on "$IMG"); else LOOP0=$(losetup -f --show "$IMG"); fi || die losetup0
for t in $(seq 0 255); do echo "$((t*ALIAS_SEC)) $ALIAS_SEC linear $LOOP0 0"; done | dmsetup create $DM || die dmsetup
CARRIER_UP=1
UP=$(losetup -f --show --direct-io=on /dev/mapper/$DM) || die losetup-top
UPN=$(basename "$UP"); [ "$(cat /sys/block/$UPN/loop/dio)" = 1 ] || die "top loop not direct-io"
{ echo "backing: $BACKING ($IMG)  top loop: $UP over /dev/mapper/$DM over $LOOP0"
  echo "scheduler: $(cat /sys/block/$UPN/queue/scheduler)  nomerges: $(cat /sys/block/$UPN/queue/nomerges)  nr_hw_queues: $(ls /sys/block/$UPN/mq | wc -l)  max_sectors_kb: $(cat /sys/block/$UPN/queue/max_sectors_kb)  dio: $(cat /sys/block/$UPN/loop/dio)"
  echo "cpus: $(nproc) online, isolcpus=$(cat /sys/devices/system/cpu/isolated), generator pinned to 0-15"
} | tee "$WORK/carrier.txt"

cpu_busy() { awk 'NR==1{print $2+$3+$4+$6+$7+$8}' /proc/stat; }     # user nice sys irq softirq steal (jiffies)
wr_sec() { awk -v d="$UPN" '$3==d{print $10}' /proc/diskstats; }
HZ=$(getconf CLK_TCK)
echo "backing workload arm rep wall_s user_s sys_s cpu_busy_s wr_sectors logblocks" > "$WORK/runs.tsv"

run_one() { # $1 workload $2 arm $3 rep
	local wl=$1 arm=$2 rep=$3 opts lb cmd
	[ "$arm" = armed ] && opts=$ARMED_OPTS || opts=$VANILLA_OPTS
	mkfs.xfs -f -q -d size=${FS_BLKS}b,agcount=$AGCOUNT -l size=${LOG_BLKS}b "$UP" || die mkfs
	mount -o "$opts" "$UP" "$MNT" || die "mount $arm"
	lb=$(xfs_info "$MNT" | sed -n 's/^log .*blocks=\([0-9]*\),.*/\1/p'); [ "$lb" = "$LOG_BLKS" ] || die "logblocks $lb != $LOG_BLKS"
	if [ "$arm" = armed ]; then grep -q " $MNT .*,dctag," /proc/mounts || die "armed mount lost dctag"; else grep " $MNT " /proc/mounts | grep -q ",dctag," && die "vanilla carries dctag"; fi
	chmod 777 "$MNT"
	case $wl in
		data) cmd=("$HERE/attrib-churn.py" "$MNT/c" 256 "$DATA_MB") ;;
		meta) cmd=("$HERE/attrib-churn.py" "$MNT/s" 256 0 --files "$META_FILES" --file-kb 4 --fsync-every 100 --keep 0) ;;
	esac
	local c0 w0 t; c0=$(cpu_busy); w0=$(wr_sec)
	t=$( { /usr/bin/time -f "%e %U %S" taskset -c 0-15 python3 "${cmd[@]}" > /dev/null; } 2>&1 | tail -1 )
	local c1 w1; c1=$(cpu_busy); w1=$(wr_sec)
	umount "$MNT" || die umount
	echo "$BACKING $wl $arm $rep $t $(python3 -c "print(f'{($c1-$c0)/$HZ:.2f}')") $((w1-w0)) $lb" >> "$WORK/runs.tsv"
	log "$wl/$arm rep$rep: wall/user/sys=$t cpu_busy=$(python3 -c "print(f'{($c1-$c0)/$HZ:.1f}')")s wr_sectors=$((w1-w0))"
}
for wl in data meta; do
	for rep in $(seq 1 "$REPS"); do
		if [ $((rep % 2)) = 1 ]; then order="armed vanilla"; else order="vanilla armed"; fi
		for arm in $order; do run_one "$wl" "$arm" "$rep"; done
	done
done
log "done: $WORK/runs.tsv"
