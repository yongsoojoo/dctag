#!/usr/bin/env python3
"""Axis-B attribution readout from a blkparse 'R|act|rwbs|sector|nsec' stream.

For every issue (D) write: tag = sector >> TAGSHIFT, key = sector & mask.
Prints
  * the tag histogram by class (0 untagged / 1 LOG / 2 META_DYN / 3 META_PERM /
    >=4 hashed cohort), in commands and in pages,
  * the journal check: every write whose key falls in the internal log range
    carries tag 1, and every tag-1 write falls in the log range,
  * the merge side-effect potential: pairs of
    consecutive writes that are adjacent in the key domain but differ in tag.

    attrib-hist.py --tagshift 24 --log-start DADDR --log-len SECTORS [--json F] < bp.txt
"""
import argparse, json, sys
from collections import Counter

ap = argparse.ArgumentParser()
ap.add_argument("--tagshift", type=int, required=True)
ap.add_argument("--log-start", type=int, required=True, help="internal log start, 512 B sectors (key domain)")
ap.add_argument("--log-len", type=int, required=True, help="internal log length, 512 B sectors")
ap.add_argument("--json")
a = ap.parse_args()
mask = (1 << a.tagshift) - 1
cls = {0: "untagged", 1: "LOG", 2: "META_DYN", 3: "META_PERM"}

cmds, pgs = Counter(), Counter()
log_ok = log_tag_bad = tag1_outside = log_bad_pgs = 0
adjacent = adjacent_tagdiff = 0
prev = None
nwrites = 0
for line in sys.stdin:
    if not line.startswith("R|"):
        continue
    _, act, rwbs, sec, nsec = line.rstrip("\n").split("|", 4)
    if act != "D" or not nsec or int(nsec) == 0:
        continue
    c = rwbs[1] if rwbs[0] == "F" and len(rwbs) > 1 else rwbs[0]
    if c != "W":
        continue
    s, n = int(sec), int(nsec)
    tag, key = s >> a.tagshift, s & mask
    nwrites += 1
    cmds[tag] += 1
    pgs[tag] += (s + n - 1) // 8 - s // 8 + 1
    in_log = a.log_start <= key < a.log_start + a.log_len
    if in_log:
        if tag == 1: log_ok += 1
        else: log_tag_bad += 1; log_bad_pgs += (s + n - 1) // 8 - s // 8 + 1
    elif tag == 1:
        tag1_outside += 1
    if prev is not None:
        ptag, pend = prev
        if pend == key:
            adjacent += 1
            if ptag != tag:
                adjacent_tagdiff += 1
    prev = (tag, key + n)

tot_c, tot_p = sum(cmds.values()), sum(pgs.values())
print(f"writes {nwrites}  pages {tot_p}")
print("tag  class      cmds      pages   pages%")
for t in sorted(cmds):
    print(f"{t:3d}  {cls.get(t, 'cohort'):9s} {cmds[t]:8d} {pgs[t]:10d} {100*pgs[t]/tot_p:7.2f}")
hashed = [t for t in cmds if t >= 4]
print(f"distinct hashed cohort tags: {len(hashed)}")
print(f"journal: in-log writes tag1={log_ok} other-tag={log_tag_bad} ({log_bad_pgs} pages, xlog_do_io path); tag1 outside log={tag1_outside}")
print(f"merge potential: adjacent key pairs={adjacent} of which tag differs={adjacent_tagdiff}")
if a.json:
    json.dump(dict(writes=nwrites, pages=tot_p, cmds={str(k): v for k, v in cmds.items()},
                   pgs={str(k): v for k, v in pgs.items()}, hashed_tags=len(hashed),
                   log_ok=log_ok, log_tag_bad=log_tag_bad, log_bad_pgs=log_bad_pgs, tag1_outside=tag1_outside,
                   adjacent=adjacent, adjacent_tagdiff=adjacent_tagdiff),
              open(a.json, "w"), indent=1)
