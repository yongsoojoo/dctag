# How the traces were made

The trace bundle (`experiments/traces.sha256`, 288 files) holds 22 captures and
266 traces derived from them. A trace is a sequence of 16-byte records
(`<QIB3x>`: start sector, sector count, opcode); the tag is the 8 bits above
bit `K+3` of the start sector (`tools/ftlsim/tracestat.py --tag-hist K`).

## Captures

Each capture is the command stream the emulated device received during a live
run, recorded by the device's trace hook (`/proc/nvmev/trace`). The Figure 4
live runs are captured the same way, and `experiments/live/fig4/run.sh` is a
working example of the whole procedure: load the device, make and mount the
filesystem, run the workload, save the trace and the device's counters.

Every capture accounts for every page the device counted: the WRITE pages of
the trace (`tracestat.py <trace>` prints `host_wr_pgs`) equal the
`host_wr_pgs` of the device's end-of-run dump, which is in
`experiments/captures/` (the Figure 4 captures' dumps are in
`expected/multitenant-s32/`).

All device captures ran with DCTAG enabled (`mount -o dctag`), XFS
with four allocation groups and a 32768-block log, and RocksDB with the
level-suffix patch switched on. `AS / PC / LC` are the device's address space, physical
pool and logical capacity; `line` is the placement-unit size in pages; `K` the
key width.

| capture | workload | contract | AS / PC / LC, line | K | write pages |
|---|---|---|---|---|---|
| `kafka-room-scout/capture-dctag/kdct.trace` | Kafka, 8 topics, time retention 480 s, 256 MiB segments; 48 GiB fill, then 96 GiB of 1 KiB records at 100 MiB/s | nodiscard | 64 / 64 / 60 GiB, 65568 | 24 | 38,331,759 |
| `discard-capture/kafka/kdisc.trace` | as `kdct` | discard | 64 / 64 / 60 GiB, 65568 | 24 | 38,331,701 |
| `discard-capture/k2r/k2disc.trace` | Kafka, two topics of 4 partitions, retention 240 s and 1920 s; 60 GiB fill, then 128 GiB of 1 KiB records at 16 MiB/s per topic | discard | 64 / 128 / 60 GiB, 131088 | 24 | 50,207,568 |
| `d60-recapture/d60f.trace` | RocksDB 9.9.3 `db_bench`: fillrandom 56 M keys x 1 KiB, then overwrite 24 GiB (4 threads, 32 MiB/s) | nodiscard | 64 / 128 / 60 GiB, 131088 | 24 | 259,222,601 |
| `discard-capture/rocksdb/ddisc.trace` | as `d60f` | discard | 64 / 128 / 60 GiB, 131088 | 24 | 260,314,936 |
| `mixgraph-full-v2/mixf2.trace` | RocksDB `db_bench`: fill 500 M keys (48 B key, 43 B value), then mixgraph 600 M operations per thread x 4 (get 0.83, put 0.14, seek 0.03) | nodiscard | 64 / 128 / 60 GiB, 131088 | 24 | 198,659,693 |
| `supplementary/b-mixdisc/traces/mixdisc.trace` | as `mixf2` | discard | 64 / 128 / 60 GiB, 131088 | 24 | 200,265,444 |
| `synth-singlefile-capture/synth1.trace` | one 48 GiB file written sequentially, then 96 GiB of fio random 16 KiB direct writes, zipf 1.1, 4 jobs x 16 MiB/s, seed 4242 | nodiscard | 64 / 128 / 60 GiB, 131088 | 24 | 37,782,425 |
| `varmail-stock-capture/vm2.trace` | filebench varmail, 320,000 files in one directory, preallocated | nodiscard | 8 / 128 / 7.5 GiB, 131088 | 21 | 7,858,370 |
| `varmail-stock-capture/vm3.trace` | filebench varmail variant with two directories | nodiscard | 8 / 128 / 7.5 GiB, 131088 | 21 | 7,912,378 |
| `supplementary/c-vmdisc/traces/vm2d.trace` | as `vm2` | discard | 8 / 128 / 7.5 GiB, 131088 | 21 | 7,898,254 |
| `supplementary/c-vmdisc/traces/vm3d.trace` | as `vm3` | discard | 8 / 128 / 7.5 GiB, 131088 | 21 | 7,866,110 |
| `multitenant/mt.trace.direct` | two tenants on one XFS: RocksDB fillrandom 28 M keys x 1 KiB, then overwrite 100 GiB (4 threads, 32 MiB/s); Kafka 8 topics, retention 240 s, 24 GiB fill, 160 GiB at 100 MiB/s | discard | 64 / 64 / 60 GiB, 65568 | 24 | 140,444,997 |
| `multitenant/mtn.trace.direct` | as `mt` | nodiscard | 64 / 64 / 60 GiB, 65568 | 24 | 121,476,518 |
| `multitenant-s32/mts.trace.direct`, `mts-r2`, `mts-r4` | the Figure 4 workload (`experiments/live/fig4`): as `mt`, Kafka retention 1000 s at 24 MiB/s | nodiscard | 64 / 64 / 60 GiB, 8208 | 24 | 234,502,356; 235,076,598; 231,309,875 |
| `multitenant-s32/mtd.trace.direct`, `mtd-r2`, `mtd-r3` | as `mts` | discard | 64 / 64 / 60 GiB, 8208 | 24 | 335,562,830; 333,543,851; 333,508,678 |
| `merge-count/kafka-mdct.trace` | as `kdct` (Section 4.8; README) | nodiscard | 64 / 64 / 60 GiB, 65568 | 24 | 38,332,712 |
| `merge-count/varmail-blktrace.trace` | blktrace of the varmail run with DCTAG enabled in `kernel/xfs-dctag/attrib.sh` (Section 4.8; README) | - | - | 21 | - |

## Derived traces

Four tools in `tools/ftlsim/` rewrite a trace without changing which pages it
writes (each checks that the WRITE page total is unchanged):

- `permute-trace.py` changes the order of records only: `--rate 1 --seed N`
  applies the reordering measured on the block layer, `--shuffle --seed N` a
  random shuffle; `--pin-dsm` keeps every DSM (discard) record in place.
- `remap-fstream.py --w K` maps the tags onto the three classes of the
  FStream-like "class" policy.
- `oracle-tag.py --w K --bins B` replaces each tag with the page's future
  death time, binned into `B` classes (the oracle bound).
- `mistag.py --w K --mode random|collide` writes a wrong declaration:
  `random --frac F --seed 7 --pick weighted` relabels a share `F` of the
  writes; `collide --from T1[,T2...] --to T` merges cohorts.

`experiments/derive.sh <traces> <out>` regenerates the four families marked
below (87 traces, one family per tool) and checks each against
`traces.sha256`. Directory names are those of the original experiments and only
identify the traces.

| family (`<traces>/...`) | traces | from | how | derive.sh |
|---|---|---|---|---|
| `kafka-replay/traces` | 4 | `kdct` | `permute-trace.py --rate 1 --seed 101/202/303`; `shuf`: `--shuffle --seed 1` | yes |
| `fstream-like/traces` | 12 | the captures (`*-hook`), `kafka-replay`, `synth-replay` | `remap-fstream.py --w 24` | yes |
| `oracle-envelope/traces` | 39 | `d60f`, `mixf2`, `synth1`, `vm2`, `vm3`, `ddisc` | `permute-trace.py --rate 1 --seed 101/202/303 --pin-dsm`, `shuf`: `--shuffle --seed 101 --pin-dsm`; `*-fk`: `oracle-tag.py --bins 6` (`vm2`, `vm3`: `--bins 4 --w 21`) | yes |
| `mistag/traces`, `traces-cf` | 8 + 24 | `d60f`, `kdct`, and their reordered copies (`r1-s*`) | `mistag.py --w 24`: `random --frac 0.01/0.05/0.20 --seed 7 --pick weighted`; `collide --from 88 --to 166` (`d60f`), `--from 26 --to 172` (`kdct`) | yes |
| `merge-ladder/traces`, `traces-cf` | 22 + 66 | as `mistag` | `mistag.py --w 24 --mode collide`, steps `d60f`: a1 199>163, a2 163,199>121, a3 163,199,121>166, a4 88,121,199,163>166, b1 88>166, b2 88,121>166, b3 88,121,199>166; `kdct`: k2..k8 merge 26,11,163,70,32,208,206 in turn onto 172; `random --frac 0.10/0.40/0.50/0.60/0.80 --seed 7 --pick weighted` | |
| `oracle/traces` | 9 (+ 2 in `src/`) | captures | `oracle-tag.py --w K --bins B`: B = 6 for the RocksDB and synthetic captures, 9 for Kafka, 4 for varmail (K 21); `src/` holds byte-identical copies of `d60f` and `ddisc` | |
| `shuf4242/traces` | 12 | captures | `permute-trace.py --shuffle` (its default seed, 4242); `*-fk`: `oracle-tag.py` with the `oracle` bins; `kdct-shuf4242-fs`: `remap-fstream.py --w 24` | |
| `synth-replay/envelope/traces` | 4 | `synth1` | `permute-trace.py --rate 1 --seed 101/202/303`; `shuf`: `--shuffle` (its default seed, 4242) | |
| `varmail-replay/traces` | 18 | `vm2`, `vm3` | `permute-trace.py --rate 1 --seed 101/202/303`, `shuf`: `--shuffle` (its default seed, 4242); `*-fs`: `remap-fstream.py --w 21` | |
| `s128-peer-envelope/traces` | 5 | `d60f` and its reordered copies in `oracle-envelope` | `remap-fstream.py --w 24` | |
| `supplementary/a-mixf2-peer/traces` | 6 | reordered copies of `mixf2` (`oracle-envelope`, `shuf4242`) | `remap-fstream.py --w 24` | |
| `supplementary/b-mixdisc/traces` | 8 | `mixdisc` | `permute-trace.py --rate 1 --seed 101/202/303 --pin-dsm`; `*-fk`: `oracle-tag.py --w 24 --bins 6`; `*-fs`: `remap-fstream.py --w 24` | |
| `supplementary/c-vmdisc/traces` | 16 | `vm2d`, `vm3d` | as `b-mixdisc`, `--w 21`, `--bins 4` | |
| `discard-capture/traces` | 3 | `ddisc`, `k2disc`, `kdisc` | `remap-fstream.py --w 24` | |
| `multitenant/traces` | 2 | `mt`, `mtn` | `remap-fstream.py --w 24` | |
| `fig4-live-replay/traces` | 6 | `mts*`, `mtd*` | `remap-fstream.py --w 24` | |
