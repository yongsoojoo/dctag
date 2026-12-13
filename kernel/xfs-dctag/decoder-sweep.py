#!/usr/bin/env python3
"""Arithmetic gate for the daddr decoders under a tagged address.

WHY THIS EXISTS AND smoke.sh CANNOT REPLACE IT.  The hazard this guards is
latent: no caller in the tree hands a tagged daddr to xfs_daddr_to_agno() or
xfs_daddr_to_agbno() today (metadata buffers carry an untagged b_maps[].bm_bn
and the tag is composed only at bio assembly; FITRIM and GETFSMAP take
untagged userspace ranges).  A black-box runtime suite therefore cannot tell
a correct decoder from a broken one -- both produce the same filesystem.
What is at stake is the arithmetic, so mirror it and sweep it.

THE DEFECT THIS PINS.  The `old` decoders reduce a daddr with
do_div(ld, sb_agblocks).  That is a shift only when agsize is a power of two.
The tag term (tag * 2^W) is not in general a multiple of sb_agblocks, so
dividing FIRST mixes the tag into the quotient and remainder, and no mask
applied to the result recovers agno/agbno.  Masking the tag window off the
DIVIDEND is exact for any agsize.  smoke.sh S1-S5 run agsize 65536 -- a power
of two -- where the two spellings agree, so they cannot see the difference; every
measurement cell runs a non-power-of-two agsize (d60/kafka 3932160, gate/pf
393216).  S6 covers that geometry at runtime; this file covers the arithmetic.

MIRROR DISCIPLINE.  `old` and `new` below reproduce fs/xfs/xfs_mount.h
verbatim in structure.  If those functions change, change these.

Usage: kernel/xfs-dctag/decoder-sweep.py   (exit 0 = pass)
"""
import sys


def clog2(v):
    n = 0
    while (1 << n) < v:
        n += 1
    return n


def old(ld, agblocks, m, W):
    """Pre-fix: do_div first, then mask the quotient."""
    return (ld // agblocks) & ((1 << m) - 1), ld % agblocks


def new(ld, agblocks, m, W):
    """Post-fix: strip the tag window off the dividend, then do_div."""
    ld &= ~(0xFF << W)
    return ld // agblocks, ld % agblocks


# (label, fs blocks, agcount).  The middle two are the geometries the
# measurement cells actually mount; the first is what smoke.sh S1-S5 use.
GEOM = [
    ("smoke S1-S5   1 GiB", 262144, 4),
    ("smoke S6      1 GiB", 262140, 4),
    ("gate/pf       6 GiB", 1572864, 4),
    ("d60, kafka   60 GiB", 15728640, 4),
    ("wide-ag      60 GiB", 15728640, 16),
]


def main():
    fail = 0
    hdr = (f"{'geometry':<21}{'agsize':>9}{'p2':>5}{'W':>4} | "
           f"{'old fail':>9}{'new fail':>9}{'cases':>8}")
    print(hdr)
    print("-" * len(hdr))
    for label, fsb, agc in GEOM:
        agblocks = fsb // agc
        m = clog2(agc)
        W = clog2(agblocks) + m
        assert fsb <= (1 << W), f"{label}: dblocks > 2^W, arming would refuse"
        p2 = (agblocks & (agblocks - 1)) == 0
        of = nf = tot = 0
        for tag in range(256):
            for agno in range(agc):
                for agbno in (0, 1, 7, agblocks // 3, agblocks // 2,
                              agblocks - 1):
                    ld = agno * agblocks + agbno + (tag << W)
                    want = (agno, agbno)
                    tot += 1
                    of += old(ld, agblocks, m, W) != want
                    nf += new(ld, agblocks, m, W) != want
        print(f"{label:<21}{agblocks:>9}{'yes' if p2 else 'NO':>5}{W:>4} | "
              f"{of:>9}{nf:>9}{tot:>8}")
        if nf:
            print(f"  FAIL: the shipped decoder mis-decodes {nf} tagged "
                  f"addresses under {label}")
            fail += 1
        if not p2 and not of:
            print(f"  FAIL: {label} is not a power of two yet the pre-fix "
                  f"spelling passes -- this sweep has stopped discriminating")
            fail += 1

    # An unarmed mount must be bit-identical to vanilla: mask 0, tag 0.
    bad = 0
    for label, fsb, agc in GEOM:
        agblocks = fsb // agc
        m = clog2(agc)
        W = clog2(agblocks) + m
        for agno in range(agc):
            for agbno in (0, 1, 7, agblocks - 1):
                ld = agno * agblocks + agbno
                if new(ld, agblocks, m, W) != (ld // agblocks, ld % agblocks):
                    bad += 1
    print(f"\nvanilla identity (tag 0) mismatches: {bad}")
    fail += bool(bad)

    print("decoder-sweep: " + ("FAIL" if fail else "OK"))
    return 1 if fail else 0


if __name__ == "__main__":
    sys.exit(main())
