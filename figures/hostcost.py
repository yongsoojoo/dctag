#!/usr/bin/env python3
"""Figure 9 -- host-side wall cost of the channel (Section 4.8), from a2wall.tsv.

One horizontal bar per (backing, path): the wall time of DCTAG relative to
vanilla, mean over mean minus one, in percent.  The whisker is the run-to-run
spread, sd/mean of whichever configuration spreads more, which is the quantity
the prose quotes ("against spreads of at most ...").  Fixed host work;
wall observed.
"""
import csv, os, statistics as st
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
import figstyle

D = os.path.dirname(os.path.abspath(__file__))
INK, MUTED, GRID = "#1a1a18", "#6b6b66", "#dededa"
NAME = dict(data="data", meta="metadata")
rows = [r for r in csv.DictReader((l for l in open(os.path.join(D, "a2wall.tsv")) if not l.startswith("#")),
                                  delimiter="\t")]
labels, rel, spread = [], [], []
for b in ("ram", "ssd"):
    for wl in ("data", "meta"):
        g = {a: [float(r["wall_s"]) for r in rows if r["backing"] == b and r["workload"] == wl and r["arm"] == a]
             for a in ("armed", "vanilla")}
        assert len(g["armed"]) == len(g["vanilla"]) >= 3, (b, wl)
        labels.append(f"{b.upper()}, {NAME[wl]}")
        rel.append((st.mean(g["armed"]) / st.mean(g["vanilla"]) - 1) * 100)
        spread.append(max(st.stdev(v) / st.mean(v) for v in g.values()) * 100)

figstyle.apply(plt)
fig, ax = plt.subplots(figsize=(3.3, 1.2))
fig.subplots_adjust(left=0.30, right=0.98, top=0.97, bottom=0.36)
y = list(range(len(labels)))[::-1]
ax.barh(y, rel, height=0.55, color=INK, zorder=3)
ax.errorbar(rel, y, xerr=spread, fmt="none", ecolor=MUTED, elinewidth=0.9, capsize=2.5, zorder=4)
ax.axvline(0, color=INK, lw=0.8)
ax.set_yticks(y); ax.set_yticklabels(labels)
ax.set_xlabel("wall time of DCTAG relative to vanilla (%)")
ax.set_xlim(-6, 6); ax.set_xticks(range(-6, 7, 2))
ax.grid(axis="x", color=GRID, lw=0.5, zorder=0)
for s in ("top", "right"):
    ax.spines[s].set_visible(False)
for ext in ("pdf", "png"):
    fig.savefig(os.path.join(D, f"f49-hostcost.{ext}"), bbox_inches=None, pad_inches=0,
                metadata=figstyle.NO_DATE)
for l, r, s in zip(labels, rel, spread):
    print(f"{l:14} rel {r:+.2f} %  spread {s:.2f} %")
