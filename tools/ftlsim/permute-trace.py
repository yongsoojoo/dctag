#!/usr/bin/env python3
"""Perturb a trace's ORDER only, to price the blktrace channel's reordering.

On the loop/dm carrier there is no nvmev hook to compare a blktrace-derived
capture against, so the gate that showed the two channels equivalent could only
be run at the pre-flight scale (94k records, shallow GC).  The residual risk is
that the same class of reordering becomes material at the v60 scale (4.15 M
records, deep GC).  That risk is answerable with data already in hand: apply
the same class of perturbation to the v60 HOOK trace, replay, and see whether
the decision counters move.

The perturbation model is the one the gate actually measured -- adjacent
transpositions from submission concurrency, with rare 3-to-5 element rotations:

    pre-flight cell, 94,097 records
    moved 558 (0.593%)  max |displacement| 4  profile -4:1 -2:5 -1:269 +1:283

`--rate` scales the observed swap probability, so --rate 1 reproduces it and
--rate 100 is a deliberate over-stress.  `--shuffle` replaces the model with a
global random shuffle: that is the POWER CONTROL.  Without it, "counters did
not move" cannot be told apart from "this replay is insensitive to order", and
the whole sensitivity test would carry no information.

Content is never touched -- only positions -- so the output is the same
multiset and the same total host_wr_pgs by construction.

`--pin-dsm` (discard-contract traces): DSM records keep their
absolute positions and act as barriers.  Writes are permuted only inside a run
of consecutive non-DSM records, so no write crosses a deallocate of the same
page in either direction -- an unpinned swap could replay a write after the
trim that was meant to follow it, which changes the multiset of LIVE pages and
is not an order perturbation any more.  `--shuffle --pin-dsm` shuffles within
each run; it is a weaker power control than the global shuffle and is reported
as such.  The script refuses to run without --pin-dsm on a trace that
contains DSM records.

Usage:
    permute-trace.py IN OUT --rate 1 [--seed N] [--pin-dsm]
    permute-trace.py IN OUT --shuffle [--seed N] [--pin-dsm]
"""
import argparse
import random
import struct
import sys

REC = struct.Struct("<QIB3x")

# Realized profile of the pf gate cell: 276 adjacent swaps over 94,097
# positions, plus 6 longer rotations.
BASE_SWAP_P = 276 / 94097
LONG_FRACTION = 6 / 276          # rotations of width 3..5, relative to swaps


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("inp")
    ap.add_argument("out")
    ap.add_argument("--rate", type=float, default=1.0,
                    help="multiple of the measured swap rate")
    ap.add_argument("--shuffle", action="store_true",
                    help="power control: shuffle the whole stream")
    ap.add_argument("--seed", type=int, default=4242)
    ap.add_argument("--pin-dsm", action="store_true",
                    help="DSM records stay in place and bound the permutation")
    a = ap.parse_args()

    d = open(a.inp, "rb").read()
    if len(d) % REC.size:
        sys.exit("permute-trace: input is not a whole number of records")
    n = len(d) // REC.size
    recs = [d[i * REC.size:(i + 1) * REC.size] for i in range(n)]
    rng = random.Random(a.seed)
    OP_DSM = 2
    dsm_pos = [i for i in range(n) if recs[i][12] == OP_DSM]
    if dsm_pos and not a.pin_dsm:
        sys.exit(f"permute-trace: {len(dsm_pos)} DSM records present -- rerun with --pin-dsm "
                 "(an unpinned swap can move a write across the trim of the same page)")
    # runs of consecutive non-DSM records: [start, end) pairs
    runs, start = [], 0
    for pos in dsm_pos + [n]:
        if pos > start:
            runs.append((start, pos))
        start = pos + 1

    swaps = rots = 0
    if a.shuffle:
        for lo, hi in runs:
            seg = recs[lo:hi]
            rng.shuffle(seg)
            recs[lo:hi] = seg
        swaps = rots = -1
    else:
        p = BASE_SWAP_P * a.rate
        if p >= 1.0:
            sys.exit(f"permute-trace: rate {a.rate} gives swap probability {p:.3f} >= 1")
        for lo, hi in runs:
            i = lo
            while i < hi - 1:
                if rng.random() < p:
                    if rng.random() < LONG_FRACTION and i + 4 < hi:
                        w = rng.randint(3, 5)            # rotate a short window
                        seg = recs[i:i + w]
                        k = rng.randint(1, w - 1)
                        recs[i:i + w] = seg[k:] + seg[:k]
                        rots += 1
                        i += w
                    else:
                        recs[i], recs[i + 1] = recs[i + 1], recs[i]
                        swaps += 1
                        i += 2
                else:
                    i += 1

    # self-check: every DSM record is where it was, and the multiset is unchanged
    for pos in dsm_pos:
        assert recs[pos] == d[pos * REC.size:(pos + 1) * REC.size], "DSM record moved"
    assert sorted(recs) == sorted(d[i * REC.size:(i + 1) * REC.size] for i in range(n)), "multiset changed"

    with open(a.out, "wb") as f:
        f.write(b"".join(recs))
    print(f"records {n}")
    print(f"dsm {len(dsm_pos)} pinned {'yes' if a.pin_dsm else 'n/a'} runs {len(runs)}")
    print(f"swaps {swaps}")
    print(f"rotations {rots}")


if __name__ == "__main__":
    main()
