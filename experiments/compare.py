#!/usr/bin/env python3
"""Compare replayed cells with the reference dumps, field by field.

    compare.py <expected> <out> [--only REGEX] [--exclude KEY_REGEX] [-v]

For every *.ftl under <expected> that belongs to a cell of cells.tsv, the dump of
the same name under <out> is read and the two are compared key by key:

  a key present in both with different values   FAIL
  a key present only in the reference           FAIL  (a field was lost)
  a key present only in the new dump            reported, not a failure

The last case exists because the dump grows with the device sources: a reference
written by an older build lacks the fields added since.  Such a field is listed
with its value so that it can be judged (it should be a knob at its inactive
default).  The replayer is deterministic, so no tolerance is applied anywhere.
"""
import argparse, csv, os, re, sys

HERE = os.path.dirname(os.path.abspath(__file__))


def parse(path):
    d = {}
    with open(path, encoding="utf-8") as f:
        for line in f:
            line = line.rstrip("\n")
            if not line:
                continue
            k, sep, v = line.partition(":")
            k = k.strip() if sep else line
            n, key = 1, k
            while key in d:                      # a repeated key keeps its position
                n += 1
                key = f"{k}#{n}"
            d[key] = v.strip() if sep else ""
    return d


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("expected")
    ap.add_argument("out")
    ap.add_argument("--cells", default=os.path.join(HERE, "cells.tsv"))
    ap.add_argument("--only", help="compare only the cells whose path matches")
    ap.add_argument("--exclude", help="ignore the keys matching this regular expression")
    ap.add_argument("-v", action="store_true", help="print every cell, not only the failures")
    a = ap.parse_args()

    with open(a.cells, encoding="utf-8") as f:
        cells = [r["cell"] for r in csv.DictReader((l for l in f if not l.startswith("#")), delimiter="\t")]
    if a.only:
        rx = re.compile(a.only)
        cells = [c for c in cells if rx.search(c)]
    ex = re.compile(a.exclude) if a.exclude else None

    n_pass = n_fail = n_missing = n_fields = n_dumps = 0
    new_only = {}
    for c in cells:
        ref_dir, new_dir = os.path.join(a.expected, c), os.path.join(a.out, c)
        dumps = sorted(f for f in os.listdir(ref_dir) if f.endswith(".ftl")) if os.path.isdir(ref_dir) else []
        if not dumps:
            print(f"NOREF    {c}")
            continue
        status, notes, fields = "PASS", [], 0
        for name in dumps:
            new = os.path.join(new_dir, name)
            if not os.path.isfile(new):
                status = "MISSING"
                notes.append(f"{name}: not produced")
                continue
            r, n = parse(os.path.join(ref_dir, name)), parse(new)
            n_dumps += 1
            for k in r:
                if ex and ex.search(k):
                    continue
                if k not in n:
                    status = "FAIL" if status != "MISSING" else status
                    notes.append(f"{name}: '{k}' lost (reference [{r[k]}])")
                elif r[k] != n[k]:
                    status = "FAIL" if status != "MISSING" else status
                    notes.append(f"{name}: '{k}' reference [{r[k]}] new [{n[k]}]")
                else:
                    fields += 1
            for k in n:
                if k not in r and not (ex and ex.search(k)):
                    new_only.setdefault((k, n[k]), 0)
                    new_only[(k, n[k])] += 1
        n_fields += fields
        if status == "PASS":
            n_pass += 1
        elif status == "MISSING":
            n_missing += 1
        else:
            n_fail += 1
        if status != "PASS" or a.v:
            print(f"{status:8} {c}  ({fields} fields equal)")
            for note in notes[:6]:
                print(f"           {note}")
            if len(notes) > 6:
                print(f"           ... {len(notes) - 6} more")

    print(f"\ncells: {n_pass} PASS, {n_fail} FAIL, {n_missing} MISSING of {len(cells)}; "
          f"{n_dumps} dumps, {n_fields} fields compared equal")
    if new_only:
        print("fields present only in the new dumps (key, value, dumps):")
        for (k, v), cnt in sorted(new_only.items()):
            print(f"  {k}: {v}   x{cnt}")
    return 0 if n_fail == 0 and n_missing == 0 else 1


if __name__ == "__main__":
    sys.exit(main())
