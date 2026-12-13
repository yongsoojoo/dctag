#!/usr/bin/env python3
"""Figure 7 -- sensitivity to the device, on absolute-W axes.

One question, one figure: the default
configuration is one placement-unit size and one occupancy, so what happens
away from it?  Each panel moves exactly one axis of the default (S = 32 MiB,
P = 8, rho = 0.93, nodiscard) and holds the rest.

(a) The unit size.  S is a property of the die stripe, not a tunable: the
    profiled family puts 32 MiB on its 128 GB SKU (four dies of an 8 MiB block)
    and 128 MiB on the 1 TB SKU (sixteen dies), both derived from the profile
    rather than measured from firmware.  The panel carries the RocksDB fill up
    to 513 MiB, where the six reserved units take three quarters of the device's spare space (eight would exceed it)
    and the reservation, not the placement, decides the result.

(b) The occupancy.  The RocksDB fill under both contracts.  Moving the pool
    while the capture stays fixed moves the occupancy; x is rho, the physical
    occupancy live_pages / pool_pages, and not the pool size: the pool is the
    knob, the occupancy is the property, and the upper end of the axis is a
    physical limit rather than a choice (below the live set the device aborts,
    and at rho 0.998 every policy collapses).

Panel (a) carries the rate-1 order-permutation envelope in the text; panel (b)
is hook order with one capture per contract and carries no band.
Greyscale, one column, 9 pt.
"""
import csv
import glob
import os

import matplotlib
import matplotlib.ticker

matplotlib.use("Agg")
import matplotlib.pyplot as plt

import figstyle

D = os.path.dirname(os.path.abspath(__file__))
INK, MUTED, GRID = "#1a1a18", "#6b6b66", "#dededa"
P_MAIN = 6   # this workload's cohort count, and the grid is identical at 8

# Typeface and type scale: figstyle.py (one place, so the charts cannot drift
# apart from each other or from the two hand-drawn figures).
figstyle.apply(plt)


def num(p, k):
    for line in open(p):
        if line.startswith(k + ": "):
            return int(line.split(": ", 1)[1].split()[0])


def wof(d):
    fin = os.path.join(d, "final.ftl")
    w = glob.glob(os.path.join(d, "at*.ftl"))[0]
    dh = num(fin, "host_wr_pgs") - num(w, "host_wr_pgs")
    dg = num(fin, "gc_wr_pgs") - num(w, "gc_wr_pgs")
    return (dh + dg) / dh


# 1.85 in tall with one-line x labels.  Room under (a)'s legend runs to W 7.3 against a 4.6 peak;
# the limit is (b), where "nodiscard" and its curves close in below 1.85 in.
fig, (ax, bx) = plt.subplots(1, 2, figsize=(3.3, 1.85),
                             gridspec_kw=dict(width_ratios=[1.34, 1.0], wspace=0.40))

# ---------------- (a) placement-unit size ----------------
# Four sources, from peers.py, each over the five unit sizes.  The class policy is not
# drawn: it stays on the untagged device to 128 MiB and its number is in the text.
prs = list(csv.DictReader(open(os.path.join(D, "peers.tsv")), delimiter="\t"))
def series(pol):
    r = sorted(((float(x["S"]), float(x["W"])) for x in prs if x["policy"] == pol))
    return [a for a, _ in r], [b for _, b in r]
# The class policy is not drawn.  It is already on the untagged device at the
# default unit size and it stays there at 128 MiB (-1.4%), so its series would
# add two points on top of the untagged line and one more label to a panel that
# has four; the number is in the text instead.
SER = [("van", "vanilla", INK, "-", 2.0, None, None, 2),
       ("sb", "interval", INK, (0, (3.5, 1.4, 1, 1.4)), 1.0, "s", "#ffffff", 4),
       ("dct", "DCTAG", INK, "-", 1.3, "o", INK, 5),
       ("fk", "FK reference", INK, (0, (2.5, 1.5)), 1.0, "^", "#ffffff", 4)]
# Panel (a) is ink only, so that color has one meaning in the figure -- the contract in (b).
# The legend says "vanilla", as Figure 6 does.
for pol, lab, col, ls, lw, mk, mfc, z in SER:
    xs, ys = series(pol)
    ax.plot(xs, ys, color=col, ls=ls, lw=lw, marker=mk, ms=3.4, mfc=mfc, mec=col,
            mew=0.7, zorder=z, label=lab)
ax.set_xscale("log")
ax.set_xticks([32, 128, 513])
# The tick reads 512, as the text does.  The point IS 513.0 MiB (8208 x 16 pages) and stays
# there; only the label is rounded, as 32.0625 and 128.25 are.
ax.set_xticklabels(["32", "128", "512"])
ax.minorticks_off()
ax.set_xlabel("(a) unit size $S$ (MiB)")
ax.set_ylim(1.4, 12.3)   # headroom so the clipped interval value clears its own curve
ax.set_yticks([2, 4, 6, 8, 10])
ax.grid(axis="y", color=GRID, lw=0.5)
ax.set_axisbelow(True)
# The region where the six open units of the RocksDB fill exceed
# 30% of the 4 GiB spare space, 6 x S / 4096 MiB > 0.30, i.e. S > 204.8 MiB, is shaded behind the
# curves; 256 and 513 MiB fall inside, 32 / 64 / 128 MiB outside.  The text sets that line.
ax.axvspan(0.30 * 4096 / P_MAIN, 700, color="#efefec", lw=0, zorder=0)

# A framed legend rather than inline curve labels: at column width a 7 pt label spans a third
# of the log axis, and across that third the corridor between two neighbouring curves rises by
# more than the label is tall (the family fans from 1.3 to 8.7 in W).  Figures 3 and 5 take the
# same legend; the clipped value stays inline, since it names an axis event.
ax.legend(loc="upper left", bbox_to_anchor=(0.0, 0.995), frameon=True, fancybox=False,
          shadow=False, framealpha=1.0, facecolor="white", edgecolor=INK,
          handlelength=1.5, labelspacing=0.22, borderaxespad=0.0, borderpad=0.3,
          handletextpad=0.4, fontsize=7.5).get_frame().set_linewidth(0.6)
# The interval line leaves the frame at 513 MiB (W 16.0); the value is written at the height
# where it exits, to the right of the curve, clear of the legend.
ax.annotate("16.0", xy=(400, 11.95), fontsize=7.5, color=INK, ha="left", va="center")

# ---------------- (b) occupancy ----------------
# RocksDB fill under both contracts (supplementary/d-rho): the pool line count
# tt moves the occupancy under the fixed capture, and
# every pool carries the four policies where vanilla left room (W - 1 >= 0.02).  rho is
# the capture's live set (used_pages of the device at the end of the capture) over the
# pool's pages, so it is the occupancy the replayed device actually holds.  Pools below
# the live set abort under every policy and are not points; the nodiscard pool at rho
# 0.998 (W 97 untagged) is the collapse the two-tenant grid also found and is quoted in
# the text, not drawn.  Hook order, one capture per contract: no envelope band.
D7 = os.path.expanduser(os.environ.get("DCTAG_CELLS", "~/dctag-cells") + "/supplementary/d-rho/cells")
# The captures' end-of-capture device dumps are inputs, not replay outputs, so they are read
# from the reference tree.
X = os.path.join(os.path.dirname(D), "expected")
LIVE_SRC = dict(d60f=f"{X}/d60-recapture/d60f.post.capadv",
                ddisc=f"{X}/discard-capture/rocksdb/ddisc.post.capadv")
TTS = (1856, 1920, 1984, 2048, 2176, 2304, 2560)
PGS_PER_LINE = 8208
W_COLLAPSE = 20.0          # above this the pool is in the collapse regime; recorded, not drawn


def live_pages(p):
    for line in open(os.path.expanduser(p)):
        if line.startswith("used_pages "):
            return int(line.split()[1])
    raise SystemExit(f"no used_pages in {p}")


def cell_w(d):
    fin = os.path.join(d, "final.ftl")
    if not os.path.exists(fin) or not glob.glob(os.path.join(d, "at*.ftl")):
        return None
    return wof(d)


CONTRACT = [("nodiscard", "d60f", INK), ("discard", "ddisc", "#8c8c87")]
POLB = [("van", "vanilla", "-", 2.0, None, 2), ("sb", "interval", (0, (3.5, 1.4, 1, 1.4)), 1.0, "s", 3),
        ("dct-po6", "DCTAG", "-", 1.3, "o", 4),
        # Style and marker are (a)'s, so the reference reads as one series across the two panels.
        ("fk", "FK reference", (0, (2.5, 1.5)), 1.0, "^", 3)]
# The extract is re-derived from the cells only under make-figures.sh --from-cells
# (DCTAG_FROM_CELLS=1) and when the cells are present; otherwise the committed device.tsv is
# replayed and left untouched, so that only a run on the cells can change a number.  The replayed
# x is the TSV's rho, rounded to four places, which moves a point by less than 5e-5 of the axis.
HAVE_CELLS = os.environ.get("DCTAG_FROM_CELLS") == "1" and os.path.isdir(D7)
tsv = []
if HAVE_CELLS:
    for contract, wl, col in CONTRACT:
        live = live_pages(LIVE_SRC[wl])
        for pol, label, ls, lw, mk, z in POLB:
            for tt in TTS:
                w = cell_w(f"{D7}/{wl}-tt{tt}-{pol}")
                if w is None:
                    continue
                tsv.append((pol, contract, tt, tt * PGS_PER_LINE * 4096 / 2 ** 30,
                            live / (tt * PGS_PER_LINE), w))
else:
    for r in csv.DictReader(open(os.path.join(D, "device.tsv")), delimiter="\t"):
        tsv.append((r["policy"], r["contract"], int(r["tt"]), float(r["pool_gib"]),
                    float(r["rho"]), float(r["W_hook"])))

for contract, wl, col in CONTRACT:
    for pol, label, ls, lw, mk, z in POLB:
        pts = sorted((rho, w) for p, c, _tt, _gib, rho, w in tsv
                     if p == pol and c == contract and w < W_COLLAPSE)
        bx.plot([x for x, _ in pts], [y for _, y in pts], color=col, ls=ls, lw=lw, marker=mk, ms=3.0,
                mfc="#ffffff" if mk in ("s", "^") else col, mec=col, mew=0.7, zorder=z,
                label=label if contract == "nodiscard" else None)
bx.set_xlabel(r"(b) occupancy $\rho$")
# (b) is on a log axis.  On a linear axis the four discard curves (W 1.00-1.31) are one band on
# the floor; on the log axis the four read apart (vanilla/interval above, DCTAG, FK reference),
# and the nodiscard family loses nothing.
bx.set_yscale('log')
# The axis stops at 4 so the floor opens further; the one point above
# it, vanilla nodiscard 4.92 at rho 0.97, is written at the frame edge as (a) writes 16.0.
bx.set_ylim(0.97, 4.15)
bx.set_yticks([1, 2, 3, 4])
bx.set_yticklabels(['1', '2', '3', '4'])
bx.yaxis.set_minor_locator(matplotlib.ticker.NullLocator())
bx.set_xlim(0.62, 1.0)
bx.set_xticks([0.7, 0.8, 0.9])
bx.grid(axis="y", color=GRID, lw=0.5)
bx.set_axisbelow(True)
# (b) carries no legend of its own: its line styles are (a)'s, and
# two nearly identical legends side by side read as two different families.  In (b) colour
# encodes the contract instead of the policy, which the two inline labels state.
bx.annotate("4.9", xy=(0.925, 3.9), fontsize=7.5, color=INK, ha="right", va="center")
bx.annotate("nodiscard", xy=(0.86, 2.9), fontsize=7.5, color=INK, ha="right", va="center")
# The discard family label sits in the left margin (no curve left of rho 0.71), above the
# discard curves and below the nodiscard start at rho 0.75.
bx.annotate("discard", xy=(0.625, 1.55), fontsize=7.5, color="#8c8c87", ha="left", va="center")
# the rho 0.998 collapse (W 97) is quoted in the text only

for a in (ax, bx):
    for s in ("top", "right"):
        a.spines[s].set_visible(False)
fig.supylabel("write amplification $W$", fontsize=9, x=0.015)
fig.subplots_adjust(left=0.175, right=0.995, top=0.985, bottom=0.215)
for ext in ("pdf", "png"):
    fig.savefig(os.path.join(D, f"f45-device.{ext}"), bbox_inches=None, pad_inches=0,
                metadata=figstyle.NO_DATE)

if HAVE_CELLS:
    with open(os.path.join(D, "device.tsv"), "w") as fh:
        fh.write("policy\tcontract\ttt\tpool_gib\trho\tW_hook\n")
        for pol, contract, tt, gib, rho, w in tsv:
            fh.write("\t".join(str(x) for x in (pol, contract, tt, round(gib, 2), round(rho, 4), w)) + "\n")

print(f"(a) S sweep, RocksDB fill, P {P_MAIN}, as-deployed (peers.tsv)")
for x in sorted(prs, key=lambda r: (float(r["S"]), r["policy"])):
    red = "     n/a" if not x["reduction"] else f"{float(x['reduction']):8.2f}"
    print(f"    S {float(x['S']):7.2f}  {x['name']:>10}  W {float(x['W']):7.4f}  removed {red}")
print("(b) occupancy sweep, RocksDB fill, both contracts (hook order)")
for r in tsv:
    print(f"    {r[1]:<9} {r[0]:<7} tt {r[2]:4d} pool {r[3]:5.1f} GiB  rho {r[4]:.4f}  W {r[5]:.4f}")
print("wrote f45-device.pdf / .png" + (", device.tsv" if HAVE_CELLS
      else " (device.tsv replayed, not rewritten)"))
