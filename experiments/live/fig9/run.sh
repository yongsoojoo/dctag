#!/bin/bash
# Figure 9: the host-side wall cost of the channel, on both backings.
#
#   OUT=<dir> ./run.sh
#
# Runs kernel/xfs-dctag/a2wall.sh with BACKING=ram, then BACKING=ssd, REPS runs per arm
# and workload (default 5, the paper's), into <OUT>/fig9/<backing>/; extracts
# <OUT>/fig9/a2wall.tsv with figures/a2wall.py and prints it beside the paper's
# (compare.py, also kept in <OUT>/fig9/compare.txt).  About twenty minutes.
#
# Needs sudo, and the XFS module built by kernel/xfs-dctag/build.sh: XFS_KO, from
# DCTAG_MACHINE (default /srv/dctag/machine.env) or the environment.  If a different
# xfs module is loaded, it is replaced, which needs every XFS filesystem unmounted.
# The result is a wall-clock time and the generator runs on CPUs 0-15, so nothing
# else may run on the machine meanwhile (no Figure 4 cell, no replay), and the
# emulated device must be unloaded: run.sh refuses to start while nvmev is loaded.
# DATA_MB and META_FILES (the two workloads' sizes) pass through to a2wall.sh for
# a shortened trial; the paper's sizes are a2wall.sh's defaults.
set -u
D=$(cd "$(dirname "$0")" && pwd)
REPO=$(cd "$D/../../.." && pwd)
M=${DCTAG_MACHINE:-/srv/dctag/machine.env}
[ -r "$M" ] && . "$M"
OUT=${OUT:-${DCTAG_LIVE:-$HOME/dctag-live}}; F=$OUT/fig9; REPS=${REPS:-5}
die(){ echo "fig9: $*" >&2; exit 2; }
[ -n "${XFS_KO:-}" ] || die "XFS_KO is not set (machine.env or environment)"
[ -r "$XFS_KO" ] || die "no module at $XFS_KO"
# Not unloaded here: the device may be carrying a Figure 4 cell.
[ -d /sys/module/nvmev ] && die "nvmev is loaded; Figure 9 is measured without it. When no Figure 4 cell is running: sudo umount /mnt/dctag; sudo rmmod nvmev"
mkdir -p "$F" || die "cannot create $F"
[ -e "$F/ram/runs.tsv" ] || [ -e "$F/ssd/runs.tsv" ] && die "$F already holds runs; choose another OUT"

# ---- the dctag xfs module ----
want=$(modinfo -F srcversion "$XFS_KO") || die "modinfo $XFS_KO failed"
have=$(cat /sys/module/xfs/srcversion 2>/dev/null)
if [ "$have" != "$want" ]; then
	awk '$3 == "xfs"' /proc/mounts | grep -q . && die "an XFS filesystem is mounted and the loaded xfs module is not $XFS_KO; unmount it first"
	if [ -n "$have" ]; then sudo rmmod xfs || die "rmmod xfs failed"; fi
	sudo insmod "$XFS_KO" || die "insmod $XFS_KO failed"
	[ "$(cat /sys/module/xfs/srcversion 2>/dev/null)" = "$want" ] || die "the module swap did not take"
fi
{ echo "xfs srcversion $want ($XFS_KO)"
  echo "nvmev loaded: $([ -d /sys/module/nvmev ] && echo yes || echo no)"
  echo "xfs mounts: $(awk '$3 == "xfs" {printf "%s ", $2}' /proc/mounts)"
  echo "isolated cpus: $(cat /sys/devices/system/cpu/isolated)"
} > "$F/state.txt"

# ---- the two backings, one after the other ----
OPT=(); [ -n "${DATA_MB:-}" ] && OPT+=(DATA_MB="$DATA_MB"); [ -n "${META_FILES:-}" ] && OPT+=(META_FILES="$META_FILES")
rc=0
for b in ram ssd; do
	echo "[$(date +%H:%M:%S)] a2wall.sh BACKING=$b REPS=$REPS"
	sudo env BACKING=$b REPS="$REPS" WORK="$F" XFS_KO="$XFS_KO" "${OPT[@]}" \
		bash "$REPO/kernel/xfs-dctag/a2wall.sh" > "$F/$b.log" 2>&1 || { rc=1; echo "fig9: a2wall.sh BACKING=$b failed (see $F/$b.log)" >&2; break; }
done
sudo chown -R "$(id -u):$(id -g)" "$F"
[ "$rc" = 0 ] || exit 1
echo "[$(date +%H:%M:%S)] done"

python3 "$REPO/figures/a2wall.py" "$F" > "$F/a2wall.tsv" || die "extract failed"
python3 "$D/compare.py" "$REPO/figures/a2wall.tsv" "$F/a2wall.tsv" > "$F/compare.txt" || die "compare failed (it needs REPS >= 2)"
cat "$F/compare.txt"
