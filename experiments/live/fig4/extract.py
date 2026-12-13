#!/usr/bin/env python3
"""Per-cell values of the live two-tenant figure (Figure 4 a, b, d, e), as figures/live.tsv holds them.

    extract.py <cells-dir> <label> [<label> ...]  > live.tsv

For each cell, over the window warm -> post:
  dhost  host write pages   = post.host_wr_pgs - warm.host_wr_pgs
  dgc    GC write pages     = post.gc_wr_pgs   - warm.gc_wr_pgs
  W      = 1 + dgc / dhost
  rocksdb_ops_s             = the window throughput gate.py reports (gate 2)
  rho    occupancy          = used_pages of the last sampler row / pool_pages
contract and arm come from the cell's own <label>.cell.txt.
"""
import os, re, sys

d, labels = sys.argv[1], sys.argv[2:]
p = lambda L, ext: os.path.join(d, f"{L}.{ext}")


def ctr(path, key):
    for line in open(path):
        if line.startswith(key + ":") or line.startswith(key + " "):
            return int(line.split()[1])
    sys.exit(f"extract: no {key} in {path}")


print("contract\tcell\tarm\tdhost\tdgc\tW\trocksdb_ops_s\trho")
for L in labels:
    head = next((l for l in open(p(L, "cell.txt")) if l.startswith("=== arm=")), "")
    m = re.search(r"arm=(\w+) dsm=(\w+)", head)
    if not m:
        sys.exit(f"extract: no arm/dsm in {p(L, 'cell.txt')}")
    arm = {"vanilla": "van", "dctag": "dct"}[m.group(1)]
    dhost = ctr(p(L, "post.ftl"), "host_wr_pgs") - ctr(p(L, "warm.ftl"), "host_wr_pgs")
    dgc = ctr(p(L, "post.ftl"), "gc_wr_pgs") - ctr(p(L, "warm.ftl"), "gc_wr_pgs")
    g = re.search(r"window \d+ ops / \d+ s = (\d+) ops/s", open(p(L, "gate.txt")).read())
    if not g:
        sys.exit(f"extract: no window throughput in {p(L, 'gate.txt')}")
    rows = [l.rstrip("\n").split("\t") for l in open(p(L, "traj.tsv")) if l[:1].isdigit()]
    used = int(rows[-1][8])
    pool = ctr(p(L, "post.capadv"), "pool_pages")
    print(f"{m.group(2)}\t{L}\t{arm}\t{dhost}\t{dgc}\t{1 + dgc / dhost:.5f}\t{g.group(1)}\t{used / pool:.5f}")
