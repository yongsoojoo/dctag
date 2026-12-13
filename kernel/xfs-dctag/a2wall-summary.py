#!/usr/bin/env python3
"""Aggregate a2wall.sh runs.tsv files (<root>/<backing>/runs.tsv): mean ± sd per (backing, workload, arm), armed/vanilla ratios."""
import glob, os, statistics as st, sys
root = sys.argv[1] if len(sys.argv) > 1 else os.path.expanduser(os.environ.get("DCTAG_LIVE", "~/dctag-live") + "/fig9")
rows = []
for f in glob.glob(f"{root}/*/runs.tsv"):
    for line in open(f).read().splitlines()[1:]:
        b, wl, arm, rep, wall, usr, sy, cpu, wr, lb = line.split()
        rows.append((b, wl, arm, int(rep), float(wall), float(usr), float(sy), float(cpu), int(wr), int(lb)))
def agg(v): return (st.mean(v), st.stdev(v) if len(v) > 1 else 0.0)
print("| backing | workload | arm | n | wall s (mean ± sd) | gen user+sys s | cpu busy s | wr_sectors | logblocks |")
print("|---|---|---|---|---|---|---|---|---|")
stats = {}
for b in sorted({r[0] for r in rows}):
    for wl in ("data", "meta"):
        for arm in ("armed", "vanilla"):
            v = [r for r in rows if r[0] == b and r[1] == wl and r[2] == arm]
            if not v: continue
            wall = agg([r[4] for r in v]); cpu = agg([r[7] for r in v]); us = agg([r[5]+r[6] for r in v]); wr = agg([r[8] for r in v])
            stats[(b, wl, arm)] = (wall, cpu, wr)
            print(f"| {b} | {wl} | {arm} | {len(v)} | {wall[0]:.2f} ± {wall[1]:.2f} | {us[0]:.2f} ± {us[1]:.2f} | {cpu[0]:.2f} ± {cpu[1]:.2f} | {wr[0]:,.0f} | {sorted({r[9] for r in v})} |")
print("\n| backing | workload | wall ratio (dctag/vanilla) | cpu busy ratio | host_wr ratio | wall noise (sd/mean, vanilla) |")
print("|---|---|---|---|---|---|")
for (b, wl, arm), s in sorted(stats.items()):
    if arm != "armed" or (b, wl, "vanilla") not in stats: continue
    v = stats[(b, wl, "vanilla")]
    print(f"| {b} | {wl} | {s[0][0]/v[0][0]:.3f} | {s[1][0]/v[1][0]:.3f} | {s[2][0]/v[2][0]:.4f} | {v[0][1]/v[0][0]:.3f} |")
