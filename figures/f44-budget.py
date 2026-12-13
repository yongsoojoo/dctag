#!/usr/bin/env python3
"""Figure 6 -- behaviour on either side of the cohort count, on an absolute-W axis.

One question, one figure: the full policy and three variants of it over the
placement budget P, at the default unit size (the unit-size axis is Figure 7's).

x is P itself, the budget the text quotes.  P=6, where the five slots match
the five cohorts, is a marked rule; the two regimes are the two sides of it.

The right-hand axis reads the same points as the reduction R.  Every arm shares
one vanilla, so W -> R is affine (R = (W_van - W) / (W_van - 1)) and the text
can quote R while the plot keeps the absolute-W axis of Figures 3 to 5.

y is absolute W (see f42-classes.py).  The axis does not
start at the floor W = 1 here: every arm of an ablation shares one workload, so
the whole family lives in a narrow band above 2.4, and a floor-anchored axis
would spend two thirds of its height on empty space.  The range is declared in
the caption.

Three readings, all on the plot:
  1  the lower bound is an identity -- no promotion reproduces vanilla exactly
     in all 40 cells, so the two neutral curves coincide everywhere;
  2  scarce regime -- the gap between the full policy and promotion-only is
     what the recovery tier contributes;
  3  excess regime -- the full policy stays flat while ungated promotion drifts.

Greyscale: the printed proceedings are greyscale, so identity rests on marker
and dash, never on colour.
"""
import collections
import csv
import os

import matplotlib

matplotlib.use("Agg")
import matplotlib.pyplot as plt

import figstyle

D = os.path.dirname(os.path.abspath(__file__))
S_MAIN = 32.0625

# arm, label, colour, dash, width, marker, fill, zorder
# Labels are the arm names the text uses (legend and prose 1:1).
ARMS = [("ga", "vanilla", "#8c8c8c", "-", 2.2, None, None, 2),
        ("na", "no promotion", "#1a1a18", (0, (1.5, 1.5)), 1.0, None, None, 3),
        ("ra", "promotion only", "#1a1a18", "-", 1.0, "s", "#ffffff", 4),
        ("nap", "ungated promotion", "#1a1a18", (0, (4, 1.6)), 1.0, "^", "#ffffff", 4),
        ("da", "full policy", "#1a1a18", "-", 1.4, "o", "#1a1a18", 5)]
INK, MUTED, GRID = "#1a1a18", "#6b6b66", "#dededa"

# Typeface and type scale: figstyle.py (one place, so the charts cannot drift
# apart from each other or from the two hand-drawn figures).
figstyle.apply(plt)

rows = [r for r in csv.DictReader(open(os.path.join(D, "ablation.tsv")), delimiter="\t")
        if abs(float(r["S"]) - S_MAIN) < 0.01]
d = collections.defaultdict(dict)
for r in rows:
    d[r["arm"]][int(r["po"])] = (float(r["p_over_tags"]), float(r["W"]))
pos = sorted(d["da"])

# 1.75 in tall.  The limit is the legend: its
# five rows are fixed in pt, so a shorter axis stretches it in W; at 1.75 in it ends at W 2.69
# (P >= 5.0), above the ungated-promotion line and right of the promotion-only point at (4, 2.67).
# At 1.65 in it would reach that line.  The regime labels keep a 13 pt corridor for 7.5 pt type.
fig, ax = plt.subplots(figsize=(3.3, 1.75))
# The rule at P=6 is drawn after the legend, below, in two pieces that skip the legend's
# measured extent.
ax.grid(axis="y", color=GRID, lw=0.5, zorder=0)
ax.set_axisbelow(True)
for arm, label, col, dash, lw, mk, mfc, z in ARMS:
    xs = pos
    ys = [d[arm][p][1] for p in pos]
    ax.plot(xs, ys, color=col, ls=dash, lw=lw, marker=mk, ms=3.0, mfc=mfc, mec=col,
            mew=0.7, zorder=z, label=label)

ax.set_xlabel("open units $P$")
ax.set_ylabel("write amplification $W$")
ax.set_xlim(0.6, 8.6)
ax.set_ylim(2.35, 3.22)
ax.set_xticks(pos)
for s in ("top", "right"):
    ax.spines[s].set_visible(False)
# Regime labels below the converged curves, legend in the empty upper right:
# the curves fall away from both regions, so nothing is covered.
ax.annotate("slots scarce", xy=(5.85, 2.385), fontsize=7.5, color=MUTED, ha="right", va="center")
# "slots scarce" / "slots free" are Section 3.4's pair ("when they are scarce" / "when slots
# are free").
ax.annotate("slots free", xy=(6.15, 2.385), fontsize=7.5, color=MUTED, ha="left", va="center")
# The rule at P=6 is "slots = cohorts" (5 user cohorts + the default log).
ax.annotate("slots = cohorts", xy=(6, 3.19), fontsize=7.5, color=MUTED, ha="center", va="top",
            bbox=dict(boxstyle="square,pad=0.12", fc="white", ec="none"))
# Right-hand axis: the same points read as R.  Ticks are placed at round R values and
# labelled as such; the axis shares ylim so the two scales are the same line.
W_VAN = d["ga"][8][1]
ax2 = ax.twinx()
ax2.set_ylim(ax.get_ylim())
rt = [0, 10, 20, 30]
ax2.set_yticks([W_VAN - r / 100.0 * (W_VAN - 1.0) for r in rt])
ax2.set_yticklabels([f"{r}" for r in rt])
ax2.set_ylabel("reduction $R$ (%)")
for s in ("top", "left", "bottom"):
    ax2.spines[s].set_visible(False)
ax2.tick_params(axis="y", length=2)
fig.subplots_adjust(left=0.145, right=0.87, top=0.985, bottom=0.215)

# Legend: one column, flush with the right spine, framed like Figures 3 and 7, above the
# curves and under the vanilla line.  The P=6 rule is drawn afterwards in two pieces that
# skip the legend's measured extent.
leg = ax.legend(frameon=True, fancybox=False, shadow=False, framealpha=1.0, facecolor="white", edgecolor=INK,
                loc="upper right", bbox_to_anchor=(1.0, 0.84), handlelength=1.3,
                labelspacing=0.22, borderaxespad=0.0, borderpad=0.35, handletextpad=0.5,
                # 7.5 pt, the type floor; at 1.75 in the box spans W 2.668..3.081 and
                # P 4.76..8.60, still under the vanilla line.
                ncol=1, fontsize=7.5)
fig.canvas.draw()
lb = leg.get_window_extent(fig.canvas.get_renderer())
PT = 72.0 / fig.dpi
inv = ax.transData.inverted()
x0, y0 = inv.transform((lb.x0, lb.y0)); x1, y1 = inv.transform((lb.x1, lb.y1))
for lo, hi in ((2.35, y0 - 0.008), (y1 + 0.008, 3.22)):
    if hi > lo:
        ax.plot([6, 6], [lo, hi], color=MUTED, lw=0.6, ls=(0, (2, 2)), zorder=1)
print(f"  legend spans P {x0:.2f}..{x1:.2f}, W {y0:.3f}..{y1:.3f}; right edge clears the frame by {(fig.bbox.x1 - lb.x1) * PT:+.2f} pt")
assert x1 <= 8.6 and y1 < W_VAN, "legend must stay inside the axes and under the vanilla line"

for ext in ("pdf", "png"):
    fig.savefig(os.path.join(D, f"f44-budget.{ext}"), bbox_inches=None, pad_inches=0,
                metadata=figstyle.NO_DATE)

sat = d["da"][8][1]
print(f"S {S_MAIN:g} MiB, cohorts 6, saturated W {sat:.4f} (vanilla {d['ga'][8][1]:.4f})")
for arm, label, *_ in ARMS:
    print(f"  {label:<18} " + "  ".join(f"{d[arm][p][1]:.3f}" for p in pos))
print("  R (full policy) %  " + "  ".join(f"{100*(W_VAN-d['da'][p][1])/(W_VAN-1):.1f}" for p in pos))
print("wrote f44-budget.pdf / .png")
