#!/usr/bin/env python3
"""Rewrite a dctag hook trace so that the in-band tag names the page's future
death time -- the oracle upper bound for any cohort-tagging policy.

The bound has to be measured on the SAME device, the SAME folding and the SAME
accounting as the dctag arm, otherwise it is not an upper bound on dctag but a
different experiment.  So the oracle is delivered the way FStream-like classes
are delivered (remap-fstream.py): only the 8 tag bits of the write records are
rewritten, the key bits / nlb / op / order are left alone, and the result is
replayed by the unmodified ftlsim with the same pu_p_open budget.  Because the
spans are untouched, host_wr_pgs and the trace-integrity identity are preserved
by construction, which is what makes the oracle cell comparable to the dctag
cell it bounds.

Definitions:
  d(p)  the index of the next record that invalidates page p -- a later write
        to the same page, or a DSM range covering it.  Never invalidated: inf.
  l(p)  the lifetime of p, measured in HOST WRITE PAGES elapsed between the
        record that wrote p and d(p), not in records: records differ in size by
        two orders of magnitude, so a record clock would tag a 4 KiB journal
        write and a 512 KiB SST write on incomparable scales.
  bins  the octiles of the page population's lifetimes (inf lands in the top
        bin), so the tag space is used evenly by construction.
  tag   per record, the bin of the MEDIAN lifetime of the pages it writes
        (lower median, so the choice is integral and deterministic).

The tag is a per-record quantity because the channel is per-I/O: a record
carries one address and therefore one tag.  Splitting a record by page would
measure a channel nobody can build.
"""
import argparse
import os
import struct
import sys

import numpy as np

REC = np.dtype([("slba", "<u8"), ("nlb", "<u4"), ("op", "u1"), ("pad", "V3")])
WRITE, DSM, READ = 1, 2, 3
assert REC.itemsize == struct.Struct("<QIB3x").size == 16


class Log:
    """Everything that decides a number goes to stdout and, optionally, a file."""

    def __init__(self, path=None):
        self.fh = open(path, "w") if path else None

    def __call__(self, s=""):
        print(s)
        if self.fh:
            self.fh.write(s + "\n")
            self.fh.flush()


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("inp")
    ap.add_argument("out")
    ap.add_argument("--w", type=int, default=24,
                    help="dctag key width in fsblocks; the tag sits above bit "
                         "w+3 in the 512 B sector domain (same meaning as "
                         "remap-fstream.py and tracestat.py --tag-hist)")
    ap.add_argument("--bins", type=int, default=8,
                    help="number of lifetime bins; tags are 1..bins (0 stays "
                         "reserved for untagged)")
    ap.add_argument("--log")
    a = ap.parse_args()
    if not 1 < a.bins <= 255:
        sys.exit("oracle-tag: --bins must be in 2..255")
    log = Log(a.log)

    shift = a.w + 3
    mask = (np.uint64(1) << np.uint64(shift)) - np.uint64(1)
    arr = np.fromfile(a.inp, dtype=REC)
    if not arr.size:
        sys.exit(f"oracle-tag: {a.inp} holds no records")
    nrec = arr.size
    op = arr["op"]
    key = arr["slba"] & mask
    nlb = arr["nlb"].astype(np.int64)
    # Page identity must be taken in the key domain: the same file block
    # arriving under two different tags is one page on the device, because the
    # device strips the tag before the L2P lookup.
    p0 = (key >> np.uint64(3)).astype(np.int64)
    p1 = ((key + nlb.astype(np.uint64) - np.uint64(1)) >> np.uint64(3)).astype(np.int64)
    span = p1 - p0 + 1
    if np.any(span < 1):
        sys.exit("oracle-tag: non-positive span (nlb == 0?)")
    if np.any((op != WRITE) & (op != DSM) & (op != READ)):
        sys.exit("oracle-tag: unknown op in trace")

    is_w = op == WRITE
    is_d = op == DSM
    nw = int(np.count_nonzero(is_w))
    if not nw:
        sys.exit("oracle-tag: trace has no write records")
    wpg = np.where(is_w, span, 0)
    total_pgs = int(wpg.sum())
    # Host write progress at the instant each record starts, so a lifetime is a
    # difference of two progress readings.  cum[nrec] is the "never died" slot.
    cum = np.empty(nrec + 1, dtype=np.int64)
    cum[0] = 0
    np.cumsum(wpg, out=cum[1:])
    log(f"oracle-tag in {a.inp}")
    log(f"records {nrec} write {nw} dsm {int(np.count_nonzero(is_d))} "
        f"read {int(np.count_nonzero(op == READ))}")
    log(f"host_wr_pgs {total_pgs}  w {a.w} bins {a.bins}")

    # The DSM records are left byte-identical rather than forced to tag 0: the
    # oracle cell has to take the same deletion path as the dctag cell it
    # bounds, so whatever the mount put on a discard is what the oracle replays.
    if np.any(is_d):
        dt = np.bincount((arr["slba"][is_d] >> np.uint64(shift)).astype(np.int64) & 0xFF,
                         minlength=256)
        log("dsm_tag_census " + " ".join(f"{t}:{n}" for t, n in enumerate(dt) if n))

    # Pass 1, reverse: nextinv[page] = index of the next record that kills it.
    npages = int(p1.max()) + 1
    nextinv = np.full(npages, nrec, dtype=np.int64)
    death = np.empty(total_pgs, dtype=np.int64)     # per written page, record order
    woff = cum   # the page offset of a record and the progress before it agree
    for i in range(nrec - 1, -1, -1):
        o = op[i]
        if o == READ:
            continue
        lo, hi = p0[i], p1[i] + 1
        if o == WRITE:
            death[woff[i]:woff[i + 1]] = nextinv[lo:hi]
        nextinv[lo:hi] = i
    del nextinv

    inf = death == nrec
    n_inf = int(np.count_nonzero(inf))
    death[inf] = 0                        # keep the gather in range; fixed below
    life = cum[death]
    del death
    life -= np.repeat(cum[:nrec][is_w], wpg[is_w])
    INF_L = total_pgs + 1                 # one sentinel above every finite value
    life[inf] = INF_L
    del inf
    if np.any(life < 0):
        sys.exit("oracle-tag: negative lifetime (record order violated?)")
    log(f"immortal_pgs {n_inf} frac {n_inf / total_pgs:.6f}")

    # Octiles of the page population.  Taken from the sorted array by index so
    # the boundary is an observed lifetime, not an interpolated one.
    ls = np.sort(life)
    bounds = np.array([ls[(k * total_pgs) // a.bins] for k in range(1, a.bins)],
                      dtype=np.int64)
    log("bin_bounds_pgs " + " ".join(str(int(b)) for b in bounds))
    # A boundary repeated is a bin that cannot be reached: when the immortal
    # mass alone exceeds one bin's share, the top boundaries collapse onto the
    # sentinel and the oracle ends up using fewer than `bins` streams.  That is
    # a property of the capture window, not of the script, so it is reported.
    log(f"bin_bounds_distinct {len(np.unique(bounds))} of {a.bins - 1}")
    del ls

    # Per-record lower median.  A single sort of (record, lifetime) as one
    # composite key sorts every record's pages in place, which is far cheaper
    # than sorting four million short segments one at a time.
    wid = np.repeat(np.flatnonzero(is_w), wpg[is_w])
    scale = 1 << int(np.ceil(np.log2(INF_L + 1)))
    if (nrec + 1) * scale >= 2**63:
        sys.exit("oracle-tag: composite key would overflow int64")
    comp = wid * np.int64(scale)
    del wid
    comp += life
    comp.sort()
    life_sorted = comp & np.int64(scale - 1)
    del comp
    med_idx = woff[:nrec][is_w] + (wpg[is_w] - 1) // 2
    med = life_sorted[med_idx]
    del life_sorted
    tag = np.searchsorted(bounds, med, side="right").astype(np.uint64) + np.uint64(1)

    out = arr.copy()
    out["slba"][is_w] = key[is_w] | (tag << np.uint64(shift))
    out.tofile(a.out)

    # --- self-verification -------------------------------------------------
    chk = np.fromfile(a.out, dtype=REC)
    fail = []
    if chk.size != nrec:
        fail.append(f"record count {chk.size} != {nrec}")
    else:
        if not np.array_equal(chk["op"], op):
            fail.append("op sequence changed")
        if not np.array_equal(chk["nlb"], arr["nlb"]):
            fail.append("nlb sequence changed")
        if not np.array_equal(chk["slba"] & mask, key):
            fail.append("key bits changed")
        if not np.array_equal(chk["slba"][~is_w], arr["slba"][~is_w]):
            fail.append("a non-write record was rewritten")
        ck = chk["slba"] & mask
        cp0 = (ck >> np.uint64(3)).astype(np.int64)
        cp1 = ((ck + chk["nlb"].astype(np.int64).astype(np.uint64) - np.uint64(1))
               >> np.uint64(3)).astype(np.int64)
        cpg = int(np.where(chk["op"] == WRITE, cp1 - cp0 + 1, 0).sum())
        if cpg != total_pgs:
            fail.append(f"host_wr_pgs {cpg} != {total_pgs}")
    if fail:
        for f in fail:
            log("FAIL " + f)
        sys.exit(1)
    log("selfcheck order+key+nlb+op+host_wr_pgs OK")

    # Bin occupancy is an observation, not an invariant: the tag is chosen per
    # record but the bins are octiles of the PAGE population, so a workload
    # whose large records span heterogeneous lifetimes will not split 1/bins.
    # Warn and report the deviation; a bin far below its share points to a
    # defect in the bin design.
    hist = np.bincount(tag.astype(np.int64), weights=wpg[is_w].astype(np.float64),
                       minlength=a.bins + 1)[1:a.bins + 1]
    share = total_pgs / a.bins
    log("bin_pgs " + " ".join(f"{k + 1}:{int(v)}" for k, v in enumerate(hist)))
    log("bin_frac " + " ".join(f"{k + 1}:{v / total_pgs:.4f}" for k, v in enumerate(hist)))
    dev = max(abs(v - share) / share for v in hist)
    log(f"bins_nonempty {int(np.count_nonzero(hist))} of {a.bins}")
    log(f"bin_balance_max_dev {dev:.4f}"
        + ("" if dev <= 0.02 else "  WARN bin occupancy off uniform by >2%"))
    log(f"oracle-tag out {a.out} ok")


if __name__ == "__main__":
    main()
