#!/usr/bin/env python3
"""Figure 4 -- the two-tenant pair, both deletion contracts (Section 4.4).

Two rows x three panels.  Row = deletion contract (nodiscard on
top, the 4.1 default; discard below).  Column (a) the pair's W live, (b) the RocksDB tenant's
throughput live, (c) the tagged live capture replayed under the four policies at one physical
occupancy.
Every panel of a row shares the arm axis in Figure 3's order (vanilla, class, interval, DCTAG), so
the live panels carry bars on the vanilla and DCTAG rows only: the class and interval policies run
in the replayer alone (they are rules ported to the FTL source's trace driver, not to the live
module), and the empty rows say so.  W panels of a row share one x-axis.

Sources: live.tsv (per-rep cells, n=3 per arm and contract);
tenants-live-replay.tsv (the three live tagged captures of each contract replayed
under the four policies at the live pool, 64.125 GiB, occupancy an outcome).  On the live
captures the replayed vanilla lands on the live vanilla (2.338 vs 2.335), and the replay panels
take the live rows' n=3 whiskers (three real runs, not re-executions of one deterministic cell).

No value annotations: the prose quotes the values and the axes carry ticks.  Absolute W with the axis
floor at 1: at this orientation the axis is the floor and the caption says the floor is physical.
DCTAG's live W under `discard` is 1.0009, which is the floor to within a third of a
point, so the W panels take figstyle.floor_gap.

Greyscale only, one column, type scale from figstyle.py.
"""
import csv, os, statistics as st
import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt

import figstyle

D = os.path.dirname(os.path.abspath(__file__))
live = [r for r in csv.DictReader((l for l in open(os.path.join(D, "live.tsv")) if not l.startswith("#")), delimiter="\t")]
replay = [r for r in csv.DictReader((l for l in open(os.path.join(D, "tenants-live-replay.tsv")) if not l.startswith("#")), delimiter="\t")]
INK, MUTED, GRID = "#1a1a18", "#6b6b66", "#dededa"
figstyle.apply(plt)
plt.rcParams.update({
    "xtick.major.size": 2.0, "xtick.major.pad": 1.8, "ytick.major.size": 2.0,
    "axes.labelpad": 1.5,
})

# Arm axis, Figure 3's order and fills (f42-classes.py SERIES).
ARMS = [("van", "vanilla", "#1a1a18"), ("fs", "class", "#e8e8e8"), ("sb", "interval", "#bfbfbf"), ("dct", "DCTAG", "#737373")]
# The top of the nodiscard W axis is 2.7, not 2.6: the "2.5" tick label is centred on its tick,
# and at 2.6 its right half would run 1.44 pt past the 237.6 pt figure.  At 2.7 the label clears
# the frame by 1.77 pt (the assertion below measures it), and the wider top changes no data.
ROWS = [("nodiscard", (1.0, 2.7), [1.0, 1.5, 2.0, 2.5], (0, 6000), [0, 2000, 4000], ["0", "2k", "4k"]),
        ("discard",   (1.0, 1.16), [1.0, 1.05, 1.10], (0, 10500), [0, 5000], ["0", "5k"])]
BH = 0.62
EK = dict(lw=0.6, ecolor=INK, capsize=1.6)

def agg(contract, arm, key):
    v = [float(r[key]) for r in live if r["contract"] == contract and r["arm"] == arm]
    return st.mean(v), st.stdev(v)

def ragg(contract, arm):
    v = [float(r["W"]) for r in replay if r["contract"] == contract and r["policy"] == arm]
    assert len(v) == 3, (contract, arm, len(v))
    return st.mean(v), st.stdev(v)

fig, axes = plt.subplots(2, 3, figsize=(3.3, 1.75), sharey="row",
                         gridspec_kw=dict(wspace=0.14, hspace=0.62))
tags = "abcdef"
for ri, (contract, wlim, wticks, tlim, tticks, tlabels) in enumerate(ROWS):
    ax, bx, cx = axes[ri]
    for i, (arm, name, fc) in enumerate(ARMS):
        if arm in ("van", "dct"):
            m, s = agg(contract, arm, "W")
            ax.barh(i, m - 1.0, BH, left=1.0, color=fc, edgecolor=INK, lw=0.6, zorder=3, xerr=s, error_kw=EK)
            m, s = agg(contract, arm, "rocksdb_ops_s")
            bx.barh(i, m, BH, color=fc, edgecolor=INK, lw=0.6, zorder=3, xerr=s, error_kw=EK)
        else:
            # an empty row could read as W = 1; say that the arm was not run live.
            for axis in (ax, bx):
                axis.text(0.04, i, "not run live", transform=axis.get_yaxis_transform(),
                          fontsize=7.5, color=MUTED, va="center", ha="left", zorder=3)
        m, s = ragg(contract, arm)
        cx.barh(i, m - 1.0, BH, left=1.0, color=fc, edgecolor=INK, lw=0.6, zorder=3, xerr=s, error_kw=EK)
    ax.set_xlim(*wlim); ax.set_xticks(wticks)
    cx.set_xlim(*wlim); cx.set_xticks(wticks)
    bx.set_xlim(*tlim); bx.set_xticks(tticks); bx.set_xticklabels(tlabels)
    ax.set_xlabel(f"({tags[3*ri]}) live, $W$")
    bx.set_xlabel(f"({tags[3*ri+1]}) live, ops/s")
    cx.set_xlabel(f"({tags[3*ri+2]}) replay, $W$")
    for axis in (ax, bx, cx):
        axis.set_yticks(range(len(ARMS)))
        axis.set_ylim(len(ARMS) - 0.5, -0.5)
        axis.grid(axis="x", color=GRID, lw=0.5)
        axis.set_axisbelow(True)
        for s_ in ("top", "right"):
            axis.spines[s_].set_visible(False)
    ax.set_yticklabels([a[1] for a in ARMS])
fig.subplots_adjust(left=0.168, right=0.998, top=0.985, bottom=0.165)
# The four W panels are floor-anchored and one of their bars measures at the floor
# (DCTAG live under `discard`, W 1.0009), so they take Figure 3's gap; the two
# throughput panels are not floor-anchored in the same sense and keep their axis.
for _row in axes:
    figstyle.floor_gap(_row[0])
    figstyle.floor_gap(_row[2])
# The rightmost tick label of the two replay panels is the one that can leave the figure.
fig.canvas.draw()
_ren = fig.canvas.get_renderer()
for _row in axes:
    _lab = _row[2].get_xticklabels()[-1]
    _clear = (fig.bbox.x1 - _lab.get_window_extent(_ren).x1) * 72.0 / fig.dpi
    print(f"  last replay-panel tick label {_lab.get_text()!r} clears the frame by {_clear:+.2f} pt")
    assert _clear > 0.5, (_lab.get_text(), _clear)
for ext in ("pdf", "png"):
    fig.savefig(os.path.join(D, f"f43-live.{ext}"), bbox_inches=None, pad_inches=0,
                metadata=figstyle.NO_DATE)
for contract, *_ in ROWS:
    mw, sw = agg(contract, "van", "W"); md, sd = agg(contract, "dct", "W")
    mt, _ = agg(contract, "van", "rocksdb_ops_s"); nt, _ = agg(contract, "dct", "rocksdb_ops_s")
    print(f"{contract}: W {mw:.5f}±{sw:.5f} -> {md:.5f}±{sd:.5f} ({100*(1-(md-1)/(mw-1)):.1f} % of GC writes removed); throughput {mt:.0f} -> {nt:.0f} x{nt/mt:.3f}")
    print("  replay: " + "  ".join(f"{a}={ragg(contract, a)[0]:.4f}±{ragg(contract, a)[1]:.4f}" for a, *_ in ARMS))
