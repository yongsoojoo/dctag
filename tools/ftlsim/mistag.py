#!/usr/bin/env python3
"""Rewrite the tags of a captured trace to model a WRONG declaration.

The paper judges a declaration channel by two costs: deploying it, and what a
broken promise costs the device.  A workload that names no cohort is a missing
promise; a wrong promise is one where the application declares a cohort whose
members do not die together.  This tool constructs the wrong one, so its cost
is measured on the same replay as everything else.

Three modes, all of them rewriting the 8-bit tag field and nothing else:

  random   a fraction of the write records has its tag replaced by a DIFFERENT
           tag that the trace really carries.  A tag the trace does not carry
           would be folded onto the arrival-order log and would measure the
           absence of a declaration rather than a wrong one.
  collide  every record of one or more tags takes another tag, which merges
           those cohorts into one placement unit.  With the two heaviest tags
           this is the worst case the folding layer can be handed; with a list
           it walks a merge ladder, since --from accepts several donors and
           relabels their union in one pass (identical to chaining the pairwise
           form, byte for byte).
  single   every write record takes one tag.  With --to 0 this reproduces the
           masked trace exactly, which is the self-check for the rewriter: the
           cell must reproduce the vanilla cell of the same coordinate.

Both pools for `random` are the USER range (4..254) that the trace really
carries.  Values 0..3 belong to the filesystem (untagged, journal, shared and
semi-permanent metadata) and 255 is never composed by the host, so an
application's wrong declaration can neither land on them nor start from them.
Rewriting an untagged record in particular would ADD a declaration where the
workload made none, which is the opposite of the experiment; --source all is
kept for the case where that is what one wants.  On the RocksDB fill the choice
moves 0.06% of the pages either way.

Two choices are deliberately not defaulted, because they change what the
experiment means:

  --pick uniform   every carrying user tag is equally likely to receive a
                   substituted record.  On a trace whose tags span seven orders
                   of magnitude in traffic this promotes near-empty tags into
                   cohorts the workload never had.
  --pick weighted  the destination is drawn in proportion to the pages each tag
                   carries, so a page is mislabelled into a cohort roughly as
                   often as that cohort appears.  This is the closer model of
                   an application that confuses two of its own cohorts.

Address convention, identical to oracle-tag.py, remap-fstream.py and
tracestat.py --tag-hist: the trace records slba in 512 B sectors, the key
occupies the low w+3 bits and the tag sits above them.

Self-checks, any failure is a hard exit:
  - the record count and the order are preserved (we rewrite in place);
  - the multiset of (key, nlb, op) is unchanged, so no address moved;
  - the write page sum is unchanged;
  - DSM and read records are byte-identical to the input.

usage: mistag.py <in.trace> <out.trace> --w 24 --mode random  --frac 0.05 --seed 7 --pick weighted
       mistag.py <in.trace> <out.trace> --w 24 --mode collide --from 88 --to 166
       mistag.py <in.trace> <out.trace> --w 24 --mode collide --from 163,199,121 --to 166
       mistag.py <in.trace> <out.trace> --w 24 --mode single  --to 0
"""
import argparse
import struct
import sys

import numpy as np

REC = np.dtype([("slba", "<u8"), ("nlb", "<u4"), ("op", "u1"), ("pad", "V3")])
assert REC.itemsize == struct.Struct("<QIB3x").size == 16
WRITE, DSM, READ = 1, 2, 0
RESERVED = (0, 1, 2, 3, 255)


class Log:
    def __init__(self, path):
        self.fh = open(path, "w") if path else None

    def __call__(self, *a):
        line = " ".join(str(x) for x in a)
        print(line)
        if self.fh:
            self.fh.write(line + "\n")


def histogram(tag, pages, nbins=256):
    h = np.zeros(nbins, dtype=np.int64)
    np.add.at(h, tag, pages)
    return h


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("inp")
    ap.add_argument("out")
    ap.add_argument("--w", type=int, default=24,
                    help="dctag key width in fsblocks; the tag sits above bit w+3")
    ap.add_argument("--mode", required=True, choices=("random", "collide", "single"))
    ap.add_argument("--frac", type=float, help="random: share of WRITE records to mislabel")
    ap.add_argument("--seed", type=int, help="random: substitution seed")
    ap.add_argument("--source", choices=("user", "all"), default="user",
                    help="random: whether a record carrying a reserved tag may be mislabelled")
    ap.add_argument("--pick", choices=("uniform", "weighted"),
                    help="random: how the destination tag is drawn (see the module docstring; "
                         "not defaulted on purpose)")
    ap.add_argument("--from", dest="src",
                    help="collide: the tag that gives way, or a comma-separated list of them")
    ap.add_argument("--to", dest="dst", type=int, help="collide/single: the tag that receives")
    ap.add_argument("--log")
    a = ap.parse_args()
    log = Log(a.log)

    if a.mode == "random":
        if a.frac is None or a.seed is None or a.pick is None:
            sys.exit("mistag: --mode random needs --frac, --seed and --pick")
        if not 0 < a.frac <= 1:
            sys.exit("mistag: --frac must be in (0, 1]")
    if a.mode == "collide" and (a.src is None or a.dst is None):
        sys.exit("mistag: --mode collide needs --from and --to")
    srcs = []
    if a.src is not None:
        try:
            srcs = [int(t) for t in a.src.split(",") if t != ""]
        except ValueError:
            sys.exit(f"mistag: --from {a.src} is not a tag or a list of tags")
        if not srcs:
            sys.exit("mistag: --from is empty")
        if len(set(srcs)) != len(srcs):
            sys.exit("mistag: --from repeats a tag")
        if a.dst in srcs:
            sys.exit("mistag: --to is also in --from, which relabels a tag onto itself")
    if a.mode == "single" and a.dst is None:
        sys.exit("mistag: --mode single needs --to")
    for t in srcs + ([a.dst] if a.dst is not None else []):
        if not 0 <= t <= 255:
            sys.exit("mistag: a tag must be in 0..255")

    shift = np.uint64(a.w + 3)
    mask = (np.uint64(1) << shift) - np.uint64(1)
    arr = np.fromfile(a.inp, dtype=REC)
    if not arr.size:
        sys.exit(f"mistag: {a.inp} holds no records")

    op = arr["op"]
    if np.any((op != WRITE) & (op != DSM) & (op != READ)):
        sys.exit("mistag: unknown op in trace")
    key = arr["slba"] & mask
    tag = ((arr["slba"] >> shift) & np.uint64(0xFF)).astype(np.int64)
    nlb = arr["nlb"].astype(np.int64)
    p0 = (key >> np.uint64(3)).astype(np.int64)
    p1 = ((key + nlb.astype(np.uint64) - np.uint64(1)) >> np.uint64(3)).astype(np.int64)
    span = p1 - p0 + 1
    if np.any(span < 1):
        sys.exit("mistag: non-positive span (nlb == 0?)")

    is_w = op == WRITE
    nw = int(np.count_nonzero(is_w))
    if not nw:
        sys.exit("mistag: trace has no write records")
    wpg = np.where(is_w, span, 0)
    before = histogram(tag, wpg)
    carried = [int(t) for t in np.nonzero(before)[0]]
    user_pool = [t for t in carried if t not in RESERVED]
    log(f"mistag: {a.inp}")
    log(f"records {arr.size} write {nw} pages {int(wpg.sum())}")
    log("tags carried" + "".join(f" {t}:{before[t]}" for t in carried))
    log(f"user pool {user_pool}")

    new_tag = tag.copy()
    if a.mode == "single":
        new_tag[is_w] = a.dst
        touched = is_w.copy()
    elif a.mode == "collide":
        for t in srcs:
            if t not in carried:
                sys.exit(f"mistag: --from {t} is not carried by this trace")
        touched = is_w & np.isin(tag, srcs)
        if not np.count_nonzero(touched):
            sys.exit(f"mistag: no WRITE record carries any of {srcs}")
        new_tag[touched] = a.dst
    else:
        if len(user_pool) < 2:
            sys.exit("mistag: --mode random needs at least two carrying user tags")
        rng = np.random.default_rng(a.seed)
        eligible = is_w if a.source == "all" else (is_w & np.isin(tag, user_pool))
        wi = np.nonzero(eligible)[0]
        chosen = wi[rng.random(wi.size) < a.frac]
        pool = np.array(user_pool, dtype=np.int64)
        if a.pick == "uniform":
            weight = np.ones(pool.size, dtype=np.float64)
        else:
            weight = before[pool].astype(np.float64)
        # Draw a destination for each chosen record, then redraw the ones that
        # landed on the record's own tag: a substitution onto itself is not a
        # wrong declaration and would silently lower the realised fraction.
        dst = rng.choice(pool, size=chosen.size, p=weight / weight.sum())
        for _ in range(64):
            same = dst == tag[chosen]
            if not np.any(same):
                break
            dst[same] = rng.choice(pool, size=int(np.count_nonzero(same)), p=weight / weight.sum())
        else:
            keep = dst != tag[chosen]
            chosen, dst = chosen[keep], dst[keep]
            log("note: some records kept their own tag after 64 redraws and were left alone")
        new_tag[chosen] = dst
        touched = np.zeros(arr.size, dtype=bool)
        touched[chosen] = True

    out = arr.copy()
    out["slba"] = key | (new_tag.astype(np.uint64) << shift)

    # ---- self-checks -------------------------------------------------------
    if out.size != arr.size:
        sys.exit("mistag: record count changed")
    okey = out["slba"] & mask
    if not np.array_equal(okey, key):
        sys.exit("mistag: a key moved")
    if not np.array_equal(out["nlb"], arr["nlb"]) or not np.array_equal(out["op"], arr["op"]):
        sys.exit("mistag: nlb or op changed")
    onew = ((out["slba"] >> shift) & np.uint64(0xFF)).astype(np.int64)
    if not np.array_equal(onew, new_tag):
        sys.exit("mistag: the tag did not compose back")
    if not np.array_equal(out[~is_w], arr[~is_w]):
        sys.exit("mistag: a non-write record changed")
    after = histogram(onew, wpg)
    if int(after.sum()) != int(before.sum()):
        sys.exit("mistag: write page sum changed")

    out.tofile(a.out)
    nrec = int(np.count_nonzero(touched))
    npg = int(wpg[touched].sum())
    log(f"mode {a.mode}" + (f" frac {a.frac} seed {a.seed} pick {a.pick} source {a.source}"
                            if a.mode == "random" else "")
        + (" from " + ",".join(str(t) for t in srcs) if srcs else "")
        + (f" to {a.dst}" if a.dst is not None else ""))
    log(f"rewritten records {nrec} ({nrec / nw:.4%} of writes) pages {npg} ({npg / int(wpg.sum()):.4%})")
    log("tags after  " + "".join(f" {t}:{after[t]}" for t in np.nonzero(after)[0]))
    log(f"wrote {a.out}")


if __name__ == "__main__":
    main()
