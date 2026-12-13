// SPDX-License-Identifier: GPL-2.0-only
/* Modified for DCTAG (FAST '27 artifact), 2026, from NVMeVirt commit 61c90f7;
 * see README.md in this directory. */

#ifndef _LIB_NVMEV_H
#define _LIB_NVMEV_H

#include <linux/pci.h>
#include <linux/msi.h>
#include <asm/apic.h>

#include "nvme.h"

#define CONFIG_NVMEV_IO_WORKER_BY_SQ
#undef CONFIG_NVMEV_FAST_X86_IRQ_HANDLING

#undef CONFIG_NVMEV_VERBOSE
#undef CONFIG_NVMEV_DEBUG
#undef CONFIG_NVMEV_DEBUG_VERBOSE

/*
 * If CONFIG_NVMEVIRT_IDLE_TIMEOUT is set, sleep for a jiffie after
 * CONFIG_NVMEVIRT_IDLE_TIMEOUT seconds have passed to lower CPU power
 * consumption on idle.
 *
 * This may introduce a (1000/CONFIG_HZ) ms processing latency penalty
 * when exiting an I/O idle state.
 *
 * The default is set to 60 seconds, which is extremely conservative and
 * should not have an impact on I/O testing.
 */
#define CONFIG_NVMEVIRT_IDLE_TIMEOUT 60

/*************************/
#define NVMEV_DRV_NAME "NVMeVirt"
#define NVMEV_VERSION 0x0110
#define NVMEV_DEVICE_ID	NVMEV_VERSION
#define NVMEV_VENDOR_ID 0x0c51
#define NVMEV_SUBSYSTEM_ID	0x370d
#define NVMEV_SUBSYSTEM_VENDOR_ID NVMEV_VENDOR_ID

#define NVMEV_INFO(string, args...) printk(KERN_INFO "%s: " string, NVMEV_DRV_NAME, ##args)
#define NVMEV_ERROR(string, args...) printk(KERN_ERR "%s: " string, NVMEV_DRV_NAME, ##args)
/* Rate-limited error: for messages that can fire once per NAND op / per failed
 * write in an overload regime. An unbounded printk from the single real-time
 * dispatcher thread starves it (admin/IO timeout -> controller reset), so any
 * per-op error path must use this variant. */
#define NVMEV_ERROR_RL(string, args...) \
	printk_ratelimited(KERN_ERR "%s: " string, NVMEV_DRV_NAME, ##args)
#define NVMEV_ASSERT(x) BUG_ON((!(x)))

#ifdef CONFIG_NVMEV_DEBUG
#define  NVMEV_DEBUG(string, args...) printk(KERN_INFO "%s: " string, NVMEV_DRV_NAME, ##args)
#ifdef CONFIG_NVMEV_DEBUG_VERBOSE
#define  NVMEV_DEBUG_VERBOSE(string, args...) printk(KERN_INFO "%s: " string, NVMEV_DRV_NAME, ##args)
#else
#define  NVMEV_DEBUG_VERBOSE(string, args...)
#endif
#else
#define NVMEV_DEBUG(string, args...)
#define NVMEV_DEBUG_VERBOSE(string, args...)
#endif


#define NR_MAX_IO_QUEUE 72
#define NR_MAX_PARALLEL_IO 16384

#define NVMEV_INTX_IRQ 15

#define PAGE_OFFSET_MASK (PAGE_SIZE - 1)
#define PRP_PFN(x) ((unsigned long)((x) >> PAGE_SHIFT))

#define KB(k) ((k) << 10)
#define MB(m) ((m) << 20)
#define GB(g) ((g) << 30)

#define BYTE_TO_KB(b) ((b) >> 10)
#define BYTE_TO_MB(b) ((b) >> 20)
#define BYTE_TO_GB(b) ((b) >> 30)

#define MS_PER_SEC(s) ((s)*1000)
#define US_PER_SEC(s) (MS_PER_SEC(s) * 1000)
#define NS_PER_SEC(s) (US_PER_SEC(s) * 1000)

#define LBA_TO_BYTE(lba) ((lba) << LBA_BITS)
#define BYTE_TO_LBA(byte) ((byte) >> LBA_BITS)

/*
 * DCTAG in-band tag.
 *
 * On a dctag-armed image the host ships every address with an 8-bit
 * death-cohort tag above bit W (the negotiated key width), so a tagged
 * address reads
 *
 *      [ tag 8 ][ key W ]        in 4 KiB page units (fsbno == daddr)
 *
 * Tag values follow the host wire enum (fs/xfs/xfs_buf.h): 0 = untagged,
 * 1 = LOG, 2 = META_DYN, 3 = META_PERM, [4, 254] = hashed cohorts.
 * Everything the device *stores or indexes* -- L2P, rmap, die pinning, the
 * backing pool, the backing-store byte offset -- keys off the untagged
 * value; the tag drives placement only.  The masks are all-ones while dctag
 * is off, so a strip is branch-free and bit-identical to the untagged
 * behaviour.
 *
 * The strip has to be applied at every site that reads an address off a
 * command, and there are two independent consumer layers (timing/mapping in
 * conv_ftl, data in io.c and the capacity-advertisement admission) -- audit
 * them by the *operation*, not by name.
 */
#define DCTAG_TAG_BITS (8)

/* first hashed-cohort value of the wire enum; 1..3 are journal/metadata */
#define DCTAG_HASH_BASE (4)

extern uint32_t nvmev_dctag_w; /* negotiated key width W; 0 = dctag off */
extern uint64_t nvmev_dctag_pg_mask; /* page-domain key mask (~0 when off) */
extern uint64_t nvmev_dctag_sec_mask; /* sector-domain key mask (~0 when off) */

/* sector domain (command slba / DSM range slba / backing byte offset) */
static inline uint64_t nvmev_dctag_key_lba(uint64_t slba)
{
	return slba & nvmev_dctag_sec_mask;
}

/* page domain (LPN) */
static inline uint64_t nvmev_dctag_key_pg(uint64_t lpn)
{
	return lpn & nvmev_dctag_pg_mask;
}

/* the 8-bit tag above the key (0 while dctag is off) */
static inline uint32_t nvmev_dctag_tag(uint64_t lpn)
{
	if (!nvmev_dctag_w)
		return 0;
	return (uint32_t)((lpn >> nvmev_dctag_w) & ((1U << DCTAG_TAG_BITS) - 1));
}

#define BITMASK32_ALL (0xFFFFFFFF)
#define BITMASK64_ALL (0xFFFFFFFFFFFFFFFF)
#define ASSERT(X)

#include "ssd_config.h"

struct nvmev_sq_stat {
	unsigned int nr_dispatched;
	unsigned int nr_dispatch;
	unsigned int nr_in_flight;
	unsigned int max_nr_in_flight;
	unsigned long long total_io;
};

struct nvmev_submission_queue {
	int qid;
	int cqid;
	int priority;
	bool phys_contig;

	int queue_size;

	struct nvmev_sq_stat stat;

	struct nvme_command __iomem **sq;
	void *mapped;

	/* [instrumentation] SQ-sojourn first-violation capture: wall-clock at
	 * which each SQ slot was first covered by a doorbell write (dispatcher
	 * cpu_clock domain, same as nsecs_start). dbg_seen_db = stamp cursor. */
	unsigned long long *dbg_first_seen;
	int dbg_seen_db;
};

struct nvmev_completion_queue {
	int qid;
	int irq_vector;
	bool irq_enabled;
	bool interrupt_ready;
	bool phys_contig;

	spinlock_t entry_lock;
	struct mutex irq_lock;

	int queue_size;

	int phase;
	int cq_head;
	int cq_tail;

	struct nvme_completion __iomem **cq;
	void *mapped;
};

struct nvmev_admin_queue {
	int phase;

	int sq_depth;
	int cq_depth;

	int cq_head;

	struct nvme_command __iomem **nvme_sq;
	struct nvme_completion __iomem **nvme_cq;
};

#define NR_SQE_PER_PAGE (PAGE_SIZE / sizeof(struct nvme_command))
#define NR_CQE_PER_PAGE (PAGE_SIZE / sizeof(struct nvme_completion))

#define SQ_ENTRY_TO_PAGE_NUM(entry_id) (entry_id / NR_SQE_PER_PAGE)
#define CQ_ENTRY_TO_PAGE_NUM(entry_id) (entry_id / NR_CQE_PER_PAGE)

#define SQ_ENTRY_TO_PAGE_OFFSET(entry_id) (entry_id % NR_SQE_PER_PAGE)
#define CQ_ENTRY_TO_PAGE_OFFSET(entry_id) (entry_id % NR_CQE_PER_PAGE)

struct nvmev_config {
	unsigned long memmap_start; // byte
	unsigned long memmap_size; // byte

	unsigned long storage_start; //byte
	unsigned long storage_size; // byte

	unsigned int cpu_nr_dispatcher;
	unsigned int nr_io_workers;
	unsigned int cpu_nr_io_workers[32];

	/* TODO Refactoring storage configurations */
	unsigned int nr_io_units;
	unsigned int io_unit_shift; // 2^

	unsigned int read_delay; // ns
	unsigned int read_time; // ns
	unsigned int read_trailing; // ns
	unsigned int write_delay; // ns
	unsigned int write_time; // ns
	unsigned int write_trailing; // ns
};

struct nvmev_io_work {
	int sqid;
	int cqid;

	int sq_entry;
	unsigned int command_id;

	unsigned long long nsecs_start;
	unsigned long long nsecs_target;

	/* [instrumentation] doorbell-first-seen stamp carried from the SQ
	 * (0 for internal ops) */
	unsigned long long nsecs_first_seen;

	unsigned long long nsecs_enqueue;
	unsigned long long nsecs_copy_start;
	unsigned long long nsecs_copy_done;
	unsigned long long nsecs_cq_filled;

	bool is_copied;
	bool is_completed;

	unsigned int status;
	unsigned int result0;
	unsigned int result1;

	bool is_internal;
	void *write_buffer;
	size_t buffs_to_release;

	unsigned int next, prev;
};

struct nvmev_io_worker {
	struct nvmev_io_work *work_queue;

	unsigned int free_seq; /* free io req head index */
	unsigned int free_seq_end; /* free io req tail index */
	unsigned int io_seq; /* io req head index */
	unsigned int io_seq_end; /* io req tail index */

	/* F2b: outstanding work items (alloc'd, not yet reclaimed). Written on
	 * the dispatcher thread only (alloc + reclaim both run there). The SQ
	 * admission gate refuses new host commands when this nears
	 * NR_MAX_PARALLEL_IO, so the silent-drop path in __enqueue_io_req can
	 * no longer be reached by an internal-op (refund) flood. */
	int nr_inflight;

	unsigned long long latest_nsecs;

	unsigned int id;
	struct task_struct *task_struct;
	char thread_name[32];
};

struct nvmev_dev {
	struct pci_bus *virt_bus;
	void *virtDev;
	struct pci_header *pcihdr;
	struct pci_pm_cap *pmcap;
	struct pci_msix_cap *msixcap;
	struct pcie_cap *pciecap;
	struct pci_ext_cap *extcap;

	struct pci_dev *pdev;

	struct nvmev_config config;
	struct task_struct *nvmev_dispatcher;

	void *storage_mapped;

	struct nvmev_io_worker *io_workers;
	unsigned int io_worker_turn;

	void __iomem *msix_table;

	bool intx_disabled;

	struct __nvme_bar *old_bar;
	struct nvme_ctrl_regs __iomem *bar;

	u32 *old_dbs;
	u32 __iomem *dbs;

	struct nvmev_ns *ns;
	unsigned int nr_ns;
	unsigned int nr_sq;
	unsigned int nr_cq;

	struct nvmev_admin_queue *admin_q;
	struct nvmev_submission_queue *sqes[NR_MAX_IO_QUEUE + 1];
	struct nvmev_completion_queue *cqes[NR_MAX_IO_QUEUE + 1];

	unsigned int mdts;

	struct proc_dir_entry *proc_root;
	struct proc_dir_entry *proc_read_times;
	struct proc_dir_entry *proc_write_times;
	struct proc_dir_entry *proc_io_units;
	struct proc_dir_entry *proc_stat;
	struct proc_dir_entry *proc_debug;

	unsigned long long *io_unit_stat;
};

struct nvmev_request {
	struct nvme_command *cmd;
	uint32_t sq_id;
	uint64_t nsecs_start;
};

struct nvmev_result {
	uint32_t status;
	uint64_t nsecs_target;
	uint64_t result;   /* for Zone Append: allocated SLBA */
};

struct nvmev_ns {
	uint32_t id;
	uint32_t csi;
	uint64_t size;
	void *mapped;

	/*conv ftl or zns or kv*/
	uint32_t nr_parts; // partitions
	void *ftls; // ftl instances. one ftl per partition

	/*io command handler*/
	bool (*proc_io_cmd)(struct nvmev_ns *ns, struct nvmev_request *req,
			    struct nvmev_result *ret);

	/*specific CSS io command identifier*/
	bool (*identify_io_cmd)(struct nvmev_ns *ns, struct nvme_command cmd);
	/*specific CSS io command processor*/
	unsigned int (*perform_io_cmd)(struct nvmev_ns *ns, struct nvme_command *cmd,
				       uint32_t *status);
};

// VDEV Init, Final Function
extern struct nvmev_dev *nvmev_vdev;
struct nvmev_dev *VDEV_INIT(void);
void VDEV_FINALIZE(struct nvmev_dev *nvmev_vdev);

/* Raw device horizon (raw-horizon gate): the furthest RAW (unclamped) NAND
 * completion time ever booked, updated by chmodel_request. The admission
 * gate in nvmev_proc_io_sq paces SQ consumption against THIS signal (not
 * the clamped dev_busy_until), so the emulated timeline can never balloon
 * beyond raw_horizon_us + one write's worth of GC bookings. Single-writer
 * (dispatcher thread). */
extern unsigned long long nvmev_raw_busy_until_ns;

/* [instrumentation] admission-gate and dispatcher counters.
 * Single-writer (dispatcher thread) debug counters; read racily by
 * /proc/nvmev/ftl. */
extern unsigned long long nvmev_dbg_gate_breaks;         /* bp-gate break count */
extern unsigned long long nvmev_dbg_gate_stall_max_ns;   /* longest gate-closed window */
extern unsigned long long nvmev_dbg_gate_stall_ge10s;    /* windows >= 10 s */
extern unsigned long long nvmev_dbg_sq_consumed;         /* IO SQ entries consumed */
extern unsigned long long nvmev_dbg_disp_dbs_max_ns;     /* longest nvmev_proc_dbs() call */
extern unsigned long long nvmev_dbg_disp_gap_max_ns;     /* longest dispatcher loop gap */
extern unsigned long long nvmev_dbg_admin_cmds;          /* admin commands serviced */
extern unsigned long long nvmev_dbg_admin_aborts;        /* Abort cmds swallowed (no CQE) */
extern unsigned long long nvmev_dbg_chmodel_ahead_max_ns;/* max request_time - cur_time */
extern unsigned long long nvmev_dbg_chmodel_walk_max;    /* max credit-ring walk iters */
extern unsigned long long nvmev_dbg_rawgate_breaks;      /* raw-horizon gate break count */
extern unsigned long long nvmev_dbg_rawgate_stall_max_ns;/* longest raw-gate-closed window */
extern unsigned long long nvmev_dbg_wqgate_breaks;       /* work-queue-full admission breaks */
extern unsigned long long nvmev_dbg_wq_inflight_max;     /* per-worker inflight watermark */
extern unsigned long long nvmev_dbg_enq_drops;           /* host completions dropped (bug!) */

/* [instrumentation] SQ-sojourn first-violation capture.
 * Per-command 3-stage decomposition: doorbell first-seen -> SQ consume ->
 * CQE post. */
extern unsigned long long nvmev_dbg_sojourn_max_ns;      /* max host-cmd doorbell->CQE */
extern unsigned long long nvmev_dbg_sojourn_ge10s;       /* completed sojourns in [10s,20s) */
extern unsigned long long nvmev_dbg_sojourn_ge20s;       /* completed sojourns >= 20 s */
extern bool nvmev_dbg_firstvio_latched;                  /* first violation dumped */

/* [instrumentation] per-die raw-horizon spread probe: distribution
 * of next_lun_avail_time - wall over all dies. Distinguishes honest saturation
 * (most dies ahead) from global-scalar over-serialization (one hot die drags
 * nvmev_raw_busy_until_ns while the rest sit idle). Implemented in conv_ftl.c
 * (zeroed result when the conv FTL is not active). */
struct nvmev_dbg_die_spread {
	int n_total, n_ahead;
	unsigned long long max_ns, p2_ns, sum_ns;
	int max_part, max_ch, max_lun;
};
void nvmev_dbg_compute_die_spread(struct nvmev_dbg_die_spread *s);

/* Die-aware raw-horizon aggregate for the raw-horizon admission gate.
 * Returns the die count (0 = conv FTL inactive) with mean/max backlog beyond
 * `now`. Implemented in conv_ftl.c. */
int conv_die_horizon(unsigned long long now, unsigned long long *mean_ns,
		     unsigned long long *max_ns);

// OPS_PCI
bool nvmev_proc_bars(void);
bool NVMEV_PCI_INIT(struct nvmev_dev *dev);
void nvmev_signal_irq(int msi_index);

// OPS ADMIN QUEUE
void nvmev_proc_admin_sq(int new_db, int old_db);
void nvmev_proc_admin_cq(int new_db, int old_db);

// OPS I/O QUEUE
struct buffer;
void schedule_internal_operation(int sqid, unsigned long long nsecs_target,
				struct buffer *write_buffer, size_t buffs_to_release);
void NVMEV_IO_WORKER_INIT(struct nvmev_dev *nvmev_vdev);
void NVMEV_IO_WORKER_FINAL(struct nvmev_dev *nvmev_vdev);
int nvmev_proc_io_sq(int qid, int new_db, int old_db);
void nvmev_proc_io_cq(int qid, int new_db, int old_db);

#endif /* _LIB_NVMEV_H */
