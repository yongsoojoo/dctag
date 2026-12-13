#!/usr/bin/env python3
"""blktrace -> nvmev 16 B trace records.

A carrier without an nvmev_trace_rec() hook -- a plain block device standing in
for the emulated FTL -- still has blktrace at the same layer, so this converter
re-derives the capture from the block layer's own dispatch stream.

STATUS: validated, but not on the paper's capture path (the paper captures on
nvmev itself).  Against the nvmev hook the conversion is lossless -- same record
multiset, max displacement 4 within the in-flight window, and the converted trace
replayed through ftlsim reproduces the emulated device on all 59 decision rows --
and --tag-hist reproduces the device's own tag_hist bin for bin.  The carrier
matters more than the converter:

  dm-linear is a BIO-BASED target.  It has no request queue, so it emits no D
  event at all (`-a issue` caught 1 event for 80 MiB of writes), and its Q
  events are whole 16 MiB bios.  The nvmev anchor's stream is interleaved at
  256 KiB -- 43% of consecutive writes in v60 are discontiguous -- so a
  bio-level capture would hand the FTL long single-file runs and MANUFACTURE
  the very locality dctag is supposed to create.  Stacking a loop device over
  the dm strip (losetup /dev/loopN /dev/mapper/...) restores a request queue
  with the tag intact and emits D events capped at 256 KiB.

So: use this against a REQUEST-BASED device (--action D).  Against a bio-based
stacking target, --action Q is the only thing on offer and it is the wrong
granularity for an FTL replay.

What "the same layer" means is load-bearing.  The kernel hook fires inside
conv_proc_nvme_io_cmd(), i.e. once per NVMe command as the device consumes it.
The block-layer counterpart is the *issue* event (blkparse action 'D'), which
is emitted per request after merging and after any split -- one request is one
NVMe command.  Queue ('Q') and insert ('I') events are pre-merge and would
over-count; complete ('C') events are post-service and reordered by the device.

Record layout is kernel/nvmevirt-dctag/trace.h verbatim:
    { __u64 slba; __u32 nlb; __u8 op; __u8 rsvd[3] }  __packed   (16 B)
op 1=WRITE 2=DSM 3=READ.  slba is a 512 B sector index and nlb a sector COUNT,
which is what blktrace reports, so no unit conversion is involved -- the nvmev
namespace is formatted with 512 B logical blocks (verify with
`blockdev --getss`; a 4 KiB-LBA device would need slba/nlb scaled here).

The hook records writes and DSM only unless trace_reads=1 (trace.c), so --reads
is off by default to match.

Input is blkparse text in this exact format, with the "R|" sentinel so that
blkparse's own summary footer can never be mistaken for a record:

    blkparse -i BASE -q -f "R|%a|%d|%S|%n\n" | blktrace2rec.py --out F.trace

Usage:
    blktrace2rec.py --out F.trace [--reads] [--stats-only] [FILE...]
"""
import argparse
import struct
import sys

REC = struct.Struct("<QIB3x")          # slba, nlb, op, 3 pad -- 16 B, LE
OP_WRITE, OP_DSM, OP_READ = 1, 2, 3

# RWBS is built by blk_fill_rwbs(): an optional leading 'F' for REQ_PREFLUSH,
# then exactly one op character, then flag characters (F=FUA, A=RAHEAD,
# S=SYNC, M=META, ...).  So "FWS" is a pre-flushed synchronous write while
# "WFS" is a write with FUA -- the op character is not simply rwbs[0], and
# reading it as such would classify every pre-flushed write as a flush.
OPCHARS = "WDRFN"


def op_of(rwbs):
    """Return the trace op for a RWBS string, or None if it carries no data."""
    if not rwbs:
        return None
    c = rwbs[0]
    if c == "F" and len(rwbs) > 1 and rwbs[1] in OPCHARS:
        c = rwbs[1]                     # leading F was REQ_PREFLUSH
    if c == "W":
        return OP_WRITE
    if c == "D":
        return OP_DSM
    if c == "R":
        return OP_READ
    return None                         # F (flush), N (none), unknown


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--out", help="output .trace file (omit with --stats-only)")
    ap.add_argument("--reads", action="store_true",
                    help="also emit reads (match nvmev trace_reads=1)")
    ap.add_argument("--stats-only", action="store_true")
    ap.add_argument("--action", default="D",
                    help="blkparse action to accept (default D = issue, the "
                         "per-request event a request-based device emits; "
                         "bio-based stacking targets such as dm-linear have no "
                         "request queue and emit Q only)")
    ap.add_argument("files", nargs="*")
    a = ap.parse_args()
    if not a.stats_only and not a.out:
        ap.error("--out is required unless --stats-only")

    out = open(a.out, "wb") if a.out else None
    n = {OP_WRITE: 0, OP_DSM: 0, OP_READ: 0}
    host_pgs = 0                        # span reconstruction, ftlsim main.c
    seen = dropped_nonrec = zero_len = skipped_op = 0
    nonrec_samples = []
    buf = bytearray()

    def feed(fh):
        nonlocal host_pgs, seen, dropped_nonrec, zero_len, skipped_op
        for line in fh:
            if not line.startswith("R|"):
                dropped_nonrec += 1
                if len(nonrec_samples) < 8:
                    nonrec_samples.append(line.rstrip("\n"))
                continue
            seen += 1
            _, act, rwbs, sec, nsec = line.rstrip("\n").split("|", 4)
            if act != a.action:         # one layer only; mixing double-counts
                skipped_op += 1
                continue
            op = op_of(rwbs)
            if op is None:
                skipped_op += 1
                continue
            if op == OP_READ and not a.reads:
                skipped_op += 1
                continue
            slba, nlb = int(sec), int(nsec)
            if nlb == 0:                # flush-like; the hook skips !nlb too
                zero_len += 1
                continue
            n[op] += 1
            if op == OP_WRITE:
                # span, not nlb/8: a write straddling a page boundary touches
                # both pages (as ftlsim main.c replay() counts them)
                host_pgs += (slba + nlb - 1) // 8 - slba // 8 + 1
            if out:
                buf.extend(REC.pack(slba, nlb, op))
                if len(buf) >= (1 << 20):
                    out.write(buf)
                    del buf[:]

    if a.files:
        for p in a.files:
            with open(p) as fh:
                feed(fh)
    else:
        feed(sys.stdin)

    if out:
        out.write(buf)
        out.close()

    total = n[OP_WRITE] + n[OP_DSM] + n[OP_READ]
    print(f"records {total}")
    print(f"write {n[OP_WRITE]}")
    print(f"dsm {n[OP_DSM]}")
    print(f"read {n[OP_READ]}")
    print(f"host_wr_pgs {host_pgs}")
    print(f"lines_seen {seen}")
    print(f"skipped_op {skipped_op}")
    print(f"zero_len {zero_len}")
    print(f"nonrecord_lines {dropped_nonrec}")
    for s in nonrec_samples:
        print(f"  nonrecord: {s}", file=sys.stderr)


if __name__ == "__main__":
    main()
