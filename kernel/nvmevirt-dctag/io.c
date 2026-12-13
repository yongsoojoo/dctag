// SPDX-License-Identifier: GPL-2.0-only
/* Modified for DCTAG (FAST '27 artifact), 2026, from NVMeVirt commit 61c90f7;
 * see README.md in this directory. */

#include <linux/delay.h>
#include <linux/kthread.h>
#include <linux/ktime.h>
#include <linux/highmem.h>
#include <linux/sched/clock.h>

#include "nvmev.h"
#include "dma.h"
#include "capadv.h"

#if (SUPPORTED_SSD_TYPE(CONV))
#include "ssd.h"
#else
struct buffer;
#endif

#undef PERF_DEBUG

#define sq_entry(entry_id) sq->sq[SQ_ENTRY_TO_PAGE_NUM(entry_id)][SQ_ENTRY_TO_PAGE_OFFSET(entry_id)]
#define cq_entry(entry_id) cq->cq[CQ_ENTRY_TO_PAGE_NUM(entry_id)][CQ_ENTRY_TO_PAGE_OFFSET(entry_id)]

extern bool io_using_dma;

/*
 * horizon-cap backpressure (mirrors real-SSD SQ flow control):
 * the device's simulated completion backlog (dev_busy_until_ns = furthest
 * scheduled nsecs_target) must stay within bp_horizon_us of wall-clock. When
 * it exceeds that, the dispatcher stops consuming SQ entries (partial
 * doorbell), so the host SQ fills and the host throttles to the device's
 * service rate -- instead of overflowing the work-queue and silently dropping
 * commands. bp_horizon_us = 0 disables (legacy behavior, for A/B).
 */
static unsigned int bp_horizon_us = 50000; /* 50 ms */
module_param(bp_horizon_us, uint, 0644);
MODULE_PARM_DESC(bp_horizon_us,
		 "Backpressure horizon cap in us (device-busy threshold; 0=off)");

/*
 * freeze-not-crash completion clamp (survive-degrade):
 * under a heavy-GC saturation regime a single host write's synchronous GC burst
 * can project its completion many seconds ahead (die-serial NAND backlog outruns
 * wall-clock). If that completion is scheduled past the NVMe driver I/O timeout
 * (default 30 s), the driver resets the controller. Clamp every host completion
 * -- and the dev_busy_until_ns backpressure-gate threshold -- to at most
 * sat_hardcap_ms after dispatch so the device degrades (completions bunch up,
 * throughput drops, WAF stays valid) instead of crashing. Worst-case a command
 * waits ~2*sat_hardcap_ms (gate re-open + completion), so keep 2*sat_hardcap_ms
 * well under the driver timeout. sat_hardcap_ms = 0 disables (legacy A/B).
 */
static unsigned int sat_hardcap_ms = 5000; /* 5 s; worst-case ~2x = 10 s << 30 s */
module_param(sat_hardcap_ms, uint, 0644);
MODULE_PARM_DESC(sat_hardcap_ms,
		 "Host-completion clamp in ms (freeze-not-crash saturation cap; 0=off)");

static unsigned long long dev_busy_until_ns; /* max scheduled completion time */

/* Raw-horizon gate: admission pacing against the RAW device horizon. The
 * clamped dev_busy_until gate above cannot see the real NAND backlog (host
 * completions are transfer-time / clamped), so under sustained saturation the
 * emulated timeline balloons unboundedly (measured 60-789 s) and SQ-queued
 * commands exceed the 30 s driver timeout. This gate stops consuming SQ
 * entries while the raw horizon runs more than raw_horizon_us ahead of
 * wall-clock: the balloon is bounded to raw_horizon_us + one write's GC
 * bookings, refunds return within the same bound (write-buffer pacing works),
 * and worst-case SQ sojourn stays far below the driver timeout. 0 = off. */
static unsigned int raw_horizon_us = 2000000; /* 2 s */
module_param(raw_horizon_us, uint, 0644);
MODULE_PARM_DESC(raw_horizon_us,
		 "Max raw NAND-timeline lead over wall-clock before SQ admission pauses (us; 0=off)");
unsigned long long nvmev_raw_busy_until_ns;

/* Die-aware gate signal.  A global max (nvmev_raw_busy_until_ns) alone
 * over-serializes: GC/pad bursts are die-local,
 * so one hot die's backlog closes admission even for writes bound to idle
 * dies, collapsing effective service to a single die's drain rate (one hot
 * die with 15/16 dies idle: QD32 x ~0.8 s/entry > 30 s driver timeout).
 * The gate therefore keys on two die-aware signals from conv_die_horizon():
 *   (i) MEAN die backlog > raw_horizon_us  -- true aggregate saturation;
 *  (ii) ANY die backlog  > raw_die_cap_us  -- bounds a single die's balloon,
 *       and with it the write-buffer refund latency (staged bytes return at
 *       that die's raw completion), well below the 30 s driver timeout.
 * When no conv FTL is active (zns/kv/simple), falls back to the legacy
 * global-max comparison. nvmev_raw_busy_until_ns stays published for
 * diagnostics. */
static unsigned int raw_die_cap_us = 10000000; /* 10 s */
module_param(raw_die_cap_us, uint, 0644);
MODULE_PARM_DESC(raw_die_cap_us,
		 "Max single-die raw backlog before SQ admission pauses (us; 0=off)");

/* [instrumentation] admission-gate and dispatcher counters (/proc/nvmev/ftl) */
unsigned long long nvmev_dbg_gate_breaks;
unsigned long long nvmev_dbg_gate_stall_max_ns;
unsigned long long nvmev_dbg_gate_stall_ge10s;
unsigned long long nvmev_dbg_sq_consumed;
unsigned long long nvmev_dbg_disp_dbs_max_ns;
unsigned long long nvmev_dbg_disp_gap_max_ns;
unsigned long long nvmev_dbg_admin_cmds;
unsigned long long nvmev_dbg_admin_aborts;
unsigned long long nvmev_dbg_chmodel_ahead_max_ns;
unsigned long long nvmev_dbg_chmodel_walk_max;
unsigned long long nvmev_dbg_rawgate_breaks;
unsigned long long nvmev_dbg_rawgate_stall_max_ns;
unsigned long long nvmev_dbg_wqgate_breaks;
unsigned long long nvmev_dbg_wq_inflight_max;
unsigned long long nvmev_dbg_enq_drops;
static unsigned long long dbg_gate_stall_start_ns;
static unsigned long long dbg_rawgate_stall_start_ns;
static bool dbg_gate_stall_logged;

/* [instrumentation] SQ-sojourn first-violation capture.
 * Per-command 3-stage decomposition: (1) doorbell first-seen (per-SQ slot
 * stamp) -> (2) SQ consume (__nvmev_proc_io, nsecs_start) -> (3) CQE post.
 * Detector A (dispatcher): oldest unconsumed SQ entry waited > threshold.
 * Detector B (io worker): consumed host command incomplete > threshold.
 * One-shot: the first violation dumps a gate/queue snapshot, then latches. */
static unsigned int dbg_vio_thresh_ms = 25000; /* dump before the 30 s host timeout */
module_param(dbg_vio_thresh_ms, uint, 0644);
MODULE_PARM_DESC(dbg_vio_thresh_ms, "First-violation dump threshold (ms; 0=off)");
bool nvmev_dbg_firstvio_latched;
unsigned long long nvmev_dbg_sojourn_max_ns;
unsigned long long nvmev_dbg_sojourn_ge10s;
unsigned long long nvmev_dbg_sojourn_ge20s;

static inline unsigned int __get_io_worker(int sqid)
{
#ifdef CONFIG_NVMEV_IO_WORKER_BY_SQ
	return (sqid - 1) % nvmev_vdev->config.nr_io_workers;
#else
	return nvmev_vdev->io_worker_turn;
#endif
}

static inline unsigned long long __get_wallclock(void)
{
	return cpu_clock(nvmev_vdev->config.cpu_nr_dispatcher);
}

/* [instrumentation] one-shot state snapshot at the first >threshold violation */
static void dbg_firstvio_snapshot(int sqid)
{
	unsigned long long wall = __get_wallclock();
	struct nvmev_io_worker *worker = &nvmev_vdev->io_workers[__get_io_worker(sqid)];

	NVMEV_ERROR("[dbg-firstvio] snapshot: raw_lead=%lld ms bp_lead=%lld ms nr_inflight=%d consumed=%llu rawgate_breaks=%llu wqgate_breaks=%llu bpgate_breaks=%llu enq_drops=%llu aborts=%llu wq_max=%llu rawstall_max=%llu ms bpstall_max=%llu ms\n",
		    ((long long)nvmev_raw_busy_until_ns - (long long)wall) / 1000000,
		    ((long long)dev_busy_until_ns - (long long)wall) / 1000000,
		    worker->nr_inflight, nvmev_dbg_sq_consumed, nvmev_dbg_rawgate_breaks,
		    nvmev_dbg_wqgate_breaks, nvmev_dbg_gate_breaks, nvmev_dbg_enq_drops,
		    nvmev_dbg_admin_aborts, nvmev_dbg_wq_inflight_max,
		    nvmev_dbg_rawgate_stall_max_ns / 1000000,
		    nvmev_dbg_gate_stall_max_ns / 1000000);
	{
		struct nvmev_dbg_die_spread s;

		nvmev_dbg_compute_die_spread(&s);
		if (s.n_total)
			NVMEV_ERROR("[dbg-firstvio] die-spread: ahead %d/%d max=%llu ms p2=%llu ms mean=%llu ms hot=p%d/c%d/l%d\n",
				    s.n_ahead, s.n_total, s.max_ns / 1000000,
				    s.p2_ns / 1000000,
				    (s.sum_ns / s.n_total) / 1000000,
				    s.max_part, s.max_ch, s.max_lun);
	}
}

static inline size_t __cmd_io_offset(struct nvme_rw_command *cmd)
{
	/* DCTAG strip, data layer: this offset indexes
	 * the backing store directly, so leaving the tag on would memcpy far
	 * outside the mapped region.  Identity while order mode is off. */
	return nvmev_dctag_key_lba(cmd->slba) << LBA_BITS;
}

static inline size_t __cmd_io_size(struct nvme_rw_command *cmd)
{
	return (cmd->length + 1) << LBA_BITS;
}

/*
 * Storage-side copy for one PRP chunk. Legacy path: direct 1:1 offset.
 * capadv path: segment the chunk at logical 4 KiB page boundaries and
 * translate each segment to its pool page; unmapped reads are zero-filled
 * (dispatch-time admission backs every written page, so an unmapped write
 * segment is a bug).
 */
static void __storage_io(int opcode, size_t nsid, size_t offset, void *buf, size_t length)
{
	void *storage = nvmev_vdev->ns[nsid].mapped;

	if (!capadv_is_enabled()) {
		if (opcode == nvme_cmd_write || opcode == nvme_cmd_zone_append)
			memcpy(storage + offset, buf, length);
		else if (opcode == nvme_cmd_read)
			memcpy(buf, storage + offset, length);
		return;
	}

	while (length) {
		uint64_t backing;
		size_t run;
		bool mapped = capadv_translate(offset, &backing, &run);
		size_t seg = min_t(size_t, length, run);

		if (opcode == nvme_cmd_write || opcode == nvme_cmd_zone_append) {
			if (!WARN_ONCE(!mapped, "capadv: write to unmapped page (offset %zu)\n",
				       offset))
				memcpy(storage + backing, buf, seg);
		} else if (opcode == nvme_cmd_read) {
			if (mapped)
				memcpy(buf, storage + backing, seg);
			else
				memset(buf, 0x00, seg);
		}

		offset += seg;
		buf += seg;
		length -= seg;
	}
}

static unsigned int __do_perform_io(int sqid, int sq_entry)
{
	struct nvmev_submission_queue *sq = nvmev_vdev->sqes[sqid];
	struct nvme_rw_command *cmd = &sq_entry(sq_entry).rw;
	size_t offset;
	size_t length, remaining;
	int prp_offs = 0;
	int prp2_offs = 0;
	u64 paddr;
	u64 *paddr_list = NULL;
	size_t nsid = cmd->nsid - 1; // 0-based
	bool is_paddr_memremap = false;

	offset = __cmd_io_offset(cmd);
	length = __cmd_io_size(cmd);
	remaining = length;

	while (remaining) {
		size_t io_size;
		void *vaddr;
		size_t mem_offs = 0;
		bool is_vaddr_memremap = false;

		prp_offs++;
		if (prp_offs == 1) {
			paddr = cmd->prp1;
		} else if (prp_offs == 2) {
			paddr = cmd->prp2;
			if (remaining > PAGE_SIZE) {
				if (pfn_valid(paddr >> PAGE_SHIFT)) {
					paddr_list = kmap_atomic_pfn(PRP_PFN(paddr)) +
						(paddr & PAGE_OFFSET_MASK);
				} else {
					paddr_list = memremap(paddr, PAGE_SIZE, MEMREMAP_WT);
					paddr_list += (paddr & PAGE_OFFSET_MASK);
					is_paddr_memremap = true;
				}
				paddr = paddr_list[prp2_offs++];
			}
		} else {
			paddr = paddr_list[prp2_offs++];
		}

		if (pfn_valid(paddr >> PAGE_SHIFT)) {
			vaddr = kmap_atomic_pfn(PRP_PFN(paddr));
		} else {
			vaddr = memremap(paddr, PAGE_SIZE, MEMREMAP_WT);
			is_vaddr_memremap = true;
		}

		io_size = min_t(size_t, remaining, PAGE_SIZE);

		if (paddr & PAGE_OFFSET_MASK) {
			mem_offs = paddr & PAGE_OFFSET_MASK;
			if (io_size + mem_offs > PAGE_SIZE)
				io_size = PAGE_SIZE - mem_offs;
		}

		__storage_io(cmd->opcode, nsid, offset, vaddr + mem_offs, io_size);

		if (vaddr != NULL && !is_vaddr_memremap) {
			kunmap_atomic(vaddr);
			vaddr = NULL;
		} else if (vaddr != NULL && is_vaddr_memremap) {
			memunmap(vaddr);
			vaddr = NULL;
			is_vaddr_memremap = false;
		}

		remaining -= io_size;
		offset += io_size;
	}

	if (paddr_list) {
		if (!is_paddr_memremap) 
			kunmap_atomic(paddr_list);
		else if (is_paddr_memremap) 
			memunmap(paddr_list);
	}
	paddr_list = NULL;

	return length;
}

static u64 paddr_list[513] = {
	0,
}; // Not using index 0 to make max index == num_prp
static unsigned int __do_perform_io_using_dma(int sqid, int sq_entry)
{
	struct nvmev_submission_queue *sq = nvmev_vdev->sqes[sqid];
	struct nvme_rw_command *cmd = &sq_entry(sq_entry).rw;
	size_t offset;
	size_t length, remaining;
	int prp_offs = 0;
	int prp2_offs = 0;
	int num_prps = 0;
	u64 paddr;
	u64 *tmp_paddr_list = NULL;
	size_t io_size;
	size_t mem_offs = 0;
	bool is_memremap = false;

	offset = __cmd_io_offset(cmd);
	length = __cmd_io_size(cmd);
	remaining = length;

	memset(paddr_list, 0, sizeof(paddr_list));
	/* Loop to get the PRP list */
	while (remaining) {
		io_size = 0;

		prp_offs++;
		if (prp_offs == 1) {
			paddr_list[prp_offs] = cmd->prp1;
		} else if (prp_offs == 2) {
			paddr_list[prp_offs] = cmd->prp2;
			if (remaining > PAGE_SIZE) {
				if (pfn_valid(paddr_list[prp_offs] >> PAGE_SHIFT)) {
 					tmp_paddr_list = kmap_atomic_pfn(PRP_PFN(paddr_list[prp_offs])) + 
							(paddr_list[prp_offs] & PAGE_OFFSET_MASK);
 				} else {
 					tmp_paddr_list = memremap(paddr_list[prp_offs], PAGE_SIZE, MEMREMAP_WT);
 					tmp_paddr_list += (paddr_list[prp_offs] & PAGE_OFFSET_MASK);
 					is_memremap = true;
 				}
				paddr_list[prp_offs] = tmp_paddr_list[prp2_offs++];
			}
		} else {
			paddr_list[prp_offs] = tmp_paddr_list[prp2_offs++];
		}

		io_size = min_t(size_t, remaining, PAGE_SIZE);

		if (paddr_list[prp_offs] & PAGE_OFFSET_MASK) {
			mem_offs = paddr_list[prp_offs] & PAGE_OFFSET_MASK;
			if (io_size + mem_offs > PAGE_SIZE)
				io_size = PAGE_SIZE - mem_offs;
		}

		remaining -= io_size;
	}
	num_prps = prp_offs;

	if (tmp_paddr_list != NULL && !is_memremap) {
 		kunmap_atomic(tmp_paddr_list);
 	} else if (tmp_paddr_list != NULL && is_memremap) {
 		memunmap(tmp_paddr_list);
 		is_memremap = false;
 	}

	remaining = length;
	prp_offs = 1;

	/* Loop for data transfer */
	while (remaining) {
		size_t page_size;
		mem_offs = 0;
		io_size = 0;
		page_size = 0;

		paddr = paddr_list[prp_offs];
		page_size = min_t(size_t, remaining, PAGE_SIZE);

		/* For non-page aligned paddr, it will never be between continuous PRP list (Always first paddr)  */
		if (paddr & PAGE_OFFSET_MASK) {
			mem_offs = paddr & PAGE_OFFSET_MASK;
			if (page_size + mem_offs > PAGE_SIZE) {
				page_size = PAGE_SIZE - mem_offs;
			}
		}

		for (prp_offs++; prp_offs <= num_prps; prp_offs++) {
			if (paddr_list[prp_offs] == paddr_list[prp_offs - 1] + PAGE_SIZE)
				page_size += PAGE_SIZE;
			else
				break;
		}

		io_size = min_t(size_t, remaining, page_size);

		if (cmd->opcode == nvme_cmd_write ||
		    cmd->opcode == nvme_cmd_zone_append) {
			ioat_dma_submit(paddr, nvmev_vdev->config.storage_start + offset, io_size);
		} else if (cmd->opcode == nvme_cmd_read) {
			ioat_dma_submit(nvmev_vdev->config.storage_start + offset, paddr, io_size);
		}

		remaining -= io_size;
		offset += io_size;
	}

	return length;
}

static void __insert_req_sorted(unsigned int entry, struct nvmev_io_worker *worker,
				unsigned long nsecs_target)
{
	/**
	 * Requests are placed in @work_queue sorted by their target time.
	 * @work_queue is statically allocated and the ordered list is
	 * implemented by chaining the indexes of entries with @prev and @next.
	 * This implementation is nasty but we do this way over dynamically
	 * allocated linked list to minimize the influence of dynamic memory allocation.
	 * Also, this O(n) implementation can be improved to O(logn) scheme with
	 * e.g., red-black tree but....
	 */
	if (worker->io_seq == -1) {
		worker->io_seq = entry;
		worker->io_seq_end = entry;
	} else {
		unsigned int curr = worker->io_seq_end;

		while (curr != -1) {
			if (worker->work_queue[curr].nsecs_target <= worker->latest_nsecs)
				break;

			if (worker->work_queue[curr].nsecs_target <= nsecs_target)
				break;

			curr = worker->work_queue[curr].prev;
		}

		if (curr == -1) { /* Head inserted */
			worker->work_queue[worker->io_seq].prev = entry;
			worker->work_queue[entry].next = worker->io_seq;
			worker->io_seq = entry;
		} else if (worker->work_queue[curr].next == -1) { /* Tail */
			worker->work_queue[entry].prev = curr;
			worker->io_seq_end = entry;
			worker->work_queue[curr].next = entry;
		} else { /* In between */
			worker->work_queue[entry].prev = curr;
			worker->work_queue[entry].next = worker->work_queue[curr].next;

			worker->work_queue[worker->work_queue[entry].next].prev = entry;
			worker->work_queue[curr].next = entry;
		}
	}
}

static struct nvmev_io_worker *__allocate_work_queue_entry(int sqid, unsigned int *entry)
{
	unsigned int io_worker_turn = __get_io_worker(sqid);
	struct nvmev_io_worker *worker = &nvmev_vdev->io_workers[io_worker_turn];
	unsigned int e = worker->free_seq;
	struct nvmev_io_work *w = worker->work_queue + e;

	if (w->next >= NR_MAX_PARALLEL_IO) {
		WARN_ON_ONCE("IO queue is almost full");
		return NULL;
	}

	if (++io_worker_turn == nvmev_vdev->config.nr_io_workers)
		io_worker_turn = 0;
	nvmev_vdev->io_worker_turn = io_worker_turn;

	worker->free_seq = w->next;
	BUG_ON(worker->free_seq >= NR_MAX_PARALLEL_IO);
	*entry = e;

	/* F2b: occupancy accounting for the SQ admission gate */
	worker->nr_inflight++;
	if ((unsigned long long)worker->nr_inflight > nvmev_dbg_wq_inflight_max)
		nvmev_dbg_wq_inflight_max = worker->nr_inflight;

	return worker;
}

static void __enqueue_io_req(int sqid, int cqid, int sq_entry, unsigned long long nsecs_start,
			     struct nvmev_result *ret)
{
	struct nvmev_submission_queue *sq = nvmev_vdev->sqes[sqid];
	struct nvmev_io_worker *worker;
	struct nvmev_io_work *w;
	unsigned int entry;

	worker = __allocate_work_queue_entry(sqid, &entry);
	if (!worker) {
		/* A dropped host completion is a guaranteed 30 s driver timeout.
		 * The F2b admission gate (nvmev_proc_io_sq) keeps this
		 * unreachable; if it fires anyway, that is a bug -- count + log. */
		nvmev_dbg_enq_drops++;
		NVMEV_ERROR_RL("host completion DROPPED (work queue full): sqid %d entry %d\n",
			       sqid, sq_entry);
		return;
	}

	w = worker->work_queue + entry;

	/* freeze-not-crash: clamp the host completion to <= dispatch + sat_hardcap_ms
	 * so a saturation-regime backlog can never schedule a completion -- or defer
	 * the horizon-cap backpressure gate -- past the NVMe driver timeout (which
	 * would reset the controller). The clamp is applied BEFORE dev_busy_until_ns
	 * is updated so the gate (nvmev_proc_io_sq) also sees the *bounded* backlog and
	 * keeps draining the SQ within the timeout. (Tracking the real, unbounded die
	 * time here would peg dev_busy_until_ns seconds ahead and stall the SQ past the
	 * timeout -> reset -- the very failure this guards against.) Survive-degrade:
	 * completions bunch up, throughput drops, WAF stays valid; die state untouched. */
	if (sat_hardcap_ms) {
		unsigned long long cap = nsecs_start +
					 (unsigned long long)sat_hardcap_ms * NSEC_PER_MSEC;
		if (ret->nsecs_target > cap) {
			ret->nsecs_target = cap;
			printk_ratelimited(KERN_WARNING "%s: device saturated, clamping completion to +%u ms\n",
					   NVMEV_DRV_NAME, sat_hardcap_ms);
		}
	}

	/* backpressure: track furthest scheduled completion (bounded device backlog) */
	if (ret->nsecs_target > dev_busy_until_ns)
		dev_busy_until_ns = ret->nsecs_target;

	NVMEV_DEBUG_VERBOSE("%s/%u[%d], sq %d cq %d, entry %d, %llu + %llu\n", worker->thread_name, entry,
		    sq_entry(sq_entry).rw.opcode, sqid, cqid, sq_entry, nsecs_start,
		    ret->nsecs_target - nsecs_start);

	/////////////////////////////////
	w->sqid = sqid;
	w->cqid = cqid;
	w->sq_entry = sq_entry;
	w->command_id = sq_entry(sq_entry).common.command_id;
	w->nsecs_start = nsecs_start;
	/* [instrumentation] carry the stage-1 stamp into the work item */
	w->nsecs_first_seen = sq->dbg_first_seen ? sq->dbg_first_seen[sq_entry] : 0;
	w->nsecs_enqueue = local_clock();
	w->nsecs_target = ret->nsecs_target;
	w->status = ret->status;
	w->result0 = (unsigned int)(ret->result & 0xFFFFFFFF);
	w->result1 = (unsigned int)(ret->result >> 32);
	w->is_completed = false;
	w->is_copied = false;
	w->prev = -1;
	w->next = -1;

	w->is_internal = false;
	mb(); /* IO worker shall see the updated w at once */

	__insert_req_sorted(entry, worker, ret->nsecs_target);
}

void schedule_internal_operation(int sqid, unsigned long long nsecs_target,
				 struct buffer *write_buffer, size_t buffs_to_release)
{
	struct nvmev_io_worker *worker;
	struct nvmev_io_work *w;
	unsigned int entry;

	worker = __allocate_work_queue_entry(sqid, &entry);
	if (!worker) {
		/* work queue saturated: refund synchronously rather than leaking
		 * the staged bytes (a silent drop would shrink the write buffer
		 * permanently and freeze admission). Slightly-early refund in
		 * this overload corner is the lesser distortion. */
		if (write_buffer && buffs_to_release)
			buffer_release(write_buffer, buffs_to_release);
		return;
	}

	w = worker->work_queue + entry;

	/* Honest-refund contract: the write-buffer
	 * release is the device's ONE admission-pacing feedback -- staged bytes
	 * must return at their RAW NAND completion time so that, under sustained
	 * NAND saturation, buffer_allocate() paces host admission down to the
	 * real drain rate (a slow device, not a dead one). A sat_hardcap clamp
	 * here would recycle the buffer within 5 s regardless of a
	 * multi-second GC balloon, letting the host flood unpaced (53 k pages
	 * in 7 s -> 60.6 s timeline balloon -> drip -> I/O timeout);
	 * and updating dev_busy_until_ns from internal releases would peg the bp
	 * gate at clamp-horizon, quantizing SQ drain to ~5 s/entry. Internal
	 * releases therefore neither clamp nor touch the gate signal; the gate
	 * tracks host-visible completions only (__enqueue_io_req). */

	NVMEV_DEBUG_VERBOSE("%s/%u, internal sq %d, %llu + %llu\n", worker->thread_name, entry, sqid,
		    local_clock(), nsecs_target - local_clock());

	/////////////////////////////////
	w->sqid = sqid;
	w->nsecs_start = w->nsecs_enqueue = local_clock();
	w->nsecs_first_seen = 0; /* [instrumentation] internal op: no SQ stage */
	w->nsecs_target = nsecs_target;
	w->is_completed = false;
	w->is_copied = true;
	w->prev = -1;
	w->next = -1;

	w->is_internal = true;
	w->write_buffer = write_buffer;
	w->buffs_to_release = buffs_to_release;
	mb(); /* IO worker shall see the updated w at once */

	__insert_req_sorted(entry, worker, nsecs_target);
}

static void __reclaim_completed_reqs(void)
{
	unsigned int turn;

	for (turn = 0; turn < nvmev_vdev->config.nr_io_workers; turn++) {
		struct nvmev_io_worker *worker;
		struct nvmev_io_work *w;

		unsigned int first_entry = -1;
		unsigned int last_entry = -1;
		unsigned int curr;
		int nr_reclaimed = 0;

		worker = &nvmev_vdev->io_workers[turn];

		first_entry = worker->io_seq;
		curr = first_entry;

		while (curr != -1) {
			w = &worker->work_queue[curr];
			if (w->is_completed == true && w->is_copied == true &&
			    w->nsecs_target <= worker->latest_nsecs) {
				last_entry = curr;
				curr = w->next;
				nr_reclaimed++;
			} else {
				break;
			}
		}

		if (last_entry != -1) {
			w = &worker->work_queue[last_entry];
			worker->io_seq = w->next;
			if (w->next != -1) {
				worker->work_queue[w->next].prev = -1;
			}
			w->next = -1;

			w = &worker->work_queue[first_entry];
			w->prev = worker->free_seq_end;

			w = &worker->work_queue[worker->free_seq_end];
			w->next = first_entry;

			worker->free_seq_end = last_entry;
			worker->nr_inflight -= nr_reclaimed; /* F2b */
			NVMEV_DEBUG_VERBOSE("%s: %u -- %u, %d\n", __func__,
					first_entry, last_entry, nr_reclaimed);
		}
	}
}

static size_t __nvmev_proc_io(int sqid, int sq_entry, size_t *io_size)
{
	struct nvmev_submission_queue *sq = nvmev_vdev->sqes[sqid];
	unsigned long long nsecs_start = __get_wallclock();
	struct nvme_command *cmd = &sq_entry(sq_entry);
	uint32_t nsid = cmd->common.nsid - 1;
	struct nvmev_ns *ns = &nvmev_vdev->ns[nsid];

	struct nvmev_request req = {
		.cmd = cmd,
		.sq_id = sqid,
		.nsecs_start = nsecs_start,
	};
	struct nvmev_result ret = {
		.nsecs_target = nsecs_start,
		.status = NVME_SC_SUCCESS,
	};

#ifdef PERF_DEBUG
	unsigned long long prev_clock = local_clock();
	unsigned long long prev_clock2 = 0;
	unsigned long long prev_clock3 = 0;
	unsigned long long prev_clock4 = 0;
	static unsigned long long clock1 = 0;
	static unsigned long long clock2 = 0;
	static unsigned long long clock3 = 0;
	static unsigned long long counter = 0;
#endif

	if (!ns->proc_io_cmd(ns, &req, &ret))
		return false;
	*io_size = __cmd_io_size(&sq_entry(sq_entry).rw);

#ifdef PERF_DEBUG
	prev_clock2 = local_clock();
#endif

	__enqueue_io_req(sqid, sq->cqid, sq_entry, nsecs_start, &ret);

#ifdef PERF_DEBUG
	prev_clock3 = local_clock();
#endif

	__reclaim_completed_reqs();

#ifdef PERF_DEBUG
	prev_clock4 = local_clock();

	clock1 += (prev_clock2 - prev_clock);
	clock2 += (prev_clock3 - prev_clock2);
	clock3 += (prev_clock4 - prev_clock3);
	counter++;

	if (counter > 1000) {
		NVMEV_DEBUG("LAT: %llu, ENQ: %llu, CLN: %llu\n", clock1 / counter, clock2 / counter,
			    clock3 / counter);
		clock1 = 0;
		clock2 = 0;
		clock3 = 0;
		counter = 0;
	}
#endif
	return true;
}

int nvmev_proc_io_sq(int sqid, int new_db, int old_db)
{
	struct nvmev_submission_queue *sq = nvmev_vdev->sqes[sqid];
	int num_proc = new_db - old_db;
	int seq;
	int sq_entry = old_db;
	int latest_db;

	if (unlikely(!sq))
		return old_db;
	if (unlikely(num_proc < 0))
		num_proc += sq->queue_size;

	/* [instrumentation] stage-1 stamp: entries newly covered by a doorbell
	 * write get their first-seen wall-clock. Detector A: the oldest
	 * unconsumed entry (this loop's head, sq_entry == old_db) has sat in
	 * the SQ beyond threshold without being consumed. */
	if (sq->dbg_first_seen) {
		unsigned long long now = __get_wallclock();

		while (sq->dbg_seen_db != new_db) {
			sq->dbg_first_seen[sq->dbg_seen_db] = now;
			if (++sq->dbg_seen_db == sq->queue_size)
				sq->dbg_seen_db = 0;
		}
		if (dbg_vio_thresh_ms && !nvmev_dbg_firstvio_latched && num_proc > 0 &&
		    now - sq->dbg_first_seen[sq_entry] >
			    (unsigned long long)dbg_vio_thresh_ms * NSEC_PER_MSEC) {
			nvmev_dbg_firstvio_latched = true;
			NVMEV_ERROR("[dbg-firstvio] UNCONSUMED: sqid %d entry %d opcode 0x%x cid %u sq_wait=%llu ms backlog=%d\n",
				    sqid, sq_entry, sq_entry(sq_entry).common.opcode,
				    sq_entry(sq_entry).common.command_id,
				    (now - sq->dbg_first_seen[sq_entry]) / 1000000,
				    num_proc);
			dbg_firstvio_snapshot(sqid);
		}
	}

	for (seq = 0; seq < num_proc; seq++) {
		size_t io_size;

		/* horizon-cap backpressure: if the device's completion backlog
		 * exceeds bp_horizon_us, stop consuming SQ entries. The partial
		 * latest_db below leaves the remaining entries in the SQ; on the
		 * next dispatcher poll new_db is still ahead of old_db so they are
		 * retried once wall-clock has drained the backlog. This bounds
		 * in-flight (~rate * bp_horizon_us) well below NR_MAX_PARALLEL_IO,
		 * so the silent-drop path in __enqueue_io_req /
		 * schedule_internal_operation is never reached. */
		/* F2b: refuse admission while this SQ's io-worker queue is nearly
		 * full -- consuming a command we could not enqueue a completion
		 * for would silently drop it (guaranteed driver timeout). The
		 * 1024-slot margin covers the admitted command's own internal
		 * ops (refunds/pads) plus its completion. */
		if (nvmev_vdev->io_workers[__get_io_worker(sqid)].nr_inflight >
		    NR_MAX_PARALLEL_IO - 1024) {
			nvmev_dbg_wqgate_breaks++;
			break;
		}

		/* raw-horizon gate: pace admission against the raw NAND horizon,
		 * die-aware; see the raw_die_cap_us declaration above. */
		if (raw_horizon_us) {
			unsigned long long wall = __get_wallclock();
			unsigned long long mean_ns, max_ns;
			bool gate_closed;

			if (conv_die_horizon(wall, &mean_ns, &max_ns))
				gate_closed =
					mean_ns > (unsigned long long)raw_horizon_us * 1000ULL ||
					(raw_die_cap_us &&
					 max_ns > (unsigned long long)raw_die_cap_us * 1000ULL);
			else
				gate_closed = nvmev_raw_busy_until_ns >
					      wall + (unsigned long long)raw_horizon_us * 1000ULL;

			if (gate_closed) {
				/* [instrumentation] raw-gate window tracking */
				unsigned long long now = ktime_get_ns();

				nvmev_dbg_rawgate_breaks++;
				if (!dbg_rawgate_stall_start_ns)
					dbg_rawgate_stall_start_ns = now;
				break;
			}
		}
		if (dbg_rawgate_stall_start_ns) {
			/* [instrumentation] */
			unsigned long long d = ktime_get_ns() - dbg_rawgate_stall_start_ns;

			if (d > nvmev_dbg_rawgate_stall_max_ns)
				nvmev_dbg_rawgate_stall_max_ns = d;
			dbg_rawgate_stall_start_ns = 0;
		}

		if (bp_horizon_us &&
		    dev_busy_until_ns > __get_wallclock() + (unsigned long long)bp_horizon_us * 1000ULL) {
			/* [instrumentation] gate-closed window tracking */
			unsigned long long now = ktime_get_ns();

			nvmev_dbg_gate_breaks++;
			if (!dbg_gate_stall_start_ns)
				dbg_gate_stall_start_ns = now;
			else if (now - dbg_gate_stall_start_ns > 30ULL * NSEC_PER_SEC &&
				 !dbg_gate_stall_logged) {
				dbg_gate_stall_logged = true;
				NVMEV_ERROR("[dbg-firstvio] gate stall >30s ongoing: qid %d, dev_busy_until-now=%lld ms, backlog=%d\n",
					    sqid,
					    ((long long)dev_busy_until_ns - (long long)__get_wallclock()) / 1000000,
					    num_proc - seq);
			}
			break;
		}

		if (!__nvmev_proc_io(sqid, sq_entry, &io_size))
			break;

		/* [instrumentation] gate-closed window closes on a successful consume */
		if (dbg_gate_stall_start_ns) {
			unsigned long long d = ktime_get_ns() - dbg_gate_stall_start_ns;

			if (d > nvmev_dbg_gate_stall_max_ns)
				nvmev_dbg_gate_stall_max_ns = d;
			if (d >= 10ULL * NSEC_PER_SEC)
				nvmev_dbg_gate_stall_ge10s++;
			dbg_gate_stall_start_ns = 0;
		}
		nvmev_dbg_sq_consumed++;

		if (++sq_entry == sq->queue_size) {
			sq_entry = 0;
		}
		sq->stat.nr_dispatched++;
		sq->stat.nr_in_flight++;
		sq->stat.total_io += io_size;
	}
	sq->stat.nr_dispatch++;
	sq->stat.max_nr_in_flight = max_t(int, sq->stat.max_nr_in_flight, sq->stat.nr_in_flight);

	latest_db = (old_db + seq) % sq->queue_size;
	return latest_db;
}

void nvmev_proc_io_cq(int cqid, int new_db, int old_db)
{
	struct nvmev_completion_queue *cq = nvmev_vdev->cqes[cqid];
	int i;

	/* CQ may be NULL after a controller-reset teardown (see __fill_cq_result). */
	if (unlikely(cq == NULL))
		return;

	for (i = old_db; i != new_db; i++) {
		if (i >= cq->queue_size) {
			i = -1;
			continue;
		}
		int sqid = cq_entry(i).sq_id;

		/* Should check the validity here since SPDK deletes SQ immediately
		 * before processing associated CQes */
		if (!nvmev_vdev->sqes[sqid]) continue;

		nvmev_vdev->sqes[sqid]->stat.nr_in_flight--;
	}

	cq->cq_tail = new_db - 1;
	if (new_db == -1)
		cq->cq_tail = cq->queue_size - 1;
}

static void __fill_cq_result(struct nvmev_io_work *w)
{
	int sqid = w->sqid;
	int cqid = w->cqid;
	int sq_entry = w->sq_entry;
	unsigned int command_id = w->command_id;
	unsigned int status = w->status;
	unsigned int result0 = w->result0;
	unsigned int result1 = w->result1;

	struct nvmev_completion_queue *cq = nvmev_vdev->cqes[cqid];
	struct nvme_completion *cqe;
	int cq_head;

	/* The CQ may have been torn down by a controller reset (an nvme I/O
	 * timeout escalates to reset -> __nvmev_admin_delete_cq sets
	 * cqes[cqid]=NULL) while this in-flight work item still references it.
	 * Dropping the stale completion is correct: the host already abandoned
	 * the command (that very timeout is what triggered the reset), and the
	 * work item is still reclaimed normally (is_completed set by caller).
	 * Without this guard spin_lock(&NULL->entry_lock) faults (offset 0xc). */
	if (unlikely(cq == NULL))
		return;

	spin_lock(&cq->entry_lock);
	cq_head = cq->cq_head;
	cqe = &cq_entry(cq_head);

	cqe->command_id = command_id;
	cqe->sq_id = sqid;
	cqe->sq_head = sq_entry;
	cqe->status = cq->phase | (status << 1);
	cqe->result0 = result0;
	cqe->result1 = result1;

	if (++cq_head == cq->queue_size) {
		cq_head = 0;
		cq->phase = !cq->phase;
	}

	cq->cq_head = cq_head;
	cq->interrupt_ready = true;
	spin_unlock(&cq->entry_lock);
}

static int nvmev_io_worker(void *data)
{
	struct nvmev_io_worker *worker = (struct nvmev_io_worker *)data;
	struct nvmev_ns *ns;
	static unsigned long last_io_time = 0;

#ifdef PERF_DEBUG
	static unsigned long long intr_clock[NR_MAX_IO_QUEUE + 1];
	static unsigned long long intr_counter[NR_MAX_IO_QUEUE + 1];

	unsigned long long prev_clock;
#endif

	NVMEV_INFO("%s started on cpu %d (node %d)\n", worker->thread_name, smp_processor_id(),
		   cpu_to_node(smp_processor_id()));

	while (!kthread_should_stop()) {
		unsigned long long curr_nsecs_wall = __get_wallclock();
		unsigned long long curr_nsecs_local = local_clock();
		long long delta = curr_nsecs_wall - curr_nsecs_local;

		volatile unsigned int curr = worker->io_seq;
		int qidx;

		while (curr != -1) {
			struct nvmev_io_work *w = &worker->work_queue[curr];
			unsigned long long curr_nsecs = local_clock() + delta;
			worker->latest_nsecs = curr_nsecs;

			if (w->is_completed == true) {
				curr = w->next;
				continue;
			}

			/* [instrumentation] Detector B: consumed host command still
			 * incomplete past threshold. target_lead > 0 means the
			 * completion is still scheduled in the future (modeled-latency
			 * balloon); <= 0 means the worker is late posting a due CQE. */
			if (dbg_vio_thresh_ms && !nvmev_dbg_firstvio_latched && !w->is_internal) {
				unsigned long long born = w->nsecs_first_seen ?
							  w->nsecs_first_seen : w->nsecs_start;

				if (curr_nsecs > born &&
				    curr_nsecs - born >
					    (unsigned long long)dbg_vio_thresh_ms * NSEC_PER_MSEC) {
					nvmev_dbg_firstvio_latched = true;
					NVMEV_ERROR("[dbg-firstvio] INWORKER: sqid %d entry %d cid %u sq_wait=%llu ms consumed_for=%llu ms target_lead=%lld ms is_copied=%d\n",
						    w->sqid, w->sq_entry, w->command_id,
						    (w->nsecs_start - born) / 1000000,
						    (curr_nsecs - w->nsecs_start) / 1000000,
						    ((long long)w->nsecs_target - (long long)curr_nsecs) / 1000000,
						    w->is_copied);
					dbg_firstvio_snapshot(w->sqid);
				}
			}

			if (w->is_copied == false) {
#ifdef PERF_DEBUG
				w->nsecs_copy_start = local_clock() + delta;
#endif
				if (w->is_internal) {
					;
				} else if (io_using_dma) {
					__do_perform_io_using_dma(w->sqid, w->sq_entry);
				} else {
					__do_perform_io(w->sqid, w->sq_entry);
				}

#ifdef PERF_DEBUG
				w->nsecs_copy_done = local_clock() + delta;
#endif
				w->is_copied = true;
				last_io_time = jiffies;

				NVMEV_DEBUG_VERBOSE("%s: copied %u, %d %d %d\n", worker->thread_name, curr,
					    w->sqid, w->cqid, w->sq_entry);
			}

			if (w->nsecs_target <= curr_nsecs) {
				if (w->is_internal) {
#if (SUPPORTED_SSD_TYPE(CONV))
					buffer_release((struct buffer *)w->write_buffer,
						       w->buffs_to_release);
#endif
				} else {
					__fill_cq_result(w);
					/* [instrumentation] stage-3: doorbell->CQE sojourn
					 * distribution of completed host commands */
					if (w->nsecs_first_seen &&
					    curr_nsecs > w->nsecs_first_seen) {
						unsigned long long soj =
							curr_nsecs - w->nsecs_first_seen;

						if (soj > nvmev_dbg_sojourn_max_ns)
							nvmev_dbg_sojourn_max_ns = soj;
						if (soj >= 20ULL * NSEC_PER_SEC)
							nvmev_dbg_sojourn_ge20s++;
						else if (soj >= 10ULL * NSEC_PER_SEC)
							nvmev_dbg_sojourn_ge10s++;
					}
				}

				NVMEV_DEBUG_VERBOSE("%s: completed %u, %d %d %d\n", worker->thread_name, curr,
					    w->sqid, w->cqid, w->sq_entry);

#ifdef PERF_DEBUG
				w->nsecs_cq_filled = local_clock() + delta;
				trace_printk("%llu %llu %llu %llu %llu %llu\n", w->nsecs_start,
					     w->nsecs_enqueue - w->nsecs_start,
					     w->nsecs_copy_start - w->nsecs_start,
					     w->nsecs_copy_done - w->nsecs_start,
					     w->nsecs_cq_filled - w->nsecs_start,
					     w->nsecs_target - w->nsecs_start);
#endif
				mb(); /* Reclaimer shall see after here */
				w->is_completed = true;
			}

			curr = w->next;
		}

		for (qidx = 1; qidx <= nvmev_vdev->nr_cq; qidx++) {
			struct nvmev_completion_queue *cq = nvmev_vdev->cqes[qidx];

#ifdef CONFIG_NVMEV_IO_WORKER_BY_SQ
			if ((worker->id) != __get_io_worker(qidx))
				continue;
#endif
			if (cq == NULL || !cq->irq_enabled)
				continue;

			if (mutex_trylock(&cq->irq_lock)) {
				if (cq->interrupt_ready == true) {
#ifdef PERF_DEBUG
					prev_clock = local_clock();
#endif
					cq->interrupt_ready = false;
					nvmev_signal_irq(cq->irq_vector);

#ifdef PERF_DEBUG
					intr_clock[qidx] += (local_clock() - prev_clock);
					intr_counter[qidx]++;

					if (intr_counter[qidx] > 1000) {
						NVMEV_DEBUG("Intr %d: %llu\n", qidx,
							    intr_clock[qidx] / intr_counter[qidx]);
						intr_clock[qidx] = 0;
						intr_counter[qidx] = 0;
					}
#endif
				}
				mutex_unlock(&cq->irq_lock);
			}
		}
		if (CONFIG_NVMEVIRT_IDLE_TIMEOUT != 0 &&
		    time_after(jiffies, last_io_time + (CONFIG_NVMEVIRT_IDLE_TIMEOUT * HZ)))
			schedule_timeout_interruptible(1);
		else
			cond_resched();
	}

	return 0;
}

void NVMEV_IO_WORKER_INIT(struct nvmev_dev *nvmev_vdev)
{
	unsigned int i, worker_id;

	nvmev_vdev->io_workers =
		kcalloc(nvmev_vdev->config.nr_io_workers, sizeof(struct nvmev_io_worker), GFP_KERNEL);
	nvmev_vdev->io_worker_turn = 0;

	for (worker_id = 0; worker_id < nvmev_vdev->config.nr_io_workers; worker_id++) {
		struct nvmev_io_worker *worker = &nvmev_vdev->io_workers[worker_id];

		worker->work_queue =
			kzalloc(sizeof(struct nvmev_io_work) * NR_MAX_PARALLEL_IO, GFP_KERNEL);
		for (i = 0; i < NR_MAX_PARALLEL_IO; i++) {
			worker->work_queue[i].next = i + 1;
			worker->work_queue[i].prev = i - 1;
		}
		worker->work_queue[NR_MAX_PARALLEL_IO - 1].next = -1;
		worker->id = worker_id;
		worker->free_seq = 0;
		worker->free_seq_end = NR_MAX_PARALLEL_IO - 1;
		worker->io_seq = -1;
		worker->io_seq_end = -1;

		snprintf(worker->thread_name, sizeof(worker->thread_name), "nvmev_io_worker_%d", worker_id);

		worker->task_struct = kthread_create(nvmev_io_worker, worker, "%s", worker->thread_name);

		kthread_bind(worker->task_struct, nvmev_vdev->config.cpu_nr_io_workers[worker_id]);
		wake_up_process(worker->task_struct);
	}
}

void NVMEV_IO_WORKER_FINAL(struct nvmev_dev *nvmev_vdev)
{
	unsigned int i;

	for (i = 0; i < nvmev_vdev->config.nr_io_workers; i++) {
		struct nvmev_io_worker *worker = &nvmev_vdev->io_workers[i];

		if (!IS_ERR_OR_NULL(worker->task_struct)) {
			kthread_stop(worker->task_struct);
		}

		kfree(worker->work_queue);
	}

	kfree(nvmev_vdev->io_workers);
}
