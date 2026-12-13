#!/usr/bin/env python3
"""Figure 9 of this run beside the paper's.

    compare.py PAPER.tsv THIS.tsv      (both in the a2wall.tsv format)

For each of the four paths (backing x workload) prints, for the paper and for this
run, what Figure 9 draws and Section 4.8 quotes:
  wall   mean(DCTAG) / mean(vanilla) - 1, in percent (the bar)
  spread sd/mean of the wider of the two arms, in percent (the whisker)
  cpu    the same ratio on system-wide CPU busy time
  within whether |wall| <= spread, i.e. the path does not move beyond its
         run-to-run spread
The paper's reading is that neither data path moves beyond its spread and the
metadata path does; the size and direction of the metadata path depend on the
machine (CPU, and the SSD behind the ssd backing).
"""
import csv, statistics as st, sys


def load(path):
    rows = list(csv.DictReader((l for l in open(path) if not l.startswith("#")), delimiter="\t"))
    out = {}
    for b in ("ram", "ssd"):
        for wl in ("data", "meta"):
            g = {a: [r for r in rows if r["backing"] == b and r["workload"] == wl and r["arm"] == a]
                 for a in ("armed", "vanilla")}
            assert len(g["armed"]) == len(g["vanilla"]) >= 2, (path, b, wl)
            wall = {a: [float(r["wall_s"]) for r in g[a]] for a in g}
            cpu = {a: [float(r["cpu_busy_s"]) for r in g[a]] for a in g}
            rel = (st.mean(wall["armed"]) / st.mean(wall["vanilla"]) - 1) * 100
            spread = max(st.stdev(v) / st.mean(v) for v in wall.values()) * 100
            crel = (st.mean(cpu["armed"]) / st.mean(cpu["vanilla"]) - 1) * 100
            cspread = max(st.stdev(v) / st.mean(v) for v in cpu.values()) * 100
            out[(b, wl)] = dict(n=len(g["armed"]), rel=rel, spread=spread, crel=crel, cspread=cspread,
                                van=st.mean(wall["vanilla"]))
    return out


p, t = load(sys.argv[1]), load(sys.argv[2])
yn = lambda x: "yes" if abs(x["rel"]) <= x["spread"] else "no"
print(f"{'path':14} | {'paper: wall  spread  within  cpu (spread)':42} | {'this run: wall  spread  within  cpu (spread)':46} | vanilla s (paper / this)")
for k in p:
    a, b = p[k], t[k]
    name = f"{k[0].upper()}, {k[1]}"
    print(f"{name:14} | {a['rel']:+6.2f}% {a['spread']:6.2f}%  {yn(a):>6}  {a['crel']:+5.2f}% ({a['cspread']:.2f}%) "
          f"| {b['rel']:+6.2f}% {b['spread']:6.2f}%  {yn(b):>6}  {b['crel']:+5.2f}% ({b['cspread']:.2f}%)     "
          f"| {a['van']:.1f} / {b['van']:.1f}")
print(f"n per arm: paper {sorted({x['n'] for x in p.values()})}, this run {sorted({x['n'] for x in t.values()})}")
