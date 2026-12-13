#!/bin/bash
# Regenerate the paper's generated floats.
#
#   ./make-figures.sh                draw from the committed TSV extracts (no cells needed)
#   ./make-figures.sh --from-cells   re-extract the replay TSVs from the cell directories first
#
# The cell directories are the per-cell output directories of the replay
# (final.ftl, at<N>.ftl, ...).  Their root is DCTAG_CELLS (default
# ~/dctag-cells).  Without --from-cells no TSV is rewritten, so a number can
# only change when the cells behind it were re-run.  live.tsv, a2wall.tsv and
# merges.tsv come from the live runs, and tenants-live-replay.tsv has no
# extractor; --from-cells rewrites none of them.
#
#   paper float                         generator          reads
#   Figure 3  what the tag must carry   f42-classes.py     region.tsv
#   Table 3   the same, as a table      region.py          cells -> region.tsv, t1-region.tex
#   Figure 4  two tenants, live         f43-live.py        live.tsv, tenants-live-replay.tsv, discard.tsv
#   Figure 5  the deletion contract     f43-contract.py    region.tsv, discard.tsv
#   Figure 6  the placement budget      f44-budget.py      ablation.tsv
#   Figure 7  sensitivity to the device f45-device.py      device.tsv, peers.tsv
#   Figure 8  a wrong declaration       mistag.py          mistag.tsv
#   Figure 9  host-side cost            hostcost.py        a2wall.tsv
#
# Figures 1 and 2 are hand-drawn and are not generated here.
set -eu
D=$(cd "$(dirname "$0")" && pwd)
cd "$D"

if [ "${1:-}" = "--from-cells" ]; then
	ROOT=${DCTAG_CELLS:-$HOME/dctag-cells}
	[ -d "$ROOT" ] || { echo "make-figures: no cell directory at $ROOT (set DCTAG_CELLS)" >&2; exit 2; }
	export DCTAG_FROM_CELLS=1                 # mistag.py and f45-device.py re-derive too (below)
	python3 extract.py                       # grid.tsv: the unit-size x budget grid
	python3 extract_ablation.py              # ablation.tsv: the placement-budget ablation
	python3 region.py > /dev/null            # region.tsv + t1-region.tex: workload x policy
	python3 t5-discard.py > /dev/null        # discard.tsv: the discard-contract repeat
	python3 peers.py > /dev/null             # peers.tsv: the unit-size axis with all four sources
elif [ -n "${1:-}" ]; then
	echo "usage: $0 [--from-cells]" >&2; exit 2
fi

# f45-device.py and mistag.py re-derive their extracts under --from-cells (when the
# cells are present) and replay the committed ones otherwise.
python3 mistag.py > /dev/null
python3 hostcost.py > /dev/null
for s in f42-classes f43-live f43-contract f44-budget f45-device; do python3 $s.py > /dev/null; done

mkdir -p out
mv -f f42-classes.pdf f43-live.pdf f43-contract.pdf f44-budget.pdf f45-device.pdf f48-mistag.pdf f49-hostcost.pdf out/
rm -f ./*.png
echo "figures written to $D/out (the paper's own are in $D/reference)"
