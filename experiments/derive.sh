#!/bin/bash
# Regenerate four families of derived traces from the captures and check every
# output against experiments/traces.sha256.  One family per rewriting tool:
#
#   kafka-replay      permute-trace.py   arrival-order perturbations of the Kafka capture
#   fstream-like      remap-fstream.py   the "class" policy's three-class tag folding
#   oracle-envelope   permute-trace.py + oracle-tag.py   order perturbations and their oracle tags
#   mistag            mistag.py          wrong declarations (random relabelling, collisions)
#
# The other derived traces are made by the same four tools with the arguments
# listed in experiments/trace-provenance.md.
#
# usage: experiments/derive.sh <traces> <out>
#   <traces>  the trace bundle; only the captures (and synth-replay, the input
#             of three fstream-like traces) are read from it
#   <out>     a directory for the regenerated traces, under the bundle's paths
# Needs about 7 GiB of memory (permute-trace.py and oracle-tag.py on the
# RocksDB-scale traces) and about 4 GiB of disk.
set -euo pipefail
[ $# -eq 2 ] || { echo "usage: $0 <traces> <out>" >&2; exit 2; }
T=$(cd "$1" && pwd); mkdir -p "$2"; O=$(cd "$2" && pwd)
R=$(cd "$(dirname "$0")/.." && pwd); X=$R/tools/ftlsim; S=$R/experiments/traces.sha256
FAIL=0; N=0

# run <out-relpath> <tool> <in> [args...]: writes $O/<out-relpath>, then checks it
run() {
	local rel=$1 tool=$2 in=$3; shift 3
	mkdir -p "$O/$(dirname "$rel")"
	if [ ! -s "$O/$rel" ]; then
		python3 "$X/$tool" "$in" "$O/$rel" "$@" > "$O/$rel.log" 2>&1 \
			|| { echo "FAIL $rel ($tool exited $?)"; FAIL=$((FAIL+1)); N=$((N+1)); return 0; }
	fi
	local want got
	want=$(awk -v p="$rel" '$2==p || $2=="*"p {print $1}' "$S")
	got=$(sha256sum "$O/$rel" | cut -d' ' -f1)
	N=$((N+1))
	if [ -n "$want" ] && [ "$want" = "$got" ]; then echo "OK   $rel"
	elif [ -z "$want" ]; then echo "---- $rel (intermediate, not in traces.sha256)"; N=$((N-1))
	else echo "FAIL $rel (sha256 differs)"; FAIL=$((FAIL+1)); fi
}
listed() { awk -v p="$1" '$2==p || $2=="*"p {f=1} END {exit !f}' "$S"; }

KDCT=$T/kafka-room-scout/capture-dctag/kdct.trace
D60F=$T/d60-recapture/d60f.trace
MIXF2=$T/mixgraph-full-v2/mixf2.trace
SYNTH1=$T/synth-singlefile-capture/synth1.trace

# kafka-replay: three seeded perturbations at the measured swap rate, and a shuffle
for s in 101 202 303; do run kafka-replay/traces/r1-s$s.trace permute-trace.py "$KDCT" --rate 1 --seed $s; done
run kafka-replay/traces/shuf.trace permute-trace.py "$KDCT" --shuffle --seed 1

# fstream-like: the class folding of the captures and of their perturbations
run fstream-like/traces/kdct-hook.trace  remap-fstream.py "$KDCT"   --w 24
run fstream-like/traces/d60f-hook.trace  remap-fstream.py "$D60F"   --w 24
run fstream-like/traces/mixf2-hook.trace remap-fstream.py "$MIXF2"  --w 24
run fstream-like/traces/synth-hook.trace remap-fstream.py "$SYNTH1" --w 24
for a in r1-s101 r1-s202 r1-s303 shuf; do
	run fstream-like/traces/kdct-$a.trace  remap-fstream.py "$O/kafka-replay/traces/$a.trace" --w 24
	run fstream-like/traces/synth-$a.trace remap-fstream.py "$T/synth-replay/envelope/traces/$a.trace" --w 24
done

# oracle-envelope: perturbations with DSM records pinned, and the oracle tags of each
# label:source:bins:W (bins = the dctag cell's placement-unit budget, W = key width)
for row in d60f:d60-recapture/d60f.trace:6:24 mixf2:mixgraph-full-v2/mixf2.trace:6:24 \
           synth1:synth-singlefile-capture/synth1.trace:6:24 vm2:varmail-stock-capture/vm2.trace:4:21 \
           vm3:varmail-stock-capture/vm3.trace:4:21 ddisc:discard-capture/rocksdb/ddisc.trace:6:24; do
	IFS=: read -r L src B W <<< "$row"
	for a in r1-s101 r1-s202 r1-s303 shuf; do
		p=oracle-envelope/traces/$L-$a.trace; f=oracle-envelope/traces/$L-$a-fk.trace
		listed "$p" || listed "$f" || continue
		case $a in
			shuf) run "$p" permute-trace.py "$T/$src" --shuffle --seed 101 --pin-dsm ;;
			*)    run "$p" permute-trace.py "$T/$src" --rate 1 --seed "${a#r1-s}" --pin-dsm ;;
		esac
		listed "$f" && run "$f" oracle-tag.py "$O/$p" --w "$W" --bins "$B" --log "$O/$f.oracle.log"
	done
done

# mistag: random relabelling of 1/5/20% of the writes and a collision of the two
# heaviest user tags (second onto first), on the capture and on its perturbations
for row in d60f:$D60F:88:166 kdct:$KDCT:26:172; do
	IFS=: read -r L src t2 t1 <<< "$row"
	for f in 0.01 0.05 0.20; do
		run mistag/traces/$L-random-$f-weighted.trace mistag.py "$src" --w 24 --mode random --frac $f --seed 7 --pick weighted
	done
	run mistag/traces/$L-collide-$t2-to-$t1.trace mistag.py "$src" --w 24 --mode collide --from $t2 --to $t1
	for a in r1-s101 r1-s202 r1-s303; do
		case $L in
			d60f) p=$O/oracle-envelope/traces/d60f-$a.trace ;;
			kdct) p=$O/kafka-replay/traces/$a.trace ;;
		esac
		for f in 0.01 0.05 0.20; do
			run mistag/traces-cf/$L-$a-random-$f.trace mistag.py "$p" --w 24 --mode random --frac $f --seed 7 --pick weighted
		done
		run mistag/traces-cf/$L-$a-collide.trace mistag.py "$p" --w 24 --mode collide --from $t2 --to $t1
	done
done

echo "checked $N, failed $FAIL"
[ "$FAIL" -eq 0 ]
