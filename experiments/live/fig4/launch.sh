#!/bin/bash
# One live cell of Figure 4 (panels a, b, d, e) at the paper's coordinate.
#
#   OUT=<dir> DSM=nodiscard|discard ARM=vanilla|dctag ./launch.sh <label>
#
# Two tenants share one XFS on the emulated device: a RocksDB database (fill, then
# rate-limited overwrite in the foreground) and eight Kafka topics under time
# retention (fill, then a fixed-rate background churn).  The Kafka background is
# capped below the rate the vanilla arm can sustain, so both arms carry the same
# background and the foreground throughput is a readable outcome.
#
# Every coordinate below is the paper's unless it is set in the environment; the
# cell records the values it ran with in <label>.coord.  Machine-specific values
# (reserved memory, device CPUs, tool paths) come from DCTAG_MACHINE
# (default /srv/dctag/machine.env) or from the environment.
set -u
D=$(cd "$(dirname "$0")" && pwd)
REPO=$(cd "$D/../../.." && pwd)
M=${DCTAG_MACHINE:-/srv/dctag/machine.env}
[ -r "$M" ] && . "$M"

export OUT=${OUT:-${DCTAG_LIVE:-$HOME/dctag-live}} DSM=${DSM:-nodiscard} ARM=${ARM:-vanilla}
export MEMMAP_START=${MEMMAP_START:-} MEMMAP_SIZE=${MEMMAP_SIZE:-} NVMEV_CPUS=${NVMEV_CPUS:-} \
       KAFKA=${KAFKA:-} DB_BENCH=${DB_BENCH:-} XFS_KO=${XFS_KO:-} \
       NVMEV_KO=${NVMEV_KO:-$REPO/kernel/nvmevirt-dctag/nvmev.ko} TRACESTAT=$REPO/tools/ftlsim/tracestat.py

# device: 64 GiB pool, 60 GiB logical capacity (plus 128 KiB, see reload_arm.sh), unit S = 32 MiB
# (2048 lines of 8208 pages), promotion gate 75
export PC_G=${PC_G:-64} LC_G=${LC_G:-60} PGS_PER_LINE=${PGS_PER_LINE:-8208} TT_LINES=${TT_LINES:-2048} \
       PROMOTE_PM=${PROMOTE_PM:-75} TRACE_MB=${TRACE_MB:-2048}
# filesystem: 60 GiB, 4 AGs, log pinned for both arms
export FS_BLKS=${FS_BLKS:-15728640} AGCOUNT=${AGCOUNT:-4} LOG_BLKS=${LOG_BLKS:-32768}
# Kafka: 8 topics, 1000 s retention, 24 GiB live set, 160 GiB churn at 24 MiB/s in total
export NR_TOPICS=${NR_TOPICS:-8} RETENTION_MS=${RETENTION_MS:-1000000} RET_CHECK_MS=${RET_CHECK_MS:-10000} \
       SEG_BYTES=${SEG_BYTES:-268435456} SEG_DELETE_DELAY_MS=${SEG_DELETE_DELAY_MS:-1000} \
       MSG_BYTES=${MSG_BYTES:-1024} PRODUCE_MBPS=${PRODUCE_MBPS:-24} FILL_G=${FILL_G:-24} CHURN_G=${CHURN_G:-160}
# RocksDB: 28 M keys of 1 KiB, overwrite at 32 MiB/s with 4 threads
export RD_NUM=${RD_NUM:-28000000} RD_VALUE=${RD_VALUE:-1024} RD_THREADS=${RD_THREADS:-4} RD_RATE_MB=${RD_RATE_MB:-32} \
       RD_PENDING_SOFT_MB=${RD_PENDING_SOFT_MB:-2048} RD_PENDING_HARD_MB=${RD_PENDING_HARD_MB:-4096} \
       RD_OW_MB=${RD_OW_MB:-102400}
# the measurement window opens one pool's worth (64 GiB) of host writes after both live sets exist
export WARMUP_PGS=${WARMUP_PGS:-$(( 64 * 262144 ))} STALL_S=${STALL_S:-180}

mkdir -p "$OUT" || exit 2
exec "$D/run.sh" "${1:?usage: launch.sh <label>}"
