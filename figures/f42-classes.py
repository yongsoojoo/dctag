#!/usr/bin/env python3
"""Figure 3 -- what the tag must carry, on an absolute-W axis.

One question, one figure: how much of the
garbage collection each information source removes, over the six workloads
that span the information classes.

Axis.  W, not percent reduction, as GC evaluations usually plot it (MiDAS
Fig. 11, DOGI Fig. 10, FStream Fig. 5b, AutoStream Figs. 7-9).  The bars carry no
reduction labels: Table 3 sits beside this figure and carries R for every policy.  The
absolute axis also shows
what a reduction axis hides: how much room the workload had.  A 100% removal of
a room of 0.002 and a 79.7% removal of a room of 3.03 are the same height on a
reduction axis.

The axis starts at W = 1, which is the physical floor (no GC writes at all) and
not a truncation.  figstyle.floor_gap opens 1.9 pt of white below that floor so
that the three bars which measure at it (DCTAG and the reference on Kafka, the
reference on the RocksDB mix) draw their outline inside the frame instead of on
the spine, where they would be invisible.

Series order is vanilla first, then the information the source carries, from
least to most: static classes, device-side inference, the declared cohort, and
the future-knowledge reference.  Vanilla is the first bar of each group, in ink,
and its legend name is the paper's word ("vanilla", the Table 3 column W_van).

The random-permutation control is NOT on this figure.  It is a statement about
the reduction ("the gain vanishes when the cohorts are destroyed"), and on an
absolute axis it leaves the frame: the shuffled vanilla W is 7.72 on the
RocksDB fill and 5.72 on uniform Kafka against a 1.0-3.2 range.  It stays in
the table and the prose.

Greyscale only, one column, 9 pt.
"""
import csv
import os

import matplotlib

matplotlib.use("Agg")
import matplotlib.pyplot as plt

import figstyle

D = os.path.dirname(os.path.abspath(__file__))
rows = list(csv.DictReader(open(os.path.join(D, "region.tsv")), delimiter="\t"))

# Short two-line labels: the column is 3.3 in and six categories at 9 pt do
# not fit on one line, and no label goes below 8 pt.
LABEL = {"d60f": "RocksDB fill", "mixf2": "RocksDB mix", "kdct": "Kafka",
         "synth": "single file", "vm2": "varmail 1 dir", "vm3": "varmail 2 cls"}
# key, legend name, fill, hatch
# A three-step grey ramp for the three policies (information order, light to
# dark).  The inference arm is named for the signal it reads: MiDAS infers too, so
# "inference" cannot single this one out.  The reference is hatched white: it is different
# in kind (not deployable), so it must not read as a fourth policy.
SERIES = [("van", "vanilla", "#1a1a18", None),
          ("fs", "class", "#e8e8e8", None),
          ("sb", "interval", "#bfbfbf", None),
          ("dct", "DCTAG", "#737373", None),
          ("or", "FK reference", "#ffffff", "....")]
INK, MUTED, GRID = "#1a1a18", "#6b6b66", "#dededa"

# Typeface and type scale: figstyle.py (one place, so the charts cannot drift
# apart from each other or from the two hand-drawn figures).
figstyle.apply(plt)
# The figure is saved at EXACTLY the column width and included with
# width=\hsize, so LaTeX scales it by 1.0 and the type stays at its declared
# size.  A tight bounding box would hand LaTeX a wider file, which is then
# shrunk and takes every label below the 8 pt floor.
# Row order comes from region.tsv (region.py ORDER).

f = lambda s: None if s in ("", None) else float(s)
n = len(rows)
h = 0.16                                  # bar thickness in group units (five bars per group)
fig, ax = plt.subplots(figsize=(3.3, 2.3))

for j, (p, name, fill, hatch) in enumerate(SERIES):
    ys = [i + (j - 2.0) * h for i in range(n)]
    ws = [f(r[f"W_{p}"]) for r in rows]
    # No whiskers: the order-permutation sd of W is at most 0.022 here and is invisible at print
    # size; Section 4.2 states the spread once.
    ax.barh(ys, [(w or 1.0) - 1.0 for w in ws], h, left=1.0, color=fill, edgecolor=INK,
            lw=0.5, hatch=hatch, label=name)

# No reduction labels: R is Table 3's column.  The figure shows absolute W; the gap to the
# vanilla bar is the room removed.
ax.set_yticks(range(n))
ax.set_yticklabels([LABEL.get(r["key"], r["key"]) for r in rows])
ax.invert_yaxis()
ax.set_xlabel("write amplification $W$")
# 3.6, not 3.55: the tick label is centred on the tick, so at 3.55 the right
# half of "3.5" runs 0.89 pt past the 237.6 pt figure and the "5" is clipped
# (renderer extent).  3.6 leaves 2.40 pt.  The widest bar is
# W = 3.112, so the wider limit changes no data.
ax.set_xlim(1.0, 3.6)
ax.set_ylim(n - 0.5, -0.5)
ax.grid(axis="x", color=GRID, lw=0.5)
ax.set_axisbelow(True)
for s in ("top", "right"):
    ax.spines[s].set_visible(False)
h_, l_ = ax.get_legend_handles_labels()
# Inside the frame, in the band the two low-room workloads leave empty, so the
# legend costs no height.  Past W = 2.4 every row below the RocksDB fill (the second row)
# is empty, so the band is at the BOTTOM right of the panel; an upper-right legend would
# cover the fill's class bar (W 3.11).  One column is the only shape that fits it; the frame is opaque so the grid
# does not run through the entries.
ax.legend(h_, l_, loc="lower right", bbox_to_anchor=(1.0, 0.005), ncol=1,
          frameon=True, fancybox=False, shadow=False, framealpha=1.0,
          facecolor="white", edgecolor=INK,
          handlelength=1.1, columnspacing=0.8, labelspacing=0.25, borderaxespad=0.0,
          handletextpad=0.4, fontsize=7.5).get_frame().set_linewidth(0.6)

fig.subplots_adjust(left=0.262, right=0.995, top=0.985, bottom=0.20)
# After the layout, so the gap can be solved from the axes width in points.
figstyle.floor_gap(ax)
for ext in ("pdf", "png"):
    fig.savefig(os.path.join(D, f"f42-classes.{ext}"), bbox_inches=None, pad_inches=0,
                metadata=figstyle.NO_DATE)

for r in rows:
    g = lambda k: "  n/a" if not r[k] else f"{float(r[k]):.4f}"
    print(f"{LABEL.get(r['key'], r['key']):<14} W van {g('W_van')}  classes {g('W_fs')}  "
          f"inference {g('W_sb')}  dctag {g('W_dct')} ({float(r['dct']):+.1f}%)  FK {g('W_or')}")
print("wrote f42-classes.pdf / .png")
