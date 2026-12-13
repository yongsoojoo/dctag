#!/usr/bin/env python3
"""Create/delete churn spread over N leaf directories -- the axis-B write generator.

Every file is FILE_MB MiB, written through the page cache and fsync'ed, so the
block layer sees ordinary writeback bios.  Files are created round-robin over
the directories and each directory keeps a sliding window of KEEP files, so the
steady state is: create in dir i, delete the oldest in dir i.  The total
volume, not the resident set, is what the folding layer sees.

    attrib-churn.py ROOT NDIRS TOTAL_MB [--file-mb 1] [--keep 4] [--suffix S]
    attrib-churn.py ROOT NDIRS 0 --files N --file-kb 4 --fsync-every 100 --keep 0

--suffix appends S to every file name (".dc42" exercises the name tag).
--files N writes N files (TOTAL_MB ignored); --file-kb sizes them in KiB;
--fsync-every K fsyncs every K-th file instead of each; --keep 0 never deletes.
The run ends with os.sync() so a wall-clock measurement covers writeback.
"""
import argparse, os, sys

ap = argparse.ArgumentParser()
ap.add_argument("root"); ap.add_argument("ndirs", type=int); ap.add_argument("total_mb", type=int)
ap.add_argument("--file-mb", type=int, default=1)
ap.add_argument("--keep", type=int, default=4)
ap.add_argument("--suffix", default="")
ap.add_argument("--files", type=int, default=0)
ap.add_argument("--file-kb", type=int, default=0)
ap.add_argument("--fsync-every", type=int, default=1)
a = ap.parse_args()

fbytes = a.file_kb * 1024 if a.file_kb else a.file_mb << 20
buf = os.urandom(min(fbytes, 1 << 20)) * max(1, fbytes // (1 << 20))   # random once; content is irrelevant
buf = buf[:fbytes]
dirs = [os.path.join(a.root, f"d{i:03d}") for i in range(a.ndirs)]
for d in dirs:
    os.makedirs(d, exist_ok=True)
win = {d: [] for d in dirs}
nfiles = a.files if a.files else (a.total_mb << 20) // fbytes
for n in range(nfiles):
    d = dirs[n % a.ndirs]
    p = os.path.join(d, f"f{n:07d}{a.suffix}")
    fd = os.open(p, os.O_WRONLY | os.O_CREAT | os.O_TRUNC, 0o644)
    os.write(fd, buf)
    if a.fsync_every == 1 or (n + 1) % a.fsync_every == 0:
        os.fsync(fd)
    os.close(fd)
    if a.keep:
        win[d].append(p)
        if len(win[d]) > a.keep:
            os.unlink(win[d].pop(0))
os.sync()
print(f"churn: dirs={a.ndirs} files={nfiles} x {fbytes} B = {nfiles*fbytes>>20} MiB, fsync_every={a.fsync_every}, keep={a.keep or 'all'}")
