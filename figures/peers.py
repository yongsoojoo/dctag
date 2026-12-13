#!/usr/bin/env python3
"""The unit-size axis with all four information sources -> peers.tsv.

Figure 7 (a) sweeps the placement unit with every source, not vanilla and DCTAG
alone: at the larger unit the gap to inference widens, because the inference
policy loses the whole of its gain while the declaration keeps most of its own.

Coordinates.  RocksDB fill (d60f), as-deployed accounting on the 64 GiB pool,
P = 6, which is this workload's cohort count and therefore its declared
default.  The grid rows at P = 6 and P = 8 are identical at every unit size
(the gain saturates at the cohort count), so nothing moves by reading the
default rather than the ceiling.

Sources, all measured order:
  S 32   the coordinate the paper's Table 3 row reports (region.py);
         SepBIT and the class policy take their replicates from
         s32-peer-envelope, the 32 MiB counterpart of s128-peer-envelope,
         whose control cells reproduce the SepBIT hook cell
         over 56 common fields and the class hook cell over 86, no mismatch
  S 128  vanilla, DCTAG and the FK reference from the grid and oracle cells;
         SepBIT and the class policy from s128-peer-envelope, whose
         control cells reproduce both hook cells field for field
  other  vanilla and DCTAG from the grid; SepBIT, the FK reference and the class
         policy from supplementary/e-saxis (hook order, no replicates),
         whose vanilla and DCTAG controls reproduce the grid cells field for
         field at all three sizes, so every series carries five points

The permutation envelope exists for all four policies and the reference at
both unit sizes, on the as-deployed carrier.  The figure plots measured order
and the envelope is quoted beside it.
"""
import csv
import glob
import os
import statistics as st
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from extract import cell

H = os.path.expanduser(os.environ.get("DCTAG_CELLS", "~/dctag-cells"))
D = os.path.dirname(os.path.abspath(__file__))
SEEDS = ("r1-s101", "r1-s202", "r1-s303")
OENV = f"{H}/oracle-envelope/cells"
X2 = f"{H}/s128-peer-envelope/cells"
X2S = f"{H}/s32-peer-envelope/cells"   # its 32 MiB counterpart
E7 = f"{H}/supplementary/e-saxis/cells"     # SepBIT / FK / class at 64, 256.5 and 513 MiB
V2R = f"{H}/d60f-replay/v2r"


def hook_only(s, v2r_dct):
    """A unit size with hook cells only: baseline pair from the grid, peers from E7."""
    return dict(van=(f"{V2R}/vanilla-{s}", None, None), dct=(f"{V2R}/{v2r_dct}", None, None),
                sb=(f"{E7}/d60f-{s}-sb", None, None), fs=(f"{E7}/d60f-{s}-fs", None, None),
                fk=(f"{E7}/d60f-{s}-fk", None, None))

# S(MiB) -> policy -> (hook cell, envelope pattern with {t} or None, shuffle cell or None)
COORD = {
    32: dict(
        van=(f"{H}/d60f-replay/v2r/vanilla-s32m", OENV + "/d60f-s32m-van-{t}", OENV + "/d60f-s32m-van-shuf"),
        dct=(f"{H}/d60f-replay/v2r/s32m-po6", OENV + "/d60f-s32m-dct-{t}", OENV + "/d60f-s32m-dct-shuf"),
        sb=(f"{H}/d60f-replay/sepbit/sb-s32m", X2S + "/d60f-s32m-sb-{t}", X2S + "/d60f-s32m-sb-shuf"),
        fs=(f"{H}/fstream-like/cells/fs-s32m-d60f-hook", X2S + "/d60f-s32m-fs-{t}", X2S + "/d60f-s32m-fs-shuf"),
        fk=(f"{H}/oracle/cells/d60f-s32m-orb", OENV + "/d60f-s32m-fk-{t}", OENV + "/d60f-s32m-fk-shuf"),
    ),
    128: dict(
        van=(f"{H}/d60f-replay/v2r/vanilla-s128m", OENV + "/d60f-s128m-van-{t}", OENV + "/d60f-s128m-van-shuf"),
        dct=(f"{H}/d60f-replay/v2r/s128m-po6", OENV + "/d60f-s128m-dct-{t}", OENV + "/d60f-s128m-dct-shuf"),
        sb=(f"{H}/d60f-replay/sepbit/sb-s128m", X2 + "/d60f-s128m-sb-{t}", X2 + "/d60f-s128m-sb-shuf"),
        fs=(f"{H}/fstream-like/cells/fs-s128m-d60f-hook", X2 + "/d60f-s128m-fs-{t}", X2 + "/d60f-s128m-fs-shuf"),
        fk=(f"{H}/oracle/cells/d60f-s128m-orb",
            OENV + "/d60f-s128m-fk-{t}", OENV + "/d60f-s128m-fk-shuf"),
    ),
    64.12: hook_only("s64m", "s64m-po6"),
    256.5: hook_only("s256m", "s256m-po6"),
    513: hook_only("s512m", "s512m-po6"),
}
NAME = dict(van="vanilla", dct="DCTAG", sb="inference", fs="classes", fk="reference")


def rm(a, v):
    A, V = (cell(a) if a else None), (cell(v) if v else None)
    if A is None or V is None or V["room"] <= 0:
        return None
    return 100 * (1 - A["room"] / V["room"])


rows = []
for S, pol in sorted(COORD.items()):
    vhook = pol["van"][0]
    for p, (hook, envpat, shufc) in pol.items():
        c = cell(hook)
        if c is None:
            print(f"  MISSING {S} {p} {hook}")
            continue
        if abs(c["closure"] - 1) > 0.05:
            sys.exit(f"peers: NOT-STEADY {S} {p} closure {c['closure']:.4f}")
        env = None, None
        if envpat:
            g = [rm(envpat.format(t=t), pol["van"][1].format(t=t)) for t in SEEDS]
            g = [x for x in g if x is not None]
            if len(g) >= 2:
                env = st.mean(g), st.stdev(g)
        rows.append(dict(S=S, policy=p, name=NAME[p], W=c["W"], closure=c["closure"],
                         reduction=rm(hook, vhook), perm_mean=env[0], perm_sd=env[1],
                         shuf=rm(shufc, pol["van"][2]) if shufc else None))

# the unit sizes where only the baseline pair was run come straight from the grid
grid = [r for r in csv.DictReader(open(os.path.join(D, "grid.tsv")), delimiter="\t")
        if r["pairing"] == "as-deployed" and int(r["po"]) == 6]
for r in grid:
    S = round(float(r["S"]), 2)
    if any(abs(S - k) < 0.5 for k in COORD):
        continue
    for p, key in (("van", "W_v"), ("dct", "W_d")):
        rows.append(dict(S=S, policy=p, name=NAME[p], W=float(r[key]), closure=float(r[f"closure_{'v' if p == 'van' else 'd'}"]),
                         reduction=float(r["reduction"]) * 100 if p == "dct" else None,
                         perm_mean=None, perm_sd=None, shuf=None))

COLS = ["S", "policy", "name", "W", "closure", "reduction", "perm_mean", "perm_sd", "shuf"]
with open(os.path.join(D, "peers.tsv"), "w") as fh:
    fh.write("\t".join(COLS) + "\n")
    for r in sorted(rows, key=lambda x: (float(x["S"]), x["policy"])):
        fh.write("\t".join("" if r[c] is None else
                           (f"{r[c]:.6g}" if isinstance(r[c], float) else str(r[c])) for c in COLS) + "\n")

print(f"{'S':>7} {'policy':>10} {'W':>8} {'removed %':>10} {'perm mean':>10} {'sd':>6} {'shuf %':>8}")
for r in sorted(rows, key=lambda x: (float(x["S"]), x["policy"])):
    f = lambda k, w=10: "       n/a" if r[k] is None else f"{r[k]:{w}.2f}"
    print(f"{float(r['S']):7.2f} {r['name']:>10} {r['W']:8.4f} {f('reduction')} {f('perm_mean')} {f('perm_sd',6)} {f('shuf',8)}")
by = {(int(round(float(r["S"]))), r["policy"]): r for r in rows}
for S in sorted({int(round(float(r["S"]))) for r in rows}):
    if all((S, p) in by and by[(S, p)]["reduction"] is not None for p in ("dct", "sb", "fk")):
        d, s, k = by[(S, "dct")]["reduction"], by[(S, "sb")]["reduction"], by[(S, "fk")]["reduction"]
        print(f"S {S}: gap to inference {d - s:.2f} pp, share of the reference {100 * d / k:.1f}%")
print("wrote peers.tsv")
