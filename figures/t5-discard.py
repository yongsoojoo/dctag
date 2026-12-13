#!/usr/bin/env python3
"""The discard (deallocate) contract: the replay extract discard.tsv, which Figure 5 and
Figure 4 (c, f) read.

Same four policies, trees and folding as region.py (Table 3); the captures were taken under
`-o discard` (the realised mount option and dsm_trim_pgs > 0 were checked at capture).  One replay
per row: the replayer is deterministic.  Where the as-deployed pool leaves no GC writes under
discard, the row states the pool that opens them.
Cells under $DCTAG_CELLS: discard-capture/cells, and supplementary/{b-mixdisc,c-vmdisc}/cells:
the RocksDB UDB mix, which under discard leaves no GC writes at the as-deployed pool (vanilla
W 1.0003, rho 0.49) and is therefore a "--" row like uniform Kafka, and the two varmail runs on
the reduced device (pool 8 GiB, dagger).

discard.tsv also carries the future-knowledge (FK) placement reference for the three S 32 MiB
coordinates that have one (bins = P re-tagging of the same trace, same PC / tt / cut; cells
oracle/cells/<coord>-orb).  The text quotes the reference from this file.  Under discard the
permutation convention is seed 101 with --pin-dsm, which the DSM contract requires (a shuffle that
moves deallocates is not an order perturbation), and only ddisc has that replicate set.

The two-tenant capture under both contracts at one physical occupancy (multitenant/cells) is
written to discard.tsv only: Figure 4 panels (c) and (f) draw it.  The occupancy is matched
through the replay pool, so the pool differs between the two contracts by construction: 64 GiB
under nodiscard and 52 GiB under discard both give rho 0.933.  The dctag column is the default
budget of 8.

Every row is at a 64 GiB pool except the two-retention Kafka rows (40 GiB, the largest pool at
which vanilla still writes GC) and varmail (8 GiB, reduced device).  t5-discard.tex holds the
same single-workload rows as a table; the paper does not typeset it."""
import os, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from extract import cell
G = os.path.expanduser(os.environ.get("DCTAG_CELLS", "~/dctag-cells") + "/discard-capture/cells")
ORA = os.path.expanduser(os.environ.get("DCTAG_CELLS", "~/dctag-cells") + "/oracle/cells")
OENV = os.path.expanduser(os.environ.get("DCTAG_CELLS", "~/dctag-cells") + "/oracle-envelope/cells")
O7 = os.path.expanduser(os.environ.get("DCTAG_CELLS", "~/dctag-cells") + "/supplementary")
SEEDS = ("r1-s101", "r1-s202", "r1-s303")


def fk_oracle(co):
    """FK reference of a discard-capture coordinate: hook cell + the {t}-patterned fk / van / dct replicates."""
    return (f"{ORA}/{co}-orb", f"{OENV}/{co}-fk-{{t}}", f"{OENV}/{co}-van-{{t}}", f"{OENV}/{co}-dct-{{t}}")


def fk_o7(lane, lab, po):
    """FK reference of a supplementary capture, replayed beside its own replicates."""
    c = f"{O7}/{lane}/cells/{lab}"
    return (f"{c}-fk-s32m-po{po}", f"{c}-fk-s32m-po{po}-{{t}}", f"{c}-van-s32m-{{t}}", f"{c}-dct-s32m-po{po}-{{t}}")


def o7(lane, lab, po):
    c = f"{O7}/{lane}/cells/{lab}"
    return dict(van=f"{c}-van-s32m", dct=f"{c}-dct-s32m-po{po}", sb=f"{c}-sb-s32m", fs=f"{c}-fs-s32m")


# label, S MiB, pool GiB, P, {policy: cell (name under G or absolute path)}, FK tuple or None, reduced device[, TSV only]
ROWS = [
    ("Kafka",                32,  64, 9, dict(van="kdisc-van-s32m",  dct="kdisc-dct-s32m-po9",  sb="kdisc-sb-s32m",  fs="kdisc-fs-s32m"), fk_oracle("kdisc-s32m"), False),
    ("Kafka, two retentions",32,  40, 9, dict(van="k2disc-pc40-van-s32m", dct="k2disc-pc40-dct-s32m-po9", sb="k2disc-pc40-sb-s32m", fs="k2disc-pc40-fs-s32m"), fk_oracle("k2disc-s32m-pc40"), False),
    # Kafka two retentions at 128 MiB is written to the TSV only; the unit-size axis is Figure 7's.
    ("Kafka, two retentions",128, 40, 9, dict(van="k2disc-pc40-van-s128m", dct="k2disc-pc40-dct-s128m-po9", sb="k2disc-pc40-sb-s128m", fs="k2disc-pc40-fs-s128m"), None, False, True),
    ("RocksDB fill",         32,  64, 6, dict(van="ddisc-van-s32m",  dct="ddisc-dct-s32m-po6",  sb="ddisc-sb-s32m",  fs="ddisc-fs-s32m"), fk_oracle("ddisc-s32m"), False),
    ("RocksDB mix",          32,  64, 6, o7("b-mixdisc", "mixdisc", 6), fk_o7("b-mixdisc", "mixdisc", 6), False),
    ("varmail, one dir.",    32,   8, 4, o7("c-vmdisc", "vm2d", 4), fk_o7("c-vmdisc", "vm2d", 4), True),
    ("varmail, two classes", 32,   8, 4, o7("c-vmdisc", "vm3d", 4), fk_o7("c-vmdisc", "vm3d", 4), True),
]
# label, S MiB, pool GiB, P, {policy: cell} -- the two-tenant capture, both contracts.
MT = os.path.expanduser(os.environ.get("DCTAG_CELLS", "~/dctag-cells") + "/multitenant/cells")
TENANT_ROWS = [
    (r"two tenants, \texttt{nodiscard}", 32, 64, 8,
     dict(van="mtn-s32m-pc64-van", dct="mtn-s32m-pc64-dct-po8", sb="mtn-s32m-pc64-sb", fs="mtn-s32m-pc64-fs")),
    (r"two tenants, \texttt{discard}", 32, 52, 8,
     dict(van="mt-s32m-pc52-van", dct="mt-s32m-pc52-dct-po8", sb="mt-s32m-pc52-sb", fs="mt-s32m-pc52-fs")),
]


def pct(a, v):
    if v["room"] <= 0.001: return "--"
    return f"{100*(1-a['room']/v['room']):.1f}"

def rm(ap, vp):
    """removal % of the cell at ap against the vanilla control at vp, or None."""
    import statistics as st
    a, v = cell(ap), cell(vp)
    if not a or not v or v["room"] <= 0:
        return None
    return 100 * (1 - a["room"] / v["room"])
# Table 3's type size and column padding.  No S column: every table row is at the default placement
# unit (S=32 MiB); P varies by workload.
tex = [r"\footnotesize", r"\setlength{\tabcolsep}{2pt}", r"\begin{tabular}{lrrrrrr}", r"\toprule",
       r"workload & $P$ & $W_{\mathrm{van}}$ & $W_{\mathrm{dctag}}$ & \dctag{} & interval & class \\",
       r" & & & & $R$ (\%) & $R$ (\%) & $R$ (\%) \\", r"\midrule"]
tsv = ["label\tS\tpool\tP\tW_van\tW_dct\tW_sb\tW_fs\tdct\tsb\tfs\tclosure_van"
       "\tW_or\tor\tor_sd\trecovered\trec_sd"]
prev_reduced = False
for lab, S, pool, P, c, fk, reduced, *tsv_only in ROWS:
    k = {p: cell(n if os.path.isabs(n) else os.path.join(G, n)) for p, n in c.items()}
    assert all(k.values()), (lab, S, [p for p, x in k.items() if not x])
    v = k["van"]
    assert abs(v["closure"] - 1) <= 0.05, (lab, v["closure"])
    texlab = lab + (r"$^\dagger$" if reduced else "")
    if reduced and not prev_reduced:
        tex.append(r"\midrule")      # reduced-device block, as Table 3 rules it
    prev_reduced = reduced
    if not tsv_only:
        tex.append(f"{texlab} & {P} & {v['W']:.3f} & {k['dct']['W']:.3f} & {pct(k['dct'],v)} & {pct(k['sb'],v)} & {pct(k['fs'],v)} \\\\")
    # FK reference on the same trace and geometry, plus its rate-1 order envelope where it exists
    W_or, r_or, sd_or, rec, rec_sd = "", "", "", "", ""
    if fk:
        fk_hook, fk_pat, van_pat, dct_pat = fk
        co = os.path.basename(fk_hook)
        f = cell(fk_hook)
        assert f, co
        assert abs(f["closure"] - 1) <= 0.05, (co, f["closure"])
        W_or, r_or = f"{f['W']:.4f}", f"{100*(1-f['room']/v['room']):.1f}" if v["room"] > 0.001 else "--"
        g = [rm(fk_pat.format(t=t), van_pat.format(t=t)) for t in SEEDS]
        g = [x for x in g if x is not None]
        if len(g) >= 2:
            sd_or = f"{__import__('statistics').stdev(g):.2f}"
        # recovered = dctag's share of the reference's removal; meaningless once both are at the floor.
        # Its envelope is formed inside each permutation, so it is not the ratio of the two envelopes.
        if v["room"] > 0.001 and f["room"] < v["room"]:
            rec = f"{100*(1-k['dct']['room']/v['room'])/(100*(1-f['room']/v['room']))*100:.1f}"
        gr = []
        for t in SEEDS:
            a = rm(dct_pat.format(t=t), van_pat.format(t=t))
            b = rm(fk_pat.format(t=t), van_pat.format(t=t))
            if a is not None and b:
                gr.append(100 * a / b)
        if len(gr) >= 2:
            rec_sd = f"{__import__('statistics').stdev(gr):.2f}"
    tsv.append("\t".join(str(x) for x in (lab, S, pool, P, f"{v['W']:.4f}", f"{k['dct']['W']:.4f}", f"{k['sb']['W']:.4f}", f"{k['fs']['W']:.4f}", pct(k['dct'],v), pct(k['sb'],v), pct(k['fs'],v), f"{v['closure']:.4f}", W_or, r_or, sd_or, rec, rec_sd)))
for lab, S, pool, P, c in TENANT_ROWS:   # TSV only (Figure 4 c, f)
    k = {p: cell(os.path.join(MT, n)) for p, n in c.items()}
    assert all(k.values()), (lab, [p for p, x in k.items() if not x])
    v = k["van"]
    assert abs(v["closure"] - 1) <= 0.05, (lab, v["closure"])
    tsv.append("\t".join(str(x) for x in (
        lab.replace(r"\texttt{", "").replace("}", ""), S, pool, P,
        f"{v['W']:.4f}", f"{k['dct']['W']:.4f}", f"{k['sb']['W']:.4f}", f"{k['fs']['W']:.4f}",
        pct(k['dct'], v), pct(k['sb'], v), pct(k['fs'], v), f"{v['closure']:.4f}", "", "", "", "", "")))
tex += [r"\bottomrule", r"\end{tabular}"]
D = os.path.dirname(os.path.abspath(__file__))
open(os.path.join(D, "t5-discard.tex"), "w").write("\n".join(tex) + "\n")
open(os.path.join(D, "discard.tsv"), "w").write("\n".join(tsv) + "\n")
print("\n".join(tsv)); print("wrote t5-discard.tex, discard.tsv")
