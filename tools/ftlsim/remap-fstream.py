#!/usr/bin/env python3
"""FStream-like class remap of a tagged capture (the "class" policy).

    remap-fstream.py IN OUT [--w W]

Records are the 16 B /proc/nvmev/trace records <QIB3x> (slba in 512 B sectors,
nlb, op).  The tag is the 8 bits above bit W+3 of slba in the sector domain
(same convention as tracestat.py --tag-hist, oracle-tag.py and mistag.py).
Each record's tag is folded onto the three classes a filesystem can declare
without application help:

    1 (journal)              -> 1  LOG
    2, 3 (metadata)          -> 2  META
    4..254 (application)     -> 4  DATA, one stream
    0, 255                   unchanged

Only the tag bits change; the key bits, nlb, op and the record order are kept,
so host_wr_pgs and the trace-integrity identity are preserved.  The result is
replayed by the unmodified ftlsim at a budget of three streams
(pu_p_open=3 pu_p_active=3).  Prints the written-page histogram per tag before
and after the fold.
"""
import argparse
import struct

ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
ap.add_argument("inp")
ap.add_argument("out")
ap.add_argument("--w", type=int, default=24, help="dctag key width in fsblocks (default 24)")
a = ap.parse_args()

REC = struct.Struct("<QIB3x")
sh = a.w + 3
mask = (1 << sh) - 1
d = open(a.inp, "rb").read()
n = len(d) // REC.size
out = bytearray(len(d))
hist_in, hist_out = {}, {}
for i in range(n):
    slba, nlb, op = REC.unpack_from(d, i * REC.size)
    t = (slba >> sh) & 0xFF
    nt = t if t in (0, 1, 255) else (2 if t in (2, 3) else 4)
    if op == 1:  # WRITE: count pages by span, as the device does
        pg = (slba + nlb - 1) // 8 - slba // 8 + 1
        hist_in[t] = hist_in.get(t, 0) + pg
        hist_out[nt] = hist_out.get(nt, 0) + pg
    REC.pack_into(out, i * REC.size, (slba & mask) | (nt << sh), nlb, op)
open(a.out, "wb").write(out)
print("in :", " ".join(f"{k}:{v}" for k, v in sorted(hist_in.items())))
print("out:", " ".join(f"{k}:{v}" for k, v in sorted(hist_out.items())), " pages", sum(hist_out.values()))
