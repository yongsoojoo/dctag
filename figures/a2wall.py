#!/usr/bin/env python3
"""Figure 9's per-run extract: the a2wall.sh runs.tsv files -> a2wall.tsv.

    a2wall.py [DIR] > a2wall.tsv

DIR holds <backing>/runs.tsv for the backings ram and ssd, as kernel/xfs-dctag/a2wall.sh
writes them (default: $DCTAG_LIVE/fig9, i.e. ~/dctag-live/fig9).  Every run becomes one
row (backing, workload, rep, arm, wall_s, cpu_busy_s), the values copied as a2wall.sh
printed them, sorted by backing, workload, rep and arm.  hostcost.py draws Figure 9 from
the committed a2wall.tsv; experiments/live/fig9/compare.py reads a new one beside it.
"""
import csv, os, sys

W = sys.argv[1] if len(sys.argv) > 1 else os.path.expanduser(os.environ.get("DCTAG_LIVE", "~/dctag-live") + "/fig9")
rows = []
for b in ("ram", "ssd"):
    for r in csv.DictReader(open(os.path.join(W, b, "runs.tsv")), delimiter=" "):
        assert r["backing"] == b, (b, r["backing"])
        rows.append(r)
rows.sort(key=lambda r: (r["backing"], r["workload"], int(r["rep"]), r["arm"]))
n = {}
for r in rows:
    n[(r["backing"], r["workload"], r["arm"])] = n.get((r["backing"], r["workload"], r["arm"]), 0) + 1
reps = sorted(set(n.values()))
logs = sorted({r["logblocks"] for r in rows})
assert len(reps) == 1, f"unequal run counts per arm: {n}"
assert len(logs) == 1, f"log size differs between runs: {logs}"
print("# Host-side wall cost of the channel, per rep, from the a2wall.sh runs.tsv of the")
print("#   ram and ssd backings (kernel/xfs-dctag/a2wall.sh)")
print(f"# (n={reps[0]} per arm per workload per backing, ABAB, fresh mkfs, log pinned {logs[0]}, nodiscard).")
print("# Columns: backing workload rep arm wall_s cpu_busy_s")
print("backing\tworkload\trep\tarm\twall_s\tcpu_busy_s")
for r in rows:
    print("\t".join((r["backing"], r["workload"], r["rep"], r["arm"], r["wall_s"], r["cpu_busy_s"])))
