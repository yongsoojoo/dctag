#!/usr/bin/env python3
"""Figure 8 -- what a wrong declaration costs -> mistag.tsv and f48-mistag.pdf.

A declaration channel is judged by what a broken promise costs: a missing
declaration, and a wrong one.  This is the wrong one: the tags of the captured
trace are rewritten and nothing else, so the same replay, the same geometry and
the same vanilla control answer what a wrong label costs (tools/ftlsim/mistag.py).

Two ways to be wrong, and they are not the same failure:

  scattered  a share of the write records is moved onto a different cohort the
             workload really has, so every unit holds its own cohort plus
             arrivals that die on someone else's schedule.
  merged     whole cohorts are declared as one, so they share a unit but each
             keeps its own arrival order inside it.

x is the share of PAGES relabeled, not of records, so the two failures are
comparable on one axis, and both arms cover the same stretch
of it: the merged arm walks a LADDER from two cohorts to all of them, and the
scattered arm reaches 0.80.  What matters is not how much is wrong but how.

The RocksDB ladder runs on the lifetime order of the LSM,

    WAL(163) < L0(199) < L1(121) < L2(166) < L3(88),

in two directions: `a` merges from the short-lived end (a1 = WAL+L0 ... a4 =
all five) and `b` from the long-lived end (b1 = L2+L3 ... b4 = a4, the shared
last rung).  The Kafka topics are uniform within 0.001%, so its ladder needs no
direction and rung k merges the heaviest k.  Rungs b1 and k2 ARE the collide
cells of the mistag set; the merge-ladder rewriter reproduces their traces byte
for byte.

The horizontal line is the untagged device.  Where the scattered curve crosses
it, a wrong declaration has become worse than no declaration.

Envelopes are the rate-1 order permutation over three seeds, each arm against
the vanilla control of its own permutation.
"""
import csv
import os
import re
import statistics as st
import sys

import matplotlib

matplotlib.use("Agg")
import matplotlib.pyplot as plt

import figstyle

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from extract import cell

D = os.path.dirname(os.path.abspath(__file__))
H = os.path.expanduser(os.environ.get("DCTAG_CELLS", "~/dctag-cells"))
M = f"{H}/mistag"
M2 = f"{H}/merge-ladder"          # the merge ladder and the scatter extension
# The rewriter logs describe how each mistagged trace was made; they are inputs, not replay
# outputs, so they are read from the reference tree.
X = os.path.join(os.path.dirname(D), "expected")
SEEDS = ("r1-s101", "r1-s202", "r1-s303")
INK, MUTED, GRID = "#1a1a18", "#6b6b66", "#dededa"

# key: (label, vanilla cell, correctly tagged cell, permuted vanilla pattern, collide trace log)
CO = {
    "d60f": ("RocksDB fill", f"{H}/d60f-replay/v2r/vanilla-s32m",
             f"{H}/d60f-replay/v2r/s32m-po6",
             f"{H}/oracle-envelope/cells/d60f-s32m-van-{{t}}", "d60f-collide-88-to-166"),
    "kdct": ("Kafka", f"{H}/kafka-replay/grid/ad-k0-van",
             f"{H}/kafka-replay/grid/ad-k0-po9",
             f"{H}/kafka-replay/env-ad-{{t}}-van", "kdct-collide-26-to-172"),
}
FRACS = ("0.01", "0.05", "0.10", "0.20", "0.40", "0.50", "0.60", "0.80")
OLD = ("0.01", "0.05", "0.20")               # these three live in the mistag set, the rest in merge-ladder
# The rungs in ladder order.  b1 (d60f) and k2 (kdct) are the collide cells of the mistag set.
LADDER = {"d60f": ("a1", "a2", "a3", "b1", "b2", "b3", "a4"),
          "kdct": tuple(f"k{k}" for k in range(2, 9))}
FROZEN = {("d60f", "b1"), ("kdct", "k2")}
# The two lines each panel draws through the merged rungs, from the correct
# declaration at x = 0.  Kafka has one; the fill has two ends to merge from.
LINES = {"d60f": (("a1", "a2", "a3", "a4"), ("b1", "b2", "b3", "a4")),
         "kdct": (tuple(f"k{k}" for k in range(2, 9)),)}
# One "merged" label per panel; the two RocksDB ladders run
# together below 31% and are told apart by marker shape, which the caption maps.
MERGE_LABEL = {"d60f": ("merged",), "kdct": ("merged",)}


def pages_share(path):
    """The share of write PAGES the rewriter moved, from its own log."""
    m = re.findall(r"pages \d+ \(([\d.]+)%\)", open(path).read())
    if not m:
        sys.exit(f"mistag-fig: no page share in {path}")
    return float(m[-1])


def steady(c, what):
    """|closure - 1| > 0.05 is NOT-STEADY and must not be quoted."""
    if abs(c["closure"] - 1) > 0.05:
        sys.exit(f"mistag-fig: NOT-STEADY {what}")
    return c


def rm(a, v):
    A, V = cell(a), cell(v)
    return None if not A or not V or V["room"] <= 0 else 100 * (1 - A["room"] / V["room"])


# The extract is re-derived from the cells only under make-figures.sh --from-cells
# (DCTAG_FROM_CELLS=1) and when the cells are present; otherwise the committed mistag.tsv,
# which holds every value this figure draws, is replayed and left untouched, so that only a
# run on the cells can change a number.
HAVE_CELLS = os.environ.get("DCTAG_FROM_CELLS") == "1" and os.path.isdir(M) and os.path.isdir(M2)

rows = []
for co, (label, van, dct, vpat, colog) in (CO.items() if HAVE_CELLS else ()):
    def arm(kind, cdir, cfpat, logpath, rung=""):
        """One measured cell, its page share and its permutation envelope."""
        c = cell(cdir)
        if c is None:
            return
        steady(c, f"{co} {rung or kind}")
        e = [rm(cfpat.format(t=t), vpat.format(t=t)) for t in SEEDS]
        e = [x for x in e if x is not None]
        rows.append(dict(wl=co, label=label, kind=kind, share=pages_share(logpath), W=c["W"],
                         removed=rm(cdir, van), rung=rung,
                         perm_mean=st.mean(e) if len(e) > 1 else None,
                         perm_sd=st.stdev(e) if len(e) > 1 else None))

    vw = cell(van)["W"]
    rows.append(dict(wl=co, label=label, kind="untagged", share=None, W=vw,
                     removed=0.0, perm_mean=None, perm_sd=None, rung=""))
    c = cell(dct)
    rows.append(dict(wl=co, label=label, kind="correct", share=0.0, W=c["W"],
                     removed=rm(dct, van), perm_mean=None, perm_sd=None, rung=""))
    for f in FRACS:
        D_ = M if f in OLD else M2
        X_ = f"{X}/mistag" if f in OLD else f"{X}/merge-ladder"
        arm("scattered", f"{D_}/cells/{co}-s32m-mis-random-{f}",
            f"{D_}/cells-cf/{co}-s32m-mis-random-{f}-{{t}}",
            f"{X_}/traces/{co}-random-{f}-weighted.log", rung=f)
    for r in LADDER[co]:
        if (co, r) in FROZEN:
            arm("merged", f"{M}/cells/{co}-s32m-mis-collide",
                f"{M}/cells-cf/{co}-s32m-mis-collide-{{t}}",
                f"{X}/mistag/traces/{colog}.log", rung=r)
        else:
            arm("merged", f"{M2}/cells/{co}-s32m-mrg-{r}",
                f"{M2}/cells-cf/{co}-s32m-mrg-{r}-{{t}}",
                f"{X}/merge-ladder/traces/{co}-mrg-{r}.log", rung=r)

COLS = ["wl", "label", "kind", "share", "W", "removed", "perm_mean", "perm_sd", "rung"]
if HAVE_CELLS:
    with open(os.path.join(D, "mistag.tsv"), "w") as fh:
        fh.write("\t".join(COLS) + "\n")
        for r in rows:
            fh.write("\t".join("" if r[c] is None else
                               (f"{r[c]:.6g}" if isinstance(r[c], float) else str(r[c])) for c in COLS) + "\n")
else:
    num = lambda s: None if s == "" else float(s)
    for r in csv.DictReader(open(os.path.join(D, "mistag.tsv")), delimiter="\t"):
        rows.append(dict(wl=r["wl"], label=r["label"], kind=r["kind"], share=num(r["share"]),
                         W=float(r["W"]), removed=num(r["removed"]), rung=r["rung"],
                         perm_mean=num(r["perm_mean"]), perm_sd=num(r["perm_sd"])))

# Typeface and type scale: figstyle.py (one place, so the charts cannot drift
# apart from each other or from the two hand-drawn figures).
#
# The label placement below is computed from the data rather than hand-placed,
# so that it cannot be silently wrong.  The merged arm is a LADDER, the fill draws
# two of them (one per direction), and both arms reach 80% of the pages, so x runs to 90.
figstyle.apply(plt)
fig, axes = plt.subplots(1, 2, figsize=(3.3, 2.05),
                         gridspec_kw=dict(width_ratios=[1.0, 1.0], wspace=0.62))
# ladder a is dashed with open diamonds, ladder b dash-dot with open squares;
# one ladder (Kafka) takes the first style.
STYLE = ((1.3, (3, 1.6), "D", 3.6), (1.3, (4, 1.2, 1, 1.2), "s", 3.2))
for ax, co in zip(axes, ("d60f", "kdct")):
    rs = [r for r in rows if r["wl"] == co]
    van = [r for r in rs if r["kind"] == "untagged"][0]
    by = {r["rung"]: r for r in rs if r["kind"] == "merged"}
    cor = [r for r in rs if r["kind"] == "correct"][0]
    sc = sorted([r for r in rs if r["kind"] in ("correct", "scattered")], key=lambda r: r["share"])
    ax.axhline(van["W"], color=MUTED, lw=1.6, zorder=2)
    ax.plot([r["share"] for r in sc], [r["W"] for r in sc], color=INK, lw=1.3, marker="o",
            ms=3.2, mfc=INK, zorder=5, label="scattered")
    for line, (lw, dash, mk, ms) in zip(LINES[co], STYLE):
        pts = [cor] + [by[r] for r in line if r in by]
        # No marker on the anchor.  Both ladders start at the CORRECT declaration,
        # x = 0, where nothing is merged, and an open marker there would read as a
        # merged rung.  The line still starts there.
        ax.plot([r["share"] for r in pts], [r["W"] for r in pts], color=INK, lw=lw,
                dashes=dash, marker=mk, ms=ms, mfc="#ffffff", mew=0.8, zorder=6,
                markevery=list(range(1, len(pts))))
    ax.set_xlim(-3, 92)
    # On an axis that runs to 87, 1 and 5 are four points apart and their labels collide,
    # so the labeled ticks are every 20 and unlabeled minor ticks every 10 let the
    # text's 5 and 10% points read against the axis.
    ax.set_xticks([0, 20, 40, 60, 80])
    ax.set_xticks(range(0, 91, 10), minor=True)
    ax.tick_params(axis="x", which="minor", length=1.6)
    ax.grid(axis="y", color=GRID, lw=0.5)
    ax.set_axisbelow(True)
    for sp in ("top", "right"):
        ax.spines[sp].set_visible(False)

    lo = min(min(r["W"] for r in rs), van["W"])
    hi = max(max(r["W"] for r in rs), van["W"])
    pad = (hi - lo) * 0.16
    # one label per panel, so (a) needs no extra room below.
    ax.set_ylim(lo - pad, hi + pad)
    # The right-hand axis reads the same points as R, as Figure 6 does, so every reduction
    # the text quotes is drawn.  Shares ylim: the two scales are one line.
    ax2 = ax.twinx()
    ax2.set_ylim(ax.get_ylim())
    # (b) reads 40 and 20 too, so the text's 35.6 and 12.8% have a rung.
    rt = [30, 0, -30, -60] if co == "d60f" else [100, 80, 60, 40, 20, 0, -30]
    ax2.set_yticks([van["W"] - r / 100.0 * (van["W"] - 1.0) for r in rt])
    ax2.set_yticklabels([f"{r}" for r in rt])
    for s_ in ("top", "left", "bottom"):
        ax2.spines[s_].set_visible(False)
    ax2.tick_params(axis="y", length=2)
    if co == "kdct":
        ax2.set_ylabel("reduction $R$ (%)")

    # The labels go under the first rung of each ladder and over the vanilla
    # line at the left edge, which is the stretch no series occupies in either
    # panel; the offset is a fixed share of the panel height, not a constant in
    # data units, so the two panels place them alike.
    drop = (hi - lo + 2 * pad) * 0.05
    ax.annotate("vanilla", xy=(1, van["W"] + drop * 0.4), fontsize=7.5, color=MUTED,
                ha="left", va="bottom")
    # Under the SECOND rung: the first rungs of the two RocksDB ladders are eight
    # points apart on x and share a W, so labels hung there collide; the second
    # rungs (a2 at 16 %, b2 at 47 %) are a panel-third apart.
    # The Kafka ladder has one label and the floor under its first rungs is the
    # correct cell, so the label goes right of the fourth rung instead.
    for line, name in zip(LINES[co], MERGE_LABEL[co]):
        if co == "kdct":
            at = by["k4"]
            ax.annotate(name, xy=(at["share"] + 3, at["W"] - drop * 0.6), fontsize=7.5,
                        color=INK, ha="left", va="top")
            continue
        # RocksDB: right of the third rung of ladder b, the only stretch of the
        # panel no series crosses (as in (b), right of the ladder and below it).
        at = by["b3"]
        ax.annotate(name, xy=(at["share"] + 4, at["W"] - drop * 0.8), fontsize=7.5,
                    color=INK, ha="left", va="top", linespacing=1.0)
axes[0].set_ylabel("write amplification $W$")
axes[0].annotate("scattered", xy=(sorted(r["share"] for r in rows
                                         if r["wl"] == "d60f" and r["kind"] == "scattered")[-1],
                                  max(r["W"] for r in rows if r["wl"] == "d60f")),
                 fontsize=7.5, color=INK, ha="right", va="bottom")
axes[0].set_xlabel("pages relabeled (%)\n(a) RocksDB fill")
axes[1].set_xlabel("pages relabeled (%)\n(b) Kafka")
fig.subplots_adjust(left=0.155, right=0.875, top=0.985, bottom=0.30)
for ext in ("pdf", "png"):
    fig.savefig(os.path.join(D, f"f48-mistag.{ext}"), bbox_inches=None, pad_inches=0,
                metadata=figstyle.NO_DATE)

print(f"{'wl':6} {'kind':10} {'rung':5} {'share %':>8} {'W':>8} {'removed %':>10} "
      f"{'perm mean':>10} {'sd':>6}")
for r in rows:
    f = lambda k, w=10: "       n/a" if r[k] is None else f"{r[k]:{w}.2f}"
    print(f"{r['wl']:6} {r['kind']:10} {r['rung']:5} {f('share',8)} {r['W']:8.4f} "
          f"{f('removed')} {f('perm_mean')} {f('perm_sd',6)}")
print("wrote mistag.tsv, f48-mistag.pdf / .png" if HAVE_CELLS
      else "wrote f48-mistag.pdf / .png (mistag.tsv replayed, not rewritten)")
