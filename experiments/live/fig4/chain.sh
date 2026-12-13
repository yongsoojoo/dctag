#!/bin/bash
# Run live cells one after another and judge each with gate.py.
#
#   OUT=<dir> ./chain.sh <label>:<nodiscard|discard>:<vanilla|dctag> ...
#
# The cells share one device, so they never overlap.  A cell whose gate fails
# is recorded in <OUT>/chain.log and the next cell still runs.  Any coordinate
# set in the environment is passed to every cell (see launch.sh).
#
# One failure is rerun: the file system running out of space while the device
# refused nothing (the Kafka or RocksDB log has "No space left on device" and
# <label>.post.capadv has enospc_count 0).  The two tenants keep the file
# system nearly full and their transient peaks occasionally exceed its free
# space.  The failed attempt's files move to <OUT>/<label>.enospc<n>/ and the
# cell runs again under the same label, at most ENOSPC_RETRIES (3) times.
set -u
D=$(cd "$(dirname "$0")" && pwd)
export OUT=${OUT:-${DCTAG_LIVE:-$HOME/dctag-live}}
RETRIES=${ENOSPC_RETRIES:-3}
mkdir -p "$OUT" || exit 2
note(){ echo "$(date '+%F %T') $*" | tee -a "$OUT/chain.log"; }
fs_full(){ # <label>: the applications got ENOSPC, the device did not
	grep -qx 'enospc_count 0' "$OUT/$1.post.capadv" 2>/dev/null || return 1
	grep -q 'No space left on device' "$OUT/$1.broker.log" 2>/dev/null ||
		zgrep -q 'No space left on device' "$OUT/$1.rocksdb.LOG.gz" 2>/dev/null
}
keep(){ # <label>: move the attempt's files aside; prints the directory
	local k=1 f
	while [ -e "$OUT/$1.enospc$k" ]; do k=$((k + 1)); done
	mkdir "$OUT/$1.enospc$k" || return 1
	for f in "$OUT/$1".*; do
		case $f in "$OUT/$1".enospc[0-9]*) ;; *) mv "$f" "$OUT/$1.enospc$k/" || return 1 ;; esac
	done
	echo "$1.enospc$k"
}
[ $# -gt 0 ] || { echo "usage: chain.sh <label>:<dsm>:<arm> ..." >&2; exit 2; }
for spec in "$@"; do
	IFS=: read -r L DSM ARM <<<"$spec"
	case "$DSM:$ARM" in nodiscard:vanilla|nodiscard:dctag|discard:vanilla|discard:dctag) ;;
		*) note "$spec: bad cell spec -- skipped"; continue ;; esac
	n=0
	while :; do
		note "$L $DSM $ARM launch"
		DSM=$DSM ARM=$ARM "$D/launch.sh" "$L" > "$OUT/$L.nohup" 2>&1; rc=$?
		if [ "$rc" -ne 0 ]; then   # a VOID cell has no window to judge
			why=$(awk -v p="$L: " 'index($0, p) == 1' "$OUT/VOID.txt" 2>/dev/null | tail -1)
			echo "not judged: the cell ended with rc=$rc${why:+ (VOID $why)}" > "$OUT/$L.gate.txt"; g=void
		else
			python3 "$D/gate.py" "$OUT" "$L" > "$OUT/$L.gate.txt" 2>&1; g=$?
		fi
		note "$L rc=$rc gate=$g $(tail -1 "$OUT/$L.gate.txt")"
		[ "$g" != 0 ] && fs_full "$L" || break
		[ "$n" -lt "$RETRIES" ] || { note "$L: file system full (enospc_count 0); no rerun left (ENOSPC_RETRIES=$RETRIES)"; break; }
		k=$(keep "$L") || { note "$L: file system full, but the attempt could not be moved aside -- not rerun"; break; }
		n=$((n + 1))
		note "$L: file system full (enospc_count 0); attempt kept in $k/, rerun $n of $RETRIES"
	done
done
note "chain done"
