#!/usr/bin/env python3
"""Region map -- one row per workload, the same device for every policy.

As-deployed accounting throughout: every policy is scored against the vanilla
control on the SAME fixed device, and
    removed = 1 - room_policy / room_vanilla,   room = W - 1.
Two policies that do not carry cohort identity are lined up beside DCTAG:
  SepBIT      device-side inference (port into the same FTL, --mask-w strips the tag).
              Neither peer is the authors' artefact: both are rules re-implemented in our
              FTL, so the paper names them "interval" and "class" and cites the source.
              MiDAS is different -- that one runs in the authors' own simulator, so the
              paper names it.
  FStream-like filesystem-declared static classes (log / metadata / one data
              stream; tools/ftlsim/remap-fstream.py, replayed on the
              same FTL with the same folding)
A future-knowledge (FK) placement reference is carried alongside as a reference
point, not a policy: the trace is re-tagged so that each page's tag is the
quantile of its own post-hoc lifetime, with as many quantiles as the cell's open
budget P.  It is not an
optimum -- the reference itself has W > 1 -- so "upper bound" is never used of it.
Replicates are order permutations of the captured trace (rate 1, seeds 101/202/
303), each scored against the vanilla control on its own permuted trace; the
full random permutation is the power control.  Its convention is one per device
contract: nodiscard uses the tool default seed 4242,
discard uses seed 101 with --pin-dsm, which the DSM contract requires.  The
headline is the measured-order (hook) value; the envelope is printed beside it.

Row coordinates (why each S / P):
  RocksDB db_bench overwrite (d60f)  S 32, P 6 = saturation
  RocksDB UDB mixgraph (mixf2)       S 32, P 6 = saturation
  Kafka uniform retention (kdct)     S 32, P 9 = 8 topics + journal
  (Kafka two retentions (k2r) is not a row.  At the default unit and pool the run has no GC
   to remove (rho 0.74, W 1.002), so it could only be shown at S 128 MiB, and this table holds
   one coordinate.  Under discard a 40 GiB pool opens GC writes at the default unit, which is
   why the row appears in discard.tsv and why that row alone shrinks the pool.)
  synthetic single file (synth1)     S 32, P 2 -- one data cohort + journal (P = the
                                     workload's cohort count); P 2 == P 6 == P 8 on all 86 counters
  stock varmail (vm2)                S 32, P 4 -- REDUCED device (LC 7.5 GiB / pool 8 GiB, 256 lines,
                                     same S and the same 60/64 occupancy ratio); one flat directory
  varmail, 2 retention classes (vm3) S 32, P 4 -- same reduced device; inbox 80 K / archive 240 K
                                     files, 12 / 4 threads, otherwise stock
Both varmail cells are scored inside their own trace; the cross-workload
difference (2 dirs - stock) is a second, weaker decomposition.
Every row's envelope sits on its own carrier.
"""
import glob, os, statistics as st, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from extract import cell

H = os.path.expanduser(os.environ.get("DCTAG_CELLS", "~/dctag-cells"))
D60F = f"{H}/d60f-replay"
MIX = f"{H}/mixgraph-full-v2/replay"
KAF = f"{H}/kafka-replay"
K2R = f"{H}/k2r-replay"
SYN = f"{H}/synth-replay/envelope/cells"
SYN2 = f"{H}/synth-po2/cells"           # single file dctag at P 2
FS = f"{H}/fstream-like/cells"
VM = f"{H}/varmail-replay"
ORA = f"{H}/oracle/cells"                 # FK hook cells (bins = P)
OENV = f"{H}/oracle-envelope/cells"       # FK / dctag rate-1 replicates
SHUF = f"{H}/shuf4242/cells"              # seed-4242 global shuffle (nodiscard convention)
A7 = f"{H}/supplementary/a-mixf2-peer/cells"   # mixf2 as-deployed replicates for SepBIT / class
X2S = f"{H}/s32-peer-envelope/cells"      # d60f S 32 replicates for SepBIT / class
SEEDS = ("r1-s101", "r1-s202", "r1-s303")

# name, S(MiB), P, envelope pairing, {policy: hook cell}, {policy: pattern with {t}} (t in SEEDS or 'shuf')
ROWS = [
    # d60f: the dctag replicate set is the FK confirmation's (same PC / tt / cut as the
    # hook cells); SepBIT and the class policy come from s32-peer-envelope (same carrier)
    # and their seed-4242 shuffle from supplementary/a-mixf2-peer.
    dict(key="d60f", label="RocksDB fill", S=32, P=6, env="as-deployed", fk="d60f-s32m",
         hook=dict(van=f"{D60F}/v2r/vanilla-s32m", dct=f"{D60F}/v2r/s32m-po6",
                   sb=f"{D60F}/sepbit/sb-s32m", fs=f"{FS}/fs-s32m-d60f-hook"),
         env_cells=dict(van=f"{OENV}/d60f-s32m-van-{{t}}", dct=f"{OENV}/d60f-s32m-dct-{{t}}",
                        sb=f"{X2S}/d60f-s32m-sb-{{t}}", fs=f"{X2S}/d60f-s32m-fs-{{t}}"),
         shuf_cells=dict(van=f"{SHUF}/d60f-s32m-van-shuf4242", dct=f"{SHUF}/d60f-s32m-dct-shuf4242",
                         sb=f"{A7}/d60f-s32m-sb-shuf4242", fs=f"{A7}/d60f-s32m-fs-shuf4242")),
    # mixf2: the as-deployed replicate set.  vanilla and DCTAG come from the FK confirmation
    # (oracle-envelope; same PC / tt / cut as the hook cells), SepBIT and the class
    # policy from supplementary/a-mixf2-peer, whose control cells reproduce the two hook
    # cells over 56 and 86 common fields.
    dict(key="mixf2", label="RocksDB mix", S=32, P=6, env="as-deployed", fk="mixf2-s32m",
         hook=dict(van=f"{MIX}/ad-s8208-van", dct=f"{MIX}/ad-s8208-po6",
                   sb=f"{MIX}/ad-s8208-sb", fs=f"{FS}/fs-s32m-mixf2-hook"),
         env_cells=dict(van=f"{OENV}/mixf2-s32m-van-{{t}}", dct=f"{OENV}/mixf2-s32m-dct-{{t}}",
                        sb=f"{A7}/mixf2-s32m-sb-{{t}}", fs=f"{A7}/mixf2-s32m-fs-{{t}}"),
         # seed-4242 global shuffle on the as-deployed carrier (the nodiscard convention)
         shuf_cells=dict(van=f"{SHUF}/mixf2-s32m-van-shuf4242", dct=f"{A7}/mixf2-s32m-dct-shuf4242",
                         sb=f"{A7}/mixf2-s32m-sb-shuf4242", fs=f"{A7}/mixf2-s32m-fs-shuf4242")),
    dict(key="kdct", label="Kafka", S=32, P=9, env="as-deployed", fk="kdct-s32m",
         hook=dict(van=f"{KAF}/grid/ad-k0-van", dct=f"{KAF}/grid/ad-k0-po9",
                   sb=f"{KAF}/grid/ad-k0-sb", fs=f"{FS}/fs-s32m-kdct-hook"),
         env_cells=dict(van=f"{KAF}/env-ad-{{t}}-van", dct=f"{KAF}/env-ad-{{t}}-dct-po9",
                        sb=f"{KAF}/env-ad-{{t}}-sb", fs=f"{FS}/fs-s32m-kdct-{{t}}"),
         # seed-4242 shuffle of the as-deployed carrier
         shuf_cells=dict(van=f"{SHUF}/kdct-ad-van-shuf4242", dct=f"{SHUF}/kdct-ad-po9-shuf4242",
                         sb=f"{SHUF}/kdct-ad-sb-shuf4242", fs=f"{SHUF}/kdct-ad-fs-shuf4242")),
    # dctag at P 2 = the workload's own cohort count (synth-po2, whose control cell
    # reproduces the hook over 86 fields); the P 6 cells of the envelope run read identically.
    dict(key="synth", label="single file", S=32, P=2, env="as-deployed", fk="synth1-s32m",
         hook=dict(van=f"{SYN}/van-ad-s32m-hook", dct=f"{SYN2}/po2-hook",
                   sb=f"{SYN}/sb-ad-s32m-hook", fs=f"{FS}/fs-s32m-synth-hook"),
         env_cells=dict(van=f"{SYN}/van-ad-s32m-{{t}}", dct=f"{SYN2}/po2-{{t}}",
                        sb=f"{SYN}/sb-ad-s32m-{{t}}", fs=f"{FS}/fs-s32m-synth-{{t}}")),
    dict(key="vm2", label="varmail, one dir.", S=32, P=4, env="as-deployed", fk="vm2-s32m", device="reduced",
         hook=dict(van=f"{VM}/cells/van-s32m-hook", dct=f"{VM}/cells/dct-s32m-po4-hook",
                   sb=f"{VM}/cells/sb-s32m-hook", fs=f"{VM}/cells/fs-s32m-hook"),
         env_cells=dict(van=f"{VM}/cells/van-s32m-{{t}}", dct=f"{VM}/cells/dct-s32m-po4-{{t}}",
                        sb=f"{VM}/cells/sb-s32m-{{t}}", fs=f"{VM}/cells/fs-s32m-{{t}}")),
    dict(key="vm3", label="varmail, two classes", S=32, P=4, env="as-deployed", fk="vm3-s32m", device="reduced",
         hook=dict(van=f"{VM}/cells-vm3/van-s32m-hook", dct=f"{VM}/cells-vm3/dct-s32m-po4-hook",
                   sb=f"{VM}/cells-vm3/sb-s32m-hook", fs=f"{VM}/cells-vm3/fs-s32m-hook"),
         env_cells=dict(van=f"{VM}/cells-vm3/van-s32m-{{t}}", dct=f"{VM}/cells-vm3/dct-s32m-po4-{{t}}",
                        sb=f"{VM}/cells-vm3/sb-s32m-{{t}}", fs=f"{VM}/cells-vm3/fs-s32m-{{t}}")),
]
# Presentation order: the information range from one end to the other -- cohorts that die whole,
# the two RocksDB workloads between, a file that names no cohort -- as Table 3 and Figure 3 read.
# The varmail pair stays last on its own device.  Cell definitions above keep their measurement order.
ORDER = ("kdct", "d60f", "mixf2", "synth", "vm2", "vm3")
ROWS.sort(key=lambda r: ORDER.index(r["key"]))
POL = ("dct", "sb", "fs")
NAME = dict(dct="DCTAG", sb="SepBIT-like", fs="FStream-like")


def rm(a, v):
    A, V = (cell(a) if a else None), (cell(v) if v else None)
    if A is None or V is None or V["room"] <= 0:
        return None
    return 100 * (1 - A["room"] / V["room"])


def wstat(pat):
    """Absolute-W envelope over the order permutations (pat carries a {t} slot).

    The figures plot absolute W, so the envelope has to be formed on W and
    not on the reduction: each permutation is its own replay, and the reduction's
    standard deviation cannot be converted back because every replicate carries
    its own vanilla control.
    """
    if not pat:
        return None, None
    g = [cell(pat.format(t=t)) for t in SEEDS]
    g = [c["W"] for c in g if c is not None]
    return (st.mean(g), st.stdev(g)) if len(g) >= 2 else (None, None)


def wone(path):
    """Absolute W of one cell (the random-permutation control has a single cell)."""
    c = cell(path) if path else None
    return c["W"] if c else None


def same_device(paths):
    g = {}
    for p in paths:
        if p and os.path.exists(os.path.join(p, "PC")):
            g[p] = (open(os.path.join(p, "PC")).read().strip(), open(os.path.join(p, "TT_LINES")).read().strip())
    return len(set(g.values())) <= 1, g


out, txt = [], []
for r in ROWS:
    h = r["hook"]
    ok, geo = same_device(h.values())
    if not ok:
        print(f"WARNING {r['key']}: hook cells are not on one device: {geo}")
    v = cell(h["van"])
    row = dict(key=r["key"], label=r["label"], S=r["S"], P=r["P"], W_van=v["W"], closure_van=v["closure"],
               env=r["env"], device=r.get("device", "main"))
    ec = r.get("env_cells") or {}
    sc0 = r.get("shuf_cells") or {}
    row["W_van_mean"], row["W_van_sd"] = wstat(ec.get("van"))
    row["W_van_shuf"] = wone(sc0["van"] if sc0.get("van") else
                             (ec["van"].format(t="shuf") if ec.get("van") else None))
    for p in POL:
        row[p] = rm(h[p], h["van"])
        c = cell(h[p]) if h[p] else None
        row[f"W_{p}"] = c["W"] if c else None
        row[f"closure_{p}"] = c["closure"] if c else None
        row[f"{p}_sd"] = row[f"{p}_mean"] = row[f"{p}_shuf"] = None
        row[f"W_{p}_mean"], row[f"W_{p}_sd"] = wstat(ec.get(p))
        row[f"W_{p}_shuf"] = wone(sc0[p] if sc0.get(p) else
                                  (ec[p].format(t="shuf") if ec.get(p) else None))
        if r["env_cells"] and r["env_cells"].get(p) and r["env_cells"]["van"]:
            g = [rm(r["env_cells"][p].format(t=t), r["env_cells"]["van"].format(t=t)) for t in SEEDS]
            g = [x for x in g if x is not None]
            if len(g) >= 2:
                row[f"{p}_mean"], row[f"{p}_sd"] = st.mean(g), st.stdev(g)
            row[f"{p}_shuf"] = rm(r["env_cells"][p].format(t="shuf"), r["env_cells"]["van"].format(t="shuf"))
        # shuf_cells overrides where the row's own replicate set shuffled at a seed other
        # than the tool default 4242 (mixf2, kdct) or had no shuffle at all (d60f).
        sc = r.get("shuf_cells")
        if sc and sc.get(p):
            row[f"{p}_shuf"] = rm(sc[p], sc["van"])

    # --- FK placement reference: a reference point, so it is computed apart from POL ---
    # hook = the bins = P re-tagged trace against this row's own vanilla control;
    # envelope = the FK confirmation cells, each against the vanilla of its own permutation.
    row["or"] = rm(f"{ORA}/{r['fk']}-orb", h["van"]) if r.get("fk") else None
    c = cell(f"{ORA}/{r['fk']}-orb") if r.get("fk") else None
    row["W_or"] = c["W"] if c else None
    row["closure_or"] = c["closure"] if c else None
    row["or_mean"] = row["or_sd"] = row["or_shuf"] = None
    row["W_or_mean"], row["W_or_sd"] = wstat(f"{OENV}/{r['fk']}-fk-{{t}}" if r.get("fk") else None)
    row["W_or_shuf"] = wone(f"{SHUF}/{r['fk']}-fk-shuf4242" if r.get("fk") else None)
    if r.get("fk"):
        g = [rm(f"{OENV}/{r['fk']}-fk-{t}", f"{OENV}/{r['fk']}-van-{t}") for t in SEEDS]
        g = [x for x in g if x is not None]
        if len(g) >= 2:
            row["or_mean"], row["or_sd"] = st.mean(g), st.stdev(g)
        row["or_shuf"] = rm(f"{SHUF}/{r['fk']}-fk-shuf4242", f"{SHUF}/{r['fk']}-van-shuf4242")
    # recovered = dctag's share of the reference's removal.  It is formed INSIDE each
    # permutation and only then averaged, so its envelope is not the ratio of the two
    # envelopes.  The reference is not an optimum, so this share is an over-estimate of
    # the share of a true optimum.  Floor cells are left blank: the denominator goes
    # through zero there and the ratio diverges.
    row["rec"] = row["rec_sd"] = None
    if row["or"] and row["dct"] is not None and abs(row["or"]) > 1e-9:
        row["rec"] = 100 * row["dct"] / row["or"]
    if r.get("fk"):
        g = []
        for t in SEEDS:
            a = rm(f"{OENV}/{r['fk']}-dct-{t}", f"{OENV}/{r['fk']}-van-{t}")
            b = rm(f"{OENV}/{r['fk']}-fk-{t}", f"{OENV}/{r['fk']}-van-{t}")
            if a is not None and b:
                g.append(100 * a / b)
        if len(g) >= 2:
            row["rec_sd"] = st.stdev(g)
    out.append(row)
    f = lambda x, w=6: "   n/a" if x is None else f"{x:{w}.1f}"
    rec = row["rec"]
    txt.append(f"{r['label']:<22} S{r['S']:>4} P{r['P']} W_van={v['W']:.4f}  dctag {f(row['dct'])}  SepBIT {f(row['sb'])}  "
               f"FS-like {f(row['fs'])}  FK {f(row['or'])}  | env({r['env']}) dctag sd {f(row['dct_sd'],4)} shuf {f(row['dct_shuf'])}; "
               f"sb sd {f(row['sb_sd'],4)} shuf {f(row['sb_shuf'])}; fs sd {f(row['fs_sd'],4)} shuf {f(row['fs_shuf'])}; "
               f"FK sd {f(row['or_sd'],4)} shuf {f(row['or_shuf'])} | recovered {f(rec)} sd {f(row['rec_sd'],4)}")

D = os.path.dirname(os.path.abspath(__file__))
COLS = ["key", "label", "S", "P", "env", "device", "W_van", "closure_van",
        "W_van_mean", "W_van_sd", "W_van_shuf"] + [
        c for p in POL + ("or",) for c in
        (p, f"W_{p}", f"closure_{p}", f"{p}_mean", f"{p}_sd", f"{p}_shuf",
         f"W_{p}_mean", f"W_{p}_sd", f"W_{p}_shuf")] + ["rec", "rec_sd"]
with open(os.path.join(D, "region.tsv"), "w") as fh:
    fh.write("\t".join(COLS) + "\n")
    for row in out:
        fh.write("\t".join("" if row[c] is None else (f"{row[c]:.6g}" if isinstance(row[c], float) else str(row[c])) for c in COLS) + "\n")

# Table 3: workload x {P, W_van, W_dct, DCTAG, interval, class}
def pct(x, sd=None):
    if x is None: return "--"
    s = f"{x:.1f}"  # sign only when negative; the header states "reduction"
    return s + (f"$\\pm${sd:.1f}" if sd is not None else "")
# W_dct sits beside W_van so a reduction on a small room is read together with the absolute W it
# reaches (W - 1 = GC copies per host page).  No S column: every row is at the default placement
# unit (S=32 MiB); P varies by workload.  \small fits the column (229.25 pt of 241.02 pt at 2 pt
# separation).
tex = [r"\small", r"\setlength{\tabcolsep}{2pt}", r"\begin{tabular}{lrrrrrr}", r"\toprule",
       r"workload & $P$ & $W_{\mathrm{van}}$ & $W_{\mathrm{dctag}}$ & \dctag{} & interval & class \\",
       r" & & & & $R$ (\%) & $R$ (\%) & $R$ (\%) \\", r"\midrule"]
for i, row in enumerate(out):
    if i and out[i - 1]["device"] != row["device"]:
        tex.append(r"\midrule")
    lab = row["label"] + (r"$^\dagger$" if row["device"] == "reduced" else "")
    tex.append(f"{lab} & {row['P']} & {row['W_van']:.3f} & {row['W_dct']:.3f} & "
               # No +- column: the sd stays in region.tsv and Section 4.2 states the spread once.
               f"{pct(row['dct'])} & {pct(row['sb'])} & {pct(row['fs'])} \\\\")
tex += [r"\bottomrule", r"\end{tabular}"]
open(os.path.join(D, "t1-region.tex"), "w").write("\n".join(tex) + "\n")
print("\n".join(txt)); print("wrote region.tsv, t1-region.tex")
