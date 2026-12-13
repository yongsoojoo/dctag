# RocksDB level-suffix patch

The change to RocksDB that Section 4.1 describes ("we make RocksDB add a level
suffix to each SST filename"), as a patch against upstream
https://github.com/facebook/rocksdb at tag `v9.9.3`
(`14d3046a53dda588ef5887ee2c80e93104caf079`, 2024-12-04). The `db_bench` of
every RocksDB experiment in the paper (fill, mix, two tenants) was built from
this tree. It changes nothing in dctag itself. RocksDB is dual-licensed (GPL-2.0
or Apache-2.0); the patch's context lines remain under its terms.

- `rocksdb-9.9.3-dctag-suffix.patch` = `git diff v9.9.3`, verbatim
  (4 files, +78 -3; of the 78 added lines 46 are code, 29 comments, 3 blank):

  | file | + | - |
  |---|---|---|
  | `db/builder.cc` | 19 | 2 |
  | `db/compaction/compaction_job.cc` | 31 | 1 |
  | `file/filename.cc` | 16 | 0 |
  | `file/filename.h` | 12 | 0 |

- What it does: the two sites that create a table file -- `BuildTable()`
  (flush; also reached from WAL recovery and repair) and the compaction output
  (`OpenCompactionOutputFile` / `FinishCompactionOutputFile`) -- create the file
  as `<canonical>.dcl<level>` and rename it to its canonical name once it is
  synced and closed. `BuildTable()`'s failure path deletes whichever name the
  file has at that point; a failed rename is propagated as an I/O error.
  `DcTagLevelSuffix(int level)` in `file/filename.cc` builds the suffix
  (levels 0-9 map to `0`-`9`, anything else to `x`).
- What it does not touch: the filename parser (`ParseFileName`), directory
  enumeration, obsolete-file purge, recovery, MANIFEST, WAL, blob files,
  `SstFileWriter`, `db_bench`, the build files.
- Switch: environment variable `ROCKSDB_DCTAG`. On only when the value is
  exactly `1`; unset (the default) or any other value returns an empty suffix
  and the stock code path, so one binary serves both the DCTAG and the vanilla
  runs.
- `db_bench --version` of the paper's binary prints 9.9.3.
- Known limitation: a crash between create and rename leaves `NNNNNN.sst.dcl<N>`
  behind. From reading `db/db_impl/db_impl_files.cc` (unparsable names are
  skipped) such a file is presumably never reclaimed. Not tested.
- Naming: the paper's binary was built from this change under earlier internal
  identifier names; the identifiers and the environment variable were renamed
  for release, and nothing else differs.
- Paper: the filename class derived from this suffix is defined in Section 3.2.

Apply onto a fresh clone and build `db_bench` (on Ubuntu, the build needs
`sudo apt install gcc-14 g++-14 libgflags-dev libsnappy-dev zlib1g-dev libbz2-dev liblz4-dev libzstd-dev`):

```
git clone https://github.com/facebook/rocksdb && cd rocksdb
git checkout v9.9.3
git apply <this repository>/tools/rocksdb-dctag/rocksdb-9.9.3-dctag-suffix.patch
make CC=gcc-14 CXX=g++-14 LIB_MODE=static db_bench
```

This is RocksDB's default (debug-level, assertions on) build, with RocksDB
itself linked statically (`LIB_MODE=static`); the compression and gflags
libraries stay shared. On a current Ubuntu, GCC 15 does not
compile v9.9.3 (a header relies on `<cstdint>` being included indirectly), and
a GCC 13 `db_bench` does not link against the distribution's `libgflags`,
which is built with GCC 15; GCC 14 builds it unchanged.
