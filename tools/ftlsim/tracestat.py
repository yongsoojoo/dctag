#!/usr/bin/env python3
"""Summarize / dump a 16 B nvmev trace file (hook capture or converted).

Prints the same key set as blktrace2rec.py so the two can be diffed directly.
`--dump` writes one "op slba nlb" line per record, which is what an ordering
comparison and a multiset comparison (pipe through sort) both need.
"""
import argparse
import struct
import sys

REC = struct.Struct("<QIB3x")
NAME = {1: "write", 2: "dsm", 3: "read"}


def tag_hist(path, w, cut=None):
    """Reproduce the device's tag_hist from the capture alone.

    On the loop/dm carrier there is no /proc/nvmev/ftl, so nothing on the
    device side reports which cohort tags actually arrived.  Without this the
    difference between "the dctag channel is carrying tags" and "the mount
    silently produced an untagged stream" is invisible in the capture, and a
    vanilla run could be replayed and reported as a dctag arm.

    The device counts PAGES, one bin per written page (conv_ftl.c:730), so this
    weights by the same span reconstruction the host_wr_pgs check uses.  The
    tag sits above bit w in the fsblock domain, i.e. above bit w+3 in the
    512 B sector domain the trace records (xfs_mount.c: m_dctag_shift).

    `cut` splits the census at cumulative host page N, which is the --dump-at
    point a replay cell scores from.  A cell's W is computed over [cut, end],
    so the cohort count the budget P has to cover is the one in THAT window:
    the warm-up prefix carries tags (mkfs/fill metadata, a fileset that is
    later deleted) that the scored window never writes again, and counting
    them inflates the count P is checked against.  The whole-capture block is
    printed first and unchanged, because that is the one the device's own
    tag_hist is compared against.
    """
    shift = w + 3
    whole, pre, post = [0] * 256, [0] * 256, [0] * 256
    total = 0
    first = None
    for i, (slba, nlb, op) in enumerate(REC.iter_unpack(open(path, "rb").read())):
        if op != 1:
            continue
        pages = (slba + nlb - 1) // 8 - slba // 8 + 1
        tag = (slba >> shift) & 0xFF
        whole[tag] += pages
        if cut is not None:
            if total < cut:
                pre[tag] += pages
            else:
                if first is None:
                    first = (i, total)
                post[tag] += pages
        total += pages
    emit_hist(whole)
    if cut is None:
        return
    emit_hist(pre, "pre_cut_")
    emit_hist(post, "scored_")
    # Where the split landed.  A cut that falls inside a record cannot be
    # honoured exactly -- the replay reports the same overshoot ("crossed
    # mid-record at N") -- so print the page the scored window actually
    # starts at rather than the requested one.
    print(f"cut_first_record {first[0] if first else -1}")
    print(f"cut_at_page {first[1] if first else -1}")


def adjacent(path, w):
    """Tag boundaries among contiguous writes (Section 4.8, the lost-merge bound).

    Walks the WRITE records in issue order.  Two consecutive writes are
    contiguous when the second begins, in the key domain (tag stripped, the
    low w+3 bits of the sector address), where the first ends.  A contiguous
    pair whose tags differ is one the block layer can no longer merge: the tag
    puts the two writes in different 2^(w+3)-sector ranges of the device's
    address space.  The count is an upper bound on the merges lost, since a
    contiguous pair does not always meet in the queue to be merged.
    """
    shift = w + 3
    mask = (1 << shift) - 1
    writes = contiguous = tagdiff = 0
    prev_end = prev_tag = None
    for slba, nlb, op in REC.iter_unpack(open(path, "rb").read()):
        if op != 1:
            continue
        writes += 1
        key, tag = slba & mask, (slba >> shift) & 0xFF
        if key == prev_end:
            contiguous += 1
            if tag != prev_tag:
                tagdiff += 1
        prev_end, prev_tag = key + nlb, tag
    print(f"writes {writes}")
    print(f"adjacent {contiguous}")
    print(f"adjacent_tagdiff {tagdiff}")


def emit_hist(hist, pfx=""):
    total = sum(hist)
    print(f"{pfx}tag_hist:" + "".join(f" {t}:{n}" for t, n in enumerate(hist) if n))
    print(f"{pfx}host_wr_pgs {total}")
    tagged = total - hist[0]
    print(f"{pfx}tagged_pgs {tagged}")
    print(f"{pfx}tagged_frac {tagged / total:.6f}" if total
          else f"{pfx}tagged_frac 0")
    print(f"{pfx}distinct_tags {sum(1 for n in hist if n)}")


def load(path):
    recs = []
    with open(path, "rb") as f:
        d = f.read()
    if len(d) % REC.size:
        sys.exit(f"tracestat: {path} is not a whole number of records")
    return list(REC.iter_unpack(d))


def compare(pa, pb):
    """Two captures of one run, taken at different layers.

    Byte identity is not achievable in principle: blkparse merges the per-CPU
    buffers by timestamp while the nvmev hook fires in submission-queue
    consumption order, so two commands issued near-simultaneously on different
    CPUs can be ordered either way.  What must hold is that the two streams are
    the same multiset and that no record moved further than the in-flight
    window -- a stream that agreed as a set but not as an order would replay
    into a different device state.
    """
    import collections
    a, b = load(pa), load(pb)
    print(f"records_a {len(a)}")
    print(f"records_b {len(b)}")
    ca, cb = collections.Counter(a), collections.Counter(b)
    same_set = ca == cb
    print(f"multiset_identical {int(same_set)}")
    if not same_set:
        only_a = sum((ca - cb).values())
        only_b = sum((cb - ca).values())
        print(f"only_in_a {only_a}")
        print(f"only_in_b {only_b}")
        return
    pos = collections.defaultdict(collections.deque)
    for k, r in enumerate(b):
        pos[r].append(k)
    disp = collections.Counter()
    for k, r in enumerate(a):
        disp[pos[r].popleft() - k] += 1
    moved = sum(n for d, n in disp.items() if d)
    print(f"identical_position {disp[0]}")
    print(f"moved {moved}")
    print(f"moved_frac {moved / len(a):.6f}" if a else "moved_frac 0")
    print(f"max_abs_displacement {max(abs(d) for d in disp)}")
    print("displacement_profile " +
          " ".join(f"{d:+d}:{n}" for d, n in sorted(disp.items()) if d))


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("trace")
    ap.add_argument("--dump", action="store_true")
    ap.add_argument("--mask-w", type=int, default=None,
                    help="strip the in-band tag (sector-domain mask, W+3 bits)")
    ap.add_argument("--tag-hist", type=int, metavar="W",
                    help="tag census: histogram of the in-band tag, counted in "
                         "PAGES like the device's own tag_hist")
    ap.add_argument("--cut", type=int, metavar="N",
                    help="with --tag-hist: also split the census at cumulative "
                         "host page N (a replay cell's --dump-at point), so the "
                         "scored window's own cohort count can be read off")
    ap.add_argument("--adjacent", type=int, metavar="W",
                    help="tag boundaries: write pairs contiguous in the key "
                         "domain, and how many of them differ in tag")
    ap.add_argument("--compare", metavar="OTHER",
                    help="compare against OTHER: multiset identity and the "
                         "displacement profile of the records that moved")
    a = ap.parse_args()

    if a.compare:
        return compare(a.trace, a.compare)
    if a.cut is not None and a.tag_hist is None:
        sys.exit("tracestat: --cut needs --tag-hist")
    if a.tag_hist is not None:
        return tag_hist(a.trace, a.tag_hist, a.cut)
    if a.adjacent is not None:
        return adjacent(a.trace, a.adjacent)

    mask = (1 << (a.mask_w + 3)) - 1 if a.mask_w is not None else None
    n = {1: 0, 2: 0, 3: 0}
    host_pgs = 0
    w = sys.stdout.write
    with open(a.trace, "rb") as f:
        while True:
            b = f.read(REC.size * 65536)
            if not b:
                break
            if len(b) % REC.size:
                sys.exit(f"tracestat: {a.trace} is not a whole number of records")
            for slba, nlb, op in REC.iter_unpack(b):
                if mask is not None:
                    slba &= mask
                if op not in n:
                    sys.exit(f"tracestat: unknown op {op}")
                n[op] += 1
                if op == 1:
                    host_pgs += (slba + nlb - 1) // 8 - slba // 8 + 1
                if a.dump:
                    w(f"{op} {slba} {nlb}\n")
    if a.dump:
        return
    print(f"records {n[1] + n[2] + n[3]}")
    for op in (1, 2, 3):
        print(f"{NAME[op]} {n[op]}")
    print(f"host_wr_pgs {host_pgs}")


if __name__ == "__main__":
    main()
