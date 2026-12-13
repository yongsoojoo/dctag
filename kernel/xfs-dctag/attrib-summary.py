#!/usr/bin/env python3
"""Summarise an attrib.sh run directory into the T3 / A1 tables (markdown)."""
import json, os, re, sys
W = sys.argv[1] if len(sys.argv) > 1 else os.path.expanduser(os.environ.get("DCTAG_CELLS", "~/dctag-cells") + "/t3-attribution")
rows = ["varmail", "leaf256", "leaf1", "shard-leaf", "shard-projid", "dcname"]
def rd(p):
    try: return open(p).read()
    except FileNotFoundError: return ""
def kv(txt):
    return dict(re.findall(r"(\w+)=([-\d.]+)", txt))
print("### Tag histogram (armed, pages %) / attribution assertions\n")
print("| row | writes | pages | untagged | LOG | META | cohort | distinct cohort tags | log leak (xlog_do_io) cmds/pages |")
print("|---|---|---|---|---|---|---|---|---|")
for r in rows:
    h = rd(f"{W}/{r}.armed/hist.json")
    if not h: continue
    d = json.loads(h); P = d["pages"]
    pg = {int(k): v for k, v in d["pgs"].items()}
    f = lambda t: 100 * pg.get(t, 0) / P
    coh = sum(v for k, v in pg.items() if k >= 4)
    print(f"| {r} | {d['writes']:,} | {P:,} | {f(0):.2f} | {f(1):.2f} | {f(2)+f(3):.2f} | {100*coh/P:.2f} | {d['hashed_tags']} | {d['log_tag_bad']} / {d['log_bad_pgs']} |")
print("\n### PU routing (ftlsim, LC 8 GiB / pool 384 lines / p_open 8)\n")
print("| row | host_wr_pgs | gc_execs | promotions | promoted tags (share ‰) |")
print("|---|---|---|---|---|")
for r in rows:
    t = rd(f"{W}/{r}.armed/routing.txt")
    if not t: continue
    hp = re.search(r"host_wr_pgs: (\d+)", t); ge = re.search(r"gc_execs: (\d+)", t)
    pm = re.search(r"promotions (\d+) demotions (\d+)", t)
    tiers = re.search(r"tag_tiers:(.*)", t)
    prom = [f"{a}({b})" for a, b, c, _ in (x.split(":") for x in tiers.group(1).split()) if c == "1"] if tiers else []
    print(f"| {r} | {int(hp.group(1)):,} | {ge.group(1) if ge else '?'} | {pm.group(1) if pm else '?'} | {' '.join(prom) or '—'} |")
print("\n### Axis A1 -- merge counters of the upper loop queue (tagged address space), per arm\n")
print("| row | arm | wr_ios | wr_merges | merge_rate | adjacent key pairs | of which tag differs |")
print("|---|---|---|---|---|---|---|")
for r in rows:
    for arm in ("armed", "vanilla"):
        a = kv(rd(f"{W}/{r}.{arm}/a1.txt")); h = rd(f"{W}/{r}.{arm}/hist.json")
        if not a or not h: continue
        d = json.loads(h)
        print(f"| {r} | {arm} | {int(a['wr_ios']):,} | {a['wr_merges']} | {a['merge_rate']} | {d['adjacent']:,} | {d['adjacent_tagdiff']} |")
print("\n### Assertions (checks.txt)\n")
for line in rd(f"{W}/checks.txt").splitlines():
    print("- " + line)
print("\ncarrier:", " · ".join(rd(f"{W}/carrier.txt").splitlines()[1:]))
