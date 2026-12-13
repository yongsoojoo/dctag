#!/usr/bin/env python3
"""Validity gates of one live cell.

    gate.py <out-dir> <label>

  1  Kafka: all NR_TOPICS producers finished their record count AT the cap
     (>= 95 % of PRODUCE_MBPS / NR_TOPICS each).
  2  db_bench: the window's foreground throughput is below 50 % of its own cap
     (RD_RATE_MB / RD_VALUE), i.e. the foreground is device-bound, so its
     throughput is a readable outcome.  This window throughput is the value
     live.tsv reports.
  3  Reported: RocksDB 'Stopping writes' and 'Stalling writes' counts and the
     broker's ERROR count.  A cell is eligible when the churn producers saw no
     exception and the trace identity holds.
exit 0 PASS ; 10 FAIL on gate 1 only ; 20 any other FAIL.

The eight producers append to one churn.log, and two final summaries can
interleave mid-line.  The per-line parse is tier 1; a whole-text token count
is used only when that parse comes up short.  The criteria are the same.
The coordinates are read from <label>.coord, which run.sh writes.
"""
import sys, re, gzip, os, time
out, L = sys.argv[1], sys.argv[2]
f = lambda ext: os.path.join(out, f"{L}.{ext}")
coord = dict(l.rstrip("\n").split("=", 1) for l in open(f("coord")) if "=" in l)
NR, CHURN_G, MSG = int(coord["NR_TOPICS"]), int(coord["CHURN_G"]), int(coord["MSG_BYTES"])
RD_RATE_MB, RD_VALUE, rate = int(coord["RD_RATE_MB"]), int(coord["RD_VALUE"]), float(coord["PRODUCE_MBPS"])
fails = []
# gate 1
exp_recs = CHURN_G * 2**30 // MSG // NR
cap = rate / NR
churn_txt = open(f('churn.log'), errors='replace').read()
SUMMARY = re.compile(r'(\d+) records sent, ([\d.]+) records/sec \(([\d.]+) MB/sec\).* 50th')
fin = [m for m in (SUMMARY.match(l) for l in churn_txt.splitlines()) if m]
if len(fin) == NR:                       # tier 1 -- intact lines
    mbs = [float(m.group(3)) for m in fin]; recs = [int(m.group(1)) for m in fin]
    print(f"kafka: {len(fin)} final summaries; records {min(recs) if recs else '-'}..{max(recs) if recs else '-'} "
          f"(expected {exp_recs}); MB/s {min(mbs) if mbs else '-'}..{max(mbs) if mbs else '-'} "
          f"(cap {cap:.2f}, gate >= {0.95*cap:.2f})")
    if any(r != exp_recs for r in recs) or any(m < 0.95 * cap for m in mbs): fails.append('cap')
else:                                    # tier 2 -- interleaved appends; count tokens, derive the rate
    done = len(re.findall(r'99\.9th\.', churn_txt))          # trailing literal, emitted atomically
    nrec = len(re.findall(re.escape(str(exp_recs)), churn_txt))
    # Producer wall = churn start -> window cut, both single-writer lines in the cell's own console.
    ts = {}
    for line in open(f('console'), errors='replace'):
        m = re.match(r'\[(\d\d):(\d\d):(\d\d)\]\s+(churn:|window cut at)', line)
        if m:
            t = int(m.group(1)) * 3600 + int(m.group(2)) * 60 + int(m.group(3))
            ts.setdefault('cut' if m.group(4) == 'window cut at' else 'churn', t)
    wall = ts.get('cut', 0) - ts.get('churn', 0)
    if wall < 0: wall += 86400                                # cell crossed midnight
    # The cut is stamped after the producers return, so this understates the rate: it can only tighten the gate.
    mbps = (exp_recs * MSG / 2**20 / wall) if wall > 0 else 0.0
    print(f"kafka: [fallback] {len(fin)} parsable lines but {done} completions and {nrec} x {exp_recs} tokens "
          f"(expected {NR} of each); MB/s {mbps:.2f} derived from {wall} s producer wall "
          f"(cap {cap:.2f}, gate >= {0.95*cap:.2f})")
    for l in churn_txt.splitlines():
        if '99.9th.' in l and not SUMMARY.match(l): print(f"kafka: [fallback] raw | {l}")
    if done != NR or nrec != NR or mbps < 0.95 * cap: fails.append('cap')
# gate 2 (window-aligned)
warm_at = int(re.search(r'declared_warm_at=(\d+)', open(f('lap1.at')).read()).group(1))
warm_t = None
for l in open(f('traj.tsv')):
    p = l.split('\t')
    if p[0].isdigit() and int(p[1]) >= warm_at: warm_t = int(p[0]) / 1000; break
rx = re.compile(r'^(\d{4})/(\d\d)/(\d\d)-(\d\d):(\d\d):(\d\d)\s+.*thread (\d+): \((\d+),(\d+)\) ops and .* in \(([\d.]+),([\d.]+)\) seconds')
last, base, t_last, t_first = {}, {}, 0, None
for l in open(f('ow.log')):
    m = rx.match(l)
    if not m: continue
    t = time.mktime(tuple(int(m.group(i)) for i in range(1, 7)) + (0, 0, -1)); th, cum, el = int(m.group(7)), int(m.group(9)), float(m.group(11))
    t_first = t_first or t
    if warm_t and t <= warm_t: base[th] = cum
    last[th] = (cum, el); t_last = max(t_last, t)
tot = sum(c for c, _ in last.values()); el = max((e for _, e in last.values()), default=0)
win_ops = sum(c - base.get(th, 0) for th, (c, _) in last.items()); win_s = (t_last - warm_t) if warm_t else 0
own_cap = RD_RATE_MB * 2**20 / RD_VALUE
print(f"db_bench: whole-churn {tot} ops / {el:.0f} s = {tot/el if el else 0:.0f} ops/s ; window {win_ops} ops / {win_s:.0f} s = "
      f"{win_ops/win_s if win_s else 0:.0f} ops/s ; own cap {own_cap:.0f} ops/s, gate < {0.5*own_cap:.0f}")
if not warm_t or win_s <= 0 or win_ops / win_s >= 0.5 * own_cap: fails.append('fg-not-device-bound')
# gate 3
stops = sum(1 for l in gzip.open(f('rocksdb.LOG.gz'), 'rt') if 'Stopping writes' in l)
stalls = sum(1 for l in gzip.open(f('rocksdb.LOG.gz'), 'rt') if 'Stalling writes' in l)
err = sum(1 for l in open(f('broker.log'), errors='replace') if ' ERROR ' in l)
cexc = sum(1 for l in churn_txt.splitlines() if 'exception' in l.lower())
con = open(f('console')).read()
ident = 'identity' in con and 'PASS' in con.split('identity')[1].split('\n')[0]
print(f"rocksdb: Stopping writes {stops}, Stalling writes {stalls} ; broker ERROR {err} ; churn producer exceptions {cexc} ; identity {'PASS' if ident else 'FAIL'}")
if cexc: fails.append('churn-exceptions')
if not ident: fails.append('identity')
print("GATE PASS" if not fails else "GATE FAIL:" + ",".join(fails))
sys.exit(0 if not fails else (10 if fails == ['cap'] else 20))
