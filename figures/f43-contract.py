#!/usr/bin/env python3
"""Figure 5 -- the deletion contract on the single-tenant workloads (Section 4.4).

The direction of each change is what the reading is, so it is drawn (t5-discard.tex
holds the same rows as a table, which the paper does not typeset).

What is drawn.  Every workload of Figure 3 that was captured under both
contracts, in Figure 3's row order.  Two rows of Figure 3 are absent because
they have no pair: the single file was captured under nodiscard only, and the
two-retention Kafka run under discard only (that run is one sentence of prose,
at a pool of 40 GiB rather than this figure's coordinate).

Panels.  (a) vanilla's absolute W, which is the room the workload has, on
Figure 3's axis (floor 1, physical).  (b) the reduction R each policy achieves,
which is the share of that room it removes.  The two quantities answer the
paragraph's two halves -- the contract shrinks the remainder (a), and the tag
keeps the larger share of what is left while the interval policy collapses (b) -- and
neither panel can carry the other's half: after discard the four absolute W of
the RocksDB fill lie within 0.10 of one another (1.149 / 1.148 / 1.146 / 1.051),
so an absolute axis cannot show an ordering, and a reduction axis cannot show
how much room there was (f42-classes.py, axis note).

Encoding.  One marker pair per series: open = nodiscard (Section 4.1's default,
Table 3's coordinate), filled = discard, joined by a connector.  Movement is
therefore a direction on the page and survives a movement of a few points
(the mail rows), which an arrowhead would not.  A mid-segment arrowhead does not
carry the direction either:
of the fourteen connectors, four are longer than 12 pt -- the fill's in (a) at
48.9 pt and in (b) at 22.8 and 33.2, and Kafka's in (a) at 12.5 -- while the rest
run 2.1 to 9.1 pt against markers of 2.7 to 3.2 pt.  A mark that can only be
drawn on four of fourteen reads as a difference between the rows, not as a key.  Shape names the policy, since
Figure 3's light greys are legible as a bar fill but not as a 3 pt marker;
DCTAG is the one series in ink, as in f43-live.py.  The paper's marker
vocabulary is o = DCTAG, s = interval, ^ = class across Figures 5, 6 and 7, and
vanilla carries no marker at all in Figures 6 and 7 (it is a reference line
there).  Panel (a) is the one place vanilla needs a marker, since it must show
the two contract ends, so it takes the diamond -- a shape outside the policy
vocabulary, so the legend of (b) offers no false key for (a).  It needs no
legend entry of its own: (a) plots one series and its axis label names it.  Sub-row order inside a
group is Figure 3's series order (class, interval, DCTAG).

The two workloads whose deallocations leave no GC writes at all (Kafka uniform,
the RocksDB mix) have no discard-side R to plot: the denominator is zero.  Those
rows are shaded in both panels and carry their nodiscard markers only; panel (a)
says why, its filled marker landing on the physical floor.  Plotting a 0 there
would read as "removed nothing", the opposite of "there was nothing to remove",
and a word in the row would collide with the markers of one row or the other (the
DCTAG marker of Kafka uniform sits at 99.9, the interval marker of the mix at
32.9), so the shading carries it and the caption names it.

No whiskers, as in Figure 3 (its axis note): the discard captures have no
order-permutation replicate of R to draw, and Section 4.2 states the spread
once.  Where the spread decides a reading it is the prose that must not claim
one -- on the one-directory mail run the three policies lie inside it.

Sources: region.tsv (nodiscard, the Figure 3 / Table 3 cells) and discard.tsv
rows at S 32 (discard).  R is the table's column, not recomputed here.

Greyscale only, one column, type scale from figstyle.py.
"""
import csv
import os

import matplotlib

matplotlib.use("Agg")
import matplotlib.pyplot as plt

import figstyle

D = os.path.dirname(os.path.abspath(__file__))
INK, MUTED, GRID = "#1a1a18", "#6b6b66", "#dededa"

nod = {r["key"]: r for r in csv.DictReader(open(os.path.join(D, "region.tsv")), delimiter="\t")}
dis = {r["label"]: r for r in csv.DictReader(open(os.path.join(D, "discard.tsv")), delimiter="\t")
       if r["S"] == "32" and not r["label"].startswith("two tenants")}

# key, discard.tsv label, Figure 3's short label
ROWS = [("kdct", "Kafka", "Kafka"),
        ("d60f", "RocksDB fill", "RocksDB fill"),
        ("mixf2", "RocksDB mix", "RocksDB mix"),
        ("vm2", "varmail, one dir.", "varmail 1 dir"),
        ("vm3", "varmail, two classes", "varmail 2 cls")]
# column, legend name, marker, colour, size
SERIES = [("fs", "class", "^", MUTED, 3.0),
          ("sb", "interval", "s", MUTED, 2.7),
          ("dct", "DCTAG", "o", INK, 3.2)]
H = 0.27                                   # sub-row offset inside a workload group

figstyle.apply(plt)
plt.rcParams.update({"xtick.major.size": 2.0, "xtick.major.pad": 1.8,
                     "ytick.major.size": 0.0, "axes.labelpad": 1.5})

fig, (ax, bx) = plt.subplots(1, 2, figsize=(3.3, 1.9), sharey=True,
                             gridspec_kw=dict(width_ratios=[0.92, 1.85], wspace=0.07))


def pair(axis, y, x0, x1, marker, colour, ms, lw=0.9):
    """One open->filled marker pair on row y."""
    axis.plot([x0, x1], [y, y], color=colour, lw=lw, solid_capstyle="butt", zorder=3)
    axis.plot([x0], [y], marker=marker, ms=ms, mfc="white", mec=colour, mew=0.8,
              ls="none", zorder=4, clip_on=False)
    axis.plot([x1], [y], marker=marker, ms=ms, mfc=colour, mec=colour, mew=0.8,
              ls="none", zorder=5, clip_on=False)


GONE = [i for i, (_, dlab, _) in enumerate(ROWS) if dis[dlab]["dct"] == "--"]


# ---------- (a) the room: vanilla's W under the two contracts ----------
for axis in (ax, bx):
    for i in GONE:
        axis.axhspan(i - 0.46, i + 0.46, color="#eeeeec", lw=0, zorder=0)
for i, (key, dlab, _) in enumerate(ROWS):
    # Diamond, not the circle that names DCTAG in (b) and in Figures 6 and 7 (see Encoding).
    # 3.4 rather than (b)'s 3.2: a diamond carries less ink than a circle of the same size.
    pair(ax, i, float(nod[key]["W_van"]), float(dis[dlab]["W_van"]), "D", INK, 3.4, lw=1.0)
# 3.3, not Figure 3's 3.6: the widest value here is the fill's 3.111 and the panel
# is a third of that figure's width, so the unused sixth goes to panel (b), whose
# 100 tick needs room for three digits (the clipping Figure 3 hit at 3.55).
ax.set_xlim(1.0, 3.3)
ax.set_xticks([1, 2, 3])
ax.set_xlabel(r"(a) vanilla $W$")

# ---------- (b) the share: R under the two contracts ----------
for i, (key, dlab, _) in enumerate(ROWS):
    for j, (col, name, marker, colour, ms) in enumerate(SERIES):
        y = i + (j - 1) * H
        r0 = float(nod[key][col])
        if i in GONE:
            bx.plot([r0], [y], marker=marker, ms=ms, mfc="white", mec=colour, mew=0.8,
                    ls="none", zorder=4, clip_on=False)
        else:
            pair(bx, y, r0, float(dis[dlab][col]), marker, colour, ms)
bx.axvline(0, color=MUTED, lw=0.6, zorder=2)
bx.set_xlim(-14, 108)
bx.set_xticks([0, 50, 100])
bx.set_xlabel("(b) reduction $R$ (%)")

for axis in (ax, bx):
    axis.set_yticks(range(len(ROWS)))
    axis.set_ylim(len(ROWS) - 0.5, -0.95)   # -0.95, not -0.5: the header strip below
    axis.grid(axis="x", color=GRID, lw=0.5)
    axis.set_axisbelow(True)
    for s in ("top", "right"):
        axis.spines[s].set_visible(False)
ax.set_yticklabels([r[2] for r in ROWS])
# The two panels improve in opposite directions -- (a) is an absolute W and (b) a
# reduction.  The strip above the first row says the polarity once per panel; the row band
# of a shaded row ends at -0.46, so the strip is clear white and the figure keeps its
# 3.3 x 1.9 in footprint.  Arrow only, no sentence: the quantity is on the axis label right below.
ax.annotate(r"$\leftarrow$ better", xy=(3.3, -0.74), fontsize=7.5, color=MUTED, ha="right", va="center")
bx.annotate(r"better $\rightarrow$", xy=(108, -0.74), fontsize=7.5, color=MUTED, ha="right", va="center")

# Proxy handles: the label cannot ride on a series, since the first row plots no
# filled marker (its discard side is undefined) and the handle would be lost.
# Each handle is the pair the plot draws -- open marker, connector, filled marker -- and the
# label stays one name, since the caption says which end is which contract.
from matplotlib.legend_handler import HandlerTuple
def pair_handle(m, c, ms):
    kw = dict(color=c, lw=0.9, marker=m, ms=ms, mec=c, mew=0.8)
    return (plt.Line2D([0, 1], [0, 0], mfc="white", markevery=[0], **kw),
            plt.Line2D([0, 1], [0, 0], mfc=c, markevery=[1], **kw))
bx.legend([pair_handle(m, c, ms) for _, _, m, c, ms in SERIES], [n for _, n, *_ in SERIES],
          handler_map={tuple: HandlerTuple(ndivide=None)},
          loc="lower right", bbox_to_anchor=(1.0, 0.005), ncol=1, frameon=True,
          fancybox=False, shadow=False, framealpha=1.0, facecolor="white", edgecolor=INK,
          handlelength=1.8, labelspacing=0.22, borderaxespad=0.0, handletextpad=0.35,
          fontsize=7.5).get_frame().set_linewidth(0.6)

fig.subplots_adjust(left=0.245, right=0.997, top=0.985, bottom=0.20)
for ext in ("pdf", "png"):
    fig.savefig(os.path.join(D, f"f43-contract.{ext}"), bbox_inches=None, pad_inches=0,
                metadata=figstyle.NO_DATE)

for key, dlab, lab in ROWS:
    g = lambda src, c: "  --  " if src[c] == "--" else f"{float(src[c]):6.1f}"
    print(f"{lab:<14} W_van {float(nod[key]['W_van']):.3f} -> {float(dis[dlab]['W_van']):.3f}   " +
          "  ".join(f"{n} {g(nod[key], c)} ->{g(dis[dlab], c)}" for c, n, *_ in SERIES))
print("wrote f43-contract.pdf / .png")
