#!/bin/bash
# One live two-tenant cell: RocksDB and Kafka on ONE XFS on the emulated device.
# Called by launch.sh, which sets every coordinate; run.sh has no defaults of its own.
#
# Phases:
#   lap0  RocksDB fillrandom alone (compaction-bound).
#   fill  Kafka fill FILL_G at PRODUCE_MBPS.  RocksDB idles here; it has no
#         retention, so nothing changes on that side.
#   lap1  = end of the Kafka fill = both live sets established.  warm = lap1 + WARMUP_PGS.
#   churn Kafka CHURN_G and the RocksDB overwrite start together.  The window is cut
#         where the first tenant stops: the Kafka producers end first by design,
#         db_bench is then stopped, and post is snapshotted.
# The measurement window is warm -> post, on the host-write axis.
set -u
D=$(cd "$(dirname "$0")" && pwd)
LABEL=${1:?usage: run.sh <label>}
MP=/mnt/dctag; KDIR=$MP/kafka; DB=$MP/rocksdb/db

need() { eval "[ -n \"\${$1:-}\" ]" || { echo "run.sh: $1 is required and undeclared -- $2" >&2; exit 2; }; }
for v in OUT DSM ARM PC_G LC_G FS_BLKS AGCOUNT LOG_BLKS TRACE_MB PGS_PER_LINE TT_LINES PROMOTE_PM \
         NR_TOPICS RETENTION_MS RET_CHECK_MS SEG_BYTES SEG_DELETE_DELAY_MS MSG_BYTES FILL_G CHURN_G PRODUCE_MBPS \
         RD_NUM RD_VALUE RD_OW_MB RD_THREADS RD_RATE_MB RD_PENDING_SOFT_MB RD_PENDING_HARD_MB WARMUP_PGS; do
	need "$v" "cell coordinate (set by launch.sh)"
done
for v in MEMMAP_START MEMMAP_SIZE NVMEV_CPUS NVMEV_KO XFS_KO KAFKA DB_BENCH TRACESTAT; do
	need "$v" "machine value (machine.env or environment)"
done
: "${RD_JOBS:=4}" "${RD_SUBC:=2}" "${RD_SEED:=4242}" "${STALL_S:=180}"
# DSM is one variable for both arms: the device contract under which this cell runs.
# The post-check below is contract-aware.
case "$DSM" in discard|nodiscard) ;; *) echo "run.sh: DSM must be discard|nodiscard" >&2; exit 2 ;; esac
case "$ARM" in dctag|vanilla) ;; *) echo "run.sh: ARM must be dctag|vanilla" >&2; exit 2 ;; esac
OW_OPS=$(( RD_OW_MB * 1048576 / RD_VALUE ))

log(){ echo "[$(date +%H:%M:%S)] $*" | tee -a "$OUT/$LABEL.console"; }
void(){ log "VOID $LABEL: $*"; echo "$LABEL: $*" >> "$OUT/VOID.txt"; cleanup; exit 1; }
snap(){ cat /proc/nvmev/ftl > "$1.ftl" 2>/dev/null; cat /proc/nvmev/capadv > "$1.capadv" 2>/dev/null; }
ctr(){ sed -n "s/^$1: //p" "$2"; }
stallnote(){ [ -f "$OUT/$LABEL.stall" ] && echo " -- $(cat "$OUT/$LABEL.stall")"; }

BROKER_PID=""; DBB_PID=""; FROZEN=""
cleanup(){
	# thaw first: a process writing to a frozen filesystem cannot be stopped
	[ -n "$FROZEN" ] && { sudo fsfreeze -u "$MP" 2>/dev/null; FROZEN=""; }
	[ -n "$DBB_PID" ] && { kill "$DBB_PID" 2>/dev/null; wait "$DBB_PID" 2>/dev/null; }
	[ -n "$BROKER_PID" ] && { kill "$BROKER_PID" 2>/dev/null; wait "$BROKER_PID" 2>/dev/null; }
	kill "${SAMPLER:-}" "${WATCHDOG:-}" "${WARMER:-}" 2>/dev/null
}
trap cleanup EXIT

: > "$OUT/$LABEL.console"
for v in DSM ARM PC_G LC_G FS_BLKS AGCOUNT LOG_BLKS TRACE_MB PGS_PER_LINE TT_LINES PROMOTE_PM \
         NR_TOPICS RETENTION_MS RET_CHECK_MS SEG_BYTES SEG_DELETE_DELAY_MS MSG_BYTES FILL_G CHURN_G PRODUCE_MBPS \
         RD_NUM RD_VALUE RD_OW_MB RD_THREADS RD_RATE_MB RD_PENDING_SOFT_MB RD_PENDING_HARD_MB WARMUP_PGS STALL_S \
         RD_JOBS RD_SUBC RD_SEED MEMMAP_START MEMMAP_SIZE NVMEV_CPUS; do
	echo "$v=${!v}"
done > "$OUT/$LABEL.coord"
log "multi-tenant capture $LABEL -- arm=$ARM dsm=$DSM"
log "  device : PC=${PC_G}G LC=${LC_G}G pgs_per_line=$PGS_PER_LINE  warm=+$WARMUP_PGS pgs"
log "  kafka  : $NR_TOPICS topics x ${RETENTION_MS}ms (check ${RET_CHECK_MS}ms) seg $SEG_BYTES B; fill ${FILL_G}G churn ${CHURN_G}G @${PRODUCE_MBPS}MiB/s"
log "  rocksdb: num=$RD_NUM x ${RD_VALUE}B; churn ${RD_OW_MB}MiB ($OW_OPS ops @${RD_THREADS}T, ${RD_RATE_MB}MiB/s)"

# ---- pre-flight: no broker, JVM or db_bench left from an earlier cell ----
ss -lnt 2>/dev/null | grep -q ':9092 ' && void "port 9092 already bound -- a previous broker is alive"
STALE=$(pgrep -f 'org\.apache\.kafka' | tr '\n' ' '); [ -n "$STALE" ] && void "kafka processes still running (pids: $STALE)"
pgrep -x db_bench >/dev/null && void "a db_bench is still running"

# ---- cell establishment ----
sudo env DSM="$DSM" PC_G="$PC_G" LC_G="$LC_G" FS_BLKS="$FS_BLKS" AGCOUNT="$AGCOUNT" \
    LOG_BLKS="$LOG_BLKS" TRACE_MB="$TRACE_MB" PGS_PER_LINE="$PGS_PER_LINE" TT_LINES="$TT_LINES" PROMOTE_PM="$PROMOTE_PM" \
    MEMMAP_START="$MEMMAP_START" MEMMAP_SIZE="$MEMMAP_SIZE" NVMEV_CPUS="$NVMEV_CPUS" NVMEV_KO="$NVMEV_KO" XFS_KO="$XFS_KO" \
    "$D/reload_arm.sh" "$ARM" 2>&1 | tee "$OUT/$LABEL.cell.txt"
[ "${PIPESTATUS[0]}" -eq 0 ] || void "cell establishment failed"
mkdir -p "$KDIR" "$DB" || void "cannot create tenant directories"
log "  modules: xfs srcversion=$(cat /sys/module/xfs/srcversion) nvmev srcversion=$(cat /sys/module/nvmev/srcversion)"
snap "$OUT/$LABEL.base"; cat /proc/nvmev/trace_stat > "$OUT/$LABEL.trace_stat.base"
"$D/sample.sh" "$OUT/$LABEL.traj.tsv" >/dev/null 2>&1 & SAMPLER=$!

watchdog(){ local last=-1 same=0 h
	while :; do sleep 15
		h=$(sed -n 's/^host_wr_pgs: //p' /proc/nvmev/ftl 2>/dev/null) || continue; [ -z "$h" ] && continue
		if [ "$h" = "$last" ]; then same=$((same + 15)); else same=0; last=$h; fi
		if [ "$same" -ge "$STALL_S" ]; then
			echo "host_wr frozen at $h pgs for ${same}s" > "$OUT/$LABEL.stall"
			pkill -f ProducerPerformance 2>/dev/null; pkill -x db_bench 2>/dev/null; return
		fi
	done; }
watchdog & WATCHDOG=$!

# ---- RocksDB common flags ----
COMMON="--db=$DB --num=$RD_NUM --value_size=$RD_VALUE --compression_type=none --histogram=1 --stats_interval_seconds=10 \
 --max_background_jobs=$RD_JOBS --subcompactions=$RD_SUBC --seed=$RD_SEED \
 --soft_pending_compaction_bytes_limit=$(( RD_PENDING_SOFT_MB * 1048576 )) \
 --hard_pending_compaction_bytes_limit=$(( RD_PENDING_HARD_MB * 1048576 ))"
# exec, so that the PID of a backgrounded call IS db_bench's and the cut can stop it.
# ROCKSDB_DCTAG=1 makes the patched db_bench name each new SST with its level suffix
# (tools/rocksdb-dctag); without the dctag mount option the suffix is inert, so both arms run it.
dbb(){ exec env ROCKSDB_DCTAG=1 bash -c "ulimit -n 65536; exec '$DB_BENCH' $COMMON $*"; }

# ---- lap0: RocksDB live set ----
log "lap0: rocksdb fillrandom start"
( dbb --use_existing_db=0 --threads=1 --benchmarks=fillrandom,waitforcompaction,stats,levelstats ) > "$OUT/$LABEL.fill.log" 2>&1
RC=$?; sync
{ [ "$RC" -ne 0 ] || grep -qi "no space left" "$OUT/$LABEL.fill.log"; } && void "rocksdb fill failed (rc=$RC)$(stallnote)"
grep -E '^fillrandom|^waitforcompaction' "$OUT/$LABEL.fill.log" | while read -r l; do log "    $l"; done
snap "$OUT/$LABEL.lap0"; log "lap0 boundary: host_wr=$(ctr host_wr_pgs "$OUT/$LABEL.lap0.ftl") pgs"

# ---- broker ----
CFG=$OUT/$LABEL.broker.properties
cat > "$CFG" <<CFGEOF
process.roles=broker,controller
node.id=1
controller.quorum.bootstrap.servers=localhost:9093
listeners=PLAINTEXT://:9092,CONTROLLER://:9093
advertised.listeners=PLAINTEXT://localhost:9092,CONTROLLER://localhost:9093
inter.broker.listener.name=PLAINTEXT
controller.listener.names=CONTROLLER
listener.security.protocol.map=CONTROLLER:PLAINTEXT,PLAINTEXT:PLAINTEXT
log.dirs=$KDIR
num.partitions=1
auto.create.topics.enable=false
offsets.topic.replication.factor=1
transaction.state.log.replication.factor=1
transaction.state.log.min.isr=1
share.coordinator.state.topic.replication.factor=1
share.coordinator.state.topic.min.isr=1
log.segment.bytes=$SEG_BYTES
log.retention.ms=$RETENTION_MS
log.retention.check.interval.ms=$RET_CHECK_MS
log.segment.delete.delay.ms=$SEG_DELETE_DELAY_MS
CFGEOF
# Kafka's own logs go next to the cell record, so the Kafka install can stay read-only.
export LOG_DIR="$OUT/$LABEL.kafka-logs"
CID=$("$KAFKA/bin/kafka-storage.sh" random-uuid) || void "kafka-storage random-uuid failed"
"$KAFKA/bin/kafka-storage.sh" format --config "$CFG" --cluster-id "$CID" --standalone > "$OUT/$LABEL.format.log" 2>&1 || void "kafka-storage format failed"
"$KAFKA/bin/kafka-server-start.sh" "$CFG" > "$OUT/$LABEL.broker.log" 2>&1 & BROKER_PID=$!
T0=$SECONDS   # each probe is capped, so a dead broker cannot stretch the 120 s
until timeout 10 "$KAFKA/bin/kafka-topics.sh" --bootstrap-server localhost:9092 --list >/dev/null 2>&1; do
	kill -0 "$BROKER_PID" 2>/dev/null || void "broker exited during start-up (see $LABEL.broker.log)"
	[ $(( SECONDS - T0 )) -ge 120 ] && void "broker did not come up in 120 s"
	sleep 2
done
for t in $(seq 1 "$NR_TOPICS"); do
	"$KAFKA/bin/kafka-topics.sh" --bootstrap-server localhost:9092 --create --topic "t$t" --partitions 1 --replication-factor 1 \
		--config "segment.bytes=$SEG_BYTES" --config "retention.ms=$RETENTION_MS" >> "$OUT/$LABEL.topics.log" 2>&1 || void "topic t$t creation failed"
done
log "broker up (cluster $CID), $NR_TOPICS topics"

produce() { # $1=GiB $2=phase; waits on each producer by PID
	local total_recs=$(( $1 * 1073741824 / MSG_BYTES )) per_topic t pids=() p rc=0
	per_topic=$(( total_recs / NR_TOPICS ))
	for t in $(seq 1 "$NR_TOPICS"); do
		"$KAFKA/bin/kafka-producer-perf-test.sh" --topic "t$t" --num-records "$per_topic" --record-size "$MSG_BYTES" \
			--throughput $(( PRODUCE_MBPS * 1048576 / MSG_BYTES / NR_TOPICS )) \
			--producer-props bootstrap.servers=localhost:9092 acks=1 >> "$OUT/$LABEL.$2.log" 2>&1 &
		pids+=($!)
	done
	for p in "${pids[@]}"; do wait "$p" || rc=1; done; return $rc
}

# ---- Kafka fill -> lap1 ----
log "kafka fill: ${FILL_G}G"
produce "$FILL_G" fill || void "kafka fill failed$(stallnote)"
sync; snap "$OUT/$LABEL.lap1"
H_LAP1=$(ctr host_wr_pgs "$OUT/$LABEL.lap1.ftl"); WARM_AT=$(( H_LAP1 + WARMUP_PGS ))
echo "host_wr_pgs=$H_LAP1 declared_warm_at=$WARM_AT warmup_pgs=$WARMUP_PGS" > "$OUT/$LABEL.lap1.at"
log "lap1 boundary (both live sets): host_wr=$H_LAP1 pgs; window opens at $WARM_AT"
( while :; do sleep 1; f=$(cat /proc/nvmev/ftl 2>/dev/null) || continue
	hw=$(sed -n 's/^host_wr_pgs: //p' <<<"$f"); [ -n "$hw" ] || continue
	if [ "$hw" -ge "$WARM_AT" ]; then printf '%s\n' "$f" > "$OUT/$LABEL.warm.ftl"; cat /proc/nvmev/capadv > "$OUT/$LABEL.warm.capadv"
		echo "host_wr_pgs=$hw declared_warm_at=$WARM_AT" > "$OUT/$LABEL.warm.at"; break; fi
  done ) & WARMER=$!

# ---- churn: both tenants together; cut at the first to stop ----
log "churn: kafka ${CHURN_G}G + rocksdb overwrite $(( OW_OPS / RD_THREADS )) writes/thread x ${RD_THREADS}T"
dbb --use_existing_db=1 --threads=$RD_THREADS --writes=$(( OW_OPS / RD_THREADS )) \
    --benchmark_write_rate_limit=$(( RD_RATE_MB * 1048576 )) --benchmarks=overwrite,waitforcompaction,stats,levelstats \
    > "$OUT/$LABEL.ow.log" 2>&1 & DBB_PID=$!
produce "$CHURN_G" churn; KRC=$?
if kill -0 "$DBB_PID" 2>/dev/null; then
	CUT="kafka-end (rocksdb still running)"; kill -TERM "$DBB_PID"; wait "$DBB_PID" 2>/dev/null; DBB_PID=""
	sleep 1; pgrep -x db_bench >/dev/null && void "db_bench survived the cut"
else
	wait "$DBB_PID" 2>/dev/null; DBB_PID=""; CUT="rocksdb-end (kafka ended too)"
fi
# The broker stays up and keeps writing (its metadata log), so the filesystem is frozen from
# the post snapshot to the end of the trace drain: no write reaches the device between the two.
sync; sleep 3
sudo fsfreeze -f "$MP" || void "fsfreeze -f $MP failed"; FROZEN=1
snap "$OUT/$LABEL.post"
echo "$CUT" > "$OUT/$LABEL.cut.at"; log "window cut at: $CUT  (kafka rc=$KRC)$(stallnote)"
grep " $MP " /proc/mounts > "$OUT/$LABEL.mounts"

# ---- trace drain first (the ring is freed on rmmod) ----
cat /proc/nvmev/trace_stat > "$OUT/$LABEL.trace_stat"; cat /proc/nvmev/trace > "$OUT/$LABEL.trace"
H_DRAIN=$(sed -n 's/^host_wr_pgs: //p' /proc/nvmev/ftl)
sudo fsfreeze -u "$MP" || void "fsfreeze -u $MP failed"; FROZEN=""
DROPPED=$(sed -n 's/^dropped //p' "$OUT/$LABEL.trace_stat")
log "trace drained: $(sed -n 's/^records //p' "$OUT/$LABEL.trace_stat") records, $(stat -c %s "$OUT/$LABEL.trace") B, dropped=$DROPPED"
log "filesystem frozen from the post snapshot to the end of the drain: host_wr_pgs $(ctr host_wr_pgs "$OUT/$LABEL.post.ftl") -> $H_DRAIN"
[ "$DROPPED" = 0 ] || void "trace ring overflowed (dropped=$DROPPED)"
[ "$H_DRAIN" = "$(ctr host_wr_pgs "$OUT/$LABEL.post.ftl")" ] || void "the device was written while the filesystem was frozen"

# ---- DSM post-check: the realized contract, from the mount options and the device counters ----
DSMP=$(ctr dsm_trim_pgs "$OUT/$LABEL.post.ftl"); DSMR=$(sed -n 's/^dsm_ranges //p' "$OUT/$LABEL.post.capadv")
MNTOPTS=,$(awk -v mp="$MP" '$2==mp{print $4}' /proc/mounts),
log "dsm contract=$DSM  dsm_trim_pgs=$DSMP dsm_ranges=${DSMR:-?}  mount=$MNTOPTS"
case "$DSM" in
  discard)   { [ "${DSMP:-0}" -gt 0 ] && case "$MNTOPTS" in *,discard,*) true;; *) false;; esac; } || void "discard contract declared but dsm_trim_pgs=$DSMP / mount=$MNTOPTS" ;;
  nodiscard) { [ "${DSMP:-x}" = 0 ] && [ "${DSMR:-x}" = 0 ] && case "$MNTOPTS" in *,discard,*) false;; *) true;; esac; } || void "nodiscard contract declared but dsm_trim_pgs=$DSMP dsm_ranges=$DSMR / mount=$MNTOPTS" ;;
esac
[ -s "$OUT/$LABEL.warm.ftl" ] || void "declared warm boundary $WARM_AT never crossed -- no window"

# ---- SST census + RocksDB LOG ----
find "$DB" -name '*.sst' -printf '%s\n' 2>/dev/null | sort -n > "$OUT/$LABEL.sstsizes.txt"
awk -v ppl="$(ctr pgs_per_line "$OUT/$LABEL.post.ftl")" '{a[NR]=$1} END{ if(NR==0){print "SST census: EMPTY"; exit}
  p50=a[int((NR+1)/2)]; S=ppl*4096; printf "SST census: n=%d p50=%.1f MiB max=%.1f MiB  =>  S/file = %.2f\n", NR, p50/2^20, a[NR]/2^20, S/p50 }' \
  "$OUT/$LABEL.sstsizes.txt" | while read -r l; do log "    $l"; done
cp "$DB/LOG" "$OUT/$LABEL.rocksdb.LOG" 2>/dev/null && gzip -f "$OUT/$LABEL.rocksdb.LOG"

# ---- O_DIRECT copy of the trace, trace identity, tag families ----
# Some distributions ship a dd whose iflag=direct reads fail; GNU dd is used when it is installed as gnudd.
DD=${DD:-$(command -v gnudd || echo dd)}
sync; "$DD" if="$OUT/$LABEL.trace" of="$OUT/$LABEL.trace.direct" iflag=direct bs=1M status=none
[ "$(stat -c %s "$OUT/$LABEL.trace.direct")" = "$(stat -c %s "$OUT/$LABEL.trace")" ] || void "O_DIRECT copy of the trace is short ($DD)"
M1=$(md5sum < "$OUT/$LABEL.trace.direct" | cut -d' ' -f1); sleep 1
M2=$("$DD" if="$OUT/$LABEL.trace" iflag=direct bs=1M status=none | md5sum | cut -d' ' -f1)
log "trace md5 (O_DIRECT x2): $M1 / $M2 $( [ "$M1" = "$M2" ] && echo MATCH || echo MISMATCH )"
W=$(sed -n 's/.* W=\([0-9]*\) .*/\1/p' "$OUT/$LABEL.cell.txt" | head -1)
python3 "$TRACESTAT" "$OUT/$LABEL.trace.direct" --tag-hist "$W" > "$OUT/$LABEL.tags.txt"
TP=$(sed -n 's/^host_wr_pgs //p' "$OUT/$LABEL.tags.txt"); HP=$(ctr host_wr_pgs "$OUT/$LABEL.post.ftl")
log "identity: trace write pages=$TP  post host_wr_pgs=$HP  $( [ "$TP" = "$HP" ] && echo PASS || echo FAIL )"
grep -E '^tag_hist' "$OUT/$LABEL.post.ftl" >> "$OUT/$LABEL.tags.txt"
grep -E '^distinct_tags|^tagged_frac' "$OUT/$LABEL.tags.txt" | while read -r l; do log "    $l"; done

log "-- post counters --"
grep -E '^host_wr_pgs|^gc_wr_pgs|^gc_execs|^gc_erases|^dsm_trim_pgs|^waf_x1000|^pgs_per_line' "$OUT/$LABEL.post.ftl" | while read -r l; do log "    $l"; done
grep -E '^used_pages |^pool_pages |^dsm_ranges ' "$OUT/$LABEL.post.capadv" | while read -r l; do log "    $l"; done
log "cell $LABEL done"
