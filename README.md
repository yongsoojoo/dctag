# DCTAG: Embedding Death-Cohort Identity in Unused LBA Bits

Artifact for the FAST '27 paper of the same title. DCTAG carries a death-cohort
identity from the filesystem to the SSD as an 8-bit tag in unused high bits of
the logical block address; the device strips the tag before its address lookup
and uses it to choose where a write goes.

## 1. Claims

| claim | paper | step | expected agreement |
|---|---|---|---|
| The tag needs no change outside the filesystem and the device | 3.3, 3.5 | 4.3 | the smoke test passes on an unmodified 6.14 block layer |
| What the tag must carry: per-workload write amplification of each policy | Figure 3, Table 3 | 5.1.1 | exact (deterministic) |
| The deletion contract changes the outcome | Figure 5; Figure 4 c, f | 5.1.1 | exact |
| Below and above the cohort count | Figure 6 | 5.1.1 | exact |
| Sensitivity to unit size and occupancy | Figure 7 | 5.1.1 | exact |
| What a wrong declaration costs | Figure 8 | 5.1.1 | exact |
| Tag boundaries among contiguous writes | Section 4.8 | 5.1.2 | exact |
| Two tenants on one device, live | Figure 4 a, b, d, e | 5.2.2 | direction and ordering: under both contracts, DCTAG's write amplification (W) lower and RocksDB throughput higher than vanilla's; magnitudes depend on the machine |
| Host-side cost | Figure 9 | 5.2.3 | data paths within run-to-run spread; on the metadata path in RAM, CPU time above vanilla's by more than its spread; the metadata path's wall-clock difference depends on the machine |

## 2. Requirements

| steps | need |
|---|---|
| 4.1, 4.2, 5.1 (replay and figures) | x86-64 Linux with `gcc`, `make`, `zstd` and Python 3 with `matplotlib` and `fonttools`; no root |
| 4.3 (smoke test), 5.2.3 (Figure 9) | root and the Linux 6.14 kernel of 3.2 |
| 5.2.2 (Figure 4) | the same, plus memory reserved at boot so that about 54 GiB is left to the kernel, four isolated CPUs of which the device uses two (3.2), Kafka 4.3.1 with Java 21, `db_bench`, and `sudo` that does not ask for a password |

The machine prepared for the evaluation has all of it.

## 3. Setup

### 3.1 Repository and traces

```
git clone https://github.com/yongsoojoo/dctag
```

The traces (288 files, 12.0 GiB) are one archive, `dctag-traces.tar.zst`
(1.6 GiB), at https://doi.org/10.5281/zenodo.25215687:

```
zstd -dc dctag-traces.tar.zst | tar -x       # creates dctag-traces/
```

The blocks below use three variables; set them in every new shell (the values
shown are those of the machine prepared for the evaluation):

```
export REPO=$HOME/dctag              # the clone
export TRACES=/srv/dctag/traces      # the dctag-traces/ directory
export WORK=$HOME/dctag-work         # where the steps write (a directory of your own)
```

### 3.2 Machine (for 4.3 and 5.2)

The machine prepared for the evaluation is already set up. On another machine
(x86-64 Ubuntu with Secure Boot off; checked on Ubuntu 26.04), do the
following once.

**Packages.** The first line is all that 4.1, 4.2 and 5.1 need.

```
sudo apt install build-essential zstd curl python3-matplotlib python3-fonttools
sudo apt install xfsprogs dmsetup flex bison bc libssl-dev libelf-dev debhelper rsync cpio kmod
sudo apt install openjdk-21-jdk-headless gcc-14 g++-14 libgflags-dev libsnappy-dev zlib1g-dev libbz2-dev liblz4-dev libzstd-dev
```

**Kernel.** Linux 6.14 with `kernel/config-6.14.0-dctag-paper`, the
configuration of the machines this artifact was checked on (XFS as a module,
module signatures not enforced). The build takes about 25 minutes on 20 cores.

```
mkdir -p $WORK/kernel && cd $WORK/kernel
curl -O https://cdn.kernel.org/pub/linux/kernel/v6.x/linux-6.14.tar.xz
echo "a294b683e7b161bb0517bb32ec7ed1d2ea7603dfbabad135170ed12d00c47670  linux-6.14.tar.xz" | sha256sum -c
tar xf linux-6.14.tar.xz && cd linux-6.14
cp $REPO/kernel/config-6.14.0-dctag-paper .config
make olddefconfig
make -j$(nproc) bindeb-pkg
sudo dpkg -i ../linux-image-6.14.0-dctag-paper_*.deb ../linux-headers-6.14.0-dctag-paper_*.deb
```

**Boot parameters.** Reserve memory for the emulated device and isolate CPUs
for its threads: add `memmap=<size>$<start> isolcpus=<cpus>` to
`GRUB_CMDLINE_LINUX` in `/etc/default/grub` (where `$` is written `\\\$`),
run `sudo update-grub`, and boot the 6.14 kernel (under *Advanced options* in
the GRUB menu if a newer kernel is the default). The `<size>` bytes from
`<start>` must lie in one `System RAM` range of `/proc/iomem`;
the NVMeVirt README in `kernel/nvmevirt-dctag/` has the details (its other
instructions do not apply to this copy). The device needs a `<size>`
of at least 64 GiB plus 1 MiB, but for 5.2.2 choose `<size>` so that about
54 GiB is left to the kernel (`free -g` prints a total of 53 or 54 on the
machines checked), and keep the kernel's default writeback settings: the size
of the page cache changes when the two tenants' writes reach the device, and
with 64 GiB plus 1 MiB reserved on a machine of the same size the Kafka
producers timed out. Isolate four CPUs and give two of them to the device
(`NVMEV_CPUS` below). The machine prepared for the evaluation boots with
`memmap=136G$0xE00000000 isolcpus=16-19`. After the reboot, `uname -r` prints
`6.14.0-dctag-paper`.

**Kafka and `db_bench`.** Unpack the Kafka binary release, and build `db_bench`
as `tools/rocksdb-dctag/README.md` describes:

```
curl -O https://archive.apache.org/dist/kafka/4.3.1/kafka_2.13-4.3.1.tgz
tar xf kafka_2.13-4.3.1.tgz
```

**`machine.env`.** The scripts of the live runs read the machine's values from
`/srv/dctag/machine.env` (or the file `DCTAG_MACHINE` names) or from the
environment:

| variable | what |
|---|---|
| `MEMMAP_START`, `MEMMAP_SIZE` | the `<start>` and `<size>` of the `memmap=` above |
| `NVMEV_CPUS` | two of the isolated CPUs, for the device's threads |
| `KAFKA` | the unpacked `kafka_2.13-4.3.1` directory |
| `DB_BENCH` | the `db_bench` built above |
| `XFS_KO` | the `xfs-nobtf.ko` that step 4.3 builds (also set in the blocks of 5.2) |

The machine prepared for the evaluation has:

```
MEMMAP_START=0xE00000000
MEMMAP_SIZE=136G
NVMEV_CPUS=16,17
KAFKA=/opt/dctag/kafka_2.13-4.3.1
DB_BENCH=/opt/dctag/rocksdb-9.9.3/db_bench
```

## 4. Getting Started Instructions (about 15 minutes)

Steps 4.1 and 4.2 are a small sample of 5.1, and step 4.3 of 5.2; the later
steps use what these build.

### 4.1 Draw the figures from the committed data

```
cd $REPO/figures
./make-figures.sh
```

Figures 3 to 9 appear in `figures/out/`, drawn from the values in
`figures/*.tsv` that were extracted from the paper's runs; the paper's figures
are in `figures/reference/`.

### 4.2 Run three replays and compare them with the paper's

A replay is one run of the trace replayer, `ftlsim`, over a captured trace (the
scripts, file names and outputs call it a *cell*); these three are the Kafka
row of Table 3 (vanilla, the interval policy, DCTAG). First build the replayer:

```
cd $REPO/tools/ftlsim
make            # builds build-SKHYNIX_P31_128G-l256/ftlsim
make drift      # checks the replayer's copies of the device structs
```

`make drift` prints `check-drift: OK`. Then run the three replays into
`$WORK/cells` and compare them with the reference dumps in `expected/`
(under a minute):

```
cd $REPO/experiments
./replay.py  --traces $TRACES --out $WORK/cells --only 'kafka-replay/grid'
./compare.py ../expected $WORK/cells --only 'kafka-replay/grid' -v
```

Each replay dumps the device's counters at the start of its measurement and at
the end of the trace (`at<N>.ftl` and `final.ftl` in
`$WORK/cells/kafka-replay/grid/<cell>/`). `compare.py` checks every field
of these dumps against the paper's and prints one `PASS` line per replay, then
`cells: 3 PASS, 0 FAIL, 0 MISSING of 3` (and one field the reference dumps
lack; see *6. Notes*).

### 4.3 Build the patched XFS module and run the smoke test

```
# a pristine Linux 6.14 fs/xfs, patched
mkdir -p $WORK/xfs && cd $WORK/xfs
curl -O https://cdn.kernel.org/pub/linux/kernel/v6.x/linux-6.14.tar.xz
echo "a294b683e7b161bb0517bb32ec7ed1d2ea7603dfbabad135170ed12d00c47670  linux-6.14.tar.xz" | sha256sum -c
tar xf linux-6.14.tar.xz linux-6.14/fs/xfs
cd linux-6.14/fs/xfs && patch -p1 < $REPO/kernel/xfs-dctag/patches/xfs-dctag.patch

TREE=$PWD $REPO/kernel/xfs-dctag/build.sh          # builds xfs.ko and xfs-nobtf.ko
sudo TREE=$PWD $REPO/kernel/xfs-dctag/smoke.sh     # prints PASS/FAIL per check
```

The smoke test mounts the patched XFS on a device-mapper stack that strips the
tags as the SSD would, without the emulated device, and checks the mount-time
geometry negotiation, the tag on data and metadata writes, and that a mount
without `-o dctag` leaves DCTAG off. It ends with
`== smoke: PASS=24 FAIL=0 ==`. It
replaces the loaded `xfs` module with the built one and refuses to run if
`/mnt/dctag` is in use. The live runs (5.2) load the built
`$WORK/xfs/linux-6.14/fs/xfs/xfs-nobtf.ko`.

## 5. Detailed Instructions

### 5.1 From the traces to the figures and tables (no root)

#### 5.1.1 All 727 replays (about 75 minutes)

```
cd $REPO/experiments
(cd $TRACES && sha256sum -c) < traces.sha256      # all 288 OK
./replay.py  --traces $TRACES --out $WORK/cells   # all replays; --float fig6 or --only REGEX for a part
./compare.py ../expected $WORK/cells
DCTAG_CELLS=$WORK/cells ../figures/make-figures.sh --from-cells
```

`replay.py` runs the 727 replays listed in `cells.tsv`, eight at a time (each
needs up to 2 GiB of memory); it skips finished ones (the three of 4.2 among
them), so it can be interrupted.
`compare.py` checks every field of every dump against `expected/` with no
tolerance, since the replayer is deterministic, and ends with
`cells: 727 PASS, 0 FAIL, 0 MISSING of 727`. The last command extracts the
figures' data and Table 3 (`figures/t1-region.tex`) again from `$WORK/cells` and
redraws the figures into `figures/out/`; the extracted files equal the
committed ones (`git status` shows no change).

#### 5.1.2 Section 4.8 counts (under a minute)

```
cd $REPO/tools/ftlsim
./tracestat.py --adjacent 24 $TRACES/mixgraph-full-v2/mixf2.trace         # RocksDB: 2395881 / 14
./tracestat.py --adjacent 24 $TRACES/merge-count/kafka-mdct.trace         # Kafka:   160650 / 49
./tracestat.py --adjacent 21 $TRACES/merge-count/varmail-blktrace.trace   # varmail:  31734 / 16
```

Each prints the consecutive writes that are contiguous in the key domain
(`adjacent`) and those among them whose tags differ (`adjacent_tagdiff`).

#### 5.1.3 Regenerate the derived traces (optional, about 10 minutes)

Of the 288 traces, 22 are captures; the others are rewritten from them by four
tools in `tools/ftlsim/` (`experiments/trace-provenance.md` says how each trace
was made). This regenerates four families of the rewritten traces from the
captures and checks them against `traces.sha256` (about 7 GiB of memory and
4 GiB of disk):

```
$REPO/experiments/derive.sh $TRACES $WORK/derived     # ends with: checked 87, failed 0
```

### 5.2 From the patched kernel to the live results (root, Linux 6.14)

#### 5.2.1 Build the device

The live runs need `sudo`, the machine set up as in 3.2, and an otherwise idle
machine. Build the device module once; the run scripts load it themselves:

```
cd $REPO/kernel/nvmevirt-dctag
make SSD_PROFILE=SKHYNIX_P31_128G NVMEV_BLKS_PER_PLN=2048
```

#### 5.2.2 Figure 4 a, b, d, e (about 11 hours, more if a run is repeated)

Each live run puts RocksDB and eight Kafka topics on one XFS on the emulated
device, runs them for a fixed amount of application work (about 2 h 45 min),
and captures the device's trace. One repetition of the figure is four such
runs: vanilla and DCTAG under each of the two deletion contracts (the scripts
and file names call a live run a *cell*).

```
cd $REPO/experiments/live/fig4
export XFS_KO=$WORK/xfs/linux-6.14/fs/xfs/xfs-nobtf.ko
OUT=$WORK/live ./chain.sh mts-van:nodiscard:vanilla mts:nodiscard:dctag \
                          mtd-van:discard:vanilla mtd:discard:dctag
./extract.py $WORK/live mts-van mts mtd-van mtd
```

Run `chain.sh` in `tmux` or `screen`. Each run unmounts `/mnt/dctag`, reloads
the `xfs` and `nvmev` modules and formats the emulated device (found by its
NVMeVirt model name; nothing is formatted unless there is exactly one), and
calls `sudo` at its start and end. `$WORK/live/<label>.console` shows a run's
progress, and `$WORK/live/chain.log` has a line for each attempt, ending in
`GATE PASS` (the run passed the validity checks of `gate.py`; see *6. Notes*)
or the reason it did not pass.

The two tenants keep the file system nearly full, and their transient peaks
add up: RocksDB writes a compaction's output before it deletes the inputs, and
the eight Kafka topics roll and delete their 256 MiB segments almost together.
Now and then such a peak exceeds the file system's free space: Kafka and
RocksDB get `No space left on device` while the device refuses nothing
(`enospc_count 0` in `<label>.post.capadv`), the broker stops, and the run
fails its validity checks. In our 20 live runs on two machines with this
version, this happened in 4 of the 12 `discard` runs (3 of 7 on one machine,
1 of 5 on the other) and in none of the 8 `nodiscard` runs; the paper's
`discard` runs passed with as little as 332 KiB free (sampled once a second).
`chain.sh` runs it again under the same label, at most three times
(`ENOSPC_RETRIES`), and keeps the failed attempt in
`$WORK/live/<label>.enospc<n>/`; each rerun adds about 2 h 45 min.
A run that fails for another reason, or that was interrupted, is not
repeated: run `chain.sh` again for it under a new label (for example
`mtd-2:discard:dctag`) and give that label to `extract.py`. `extract.py` prints
W, the RocksDB throughput and the occupancy of each run in the format of
`figures/live.tsv`, which holds the paper's three repetitions of each
configuration.

#### 5.2.3 Figure 9 (about 20 minutes)

```
sudo umount /mnt/dctag; sudo rmmod nvmev     # only when no Figure 4 run is in progress
cd $REPO/experiments/live/fig9
OUT=$WORK/live XFS_KO=$WORK/xfs/linux-6.14/fs/xfs/xfs-nobtf.ko ./run.sh
```

`run.sh` measures the cost of the host patch without the device. It loads
`XFS_KO` (which needs every XFS filesystem unmounted) and runs each workload
five times with DCTAG enabled (`-o dctag`; `armed` in its output) and five
times without, alternating the two, on a tmpfs (`ram`) and on the root SSD
(`ssd`). It prints this run beside the paper's: for each path, the difference
between the DCTAG and the vanilla mounts in wall time and in CPU busy time,
each with its run-to-run spread.

## 6. Notes

- **Expected messages.** The replays' `run.log` files have `[err ]` lines from
  the channel timing model (`Need to increase array size`) and
  `ftlsim: WARNING cut ... crossed mid-record`; the reference dumps were written
  the same way. Without Helvetica Neue the figure scripts use another font.
- **Exit status 2.** The replay `supplementary/d-rho/cells/d60f-tt1920-dct-po6`
  fills the device (four writes refused) and ends with status 2; its dumps still
  match, and Figure 7(b) does not draw it.
- **`compare.py`** lists, without failing, fields only the new dumps have (added
  after the reference runs). Figures 7 and 8 redrawn from `$WORK/cells` can differ
  from those of 4.1 by a fraction of a pixel.
- **The interval policy** (Section 4.1) is SepBIT (Wang et al., FAST '22): its
  Algorithm 1 re-implemented in this FTL on an earlier version of the device
  sources, with no SepBIT code; `replay.py` applies
  `experiments/variants/interval.patch` to the replays whose `tree` column in
  `cells.tsv` is `sepbit`.
- **Figure 4 validity checks** (`gate.py`; a run that passes them prints
  `GATE PASS`): every Kafka record delivered at no less than 95% of its rate,
  RocksDB well below its own rate cap, no producer exception, and a trace that
  accounts for every page the device counted.
- **Figure 4 logical capacity** is the 60 GiB filesystem plus 128 KiB
  (`experiments/live/fig4/reload_arm.sh`): `mkfs.xfs` zeroes the device's last
  128 KiB, which are never freed under `nodiscard`. Without the margin a nearly
  full filesystem gets a write refused, as in the paper's `mts-r3` (in
  `expected/multitenant-s32/`, not in `figures/live.tsv`).
- **The varmail trace** of 5.1.2 is a blktrace capture of
  `kernel/xfs-dctag/attrib.sh`, converted by `tools/ftlsim/blktrace2rec.py`; the
  other captures were taken at the emulated device.

## 7. Repository layout

| path | what it is |
|---|---|
| `kernel/xfs-dctag/` | the host side: a patch against `fs/xfs` of Linux 6.14 (23 files, +667 -12), its build script and the smoke test |
| `kernel/ext4-dctag/` | the ext4 port of the host side (27 files, +964 -72; not evaluated in the paper) |
| `kernel/nvmevirt-dctag/` | the device side: a modified copy of NVMeVirt (base 61c90f7) with the tag strip, per-tag placement and the other changes its README lists |
| `kernel/config-6.14.0-dctag-paper` | the Linux 6.14 configuration of the machines this artifact was checked on |
| `tools/ftlsim/` | the trace replayer: the device's FTL sources compiled unmodified into a userspace program |
| `tools/rocksdb-dctag/`, `tools/midas-sim/` | the RocksDB and MiDAS-simulator patches of Section 4.1 |
| `experiments/` | the list of the 727 replays (`cells.tsv`), the scripts that run and compare them, and the scripts of the live runs |
| `expected/` | the reference dumps the paper's figures were drawn from |
| `figures/` | the figure generators, the data they draw, and the paper's figures (`figures/reference/`) |

## 8. License

GPL-2.0-only. `kernel/nvmevirt-dctag/` derives from NVMeVirt
(https://github.com/snu-csl/nvmevirt, GPL-2.0; S.-H. Kim et al., "NVMeVirt: A
Versatile Software-defined Virtual NVMe Device", USENIX FAST '23), and so does
`tools/ftlsim/`, which compiles its FTL sources; `kernel/nvmevirt-dctag/pqueue/`
is BSD-2-Clause. The XFS and ext4 patches derive from the Linux kernel
(GPL-2.0-only). The patches in `tools/rocksdb-dctag/` and `tools/midas-sim/` are
diffs against RocksDB (GPL-2.0 or Apache-2.0) and the MiDAS simulator (MIT);
their context lines remain under those projects' terms.
