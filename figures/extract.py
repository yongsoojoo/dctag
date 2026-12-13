#!/usr/bin/env python3
"""Extract the d60f grid cells (v2r / v3r) into grid.tsv, which peers.py reads.

Metric definitions (cell() below computes them for every generator):

    W (marginal WAF) = (dh + dgc_wr) / dh        window = [at187027402, final]
    room             = W - 1
    closure          = (dh + dgc_wr) / (pgs_per_line * dgc_exec)
    reduction        = 1 - room_dctag / room_vanilla

|closure - 1| > 0.05 is NOT-STEADY and must not be quoted.

The two grids differ in how the vanilla arm is paired, and both pairings are
printed:

  v2r (as-deployed)  one fixed 64.125 GiB device; p_open eats the residue.
                     vanilla is paired per S -- there is one device per S row.
  v3r (equal-residue) residue pinned at 4224 MiB; every cell has its own PC'.

The v3r headline pairing is NOT the per-cell one:

    headline  = equal-residue vanilla = the tt_lines = L_base + 5 device,
                which is each row's po1 column.  vanilla's effective
                reservation is also 5 lines (po1 == vanilla is bit-identical
                in grid v2), so that one device is at residue 4224 MiB and is
                therefore equal-residue with all 40 dctag cells.
    companion = same-device vanilla (per (S, po)).  as-deployed accounting,
                a consistency check only, NOT the headline pair.

Reading the companion as the headline moves S 513 po6 from +28.0% to -1.3% --
a sign flip.  Both series are emitted here, tagged, so the two cannot be
confused.
"""
import glob, os, re, sys

V2R = os.path.expanduser(os.environ.get("DCTAG_CELLS", "~/dctag-cells") + "/d60f-replay/v2r")
V3R = os.path.expanduser(os.environ.get("DCTAG_CELLS", "~/dctag-cells") + "/d60f-replay/v3r")


def num(path, key):
    with open(path) as f:
        for line in f:
            if line.startswith(key + ": "):
                v = line.split(": ", 1)[1].strip().split()[0]
                return int(v) if v.lstrip("-").isdigit() else None
    return None


def cell(d):
    fin = os.path.join(d, "final.ftl")
    warm = glob.glob(os.path.join(d, "at*.ftl"))
    if not os.path.exists(fin) or not warm:
        return None
    w = warm[0]
    dh = num(fin, "host_wr_pgs") - num(w, "host_wr_pgs")
    dg = num(fin, "gc_wr_pgs") - num(w, "gc_wr_pgs")
    de = num(fin, "gc_execs") - num(w, "gc_execs")
    ppl = num(fin, "pgs_per_line")
    pc = int(open(os.path.join(d, "PC")).read().strip())
    tt = int(open(os.path.join(d, "TT_LINES")).read().strip())
    W = (dh + dg) / dh
    return dict(dh=dh, dg=dg, de=de, ppl=ppl, pc=pc, tt=tt, S=ppl * 4096 / 2**20,
                W=W, room=W - 1, closure=(dh + dg) / (ppl * de) if de else float("nan"),
                copies_per_host_page=dg / dh)


def load(root, per_po_vanilla):
    out = {}
    for d in sorted(glob.glob(os.path.join(root, "*s*m*"))):
        b = os.path.basename(d)
        m = re.match(r"(vanilla-)?s(\d+)m(?:-po(\d+))?$", b)
        if not m:
            continue
        arm = "vanilla" if m.group(1) else "dctag"
        smb, po = int(m.group(2)), int(m.group(3)) if m.group(3) else None
        c = cell(d)
        if c is None:
            continue
        out[(arm, smb, po)] = c
    return out


def rows(root, tag, pairing):
    """pairing: 'as-deployed' (v2r, one vanilla per S row)
                'equal-residue' (v3r headline, vanilla = the po1 device)
                'same-device'   (v3r companion, vanilla per (S, po))"""
    g = load(root, None)
    pos = sorted({k[2] for k in g if k[0] == "dctag"})
    smbs = sorted({k[1] for k in g})
    for smb in smbs:
        for po in pos:
            d = g.get(("dctag", smb, po))
            vpo = {"as-deployed": None, "equal-residue": pos[0], "same-device": po}[pairing]
            v = g.get(("vanilla", smb, vpo))
            if not d or not v:
                continue
            red = 1 - d["room"] / v["room"]
            # residue = (tt_lines - reserve) * S - LC;  reserve = min(po,6)+1+3
            LC_MIB = 60 * 1024
            res_d = (d["tt"] - (min(po, 6) + 4)) * d["S"] - LC_MIB
            steady = "OK" if max(abs(d["closure"] - 1), abs(v["closure"] - 1)) <= 0.05 else "NOT-STEADY"
            yield dict(grid=tag, pairing=pairing, S=d["S"], po=po, pc_d=d["pc"], pc_v=v["pc"],
                       tt_d=d["tt"], residue_d=res_d,
                       W_v=v["W"], W_d=d["W"], room_v=v["room"], room_d=d["room"],
                       reduction=red, closure_d=d["closure"], closure_v=v["closure"],
                       cphp_d=d["copies_per_host_page"], cphp_v=v["copies_per_host_page"],
                       steady=steady)


COLS = ["grid", "pairing", "S", "po", "pc_d", "pc_v", "tt_d", "residue_d", "W_v", "W_d", "room_v", "room_d",
        "reduction", "closure_d", "closure_v", "cphp_d", "cphp_v", "steady"]

if __name__ == "__main__":
    out = sys.argv[1] if len(sys.argv) > 1 else os.path.join(os.path.dirname(os.path.abspath(__file__)), "grid.tsv")
    allrows = (list(rows(V2R, "v2r", "as-deployed"))
               + list(rows(V3R, "v3r", "equal-residue"))
               + list(rows(V3R, "v3r", "same-device")))
    with open(out, "w") as f:
        f.write("\t".join(COLS) + "\n")
        for r in allrows:
            f.write("\t".join(
                f"{r[c]:.6g}" if isinstance(r[c], float) else str(r[c]) for c in COLS) + "\n")
    n_bad = sum(1 for r in allrows if r["steady"] != "OK")
    print(f"wrote {len(allrows)} paired rows to {out}  ({n_bad} NOT-STEADY)")
    for p in ("as-deployed", "equal-residue", "same-device"):
        n = sum(1 for r in allrows if r["pairing"] == p)
        print(f"  {p:>14}: {n} rows")
