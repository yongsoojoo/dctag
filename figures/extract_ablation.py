#!/usr/bin/env python3
"""Extract the promotion-ablation arms (Figure 6) into ablation.tsv.

All ablation arms sit on the AS-DEPLOYED geometry (one fixed 64.125 GiB device
per S row, the v2r grid), so every cell pairs 1:1 with the v2r vanilla of its
S row and policy is the single variable.  The reference for `room removed` is
therefore the SAME as-deployed vanilla the v2r grid uses.

Arms.  Each label is the module argument it stands for, not a mechanism the
argument does not touch (`ra` does not isolate the recovery tier).
    (ga)  vanilla            v2r vanilla-*          baseline, 0 by definition
    (na)  no promotion       pu_share_promote_pm=1001   gate unreachable
    (ra)  promotion only     pu_evict_margin=1000000    gate live, hand-over
                                                        (demotion) blocked
    (nap) ungated promotion  pu_share_promote_pm=0      every tag eligible
    (da)  full policy        v2r dctag cells (pu_share_promote_pm=75,
                                              pu_evict_margin=2)
The recovery unit is outside the budget and is present in every arm, so no arm
here isolates it.
"""
import csv, glob, os, re, sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from extract import cell, V2R

ABL = os.path.expanduser(os.environ.get("DCTAG_CELLS", "~/dctag-cells") + "/d60f-replay/ablation")
TAGS = 6  # tags_touched for this carrier
ARMS = [("ga", "vanilla"), ("na", "no promotion"), ("ra", "promotion only"),
        ("nap", "ungated promotion"), ("da", "full policy")]


def load():
    out = {}
    for d in sorted(glob.glob(os.path.join(ABL, "*-s*m-po*"))):
        m = re.match(r"(na|nap|ra)-s(\d+)m-po(\d+)$", os.path.basename(d))
        if not m:
            continue
        c = cell(d)
        if c:
            out[(m.group(1), int(m.group(2)), int(m.group(3)))] = c
    for d in sorted(glob.glob(os.path.join(V2R, "*s*m*"))):
        m = re.match(r"(vanilla-)?s(\d+)m(?:-po(\d+))?$", os.path.basename(d))
        if not m:
            continue
        c = cell(d)
        if c:
            if m.group(1):
                out[("ga", int(m.group(2)), 0)] = c      # one vanilla per S row (as-deployed)
            else:
                out[("da", int(m.group(2)), int(m.group(3)))] = c
    return out


COLS = ["arm", "S", "po", "p_over_tags", "W", "reduction", "closure", "steady"]

if __name__ == "__main__":
    g = load()
    out = os.path.join(os.path.dirname(os.path.abspath(__file__)), "ablation.tsv")
    smbs = sorted({k[1] for k in g})
    pos = sorted({k[2] for k in g if k[2] > 0})
    rows = []
    for smb in smbs:
        ref = g[("ga", smb, 0)]               # as-deployed vanilla of this S row
        for arm, _ in ARMS:
            for po in pos:
                if arm == "ga":
                    c = ref                   # vanilla is one device per S; repeat it across po
                    rows.append(dict(arm=arm, S=c["S"], po=po, p_over_tags=po / TAGS, W=c["W"],
                                     reduction=0.0, closure=c["closure"],
                                     steady="OK" if abs(c["closure"] - 1) <= 0.05 else "NOT-STEADY"))
                    continue
                c = g.get((arm, smb, po))
                if not c:
                    continue
                rows.append(dict(arm=arm, S=c["S"], po=po, p_over_tags=po / TAGS,
                                 W=c["W"], reduction=1 - c["room"] / ref["room"],
                                 closure=c["closure"],
                                 steady="OK" if abs(c["closure"] - 1) <= 0.05 else "NOT-STEADY"))
    with open(out, "w") as f:
        f.write("\t".join(COLS) + "\n")
        for r in rows:
            f.write("\t".join(f"{r[c]:.6g}" if isinstance(r[c], float) else str(r[c])
                              for c in COLS) + "\n")
    print(f"wrote {len(rows)} arm-cells to {out} "
          f"({sum(1 for r in rows if r['steady'] != 'OK')} NOT-STEADY)")
