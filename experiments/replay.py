#!/usr/bin/env python3
"""Replay the cells of cells.tsv with ftlsim.

    replay.py --traces DIR --out DIR [--only REGEX] [--float NAME] [--jobs N] [--list]

Every row of cells.tsv is one deterministic ftlsim run over one captured trace:

    ftlsim --trace <trace> --out <cell> --dump-at <cuts> \\
           ns_logical_size=<as> lc_capacity=<lc> phys_pool_size=<pool> <args>

--traces is the directory the trace bundle was unpacked into; --out receives one
directory per cell, laid out exactly like expected/, so that

    experiments/compare.py expected <out>          checks the dumps field by field
    DCTAG_CELLS=<out> figures/make-figures.sh --from-cells   redraws the figures

A cell whose final.ftl already exists is skipped, so an interrupted run resumes.

Two source trees are built under <out>/.trees, one ftlsim per line count:
  main      the device sources of this repository, unmodified
  interval  the same sources with variants/interval.patch applied (the interval
            policy of Section 4.1; cells.tsv calls this tree "sepbit")
"""
import argparse, concurrent.futures as cf, csv, os, re, shutil, subprocess, sys, time

HERE = os.path.dirname(os.path.abspath(__file__))
REPO = os.path.dirname(HERE)
PROFILE = "SKHYNIX_P31_128G"
TREE_DIR = {"main": "main", "sepbit": "interval"}


def load(path):
    with open(path, encoding="utf-8") as f:
        return list(csv.DictReader((l for l in f if not l.startswith("#")), delimiter="\t"))


def make_tree(out, tree):
    """Copy the device sources and the replayer; apply the variant patch if any."""
    root = os.path.join(out, ".trees", TREE_DIR[tree])
    if os.path.isdir(os.path.join(root, "tools", "ftlsim")):
        return root
    tmp = root + ".tmp"
    shutil.rmtree(tmp, ignore_errors=True)
    for sub in (("kernel", "nvmevirt-dctag"), ("tools", "ftlsim")):
        shutil.copytree(os.path.join(REPO, *sub), os.path.join(tmp, *sub),
                        ignore=shutil.ignore_patterns("build-*", "*.o", "*.ko", "__pycache__"))
    if tree == "sepbit":
        patch = os.path.join(HERE, "variants", "interval.patch")
        with open(patch, "rb") as f:
            subprocess.run(["patch", "-s", "-p1"], cwd=tmp, stdin=f, check=True)
    os.rename(tmp, root)
    return root


def binary(root, tt):
    return os.path.join(root, "tools", "ftlsim", f"build-{PROFILE}-l{tt}", "ftlsim")


def build(root, tt):
    b = binary(root, tt)
    if not os.access(b, os.X_OK):
        r = subprocess.run(["make", "-s", f"SSD_PROFILE={PROFILE}", f"NVMEV_BLKS_PER_PLN={tt}"],
                           cwd=os.path.join(root, "tools", "ftlsim"),
                           stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True)
        if r.returncode or not os.access(b, os.X_OK):
            raise RuntimeError(f"build failed for {b}:\n{r.stdout[-2000:]}")
    return b


def run(row, bin_, traces, out):
    cell = os.path.join(out, row["cell"])
    if os.path.isfile(os.path.join(cell, "final.ftl")):
        return row["cell"], "skip", 0.0
    trace = os.path.join(traces, row["trace"])
    if not os.path.isfile(trace):
        return row["cell"], f"no trace: {trace}", 0.0
    os.makedirs(cell, exist_ok=True)
    for name, key in (("PC", "pool_bytes"), ("TT_LINES", "tt_lines"), ("ARGS", "args"), ("TRACE", "trace")):
        with open(os.path.join(cell, name), "w") as f:
            f.write(row[key] + "\n")
    cmd = [bin_, "--trace", trace, "--out", cell]
    if row["cuts"]:
        cmd += ["--dump-at", row["cuts"]]
    cmd += [f"ns_logical_size={row['as_bytes']}", f"lc_capacity={row['lc_bytes']}",
            f"phys_pool_size={row['pool_bytes']}"] + row["args"].split()
    t0 = time.time()
    with open(os.path.join(cell, "run.log"), "w") as log:
        rc = subprocess.run(cmd, stdout=log, stderr=subprocess.STDOUT).returncode
    dt = time.time() - t0
    with open(os.path.join(cell, "time"), "w") as f:
        f.write(f"wall={dt:.2f} s rc={rc}\n")
    return row["cell"], "ok" if rc == 0 else f"rc={rc}", dt


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--cells", default=os.path.join(HERE, "cells.tsv"))
    ap.add_argument("--traces", help="directory holding the trace bundle")
    ap.add_argument("--out", help="directory to write the cells into")
    ap.add_argument("--only", help="replay only the cells whose path matches this regular expression")
    ap.add_argument("--float", dest="flt", help="replay only the cells behind one float, e.g. fig6 or tab3")
    ap.add_argument("--jobs", type=int, default=min(os.cpu_count() or 1, 8),
                    help="cells in parallel (a 64 GiB-device cell needs about 2 GiB of memory)")
    ap.add_argument("--list", action="store_true", help="print the selected cells and exit")
    a = ap.parse_args()

    rows = load(a.cells)
    if a.only:
        rx = re.compile(a.only)
        rows = [r for r in rows if rx.search(r["cell"])]
    if a.flt:
        rows = [r for r in rows if a.flt.lower() in r.get("floats", "").lower().split(",")]
    if a.list:
        for r in rows:
            print(r["cell"], r["tree"], r["tt_lines"], r["trace"], r["args"], sep="\t")
        print(f"{len(rows)} cells", file=sys.stderr)
        return 0
    if not a.traces or not a.out:
        ap.error("--traces and --out are required")
    out = os.path.abspath(a.out)
    os.makedirs(out, exist_ok=True)

    todo = [r for r in rows if not os.path.isfile(os.path.join(out, r["cell"], "final.ftl"))]
    print(f"{len(rows)} cells selected, {len(rows) - len(todo)} already done", flush=True)
    roots = {t: make_tree(out, t) for t in sorted({r["tree"] for r in todo})}
    builds = sorted({(r["tree"], r["tt_lines"]) for r in todo})
    print(f"building {len(builds)} ftlsim binaries", flush=True)
    with cf.ThreadPoolExecutor(max_workers=a.jobs) as ex:
        bins = dict(zip(builds, ex.map(lambda b: build(roots[b[0]], b[1]), builds)))

    bad, t0 = [], time.time()
    with cf.ThreadPoolExecutor(max_workers=a.jobs) as ex:
        futs = [ex.submit(run, r, bins[(r["tree"], r["tt_lines"])], a.traces, out) for r in todo]
        for i, f in enumerate(cf.as_completed(futs), 1):
            cell, status, dt = f.result()
            if status not in ("ok", "skip"):
                bad.append((cell, status))
            print(f"[{i}/{len(todo)}] {status:>8} {dt:7.1f}s  {cell}", flush=True)
    print(f"done in {time.time() - t0:.0f} s; {len(bad)} cells did not exit 0")
    for cell, status in bad:
        print(f"  {status}  {cell}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
