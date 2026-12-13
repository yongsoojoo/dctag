// SPDX-License-Identifier: GPL-2.0-only
/* Modified for DCTAG (FAST '27 artifact), 2026, from NVMeVirt commit 61c90f7;
 * see README.md in this directory. */

#include <linux/vmalloc.h>
#include <linux/ktime.h>
#include <linux/sched/clock.h>
#include <linux/highmem.h>
#include <linux/io.h>
#include <linux/uaccess.h>
#include <linux/proc_fs.h>
#include <linux/seq_file.h>
#include <linux/version.h>
#include <linux/hashtable.h>
#include <linux/log2.h>
#include <linux/math64.h>

#include "nvmev.h"
#include "conv_ftl.h"
#include "capadv.h"
#include "trace.h"

/*
 * WAF/GC observability (R0). All counters are mutated on the dispatcher
 * thread only (io cmd path + foreground GC), same single-writer contract as
 * the rest of the conv path -- no locking. Reads via /proc/nvmev/ftl are
 * informational. Aggregated across SSD_PARTITIONS instances.
 * WAF = (host_wr_pgs + gc_wr_pgs) / host_wr_pgs for the modeled FTL policy.
 */
struct conv_ftl_stats {
	uint64_t host_wr_pgs;   /* pages programmed for host writes */
	uint64_t gc_wr_pgs;     /* pages programmed by GC valid-copy */
	uint64_t gc_rd_pgs;     /* pages read by GC valid-copy */
	uint64_t gc_erases;     /* blocks erased (GC-only path) */
	uint64_t gc_execs;      /* GC invocations with a victim (do_gc + pu_do_gc) */
	uint64_t gc_stall_ns;   /* wall-clock dispatcher time inside foreground GC (headroom) */
	uint64_t dsm_trim_pgs;  /* pages invalidated via DSM deallocate */
	uint32_t free_line_min; /* minimum observed free_line_cnt (UINT_MAX = unsampled) */

	/* y-axis PI/PU counters */
	uint64_t pu_opens;      /* host-facing PU opens (incl. overflow-chain opens) */
	uint64_t pu_reopens;    /* PARKED -> OPEN resumptions */
	uint64_t pu_parks;      /* OPEN -> PARKED demotions */
	/* park residency: how LONG a partially-written block is held open is the
	 * physical cost of P_active > P_open -- vendors bound open blocks by
	 * count AND by time.  Pages-elapsed is the workload-normalized axis; ns
	 * is host wall time and only indicative. */
	uint64_t park_dur_n;    /* completed park intervals */
	uint64_t park_ns_sum, park_ns_max;
	uint64_t park_pgs_sum, park_pgs_max; /* host pages written while parked */
	uint64_t park_hist[8];  /* pages elapsed: <1K,<4K,<16K,<64K,<256K,<1M,<4M,>= */
	uint64_t pu_seals_nat;  /* seals with the block fully programmed */
	uint64_t pu_seals_early;/* early seals (park cap / GC-dest retire) */
	uint64_t pu_seals_safety;/* safety-net forced seals -- expected ~0 */
	uint64_t pu_seals_stale;/* open-block residency limit: seals of a PU whose
				 * last host write is PU_STALE_TICKS back */
	uint64_t pu_park_degen; /* pu_park() whose pad completed the block -> seal */
	uint64_t pu_target_calls;/* host PU routings (denominator for bound hits) */
	uint64_t pu_bound_hits; /* ... satisfied by the exact-tag binding lookup */
	uint64_t pu_appends;    /* cross-tag appends into a foreign open/parked PU */
	uint64_t pu_resident_max;/* max resident tags observed on a single PU */
	uint64_t pad_pgs;       /* dummy pages programmed to close partial wordlines */
	uint64_t forfeit_pgs;   /* free pages forfeited by early seal (space-amp) */

	/* dctag decode.  The tag histogram is the direct cross-check against the
	 * host: FIEMAP physical block >> W must produce the same distribution. */
	uint64_t tag_pgs_total;
	uint64_t tag_pgs_meta;  /* wire classes 1..3 (journal/metadata) */
	uint64_t tag_pgs_data;  /* tag 0 (unlabelled) and hashed cohorts */
	uint64_t tag_hist[256];
	/* seal-time purity witness: distinct wire tags a PU carried, and the
	 * host pages elapsed since the PU's own last write, sampled at seal */
	uint64_t seal_ntags_hist[9];   /* <=1,2,<=4,...,<=128,>128 (host PUs) */
	uint64_t gcseal_ntags_hist[9]; /* same, GC destination PUs */
	uint64_t seal_idle_hist[8];    /* park_hist buckets */

	/* GC origin split: copies by whether their source line was host- or
	 * GC-written -- makes an attenuated placement effect decomposable. */
	uint64_t gc_copy_src_host;
	uint64_t gc_copy_src_gc;

	/* [instrumentation] GC victim / pool validity histograms.
	 *   vic_*  : validity of each line GC actually erased.
	 *   pool_* : validity of every line in victim_line_pq, sampled
	 *            periodically (the victim is the pool's argmin).
	 * Buckets are sixteenths of pgs_per_line.  Identity gate (conv arm):
	 * vic_vpc_sum / (vic_n * pgs_per_line) == gc_wr_pgs / (gc_execs *
	 * pgs_per_line); vic_n + vic_pu_n == gc_execs. */
	uint64_t vic_hist[16];
	uint64_t vic_vpc_sum;  /* valid pages carried off victims (= gc_wr_pgs) */
	uint64_t vic_n;        /* victims popped in select_victim_line (conv path) */
	uint64_t vic_pu_hist[16];
	uint64_t vic_pu_vpc_sum;
	uint64_t vic_pu_n;     /* victims popped in pu_do_gc (PU path) */
	uint64_t vic_pu_zero_n;/* pu_do_gc victims with vpc == 0, exactly */
	uint64_t pool_hist[16];
	uint64_t pool_vpc_sum;
	uint64_t pool_lines_sum; /* lines walked, summed over all snapshots */
	uint64_t pool_snaps;
	uint64_t pool_cnt_mismatch; /* walked != victim_line_cnt (gate, expected 0) */
	uint64_t pool_zero_n;    /* pool lines with vpc == 0, summed over snaps */
	uint64_t runnerup_n;     /* runner-up observations (one per pu_do_gc pop) */
	uint64_t runnerup_zero_n;/* of those, runner-up vpc == 0 */
	uint64_t runnerup_vpc_hist[16];

	/* 3-tier placement policy: arrival-order default lane, promotion gate,
	 * demand-driven reclamation by succession handover: the successor tag inherits the victim's
	 * open PU in place.  handover_inherit_pgs is the victim mass already in
	 * the PU at handover -- the bounded 2-tag mixing a no-pad, zero-latency
	 * reclamation trades the certain pad of a seal for. */
	uint64_t pu_promotions;
	uint64_t pu_demotions;
	uint64_t pu_handover_inherit_pgs;

	/* [instrumentation] reserve-gate (pu_get_target guard=256 loop) cost */
	uint64_t resgate_calls;
	uint64_t resgate_iters;
	uint64_t resgate_iters_max;
	uint64_t resgate_ns;
	uint64_t resgate_ns_max;
	int resgate_logged;
};

static struct conv_ftl_stats cstats = { .free_line_min = UINT_MAX };

/* [instrumentation] channel (a): validity bucket, sixteenths of the ERASE UNIT.
 * The unit differs by GC path (line on do_gc/pu_do_gc, per-die block on
 * do_gc_die), but validity is a fraction, so the buckets stay comparable across
 * paths and 1/(1 - v_vic) holds per erase unit whatever its size.  Defined here
 * rather than beside the GC code because do_gc_die precedes all of it. */
static inline uint32_t validity_bucket(int vpc, uint64_t pgs_per_unit)
{
	uint64_t b;

	if (vpc <= 0 || !pgs_per_unit)
		return 0;
	b = ((uint64_t)vpc * 16u) / pgs_per_unit;
	return b > 15 ? 15 : (uint32_t)b;
}
/* [instrumentation] event hook for first-divergence analysis (ftlsim --evlog).
 * One record per GC pop and per line seal, so the vanilla and PU arms can be
 * diffed event-by-event instead of only at the aggregate.  The sink is
 * installed by the userspace driver (tools/ftlsim); it stays NULL in the
 * kernel build, where the cost is one predicted-not-taken test and no
 * record is written.
 *   kind 0 = GC pop, conv path      2 = seal, host line
 *        1 = GC pop, PU path        3 = seal, GC-destination line          */
void (*ftlsim_evt)(int kind, uint64_t host_wr, int line_id, int vpc, int ipc,
		   int free_cnt, int victim_cnt, int full_cnt, long credits,
		   int runnerup_vpc);

static struct conv_ftl *g_conv_ftls; /* live line-state view for the proc show */
static uint32_t g_nr_parts;

/*
 * y-axis PU placement (dctag): PI (placement identity) = the 8-bit in-band
 * death-cohort tag itself -- the device treats the tag as a placement handle
 * (the FDP reclaim-unit analogue), with no device-side inference.
 * PU (Placement Unit) = full-channel-stripe superblock == one line (same
 * block index on every die) with per-die append cursors; the die inside a PU
 * is pinned by the LPN (die-local GC).
 * Bounded pool: open PUs <= pu_p_open, open+parked <= pu_p_active.  Eviction
 * = park-and-reopen (wordline pad, buffer released, same PU resumes), with a
 * per-PU park-count safety net.
 */

/* Defaults 8/8: open == active.  Harnesses should still pin P explicitly --
 * a device parameter delegated to the module default is how pins drift
 * between harnesses; the default only decides what an unpinned cell means. */
static int pu_p_open = 8;
module_param(pu_p_open, int, 0444);
MODULE_PARM_DESC(pu_p_open, "max host-facing OPEN PUs (staging-buffer/PLP budget), default 8");

static int pu_p_active = 8;
module_param(pu_p_active, int, 0444);
MODULE_PARM_DESC(pu_p_active, "max OPEN+PARKED PUs (P_active, >= pu_p_open), default 8");

/* per-PU park count cap before the safety-net early-seal */
#define PU_PARK_MAX (8)

/*
 * Three-tier placement policy knobs (arrival-order default lane / promotion /
 * demand-driven reclamation).  The tier structure, the demand-driven
 * reclamation trigger, activity as the sole victim key, and "no slot pressure
 * => a promoted tag keeps its PU" are the design of Section 3.4 of the paper.
 *
 * The two guards are absolute thresholds, independent of p_open: slot
 * allocation among promoted tags is by share order (below), so the gate's
 * only job is to keep thin continuous streams (journal, metadata: < 1 per
 * mille) from taking a slot, and the margin's only job is to stop equal-rate
 * cohorts from evicting each other in a cycle.  Both are set from a sweep
 * (gate 25..500 per mille x margin 1..8, RocksDB db_bench /
 * mixgraph / Kafka, P 2..9, order-permutation envelope on the scarce cells):
 * at P >= cohorts every gate in 25..250 and every margin in 1..8 gives the
 * same result; below the cohort count margin 1 thrashes and a gate at or
 * above the smallest cohort's share (Kafka, 8 x 124 per mille) delays
 * promotion.  75 sits well below any cohort seen and two decades above the
 * background streams.  The gate is not tied to 1/p_open: the design has no
 * such coupling.
 * pu_share_promote_pm > 1000 is unreachable by construction and is the
 * conservative lower bound (no promotion => one arrival-order log == vanilla).
 */
static int pu_share_promote_pm = 75;
module_param(pu_share_promote_pm, int, 0444);
MODULE_PARM_DESC(pu_share_promote_pm,
		 "promotion gate: per-mille of host writes a tag must hold to be promoted (absolute, independent of p_open; default 75); >1000 disables promotion");

static int pu_ewma_lambda_shift = 2;
module_param(pu_ewma_lambda_shift, int, 0444);
MODULE_PARM_DESC(pu_ewma_lambda_shift, "EWMA weight exponent: lambda = 1/(1<<shift), default 2");

static int pu_evict_margin = 2;
module_param(pu_evict_margin, int, 0444);
MODULE_PARM_DESC(pu_evict_margin,
		 "reclamation guard: candidate share must exceed the victim's by this factor (thrash guard for uniform-rate carriers)");

/*
 * Which die a write lands on, INSIDE the PU the y axis already chose.  When the
 * die is a function of the LBA (policy 0), a PU becomes unusable the moment
 * that one die fills, even with three dies still free, which forces early seals
 * and opens a gap between the best die-legal match and the best match
 * overall.  FDP does not work that way -- a reclaim handle selects
 * the BLOCK and the device fills it in write order -- so policy 1 is the
 * conventional model and lets the y axis be measured without the x axis on top.
 *   0 = LBA-pinned (die = die_of_lpn,
 *       which is what buys die-local GC)
 *   1 = write-order round robin within the PU (conventional / FDP); a PU is
 *       usable while ANY die has room, and die-local GC is given up.  The
 *       cursor steps at oneshot-page granularity, matching what
 *       advance_write_pointer() does -- see pu_advance_rr()
 * Policy 0 is the vendored baseline's behaviour, kept for comparison.
 * The default is 1: the conventional model is the fair comparison
 * ground for an FDP/Streams-relative claim, and die-local GC is not
 * part of what this device evaluates (the placement unit is the PU,
 * not the die).
 */
static int pu_die_policy = 1;
module_param(pu_die_policy, int, 0444);
MODULE_PARM_DESC(pu_die_policy, "die choice inside a PU: 0=LBA-pinned, 1=write-order RR (default)");

/*
 * Open-block residency limit.  A real controller bounds open-block residency
 * (program disturb / retention on an unclosed block) and pays a padded close.
 * pum->tick advances once per host page write, so this is an absolute
 * write-count budget, deliberately NOT scaled by pu_p_open: the physical
 * analogue is absolute, and a pool-scaled budget would silently move when
 * the pool axis is swept.
 */
#define PU_STALE_TICKS (1024ULL << 12)

/* W4 (discard) fairness: ONCS.DSM is otherwise advertised only under the
 * decoupled capacity advertisement, so a legacy namespace cannot even
 * receive a trim.  Default 0 keeps every existing experiment's device
 * identity unchanged (mkfs.xfs discards by default on a capable device). */
static int dsm_force = 0;
module_param(dsm_force, int, 0444);
MODULE_PARM_DESC(dsm_force, "advertise ONCS.DSM even without the decoupled capacity advertisement (0=default)");

bool conv_dsm_forced(void)
{
	return dsm_force != 0;
}

/*
 * GC-relocation destination.  The per-page tag is persisted OOB-style
 * alongside the rmap (tag_map, one byte per physical page), so a GC copy
 * carries the identity the early strip removed from the L2P key.  The copy
 * goes to the per-temperature GC pool (the cohort-loss channel); 0 is the only
 * value of gc_affinity, which names that destination.
 */
static int gc_affinity = 0;
module_param(gc_affinity, int, 0444);
MODULE_PARM_DESC(gc_affinity, "GC relocation destination: 0 = per-temperature pool (the only value)");

int conv_gc_affinity_mode(void)
{
	return gc_affinity;
}

/* true when `tag` names a journal/metadata class rather than user data.
 * Tag 0 is NOT one of them (0 = unlabelled user data on the wire enum). */
static inline bool dctag_tag_is_meta(uint32_t tag)
{
	return tag && tag < DCTAG_HASH_BASE;
}

/*
 * FTL-policy half of the dctag contract (the address-space half is in main.c
 * __validate_configs).  Every violation is fatal rather than a silent
 * downgrade.
 */
int conv_tag_check(void)
{
	int bad = 0;

	if (SSD_PARTITIONS != 1) {
		NVMEV_ERROR("[dctag_w]: needs SSD_PARTITIONS==1 (built with %d) -- the lpn%%n "
			    "interleave would shred the tagged address\n",
			    SSD_PARTITIONS);
		bad = 1;
	}
	if (NS_SSD_TYPE_0 != SSD_TYPE_CONV) {
		NVMEV_ERROR("[dctag_w]: only the conventional FTL decodes dctag\n");
		bad = 1;
	}
	if (gc_affinity != 0) {
		NVMEV_ERROR("[dctag_w]: gc_affinity must be 0 (got %d)\n", gc_affinity);
		bad = 1;
	}
	if (pu_share_promote_pm < 0) {
		NVMEV_ERROR("[dctag_w]: pu_share_promote_pm must be >= 0 (got %d)\n",
			    pu_share_promote_pm);
		bad = 1;
	}
	if (pu_ewma_lambda_shift < 1 || pu_ewma_lambda_shift > 15) {
		NVMEV_ERROR("[dctag_w]: pu_ewma_lambda_shift must be in [1,15] (got %d)\n",
			    pu_ewma_lambda_shift);
		bad = 1;
	}
	if (pu_evict_margin < 1) {
		NVMEV_ERROR("[dctag_w]: pu_evict_margin must be >= 1 (got %d)\n",
			    pu_evict_margin);
		bad = 1;
	}
	return bad ? -EINVAL : 0;
}

static inline uint32_t nr_dies(struct conv_ftl *ftl)
{
	return ftl->ssd->sp.nchs * ftl->ssd->sp.luns_per_ch;
}

static inline uint32_t die_of_lpn(struct conv_ftl *ftl, uint64_t lpn)
{
	struct ssdparams *spp = &ftl->ssd->sp;
	uint64_t fp = lpn / spp->pgs_per_flashpg;

	return fp % nr_dies(ftl); /* fp%nchs = ch, (fp/nchs)%luns = lun (CWD) */
}

static inline void die_to_chlun(struct conv_ftl *ftl, uint32_t die, uint32_t *ch, uint32_t *lun)
{
	*ch = die % ftl->ssd->sp.nchs;
	*lun = die / ftl->ssd->sp.nchs;
}

/* ------------------- y-axis PI/PU placement ------------------- */

enum pu_state { PU_ST_FREE = 0, PU_ST_OPEN, PU_ST_PARKED, PU_ST_SEALED };

#define PU_TEMP_COLD 0
#define PU_TEMP_HOT 1
#define PU_MAX_TEMPS 2 /* storage bound; pu_nr_temps is the live count */
#define PU_PI_NONE (~0ULL)
/* The arrival-order default lane's placement identity.  Deliberately outside
 * the 8-bit wire-tag range so the lane is a first-class PI in pi_hash and
 * every existing binding/lookup/fill path serves it unchanged. */
#define PU_PI_DEFAULT (256ULL)
#define PU_PI_SLOTS (257) /* 256 wire tags + the default lane */
/*
 * GC-side budget.  Every free line withheld here is charged to the placement
 * mechanism in a paired WAF comparison, so the defaults withhold no more than
 * the vanilla arm does.
 *
 *   pu_nr_temps    the temperature axis is inert here: both the host path and
 *                  gc_write_page() hardcode PU_TEMP_COLD and PU_TEMP_HOT is
 *                  never assigned anywhere in this file, so the second class
 *                  can never be populated.  Only the sizing of the residual-PU
 *                  machinery depends on it.
 *
 *   pu_gc_dest_max the second concurrent GC destination exists so that a
 *                  die-full dest is not early-sealed with a whole-line
 *                  forfeit.  That is a pu_die_policy=0 (LBA-pinned die)
 *                  concept: under the policy-1 default (write-order round
 *                  robin), pu_die_for() only
 *                  returns -1 when EVERY die is full, so the extra slot
 *                  cannot bind (pu_seals_safety is 0 on every measured cell).
 *
 * Defaults therefore match upstream NVMeVirt, which has a single GC write
 * pointer and gc_thres_lines = 2 ("host write, gc"): 1 * (1 + 1) = 2, the same
 * two lines conv_init_params() gives the vanilla arm.  Larger values remain
 * reachable for A/B, as pu_die_policy=0 does.
 */
static int pu_nr_temps = 1;
module_param(pu_nr_temps, int, 0444);
MODULE_PARM_DESC(pu_nr_temps,
		 "live GC temperature classes, 1..2 (default 1; only COLD is ever assigned)");
static int pu_gc_dest_max = 1;
module_param(pu_gc_dest_max, int, 0444);
MODULE_PARM_DESC(pu_gc_dest_max,
		 "concurrent open GC destination PUs per temperature (default 1 = upstream gc_wp)");
/* printed in the pu_gc_budget dump line: vanilla's gc_thres_lines_high */
static const int pu_gc_free_thres = 2;
/*
 * GC cadence on the PU path is vanilla's write-credit controller: do_gc()
 * refills the credit by victim_line->ipc, so GC frequency tracks the space a
 * reclaim actually recovers, and at pu_p_open=1 (every tag routes to the one
 * arrival-order lane, no PU can be promoted) the PU path reproduces the
 * vanilla arm exactly.
 */

/* GC batch hysteresis, identical on both arms (a sensitivity knob).
 * The trigger stays at gc_thres_lines_high; once triggered, GC continues as a
 * batch until free lines exceed gc_thres_lines + gc_hyst_extra.  0 = stock
 * NVMeVirt: one reclaim per trigger.  The pacing-sensitivity numbers of the
 * evaluation use this knob. */
static int gc_hyst_extra;
module_param(gc_hyst_extra, int, 0444);
MODULE_PARM_DESC(gc_hyst_extra, "GC batch hysteresis in free lines above gc_thres_lines (0 = stock)");

/* Free lines the host allocator may never consume, held so a GC pass can always
 * open its destinations and relocate a victim's valid pages BEFORE that victim
 * is erased.  Derived from the live counts. */
static inline int pu_gc_reserve(void)
{
	return pu_nr_temps * (pu_gc_dest_max + 1);
}
#define PU_B_TRACK_N 256

struct pu {
	int id; /* == line id == the per-die block index (superblock) */
	uint8_t state;
	uint8_t temp;
	bool gc_dest; /* GC destination PU: outside pool bounds and pi_hash */
	bool gc_written; /* this line was filled by GC copies, not host writes.
			  * Latched at open (== gc_dest there) and read when the
			  * line later becomes a GC victim, which is what gives
			  * the copy its origin (cstats.gc_copy_src_*). */
	uint32_t full_dies; /* dies whose cursor reached pgs_per_blk */
	/* maintained mirrors of the two O(nr_dies) sums, so the selection
	 * paths need not recompute them per candidate. */
	uint64_t park_t_ns;   /* wall ns at park (0 = not parked) -- residency probe */
	uint64_t park_hostpgs;/* cstats.host_wr_pgs at park */
	uint32_t full_pgs;  /* sum(die_pg[]) -- "fullness" key (least-free = max) */
	uint32_t pad_debt;  /* sum((osp - die_pg[d] %% osp) %% osp) = pages this PU
			     * would burn as pad if parked right now (0 = free park) */
	uint32_t park_cnt;
	uint64_t owner_pi; /* bound while open/parked (PU_PI_NONE for gc_dest) */
	uint64_t lru_tick;
	uint32_t *die_pg; /* per-die next-page cursor [nr_dies] */
	uint32_t rr_die;  /* pu_die_policy=1: next die to try, round robin.  Unused
			   * (and left at 0) under policy 0, so it cannot perturb
			   * the default path. */
	uint8_t *wl_host; /* [nr_dies] host pages staged in the current partial
			   * wordline -- write-buffer bytes still resident; the
			   * wordline completer (host / pad / GC fill) releases
			   * exactly this many pages */
	struct hlist_node hnode; /* founding pi -> PU lookup (owner_pi; overflow chain) */
	struct list_head lent; /* open_list / parked_list membership (LRU order) */
	struct list_head res_list; /* appended foreign-PI residents (append binding);
				    * released en masse on seal / GC-unbind */
	uint32_t n_resident; /* length of res_list (appended PIs; founding excluded) */
};

/* one appended (foreign) PI resident in one PU (cross-PI append binding).
 * Founding/overflow-chain membership stays in pi_hash via pu->hnode; this node
 * tracks only PIs appended into a PU whose owner_pi differs, so a later write to
 * the same PI is routed back to that PU (binding persistence). */
struct pu_res {
	uint64_t pi;
	struct pu *pu;
	struct hlist_node hnode; /* binding_hash keyed by pi */
	struct list_head rent;   /* pu->res_list membership / free-pool link */
};

/*
 * Per-wire-tag statistics, the input to both the promotion gate and the
 * reclamation victim choice.  The table closes at exactly 256 entries because
 * the host already folded its unbounded cohorts into an 8-bit wire tag -- the
 * host-side fold is what makes device-side learning this cheap.
 */
struct tag_stat {
	uint64_t pgs_total;      /* host pages ever placed under this tag */
	uint32_t epoch_pgs;      /* pages accumulated in the epoch under way */
	uint32_t ewma_share;     /* Q16 share of host writes (65536 == 100%) */
	uint64_t last_seen_tick; /* pum->tick at this tag's last host page */
	bool promoted;           /* holds (or is entitled to) a dedicated PU */
};

struct pu_mgmt {
	struct pu *pus; /* [tt_lines] */
	uint32_t *cursors; /* [tt_lines * nr_dies] backing for pu->die_pg */
	uint8_t *wl_hosts; /* [tt_lines * nr_dies] backing for pu->wl_host */
	uint32_t n_open; /* host-facing OPEN PUs (gc_dest excluded) */
	uint32_t n_active; /* host-facing OPEN + PARKED */
	struct list_head open_list; /* head = LRU-coldest */
	struct list_head parked_list;
	DECLARE_HASHTABLE(pi_hash, 10);      /* founding/overflow-chain: owner_pi -> PU */
	DECLARE_HASHTABLE(binding_hash, 10); /* appended residents: pi -> pu_res (append binding) */
	uint64_t tick; /* logical LRU clock */
	uint16_t *pi_opens; /* [PU_PI_SLOTS] PUs opened per PI (time-dicing coeff, sat.) */
	struct tag_stat *tstat; /* [256] promotion/reclamation statistics */
	uint32_t epoch_pgs;     /* host pages accumulated toward the epoch boundary */
	uint32_t epoch_len;     /* E = pgs_per_line: one PU-worth of host writes */
	struct pu *gc_pu[PU_MAX_TEMPS]; /* legacy single GC dest (unused: gc_open chain) */
	struct list_head gc_open[PU_MAX_TEMPS]; /* per-temperature open GC dests (gc_open chain) */
	uint32_t gc_open_cnt[PU_MAX_TEMPS];     /* len(gc_open[temp]) <= pu_gc_dest_max */
	uint8_t *tag_seen; /* [tt_lines * 32] per-PU tag census bitmap; host
			    * writes + GC copies.  Measurement instrumentation:
			    * distinct tags per sealed PU (purity witness). */
	/* The successor line, taken out of the free pool at seal and consumed by
	 * the next host open.  It is a LINE, not an open PU: vanilla's wp holds a
	 * line with no identity attached, and binding one to a placement identity
	 * before a write asks for it is what made pu_close_stale() force-seal
	 * never-written PUs and forfeit whole lines.  See pu_line_hold_refill(). */
	struct line *line_hold;
	/* pre-allocated pu_res pool + freelist (fastpath alloc-free append binding) */
	struct pu_res *res_pool;
	struct list_head res_free;
	uint32_t res_cap;
};

static void pu_seal(struct conv_ftl *ftl, struct pu *pu, bool natural);
static void dctag_pu_census(struct conv_ftl *ftl, struct pu *pu); /* needs the rmap accessors */
static void pu_park_exit(struct pu *pu); /* park-residency probe (instrumentation) */
static void pu_barrier_seal_all(void);   /* window-boundary barrier */
/* Survives conv_ftl_stats_reset()'s memset by design: the barrier runs before
 * the reset so its pad cost lands in the discarded pre-window, but the count
 * still has to be reportable in the window that follows. */
static uint64_t pu_barrier_seals_last;
static bool pu_advance_cursor(struct conv_ftl *ftl, struct pu *pu, uint32_t die);
static struct pu *pu_get_gc_dest(struct conv_ftl *ftl, uint8_t temp, uint32_t die);
static void pu_gc_dest_hold(struct conv_ftl *ftl, uint8_t temp);
static void pu_line_hold_refill(struct conv_ftl *ftl);
static void init_pu_mgmt(struct conv_ftl *ftl);
static void remove_pu_mgmt(struct conv_ftl *ftl);
static void pu_tag_account(struct conv_ftl *ftl, uint32_t tag);

/* Which die a write should use inside `pu`, or -1 if this PU cannot take it.
 * The caller's LBA-derived `die` is mandatory (die-local GC), so one full die
 * retires the PU for that write even with the other dies empty. */
static inline int pu_die_for(struct conv_ftl *ftl, struct pu *pu, uint32_t die)
{
	struct ssdparams *spp = &ftl->ssd->sp;
	uint32_t i, n, d;

	if (!pu_die_policy)
		return (pu->die_pg[die] < (uint32_t)spp->pgs_per_blk) ? (int)die : -1;

	n = nr_dies(ftl);
	for (i = 0; i < n; i++) {
		d = (pu->rr_die + i) % n;
		if (pu->die_pg[d] < (uint32_t)spp->pgs_per_blk)
			return (int)d;
	}
	return -1;
}

/* Park the RR cursor after a page has been placed on `die`.
 *
 * advance_write_pointer() does not move to the next die after every page: it
 * fills a whole oneshot page (pgs_per_oneshotpg pages, one program unit) on the
 * current channel and only then steps sideways, which is what a real controller
 * does -- a oneshot program is indivisible.  Per-page round robin instead
 * interleaves four dies within one program unit.  It does not change WHICH
 * logical pages share a line (the line still seals after pgs_per_line host
 * writes, and the seal stream is identical either way), but it does change which
 * pages share a flash page, and therefore the order in which a victim's
 * survivors are handed to the GC destination.  At pu_p_open=1 the null arm has
 * to match vanilla here too, or the difference is later misattributed to cohort
 * separation.
 *
 * die_pg[die] is still the page about to be written, so the group closes when
 * (die_pg[die] + 1) is a multiple of pgs_per_oneshotpg. */
static inline void pu_advance_rr(struct conv_ftl *ftl, struct pu *pu, uint32_t die)
{
	struct ssdparams *spp = &ftl->ssd->sp;

	if (((pu->die_pg[die] + 1) % spp->pgs_per_oneshotpg) == 0)
		pu->rr_die = (die + 1) % nr_dies(ftl);
	else
		pu->rr_die = die;
}

/*
 * Placement identity (dctag): PI = the 8-bit wire tag itself.  No window
 * arithmetic, no device-side inference -- the tag is a placement handle
 * (the FDP reclaim-unit analogue).  Counters classify by the wire enum:
 * 1..3 = journal/metadata, everything else (0 and the hashed cohorts) = data.
 */
static uint64_t dctag_place_pi(struct conv_ftl *ftl, uint32_t tag, bool count)
{
	if (count) {
		cstats.tag_pgs_total++;
		cstats.tag_hist[tag & 0xFF]++;
		if (dctag_tag_is_meta(tag))
			cstats.tag_pgs_meta++;
		else
			cstats.tag_pgs_data++;
		pu_tag_account(ftl, tag & 0xFF);
	}
	return tag & 0xFF;
}

/* ---- cross-PI append: binding pool + insertion-policy helpers ---- */

static struct pu_res *pu_res_alloc(struct pu_mgmt *pum)
{
	struct pu_res *r;

	if (list_empty(&pum->res_free))
		return NULL; /* pool exhausted: skip binding (policy re-picks next time) */
	r = list_first_entry(&pum->res_free, struct pu_res, rent);
	list_del(&r->rent);
	return r;
}

static void pu_res_free(struct pu_mgmt *pum, struct pu_res *r)
{
	hlist_del_init(&r->hnode);
	list_add(&r->rent, &pum->res_free);
}

/* is `pi` already resident in `pu` (as founding owner or appended resident)? */
static bool pu_pi_bound_to(struct pu_mgmt *pum, uint64_t pi, struct pu *pu)
{
	struct pu_res *r;

	if (pu->owner_pi == pi)
		return true;
	hash_for_each_possible(pum->binding_hash, r, hnode, pi)
		if (r->pi == pi && r->pu == pu)
			return true;
	return false;
}

/* record that foreign PI `pi` now resides in `pu` (cross-PI append binding) */
static void pu_bind_resident(struct conv_ftl *ftl, uint64_t pi, struct pu *pu)
{
	struct pu_mgmt *pum = ftl->pum;
	struct pu_res *r;

	if (pu_pi_bound_to(pum, pi, pu))
		return;
	r = pu_res_alloc(pum);
	if (!r)
		return; /* graceful: unbound append, re-routed by policy on next write */
	r->pi = pi;
	r->pu = pu;
	hash_add(pum->binding_hash, &r->hnode, pi);
	list_add_tail(&r->rent, &pu->res_list);
	pu->n_resident++;
	cstats.pu_appends++;
	if ((uint64_t)pu->n_resident + 1 > cstats.pu_resident_max)
		cstats.pu_resident_max = pu->n_resident + 1;
}

/* release all appended residents of a PU (called at seal / GC-unbind) */
static void pu_release_residents(struct conv_ftl *ftl, struct pu *pu)
{
	struct pu_mgmt *pum = ftl->pum;
	struct pu_res *r, *tmp;

	list_for_each_entry_safe(r, tmp, &pu->res_list, rent) {
		list_del(&r->rent);
		pu_res_free(pum, r);
	}
	pu->n_resident = 0;
}

/* exact-PI lookup (binding persistence): the open/parked PU already hosting
 * `pi` (founding/overflow-chain via pi_hash, or appended via binding_hash) with
 * room on the pinned `die`. NULL if none. */
static struct pu *pu_lookup_bound(struct conv_ftl *ftl, uint64_t pi, uint8_t temp, uint32_t die)
{
	struct pu_mgmt *pum = ftl->pum;
	struct pu *p;
	struct pu_res *r;

	hash_for_each_possible(pum->pi_hash, p, hnode, pi) {
		if (p->owner_pi != pi || p->temp != temp)
			continue;
		if (pu_die_for(ftl, p, die) < 0)
			continue;
		return p;
	}
	hash_for_each_possible(pum->binding_hash, r, hnode, pi) {
		if (r->pi != pi)
			continue;
		p = r->pu;
		if (p->temp != temp)
			continue;
		if (pu_die_for(ftl, p, die) < 0)
			continue;
		return p;
	}
	return NULL;
}

/* choose an open/parked PU to append `pi` into (pool full):
 * fill-greedy -- fewest free pages = closest to seal.  Scans open+parked
 * (<= P_active, small); only PUs with room on the pinned die and matching
 * temperature qualify.  NULL if none. */
static struct pu *pu_pick_append_target(struct conv_ftl *ftl, uint64_t pi,
					uint8_t temp, uint32_t die)
{
	struct pu_mgmt *pum = ftl->pum;
	struct list_head *lists[2] = { &pum->open_list, &pum->parked_list };
	struct pu *bf = NULL, *p;
	uint32_t bf_full = 0;
	int li;

	for (li = 0; li < 2; li++) {
		list_for_each_entry(p, lists[li], lent) {
			if (p->temp != temp || p->gc_dest)
				continue;
			if (pu_die_for(ftl, p, die) < 0)
				continue;
			if (!bf || p->full_pgs > bf_full) {
				bf = p;
				bf_full = p->full_pgs;
			}
		}
	}
	return bf;
}

/* Seal census (measurement instrumentation): distinct wire tags this PU
 * carried (32 B bitmap popcount) + host pages elapsed since its own last
 * write (stale open-age).  Clears the bitmap for the line's next life. */
static void dctag_pu_census(struct conv_ftl *ftl, struct pu *pu)
{
	struct pu_mgmt *pum = ftl->pum;
	uint8_t *bm;
	uint32_t nd = 0, i;
	uint64_t idle;
	int b;

	if (!pum->tag_seen)
		return;
	bm = &pum->tag_seen[(uint64_t)pu->id * 32];
	for (i = 0; i < 32; i++)
		nd += hweight8(bm[i]);
	memset(bm, 0, 32);
	b = 0;
	while (b < 8 && nd > (1u << b))
		b++;
	if (pu->gc_dest) { /* GC dests carry census bits too; the idle age below
			    * is host-write-relative, so GC dests get the purity
			    * histogram only */
		cstats.gcseal_ntags_hist[b]++;
		return;
	}
	cstats.seal_ntags_hist[b]++;
	idle = pum->tick - pu->lru_tick;
	b = 0;
	while (b < 7 && idle >= (1024ULL << (2 * b)))
		b++;
	cstats.seal_idle_hist[b]++;
}

/* ---- end dir cascade ---- */

static inline bool last_pg_in_wordline(struct conv_ftl *conv_ftl, struct ppa *ppa)
{
	struct ssdparams *spp = &conv_ftl->ssd->sp;
	return (ppa->g.pg % spp->pgs_per_oneshotpg) == (spp->pgs_per_oneshotpg - 1);
}

static bool should_gc(struct conv_ftl *conv_ftl)
{
	return (conv_ftl->lm.free_line_cnt <= conv_ftl->cp.gc_thres_lines);
}

static inline bool should_gc_high(struct conv_ftl *conv_ftl)
{
	return conv_ftl->lm.free_line_cnt <= conv_ftl->cp.gc_thres_lines_high;
}

static inline struct ppa get_maptbl_ent(struct conv_ftl *conv_ftl, uint64_t lpn)
{
	return conv_ftl->maptbl[lpn];
}

static inline void set_maptbl_ent(struct conv_ftl *conv_ftl, uint64_t lpn, struct ppa *ppa)
{
	NVMEV_ASSERT(lpn < conv_ftl->ssd->sp.tt_logical_pgs);
	conv_ftl->maptbl[lpn] = *ppa;
}

static uint64_t ppa2pgidx(struct conv_ftl *conv_ftl, struct ppa *ppa)
{
	struct ssdparams *spp = &conv_ftl->ssd->sp;
	uint64_t pgidx;

	NVMEV_DEBUG_VERBOSE("%s: ch:%d, lun:%d, pl:%d, blk:%d, pg:%d\n", __func__,
			ppa->g.ch, ppa->g.lun, ppa->g.pl, ppa->g.blk, ppa->g.pg);

	pgidx = ppa->g.ch * spp->pgs_per_ch + ppa->g.lun * spp->pgs_per_lun +
		ppa->g.pl * spp->pgs_per_pl + ppa->g.blk * spp->pgs_per_blk + ppa->g.pg;

	NVMEV_ASSERT(pgidx < spp->tt_pgs);

	return pgidx;
}

static inline uint64_t get_rmap_ent(struct conv_ftl *conv_ftl, struct ppa *ppa)
{
	uint64_t pgidx = ppa2pgidx(conv_ftl, ppa);

	return conv_ftl->rmap[pgidx];
}

/* set rmap[page_no(ppa)] -> lpn */
static inline void set_rmap_ent(struct conv_ftl *conv_ftl, uint64_t lpn, struct ppa *ppa)
{
	uint64_t pgidx = ppa2pgidx(conv_ftl, ppa);

	conv_ftl->rmap[pgidx] = lpn;
}

/* order tag OOB: rides the same pgidx as the rmap */
#define GC_AFF_UNTAGGED 0xffu

static inline uint8_t get_tag_ent(struct conv_ftl *conv_ftl, struct ppa *ppa)
{
	return conv_ftl->tag_map[ppa2pgidx(conv_ftl, ppa)];
}

static inline void set_tag_ent(struct conv_ftl *conv_ftl, uint8_t tag, struct ppa *ppa)
{
	conv_ftl->tag_map[ppa2pgidx(conv_ftl, ppa)] = tag;
}

static inline int victim_line_cmp_pri(pqueue_pri_t next, pqueue_pri_t curr)
{
	return (next > curr);
}

static inline pqueue_pri_t victim_line_get_pri(void *a)
{
	return ((struct line *)a)->gc_pri;
}

static inline void victim_line_set_pri(void *a, pqueue_pri_t pri)
{
	((struct line *)a)->gc_pri = pri;
}

static inline size_t victim_line_get_pos(void *a)
{
	return ((struct line *)a)->pos;
}

static inline void victim_line_set_pos(void *a, size_t pos)
{
	((struct line *)a)->pos = pos;
}

static inline void consume_write_credit(struct conv_ftl *conv_ftl)
{
	conv_ftl->wfc.write_credits--;
}

static void foreground_gc(struct conv_ftl *conv_ftl);

static inline void check_and_refill_write_credit(struct conv_ftl *conv_ftl)
{
	struct write_flow_control *wfc = &(conv_ftl->wfc);
	if (wfc->write_credits <= 0) {
		foreground_gc(conv_ftl);

		wfc->write_credits += wfc->credits_to_refill;
	}
}

static void init_lines(struct conv_ftl *conv_ftl)
{
	struct ssdparams *spp = &conv_ftl->ssd->sp;
	struct line_mgmt *lm = &conv_ftl->lm;
	struct line *line;
	int i;

	lm->tt_lines = spp->blks_per_pl;
	NVMEV_ASSERT(lm->tt_lines == spp->tt_lines);
	lm->lines = vmalloc(sizeof(struct line) * lm->tt_lines);

	INIT_LIST_HEAD(&lm->free_line_list);
	INIT_LIST_HEAD(&lm->full_line_list);

	lm->victim_line_pq = pqueue_init(spp->tt_lines, victim_line_cmp_pri, victim_line_get_pri,
					 victim_line_set_pri, victim_line_get_pos,
					 victim_line_set_pos);

	lm->free_line_cnt = 0;
	for (i = 0; i < lm->tt_lines; i++) {
		lm->lines[i] = (struct line){
			.id = i,
			.ipc = 0,
			.vpc = 0,
			.pos = 0,
			.entry = LIST_HEAD_INIT(lm->lines[i].entry),
		};

		/* initialize all the lines as free lines */
		list_add_tail(&lm->lines[i].entry, &lm->free_line_list);
		lm->free_line_cnt++;
	}

	NVMEV_ASSERT(lm->free_line_cnt == lm->tt_lines);
	lm->victim_line_cnt = 0;
	lm->full_line_cnt = 0;
}

static void remove_lines(struct conv_ftl *conv_ftl)
{
	pqueue_free(conv_ftl->lm.victim_line_pq);
	vfree(conv_ftl->lm.lines);
}

static void init_write_flow_control(struct conv_ftl *conv_ftl)
{
	struct write_flow_control *wfc = &(conv_ftl->wfc);
	struct ssdparams *spp = &conv_ftl->ssd->sp;

	wfc->write_credits = spp->pgs_per_line;
	wfc->credits_to_refill = spp->pgs_per_line;
}

static inline void check_addr(int a, int max)
{
	NVMEV_ASSERT(a >= 0 && a < max);
}

static struct line *get_next_free_line(struct conv_ftl *conv_ftl)
{
	struct line_mgmt *lm = &conv_ftl->lm;
	struct line *curline = list_first_entry_or_null(&lm->free_line_list, struct line, entry);

	if (!curline) {
		NVMEV_ERROR("No free line left in VIRT !!!!\n");
		return NULL;
	}

	list_del_init(&curline->entry);
	lm->free_line_cnt--;
	if ((uint32_t)lm->free_line_cnt < cstats.free_line_min)
		cstats.free_line_min = lm->free_line_cnt;
	NVMEV_DEBUG("%s: free_line_cnt %d\n", __func__, lm->free_line_cnt);
	return curline;
}

static struct write_pointer *__get_wp(struct conv_ftl *ftl, uint32_t io_type)
{
	if (io_type == USER_IO) {
		return &ftl->wp;
	} else if (io_type == GC_IO) {
		return &ftl->gc_wp;
	}

	NVMEV_ASSERT(0);
	return NULL;
}

static void prepare_write_pointer(struct conv_ftl *conv_ftl, uint32_t io_type)
{
	struct write_pointer *wp = __get_wp(conv_ftl, io_type);
	struct line *curline = get_next_free_line(conv_ftl);

	NVMEV_ASSERT(wp);
	NVMEV_ASSERT(curline);

	/* wp->curline is always our next-to-write super-block */
	*wp = (struct write_pointer){
		.curline = curline,
		.ch = 0,
		.lun = 0,
		.pg = 0,
		.blk = curline->id,
		.pl = 0,
	};
}

static void advance_write_pointer(struct conv_ftl *conv_ftl, uint32_t io_type)
{
	struct ssdparams *spp = &conv_ftl->ssd->sp;
	struct line_mgmt *lm = &conv_ftl->lm;
	struct write_pointer *wpp = __get_wp(conv_ftl, io_type);

	NVMEV_DEBUG_VERBOSE("current wpp: ch:%d, lun:%d, pl:%d, blk:%d, pg:%d\n",
			wpp->ch, wpp->lun, wpp->pl, wpp->blk, wpp->pg);

	check_addr(wpp->pg, spp->pgs_per_blk);
	wpp->pg++;
	if ((wpp->pg % spp->pgs_per_oneshotpg) != 0)
		goto out;

	wpp->pg -= spp->pgs_per_oneshotpg;
	check_addr(wpp->ch, spp->nchs);
	wpp->ch++;
	if (wpp->ch != spp->nchs)
		goto out;

	wpp->ch = 0;
	check_addr(wpp->lun, spp->luns_per_ch);
	wpp->lun++;
	/* in this case, we should go to next lun */
	if (wpp->lun != spp->luns_per_ch)
		goto out;

	wpp->lun = 0;
	/* go to next wordline in the block */
	wpp->pg += spp->pgs_per_oneshotpg;
	if (wpp->pg != spp->pgs_per_blk)
		goto out;

	wpp->pg = 0;
	/* [instrumentation] kind 2/3: this line's composition is now fixed */
	if (ftlsim_evt)
		ftlsim_evt(io_type == GC_IO ? 3 : 2, cstats.host_wr_pgs, wpp->curline->id,
			   wpp->curline->vpc, wpp->curline->ipc, lm->free_line_cnt,
			   lm->victim_line_cnt, lm->full_line_cnt,
			   (long)conv_ftl->wfc.write_credits, -1);
	/* move current line to {victim,full} line list */
	if (wpp->curline->vpc == spp->pgs_per_line) {
		/* all pgs are still valid, move to full line list */
		NVMEV_ASSERT(wpp->curline->ipc == 0);
		list_add_tail(&wpp->curline->entry, &lm->full_line_list);
		lm->full_line_cnt++;
		NVMEV_DEBUG_VERBOSE("wpp: move line to full_line_list\n");
	} else {
		NVMEV_DEBUG_VERBOSE("wpp: line is moved to victim list\n");
		NVMEV_ASSERT(wpp->curline->vpc >= 0 && wpp->curline->vpc < spp->pgs_per_line);
		/* there must be some invalid pages in this line */
		NVMEV_ASSERT(wpp->curline->ipc > 0);
		wpp->curline->gc_pri = wpp->curline->vpc;
		pqueue_insert(lm->victim_line_pq, wpp->curline);
		lm->victim_line_cnt++;
	}
	/* current line is used up, pick another empty line */
	check_addr(wpp->blk, spp->blks_per_pl);
	wpp->curline = get_next_free_line(conv_ftl);
	NVMEV_DEBUG_VERBOSE("wpp: got new clean line %d\n", wpp->curline->id);

	wpp->blk = wpp->curline->id;
	check_addr(wpp->blk, spp->blks_per_pl);

	/* make sure we are starting from page 0 in the super block */
	NVMEV_ASSERT(wpp->pg == 0);
	NVMEV_ASSERT(wpp->lun == 0);
	NVMEV_ASSERT(wpp->ch == 0);
	/* TODO: assume # of pl_per_lun is 1, fix later */
	NVMEV_ASSERT(wpp->pl == 0);
out:
	NVMEV_DEBUG_VERBOSE("advanced wpp: ch:%d, lun:%d, pl:%d, blk:%d, pg:%d (curline %d)\n",
			wpp->ch, wpp->lun, wpp->pl, wpp->blk, wpp->pg, wpp->curline->id);
}

static struct ppa get_new_page(struct conv_ftl *conv_ftl, uint32_t io_type)
{
	struct ppa ppa;
	struct write_pointer *wp = __get_wp(conv_ftl, io_type);

	ppa.ppa = 0;
	ppa.g.ch = wp->ch;
	ppa.g.lun = wp->lun;
	ppa.g.pg = wp->pg;
	ppa.g.blk = wp->blk;
	ppa.g.pl = wp->pl;

	NVMEV_ASSERT(ppa.g.pl == 0);

	return ppa;
}

static void init_maptbl(struct conv_ftl *conv_ftl)
{
	uint64_t i;
	struct ssdparams *spp = &conv_ftl->ssd->sp;

	/* maptbl is indexed by logical page (AS), decoupled from the PC-sized
	 * timing geometry; tt_logical_pgs == tt_pgs when capadv is off */
	conv_ftl->maptbl = vmalloc(sizeof(struct ppa) * spp->tt_logical_pgs);
	for (i = 0; i < spp->tt_logical_pgs; i++) {
		conv_ftl->maptbl[i].ppa = UNMAPPED_PPA;
	}
}

static void remove_maptbl(struct conv_ftl *conv_ftl)
{
	vfree(conv_ftl->maptbl);
}

static void init_rmap(struct conv_ftl *conv_ftl)
{
	int i;
	struct ssdparams *spp = &conv_ftl->ssd->sp;

	conv_ftl->rmap = vmalloc(sizeof(uint64_t) * spp->tt_pgs);
	for (i = 0; i < spp->tt_pgs; i++) {
		conv_ftl->rmap[i] = INVALID_LPN;
	}
	conv_ftl->tag_map = vmalloc(spp->tt_pgs);
	memset(conv_ftl->tag_map, GC_AFF_UNTAGGED, spp->tt_pgs);
}

static void remove_rmap(struct conv_ftl *conv_ftl)
{
	vfree(conv_ftl->tag_map);
	vfree(conv_ftl->rmap);
}

static void conv_init_ftl(struct conv_ftl *conv_ftl, struct convparams *cpp, struct ssd *ssd)
{
	/*copy convparams*/
	conv_ftl->cp = *cpp;

	conv_ftl->ssd = ssd;

	/* sequential-read prefetch detector */
	conv_ftl->ra_last_end_lpn = (~0ULL);
	conv_ftl->ra_run_len = 0;

	/* initialize maptbl */
	init_maptbl(conv_ftl); // mapping table

	/* initialize rmap */
	init_rmap(conv_ftl); // reverse mapping table (?)

	/* initialize all the lines */
	init_lines(conv_ftl);

	/* initialize write pointer, this is how we allocate new pages for writes.
	 * dctag mode allocates lines through the PU pool instead; taking two
	 * lines here would strand them (the wp/gc_wp are unused on that path). */
	if (!nvmev_dctag_w) {
		prepare_write_pointer(conv_ftl, USER_IO);
		prepare_write_pointer(conv_ftl, GC_IO);
	}

	init_write_flow_control(conv_ftl);

	conv_ftl->n_as = order_base_2(conv_ftl->ssd->sp.tt_logical_pgs);

	conv_ftl->pum = NULL;
	if (nvmev_dctag_w)
		init_pu_mgmt(conv_ftl);

	NVMEV_INFO("Init FTL instance with %d channels (%ld pages)\n", conv_ftl->ssd->sp.nchs,
		   conv_ftl->ssd->sp.tt_pgs);

	return;
}

static void conv_remove_ftl(struct conv_ftl *conv_ftl)
{
	remove_pu_mgmt(conv_ftl);
	remove_lines(conv_ftl);
	remove_rmap(conv_ftl);
	remove_maptbl(conv_ftl);
}

static void conv_init_params(struct convparams *cpp)
{
	cpp->op_area_pcent = OP_AREA_PERCENT;
	cpp->gc_thres_lines = 2; /* Need only two lines.(host write, gc)*/
	cpp->gc_thres_lines_high = 2; /* Need only two lines.(host write, gc)*/
	cpp->enable_gc_delay = 1;
	cpp->pba_pcent = (int)((1 + cpp->op_area_pcent) * 100);
}

/* Lean die-horizon aggregate for the io.c raw-horizon
 * admission gate. Walks every die's next_lun_avail_time and returns the
 * count of dies (0 = conv FTL inactive -> caller falls back to the legacy
 * global-max signal), with the mean and max backlog beyond `now`. Runs on
 * the dispatcher thread against dispatcher-written u64s (same-thread for
 * bookings; the walk itself is 16 loads per call). */
int conv_die_horizon(unsigned long long now, unsigned long long *mean_ns,
		     unsigned long long *max_ns)
{
	unsigned long long sum = 0, max = 0;
	int n = 0;
	uint32_t i;
	int c, l;

	if (!g_conv_ftls)
		return 0;

	for (i = 0; i < g_nr_parts; i++) {
		struct ssd *ssd = g_conv_ftls[i].ssd;

		if (!ssd)
			continue;
		for (c = 0; c < ssd->sp.nchs; c++) {
			for (l = 0; l < ssd->sp.luns_per_ch; l++) {
				unsigned long long t = ssd->ch[c].lun[l].next_lun_avail_time;
				unsigned long long ahead = t > now ? t - now : 0;

				n++;
				sum += ahead;
				if (ahead > max)
					max = ahead;
			}
		}
	}

	*mean_ns = n ? sum / n : 0;
	*max_ns = max;
	return n;
}

/* [instrumentation] per-die raw-horizon spread (see nvmev.h). Racy walk of
 * next_lun_avail_time while the dispatcher books -- fine for a probe. */
void nvmev_dbg_compute_die_spread(struct nvmev_dbg_die_spread *s)
{
	unsigned long long now = cpu_clock(nvmev_vdev->config.cpu_nr_dispatcher);
	uint32_t i;
	int c, l;

	memset(s, 0, sizeof(*s));
	if (!g_conv_ftls)
		return;

	for (i = 0; i < g_nr_parts; i++) {
		struct ssd *ssd = g_conv_ftls[i].ssd;

		if (!ssd)
			continue;
		for (c = 0; c < ssd->sp.nchs; c++) {
			for (l = 0; l < ssd->sp.luns_per_ch; l++) {
				unsigned long long t = ssd->ch[c].lun[l].next_lun_avail_time;
				unsigned long long ahead = t > now ? t - now : 0;

				s->n_total++;
				if (!ahead)
					continue;
				s->n_ahead++;
				s->sum_ns += ahead;
				if (ahead > s->max_ns) {
					s->p2_ns = s->max_ns;
					s->max_ns = ahead;
					s->max_part = i;
					s->max_ch = c;
					s->max_lun = l;
				} else if (ahead > s->p2_ns) {
					s->p2_ns = ahead;
				}
			}
		}
	}
}

static int conv_ftl_proc_show(struct seq_file *m, void *data)
{
	uint64_t total_wr = cstats.host_wr_pgs + cstats.gc_wr_pgs;
	uint32_t i;

	seq_printf(m, "host_wr_pgs: %llu\n", cstats.host_wr_pgs);
	seq_printf(m, "gc_wr_pgs: %llu\n", cstats.gc_wr_pgs);
	seq_printf(m, "gc_rd_pgs: %llu\n", cstats.gc_rd_pgs);
	seq_printf(m, "gc_execs: %llu\n", cstats.gc_execs);
	seq_printf(m, "gc_erases: %llu\n", cstats.gc_erases);
	seq_printf(m, "gc_stall_ns: %llu\n", cstats.gc_stall_ns);
	seq_printf(m, "dsm_trim_pgs: %llu\n", cstats.dsm_trim_pgs);
	if (cstats.host_wr_pgs)
		seq_printf(m, "waf_x1000: %llu\n",
			   (total_wr * 1000) / cstats.host_wr_pgs);
	else
		seq_printf(m, "waf_x1000: 0\n");

	/* [instrumentation] GC victim + victim-pool validity distributions.
	 * pgs_per_line is printed alongside so both weighted means are
	 * reproducible from this artifact alone. */
	if (g_conv_ftls && g_conv_ftls[0].ssd)
		seq_printf(m, "pgs_per_line: %lu\n",
			   (unsigned long)g_conv_ftls[0].ssd->sp.pgs_per_line);
	seq_printf(m, "gc_hyst_extra: %d\n", gc_hyst_extra);
	seq_printf(m, "vic_n: %llu\n", cstats.vic_n);
	seq_printf(m, "vic_vpc_sum: %llu\n", cstats.vic_vpc_sum);
	seq_puts(m, "vic_hist:");
	for (i = 0; i < 16; i++)
		seq_printf(m, " %llu", cstats.vic_hist[i]);
	seq_puts(m, "\n");
	seq_printf(m, "vic_pu_n: %llu\n", cstats.vic_pu_n);
	seq_printf(m, "vic_pu_vpc_sum: %llu\n", cstats.vic_pu_vpc_sum);
	seq_puts(m, "vic_pu_hist:");
	for (i = 0; i < 16; i++)
		seq_printf(m, " %llu", cstats.vic_pu_hist[i]);
	seq_puts(m, "\n");
	seq_printf(m, "pool_snaps: %llu\n", cstats.pool_snaps);
	seq_printf(m, "pool_lines_sum: %llu\n", cstats.pool_lines_sum);
	seq_printf(m, "pool_vpc_sum: %llu\n", cstats.pool_vpc_sum);
	seq_printf(m, "pool_cnt_mismatch: %llu\n", cstats.pool_cnt_mismatch);
	seq_puts(m, "pool_hist:");
	for (i = 0; i < 16; i++)
		seq_printf(m, " %llu", cstats.pool_hist[i]);
	seq_puts(m, "\n");
	seq_printf(m, "vic_pu_zero_n: %llu\n", cstats.vic_pu_zero_n);
	seq_printf(m, "pool_zero_n: %llu\n", cstats.pool_zero_n);
	seq_printf(m, "runnerup_n: %llu\n", cstats.runnerup_n);
	seq_printf(m, "runnerup_zero_n: %llu\n", cstats.runnerup_zero_n);
	seq_puts(m, "runnerup_vpc_hist:");
	for (i = 0; i < 16; i++)
		seq_printf(m, " %llu", cstats.runnerup_vpc_hist[i]);
	seq_puts(m, "\n");

	/* [instrumentation] admission-gate and dispatcher counters */
	seq_printf(m, "dbg_gate_breaks: %llu\n", nvmev_dbg_gate_breaks);
	seq_printf(m, "dbg_gate_stall_max_ms: %llu\n", nvmev_dbg_gate_stall_max_ns / 1000000);
	seq_printf(m, "dbg_gate_stall_ge10s: %llu\n", nvmev_dbg_gate_stall_ge10s);
	seq_printf(m, "dbg_sq_consumed: %llu\n", nvmev_dbg_sq_consumed);
	seq_printf(m, "dbg_disp_dbs_max_ms: %llu\n", nvmev_dbg_disp_dbs_max_ns / 1000000);
	seq_printf(m, "dbg_disp_gap_max_ms: %llu\n", nvmev_dbg_disp_gap_max_ns / 1000000);
	seq_printf(m, "dbg_admin_cmds: %llu\n", nvmev_dbg_admin_cmds);
	seq_printf(m, "dbg_admin_aborts: %llu\n", nvmev_dbg_admin_aborts);
	seq_printf(m, "dbg_chmodel_ahead_max_ms: %llu\n", nvmev_dbg_chmodel_ahead_max_ns / 1000000);
	seq_printf(m, "dbg_chmodel_walk_max: %llu\n", nvmev_dbg_chmodel_walk_max);
	seq_printf(m, "dbg_rawgate_breaks: %llu\n", nvmev_dbg_rawgate_breaks);
	seq_printf(m, "dbg_rawgate_stall_max_ms: %llu\n", nvmev_dbg_rawgate_stall_max_ns / 1000000);
	seq_printf(m, "dbg_wqgate_breaks: %llu\n", nvmev_dbg_wqgate_breaks);
	seq_printf(m, "dbg_wq_inflight_max: %llu\n", nvmev_dbg_wq_inflight_max);
	seq_printf(m, "dbg_enq_drops: %llu\n", nvmev_dbg_enq_drops);
	seq_printf(m, "dbg_sojourn_max_ms: %llu\n", nvmev_dbg_sojourn_max_ns / 1000000);
	seq_printf(m, "dbg_sojourn_ge10s: %llu\n", nvmev_dbg_sojourn_ge10s);
	seq_printf(m, "dbg_sojourn_ge20s: %llu\n", nvmev_dbg_sojourn_ge20s);
	seq_printf(m, "dbg_firstvio_latched: %d\n", nvmev_dbg_firstvio_latched);
	{
		struct nvmev_dbg_die_spread s;

		nvmev_dbg_compute_die_spread(&s);
		seq_printf(m, "dbg_die_spread: ahead %d/%d max_ms %llu p2_ms %llu mean_ms %llu hot p%d/c%d/l%d\n",
			   s.n_ahead, s.n_total, s.max_ns / 1000000, s.p2_ns / 1000000,
			   s.n_total ? (s.sum_ns / s.n_total) / 1000000 : 0,
			   s.max_part, s.max_ch, s.max_lun);
	}
	seq_printf(m, "dbg_resgate: calls %llu iters %llu iters_max %llu ms_total %llu ms_max %llu\n",
		   cstats.resgate_calls, cstats.resgate_iters, cstats.resgate_iters_max,
		   cstats.resgate_ns / 1000000, cstats.resgate_ns_max / 1000000);

	if (nvmev_dctag_w) {
		int t;

		seq_printf(m, "pu: p_open=%d p_active=%d gc_affinity=%d\n",
			   pu_p_open, pu_p_active, gc_affinity);
		/* GC-side line budget, printed with every dump: the paired WAF
		 * comparison is only single-variable if this matches what the
		 * vanilla arm withholds (1 gc_wp + gc_thres_lines = 2). */
		{
			struct pu_mgmt *pum = (g_conv_ftls ? g_conv_ftls[0].pum : NULL);
			int t;

			seq_printf(m, "pu_gc_budget: nr_temps=%d dest_max=%d reserve=%d free_thres=%d open_dests=",
				   pu_nr_temps, pu_gc_dest_max, pu_gc_reserve(), pu_gc_free_thres);
			for (t = 0; t < PU_MAX_TEMPS; t++)
				seq_printf(m, "%s%u", t ? "," : "",
					   pum ? pum->gc_open_cnt[t] : 0);
			seq_printf(m, "\n");
		}
		/* the residency contract must be printed with every dump */
		seq_printf(m, "pu_residency: stale_ticks=%llu (~%llu pool generations at p_open=%d) barrier_seals=%llu\n",
			   (unsigned long long)PU_STALE_TICKS,
			   (unsigned long long)(PU_STALE_TICKS /
				((uint64_t)pu_p_open * ((g_conv_ftls && g_conv_ftls[0].ssd) ?
					g_conv_ftls[0].ssd->sp.pgs_per_line : 1))),
			   pu_p_open, pu_barrier_seals_last);
		seq_printf(m, "pu_opens: %llu\n", cstats.pu_opens);
		seq_printf(m, "pu_route: calls %llu bound_hits %llu\n",
			   cstats.pu_target_calls, cstats.pu_bound_hits);
		seq_printf(m, "pu_appends: %llu\n", cstats.pu_appends);
		seq_printf(m, "pu_resident_max: %llu\n", cstats.pu_resident_max);
		seq_printf(m, "pu_reopens: %llu\n", cstats.pu_reopens);
		seq_printf(m, "pu_parks: %llu\n", cstats.pu_parks);
		seq_printf(m, "park_dur_n: %llu\n", cstats.park_dur_n);
		seq_printf(m, "park_pgs_sum: %llu\n", cstats.park_pgs_sum);
		seq_printf(m, "park_pgs_max: %llu\n", cstats.park_pgs_max);
		seq_printf(m, "park_ns_sum: %llu\n", cstats.park_ns_sum);
		seq_printf(m, "park_ns_max: %llu\n", cstats.park_ns_max);
		seq_printf(m, "park_hist: %llu %llu %llu %llu %llu %llu %llu %llu\n",
			   cstats.park_hist[0], cstats.park_hist[1], cstats.park_hist[2],
			   cstats.park_hist[3], cstats.park_hist[4], cstats.park_hist[5],
			   cstats.park_hist[6], cstats.park_hist[7]);
		seq_printf(m, "pu_park_degen: %llu\n", cstats.pu_park_degen);
		seq_printf(m, "pu_seals_natural: %llu\n", cstats.pu_seals_nat);
		seq_printf(m, "pu_seals_early: %llu\n", cstats.pu_seals_early);
		seq_printf(m, "pu_seals_safety: %llu\n", cstats.pu_seals_safety);
		seq_printf(m, "pu_seals_stale: %llu\n", cstats.pu_seals_stale);
		seq_printf(m, "pad_pgs: %llu\n", cstats.pad_pgs);
		seq_printf(m, "forfeit_pgs: %llu\n", cstats.forfeit_pgs);

		seq_printf(m, "dctag: w=%u pgs total %llu meta %llu data %llu\n",
			   nvmev_dctag_w, cstats.tag_pgs_total,
			   cstats.tag_pgs_meta, cstats.tag_pgs_data);
		/* Host cross-check: FIEMAP physical >> W must give the same
		 * distribution.  Bucket 255 is the top of the advertised
		 * namespace, which the filesystem never composes; formatting
		 * tools write there when they verify the device size (mkfs.xfs:
		 * 32 pages), so a count beyond that is a contract violation. */
		seq_printf(m, "tag_hist:");
		for (t = 0; t < (int)ARRAY_SIZE(cstats.tag_hist); t++)
			if (cstats.tag_hist[t])
				seq_printf(m, " %d:%llu", t, cstats.tag_hist[t]);
		seq_printf(m, "\n");
		seq_printf(m, "seal_ntags_hist:");
		for (t = 0; t < (int)ARRAY_SIZE(cstats.seal_ntags_hist); t++)
			seq_printf(m, " %llu", cstats.seal_ntags_hist[t]);
		seq_printf(m, "\ngcseal_ntags_hist:");
		for (t = 0; t < (int)ARRAY_SIZE(cstats.gcseal_ntags_hist); t++)
			seq_printf(m, " %llu", cstats.gcseal_ntags_hist[t]);
		seq_printf(m, "\nseal_idle_hist:");
		for (t = 0; t < (int)ARRAY_SIZE(cstats.seal_idle_hist); t++)
			seq_printf(m, " %llu", cstats.seal_idle_hist[t]);
		seq_printf(m, "\n");
		seq_printf(m, "gc_copy_src: host %llu gc %llu\n",
			   cstats.gc_copy_src_host, cstats.gc_copy_src_gc);
		/* realized knob printed unconditionally, in the reference dumps' format */
		seq_printf(m, "gc_affinity: mode %d hit 0 fallback 0 parked 0\n", gc_affinity);
		seq_printf(m, "pu_policy: promote_pm %d lambda_shift %d evict_margin %d "
			   "promotions %llu demotions %llu handover_inherit_pgs %llu\n",
			   pu_share_promote_pm, pu_ewma_lambda_shift, pu_evict_margin,
			   cstats.pu_promotions, cstats.pu_demotions,
			   cstats.pu_handover_inherit_pgs);

		/* read-time end-state census, computed at proc read: every
		 * open/parked host PU as tag:full:idle[p], and the victim-pool
		 * validity histogram (the sampled pool_hist is GC-tied).
		 * Walk the static pus[] array, NOT the live lists: this reader
		 * holds no lock, and chasing lent links while the io_worker
		 * list_move_tail's them is unbounded. */
		if (g_conv_ftls && g_conv_ftls[0].pum) {
			struct pu_mgmt *sp2 = g_conv_ftls[0].pum;
			pqueue_t *pq2 = g_conv_ftls[0].lm.victim_line_pq;
			uint64_t ppl2 = g_conv_ftls[0].ssd->sp.pgs_per_line;
			uint32_t tt2 = g_conv_ftls[0].ssd->sp.tt_lines;
			uint64_t nh[16] = { 0 };
			uint32_t id2;
			size_t qi;

			seq_printf(m, "open_pus:");
			for (id2 = 0; id2 < tt2; id2++) {
				struct pu *p2 = &sp2->pus[id2];
				uint8_t st2 = p2->state;

				if (p2->gc_dest ||
				    (st2 != PU_ST_OPEN && st2 != PU_ST_PARKED))
					continue;
				seq_printf(m, " %u:%u:%llu%s",
					   (uint32_t)p2->owner_pi,
					   p2->full_pgs,
					   sp2->tick - p2->lru_tick,
					   st2 == PU_ST_PARKED ? "p" : "");
			}
			seq_printf(m, "\ntag_tiers:");
			if (sp2->tstat)
				for (t = 0; t < 256; t++) {
					struct tag_stat *ts = &sp2->tstat[t];

					if (!ts->pgs_total)
						continue;
					seq_printf(m, " %d:%u:%d:%llu", t, ts->ewma_share,
						   ts->promoted ? 1 : 0,
						   sp2->tick - ts->last_seen_tick);
				}
			seq_printf(m, "\npool_now:");
			if (pq2)
				for (qi = 1; qi < pq2->size; qi++)
					if (pq2->d[qi])
						nh[validity_bucket(((struct line *)pq2->d[qi])->vpc,
								   ppl2)]++;
			for (t = 0; t < 16; t++)
				seq_printf(m, " %llu", nh[t]);
			seq_printf(m, "\n");
		}

		for (i = 0; i < g_nr_parts && g_conv_ftls; i++) {
			struct pu_mgmt *pum = g_conv_ftls[i].pum;
			uint64_t pis = 0, opens_sum = 0, opens_max = 0, pi_idx;

			if (!pum)
				continue;
			/* time-dicing coefficient: PUs opened per touched tag */
			for (pi_idx = 0; pi_idx < PU_PI_SLOTS; pi_idx++) {
				uint16_t v = pum->pi_opens[pi_idx];

				if (!v)
					continue;
				pis++;
				opens_sum += v;
				if (v > opens_max)
					opens_max = v;
			}
			seq_printf(m,
				   "part %u pu: open %u parked %u active %u sealed %u free %u | tags_touched %llu pu_per_tag_x100 %llu max %llu\n",
				   i, pum->n_open, pum->n_active - pum->n_open,
				   pum->n_active,
				   g_conv_ftls[i].lm.victim_line_cnt,
				   g_conv_ftls[i].lm.free_line_cnt, pis,
				   pis ? (opens_sum * 100) / pis : 0, opens_max);
		}
	}

	for (i = 0; i < g_nr_parts && g_conv_ftls; i++) {
		struct line_mgmt *lm = &g_conv_ftls[i].lm;
		uint32_t fl_min = (cstats.free_line_min == UINT_MAX) ?
					  (uint32_t)lm->free_line_cnt :
					  cstats.free_line_min;

		seq_printf(m,
			   "part %u: free_lines %d (min %u) victim %d full %d write_credits %ld\n",
			   i, lm->free_line_cnt, fl_min, lm->victim_line_cnt,
			   lm->full_line_cnt,
			   (long)g_conv_ftls[i].wfc.write_credits);
	}

	/* D8 observable: per-(ch,lun) modeled occupancy */
	for (i = 0; i < g_nr_parts && g_conv_ftls; i++) {
		struct ssd *ssd = g_conv_ftls[i].ssd;
		uint32_t c, l;

		for (c = 0; c < ssd->sp.nchs; c++) {
			seq_printf(m, "busy_ns ch%u:", c);
			for (l = 0; l < ssd->sp.luns_per_ch; l++)
				seq_printf(m, " %llu", ssd->ch[c].lun[l].busy_ns);
			seq_printf(m, "\n");
		}
	}

	return 0;
}

static void conv_ftl_stats_reset(void)
{
	uint32_t i;

	memset(&cstats, 0, sizeof(cstats));
	cstats.free_line_min = UINT_MAX;

	for (i = 0; i < g_nr_parts && g_conv_ftls; i++) {
		struct ssd *ssd = g_conv_ftls[i].ssd;
		struct pu_mgmt *pum = g_conv_ftls[i].pum;
		uint32_t c, l;

		for (c = 0; c < ssd->sp.nchs; c++)
			for (l = 0; l < ssd->sp.luns_per_ch; l++)
				ssd->ch[c].lun[l].busy_ns = 0;
		if (pum) /* per-experiment window for the dispersion coeff */
			memset(pum->pi_opens, 0, sizeof(uint16_t) * PU_PI_SLOTS);
	}
}

static int conv_ftl_proc_open(struct inode *inode, struct file *file)
{
	return single_open(file, conv_ftl_proc_show, NULL);
}

static ssize_t conv_ftl_proc_write(struct file *file, const char __user *buf, size_t len,
				   loff_t *offp)
{
	/* any write resets the counters (per-experiment windows) */
	/* window barrier FIRST: seal the open pool so the window that follows
	 * starts pristine, and so the pad cost of that seal is charged to the
	 * pre-window we are about to discard rather than to the measurement. */
	pu_barrier_seal_all();
	conv_ftl_stats_reset();
	return len;
}

/* [instrumentation] L2P range query (per-file PU-dispersion probe, placement
 * analysis).  `echo "<start_lpn> <count>" > l2pq`, then read one line per
 * MAPPED lpn in [start, start+count): "lpn blk owner_pi gcw".  lpn is the LOCAL
 * (post-strip) page address the maptbl is keyed by -- userspace strips the
 * order tag before querying (FIEMAP lba -> page -> & key_mask).  Lock-free
 * read-only view: use at the quiesced post-window moment, same discipline as
 * `ftl`.  Count is clamped so one read stays ~1 MiB of text. */
static uint64_t l2pq_start, l2pq_count;
#define L2PQ_MAX_COUNT (1ULL << 16)

static int conv_l2pq_proc_show(struct seq_file *m, void *data)
{
	uint64_t i;

	if (!g_conv_ftls || !g_nr_parts)
		return 0;
	for (i = 0; i < l2pq_count; i++) {
		uint64_t lpn = l2pq_start + i;
		struct conv_ftl *ftl = &g_conv_ftls[lpn % g_nr_parts];
		uint64_t local = lpn / g_nr_parts;
		struct ppa ppa;
		unsigned long long opi = 0;
		uint32_t gcw = 0;

		if (local >= ftl->ssd->sp.tt_logical_pgs)
			break;
		ppa = ftl->maptbl[local];
		if (ppa.ppa == UNMAPPED_PPA)
			continue;
		if (ftl->pum) {
			struct pu *p = &ftl->pum->pus[ppa.g.blk];

			opi = p->owner_pi;
			gcw = p->gc_written;
		}
		seq_printf(m, "%llu %u %llu %u\n", lpn, ppa.g.blk, opi, gcw);
	}
	return 0;
}

static ssize_t conv_l2pq_proc_write(struct file *file, const char __user *buf,
				    size_t len, loff_t *offp)
{
	char kbuf[64];
	unsigned long long qs = 0, qc = 0;

	if (len >= sizeof(kbuf))
		return -EINVAL;
	if (copy_from_user(kbuf, buf, len))
		return -EFAULT;
	kbuf[len] = '\0';
	if (sscanf(kbuf, "%llu %llu", &qs, &qc) != 2)
		return -EINVAL;
	if (qc > L2PQ_MAX_COUNT)
		qc = L2PQ_MAX_COUNT;
	l2pq_start = qs;
	l2pq_count = qc;
	return len;
}

static int conv_l2pq_proc_open(struct inode *inode, struct file *file)
{
	return single_open(file, conv_l2pq_proc_show, NULL);
}

static const struct proc_ops conv_l2pq_proc_fops = {
	.proc_open = conv_l2pq_proc_open,
	.proc_write = conv_l2pq_proc_write,
	.proc_read = seq_read,
	.proc_lseek = seq_lseek,
	.proc_release = single_release,
};

#if LINUX_VERSION_CODE > KERNEL_VERSION(5, 0, 0)
static const struct proc_ops conv_ftl_proc_fops = {
	.proc_open = conv_ftl_proc_open,
	.proc_write = conv_ftl_proc_write,
	.proc_read = seq_read,
	.proc_lseek = seq_lseek,
	.proc_release = single_release,
};
#else
static const struct file_operations conv_ftl_proc_fops = {
	.open = conv_ftl_proc_open,
	.write = conv_ftl_proc_write,
	.read = seq_read,
	.llseek = seq_lseek,
	.release = single_release,
};
#endif

void conv_init_namespace(struct nvmev_ns *ns, uint32_t id, uint64_t size, void *mapped_addr,
			 uint32_t cpu_nr_dispatcher)
{
	struct ssdparams spp;
	struct convparams cpp;
	struct conv_ftl *conv_ftls;
	struct ssd *ssd;
	uint32_t i;
	const uint32_t nr_parts = SSD_PARTITIONS;
	uint64_t pc_bytes;

	/* capadv: the NAND timing geometry (channels/lines/PPA space,
	 * tt_pgs) is sized for the physical pool PC, so GC pressure tracks PC
	 * fill, while the L2P maptbl is sized for the advertised AS (= size).
	 * Data lives in the capadv pool keyed by LBA (see capadv_translate / io.c).
	 * capadv off: PC == device size (legacy 1:1 behavior). */
	pc_bytes = capadv_is_enabled() ? capadv_pc_bytes() : size;

	ssd_init_params(&spp, pc_bytes, nr_parts);
	spp.tt_logical_pgs = capadv_is_enabled() ? (size / spp.pgsz / nr_parts) : spp.tt_pgs;
	conv_init_params(&cpp);

	/* PU pool param validation (safe fallbacks, load-time only) */
	if (nvmev_dctag_w) {
		if (pu_nr_temps < 1 || pu_nr_temps > PU_MAX_TEMPS) {
			NVMEV_ERROR("pu_nr_temps=%d out of 1..%d; clamped\n",
				    pu_nr_temps, PU_MAX_TEMPS);
			if (pu_nr_temps < 1)
				pu_nr_temps = 1;
			if (pu_nr_temps > PU_MAX_TEMPS)
				pu_nr_temps = PU_MAX_TEMPS;
		}
		if (pu_gc_dest_max < 1)
			pu_gc_dest_max = 1;
		/* policy 0 pins the die, so one GC pass early-seals and reopens a
		 * destination once per die transition and can consume several free
		 * lines; the reserve derived from dest_max=1 assumes the policy-1
		 * bound of at most one new dest per pass.  Refuse the combination
		 * rather than reintroduce the collapse the reserve was added for. */
		if (!pu_die_policy && pu_gc_dest_max < PU_MAX_TEMPS) {
			NVMEV_ERROR("pu_die_policy=0 needs pu_gc_dest_max>=%d "
				    "(got %d); raised\n", PU_MAX_TEMPS, pu_gc_dest_max);
			pu_gc_dest_max = PU_MAX_TEMPS;
		}
		if (pu_p_open < 1)
			pu_p_open = 1;
		if (pu_p_active < pu_p_open)
			pu_p_active = pu_p_open;
		/* leave headroom: GC dests + free-pool threshold + margin */
		if ((unsigned long)pu_p_active > spp.tt_lines / 2) {
			pu_p_active = spp.tt_lines / 2;
			if (pu_p_open > pu_p_active)
				pu_p_open = pu_p_active;
			NVMEV_ERROR("pu pool bounds clamped: p_open=%d p_active=%d (tt_lines=%lu)\n",
				    pu_p_open, pu_p_active, spp.tt_lines);
		}
		/* DI-18: more open lines than the physical headroom above LC
		 * (P_max = tt_lines - ceil(LC / line)) is a deterministic
		 * mid-fill device-full abort (assertion in ftlsim, BUG_ON risk
		 * in-kernel), not a policy regime. Only open PUs consume free
		 * lines -- parked reservations never fill -- so the bound
		 * applies to P_open alone; clamping P_active here would refuse
		 * valid configurations (armd-1339: P_open=8/P_active=512 ran
		 * clean where P_open=512 died). */
		if (capadv_is_enabled()) {
			unsigned long lc_lines = DIV_ROUND_UP(
				capadv_lc_bytes() / spp.pgsz, (uint64_t)spp.pgs_per_line);
			long p_max = (long)spp.tt_lines - (long)lc_lines;

			if (p_max > 0 && (long)pu_p_open > p_max) {
				NVMEV_ERROR("pu_p_open=%d exceeds P_max=%ld (tt_lines=%lu, lc_lines=%lu); clamped\n",
					    pu_p_open, p_max, spp.tt_lines, lc_lines);
				pu_p_open = (int)p_max;
			}
		}
		/* per-open-PU staging: every open PU holds up to one partial
		 * wordline per die resident in the shared write buffer -- the
		 * physical cost that bounds P_open. Size the
		 * buffer for the configured pool (counter only, no memory). */
		spp.write_buffer_size = max_t(unsigned long long,
			spp.write_buffer_size,
			(unsigned long long)(pu_p_open + pu_nr_temps + 2) *
				spp.nchs * spp.luns_per_ch *
				spp.pgs_per_oneshotpg * spp.pgsz * 2);
		NVMEV_INFO("dctag: write buffer scaled to %llu KiB (p_open=%d staging)\n",
			   spp.write_buffer_size >> 10, pu_p_open);
	}

	conv_ftls = kmalloc(sizeof(struct conv_ftl) * nr_parts, GFP_KERNEL);

	for (i = 0; i < nr_parts; i++) {
		ssd = kmalloc(sizeof(struct ssd), GFP_KERNEL);
		ssd_init(ssd, &spp, cpu_nr_dispatcher);
		conv_init_ftl(&conv_ftls[i], &cpp, ssd);
	}

	/* PCIe, Write buffer are shared by all instances*/
	for (i = 1; i < nr_parts; i++) {
		kfree(conv_ftls[i].ssd->pcie->perf_model);
		kfree(conv_ftls[i].ssd->pcie);
		kfree(conv_ftls[i].ssd->write_buffer);

		conv_ftls[i].ssd->pcie = conv_ftls[0].ssd->pcie;
		conv_ftls[i].ssd->write_buffer = conv_ftls[0].ssd->write_buffer;
	}

	ns->id = id;
	ns->csi = NVME_CSI_NVM;
	ns->nr_parts = nr_parts;
	ns->ftls = (void *)conv_ftls;
	/* capadv: advertise AS exactly (= size); the LC/PC over-provisioning is
	 * modeled by the capadv capacity layer, not conv's pba_pcent. */
	ns->size = capadv_is_enabled() ? size : (uint64_t)((size * 100) / cpp.pba_pcent);
	ns->mapped = mapped_addr;
	/*register io command handler*/
	ns->proc_io_cmd = conv_proc_nvme_io_cmd;

	/* WAF/GC observability: proc_root exists (NVMEV_STORAGE_INIT precedes
	 * namespace init); only ns 0 registers to keep a single entry */
	if (id == 0) {
		g_conv_ftls = conv_ftls;
		g_nr_parts = nr_parts;
		conv_ftl_stats_reset();
		proc_create("ftl", 0644, nvmev_vdev->proc_root, &conv_ftl_proc_fops);
		proc_create("l2pq", 0644, nvmev_vdev->proc_root, &conv_l2pq_proc_fops);
	}

	NVMEV_INFO("FTL physical space: %lld, logical space: %lld (physical/logical * 100 = %d)\n",
		   size, ns->size, cpp.pba_pcent);

	return;
}

void conv_remove_namespace(struct nvmev_ns *ns)
{
	struct conv_ftl *conv_ftls = (struct conv_ftl *)ns->ftls;
	const uint32_t nr_parts = SSD_PARTITIONS;
	uint32_t i;

	if (g_conv_ftls == conv_ftls) {
		remove_proc_entry("l2pq", nvmev_vdev->proc_root);
		remove_proc_entry("ftl", nvmev_vdev->proc_root);
		g_conv_ftls = NULL;
		g_nr_parts = 0;
	}

	/* PCIe, Write buffer are shared by all instances*/
	for (i = 1; i < nr_parts; i++) {
		/*
		 * These were freed from conv_init_namespace() already.
		 * Mark these NULL so that ssd_remove() skips it.
		 */
		conv_ftls[i].ssd->pcie = NULL;
		conv_ftls[i].ssd->write_buffer = NULL;
	}

	for (i = 0; i < nr_parts; i++) {
		conv_remove_ftl(&conv_ftls[i]);
		ssd_remove(conv_ftls[i].ssd);
		kfree(conv_ftls[i].ssd);
	}

	kfree(conv_ftls);
	ns->ftls = NULL;
}

static inline bool valid_ppa(struct conv_ftl *conv_ftl, struct ppa *ppa)
{
	struct ssdparams *spp = &conv_ftl->ssd->sp;
	int ch = ppa->g.ch;
	int lun = ppa->g.lun;
	int pl = ppa->g.pl;
	int blk = ppa->g.blk;
	int pg = ppa->g.pg;
	//int sec = ppa->g.sec;

	if (ch < 0 || ch >= spp->nchs)
		return false;
	if (lun < 0 || lun >= spp->luns_per_ch)
		return false;
	if (pl < 0 || pl >= spp->pls_per_lun)
		return false;
	if (blk < 0 || blk >= spp->blks_per_pl)
		return false;
	if (pg < 0 || pg >= spp->pgs_per_blk)
		return false;

	return true;
}

static inline bool valid_lpn(struct conv_ftl *conv_ftl, uint64_t lpn)
{
	return (lpn < conv_ftl->ssd->sp.tt_logical_pgs);
}

static inline bool mapped_ppa(struct ppa *ppa)
{
	return !(ppa->ppa == UNMAPPED_PPA);
}

static inline struct line *get_line(struct conv_ftl *conv_ftl, struct ppa *ppa)
{
	return &(conv_ftl->lm.lines[ppa->g.blk]);
}

/* update SSD status about one page from PG_VALID -> PG_VALID */
static void mark_page_invalid(struct conv_ftl *conv_ftl, struct ppa *ppa)
{
	struct ssdparams *spp = &conv_ftl->ssd->sp;
	struct line_mgmt *lm = &conv_ftl->lm;
	struct nand_block *blk = NULL;
	struct nand_page *pg = NULL;
	bool was_full_line = false;
	struct line *line;

	/* update corresponding page status */
	pg = get_pg(conv_ftl->ssd, ppa);
	NVMEV_ASSERT(pg->status == PG_VALID);
	pg->status = PG_INVALID;

	/* update corresponding block status */
	blk = get_blk(conv_ftl->ssd, ppa);
	NVMEV_ASSERT(blk->ipc >= 0 && blk->ipc < spp->pgs_per_blk);
	blk->ipc++;
	NVMEV_ASSERT(blk->vpc > 0 && blk->vpc <= spp->pgs_per_blk);
	blk->vpc--;

	if (nvmev_dctag_w) {
		/* PU mode: line vpc/ipc back the per-PU accounting.  A line is in
		 * exactly one of three places, mirroring the vanilla arm:
		 *   pos != 0            sealed-with-invalids, or parked
		 *                       -- in the victim pq, re-key it
		 *   full_line_list      sealed wholly valid -- nothing to reclaim
		 *                       yet, so it is kept OUT of the pq exactly as
		 *                       advance_write_pointer() keeps it out, and
		 *                       this first invalidation is what admits it
		 *   neither             the open PU being written -- vanilla's
		 *                       wpp->curline is likewise in no list
		 * Victim-pq key = pgs_per_line - ipc (max-invalid): a
		 * partial line's erase net gain is its invalid count, not
		 * pgs_per_line - vpc (which would double-count never-programmed
		 * free pages). For a full line ipc = pgs_per_line - vpc so the
		 * key equals vpc -- vanilla/P=1 greedy order is preserved. */
		line = get_line(conv_ftl, ppa);
		if (line->vpc == spp->pgs_per_line) {
			NVMEV_ASSERT(line->ipc == 0);
			was_full_line = true;
		}
		line->ipc++;
		line->vpc--;
		if (line->pos)
			pqueue_change_priority(lm->victim_line_pq,
					       spp->pgs_per_line - line->ipc, line);
		else if (was_full_line) {
			/* "full" -> "victim", the PU-path twin of the move below */
			list_del_init(&line->entry);
			lm->full_line_cnt--;
			line->gc_pri = spp->pgs_per_line - line->ipc;
			pqueue_insert(lm->victim_line_pq, line);
			lm->victim_line_cnt++;
		}
		return;
	}

	/* update corresponding line status */
	line = get_line(conv_ftl, ppa);
	NVMEV_ASSERT(line->ipc >= 0 && line->ipc < spp->pgs_per_line);
	if (line->vpc == spp->pgs_per_line) {
		NVMEV_ASSERT(line->ipc == 0);
		was_full_line = true;
	}
	line->ipc++;
	NVMEV_ASSERT(line->vpc > 0 && line->vpc <= spp->pgs_per_line);
	line->vpc--;
	/* Adjust the position of the victim line in the pq under over-writes
	 * (conventional key = vpc, min-valid greedy -- unchanged from vanilla) */
	if (line->pos)
		pqueue_change_priority(lm->victim_line_pq, line->vpc, line);

	if (was_full_line) {
		/* move line: "full" -> "victim" */
		list_del_init(&line->entry);
		lm->full_line_cnt--;
		line->gc_pri = line->vpc;
		pqueue_insert(lm->victim_line_pq, line);
		lm->victim_line_cnt++;
	}
}

static void mark_page_valid(struct conv_ftl *conv_ftl, struct ppa *ppa)
{
	struct ssdparams *spp = &conv_ftl->ssd->sp;
	struct nand_block *blk = NULL;
	struct nand_page *pg = NULL;
	struct line *line;

	/* update page status */
	pg = get_pg(conv_ftl->ssd, ppa);
	NVMEV_ASSERT(pg->status == PG_FREE);
	pg->status = PG_VALID;

	/* update corresponding block status */
	blk = get_blk(conv_ftl->ssd, ppa);
	NVMEV_ASSERT(blk->vpc >= 0 && blk->vpc < spp->pgs_per_blk);
	blk->vpc++;

	/* update corresponding line status (PU mode reuses line vpc) */
	line = get_line(conv_ftl, ppa);
	NVMEV_ASSERT(line->vpc >= 0 && line->vpc < spp->pgs_per_line);
	line->vpc++;
}

static void mark_block_free(struct conv_ftl *conv_ftl, struct ppa *ppa)
{
	struct ssdparams *spp = &conv_ftl->ssd->sp;
	struct nand_block *blk = get_blk(conv_ftl->ssd, ppa);
	struct nand_page *pg = NULL;
	int i;

	for (i = 0; i < spp->pgs_per_blk; i++) {
		/* reset page status */
		pg = &blk->pg[i];
		NVMEV_ASSERT(pg->nsecs == spp->secs_per_pg);
		pg->status = PG_FREE;
	}

	/* reset block status */
	NVMEV_ASSERT(blk->npgs == spp->pgs_per_blk);
	blk->ipc = 0;
	blk->vpc = 0;
	blk->erase_cnt++;
	cstats.gc_erases++;
}

static void gc_read_page(struct conv_ftl *conv_ftl, struct ppa *ppa)
{
	struct ssdparams *spp = &conv_ftl->ssd->sp;
	struct convparams *cpp = &conv_ftl->cp;
	/* advance conv_ftl status, we don't care about how long it takes */
	if (cpp->enable_gc_delay) {
		struct nand_cmd gcr = {
			.type = GC_IO,
			.cmd = NAND_READ,
			.stime = 0,
			.xfer_size = spp->pgsz,
			.interleave_pci_dma = false,
			.ppa = ppa,
		};
		ssd_advance_nand(conv_ftl->ssd, &gcr);
	}
}

/* F2b: spread internal-op (refund) work items across io workers -- with
 * CONFIG_NVMEV_IO_WORKER_BY_SQ a fixed sqid would pile every refund onto a
 * single worker's queue and collide with that SQ's host completions. */
static inline int pu_internal_sqid(void)
{
	static unsigned int rotor;
	unsigned int n = nvmev_vdev->config.nr_io_workers;

	return 1 + (int)(rotor++ % (n ? n : 1));
}

/*
 * GC relocation of a valid page: timing + maptbl/rmap PPA shuffle only.
 * nvmevirt does NOT memcpy the data bytes (the backing is keyed by LBA, not
 * PPA), so under capadv the LBA-keyed pool data is never moved -- GC migrates the
 * timing PPA while the data stays resident in its pool page.
 */
static uint64_t gc_write_page(struct conv_ftl *conv_ftl, struct ppa *old_ppa)
{
	struct ssdparams *spp = &conv_ftl->ssd->sp;
	struct convparams *cpp = &conv_ftl->cp;
	struct ppa new_ppa;
	uint64_t lpn = get_rmap_ent(conv_ftl, old_ppa);
	uint32_t relhost = 0; /* host pgs whose refund rides this gcw's NAND completion */

	NVMEV_ASSERT(valid_lpn(conv_ftl, lpn));
	cstats.gc_wr_pgs++;
	if (nvmev_dctag_w) {
		struct pu_mgmt *pum = conv_ftl->pum;
		uint32_t die = old_ppa->g.lun * spp->nchs + old_ppa->g.ch;
		uint8_t temp = PU_TEMP_COLD;
		uint8_t tag8;
		struct pu *dest;

		/* The rmap stores the KEY (early strip), so the tag is recovered
		 * from the OOB tag_map and carried to the copy; the destination is
		 * the per-temperature GC pool (the cohort-loss channel). */
		tag8 = get_tag_ent(conv_ftl, old_ppa);
		/* origin of this copy: was its source line written by the host
		 * or by an earlier GC pass? */
		if (pum->pus[old_ppa->g.blk].gc_written)
			cstats.gc_copy_src_gc++;
		else
			cstats.gc_copy_src_host++;
		/* die-pinned copy into the per-temperature GC destination PU */
		dest = pu_get_gc_dest(conv_ftl, temp, die);
		/* NULL = genuine device-full mid-GC (unreachable while the GC
		 * reserve holds). Leave the page valid in place -- reclaimed on
		 * a later pass -- rather than dereferencing NULL. */
		NVMEV_ASSERT(dest != NULL);
		/* policy 1 gives up die-local GC along with LBA die pinning:
		 * the dest names the die, so a copy may cross dies. */
		if (pu_die_policy) {
			int d = pu_die_for(conv_ftl, dest, die);

			NVMEV_ASSERT(d >= 0);
			die = (uint32_t)d;
			pu_advance_rr(conv_ftl, dest, die);
		}
		new_ppa.ppa = 0;
		new_ppa.g.ch = die % spp->nchs;
		new_ppa.g.lun = die / spp->nchs;
		new_ppa.g.pl = 0;
		new_ppa.g.blk = dest->id;
		new_ppa.g.pg = dest->die_pg[die];
		set_maptbl_ent(conv_ftl, lpn, &new_ppa);
		set_rmap_ent(conv_ftl, lpn, &new_ppa);
		set_tag_ent(conv_ftl, tag8, &new_ppa); /* tag survives the copy */
		/* tag census: a GC copy carries its tag into the destination's
		 * bitmap; 0xFF = never-tagged fill value, not a tag. */
		if (pum->tag_seen && tag8 != GC_AFF_UNTAGGED)
			pum->tag_seen[(uint64_t)dest->id * 32 + (tag8 >> 3)] |=
				1u << (tag8 & 7);
		mark_page_valid(conv_ftl, &new_ppa);
		/* a GC page completing a wordline releases any host bytes still
		 * staged in it (mixed wordlines exist only in fill targets); the
		 * refund rides the gcw NAND completion (honest-refund contract) */
		if (last_pg_in_wordline(conv_ftl, &new_ppa) && dest->wl_host[die]) {
			relhost = dest->wl_host[die];
			dest->wl_host[die] = 0;
		}
		if (pu_advance_cursor(conv_ftl, dest, die)) {
			/* dest fully programmed -> leave the chain + natural seal */
			list_del_init(&dest->lent);
			pum->gc_open_cnt[temp]--;
			pu_seal(conv_ftl, dest, true);
			/* take the replacement now, not at the next copy:
			 * advance_write_pointer(GC_IO) does exactly this */
			pu_gc_dest_hold(conv_ftl, temp);
		}
	} else {
		new_ppa = get_new_page(conv_ftl, GC_IO);
		/* update maptbl */
		set_maptbl_ent(conv_ftl, lpn, &new_ppa);
		/* update rmap */
		set_rmap_ent(conv_ftl, lpn, &new_ppa);

		mark_page_valid(conv_ftl, &new_ppa);

		/* need to advance the write pointer here */
		advance_write_pointer(conv_ftl, GC_IO);
	}

	if (cpp->enable_gc_delay) {
		struct nand_cmd gcw = {
			.type = GC_IO,
			.cmd = NAND_NOP,
			.stime = 0,
			.interleave_pci_dma = false,
			.ppa = &new_ppa,
		};
		uint64_t nsecs;

		if (last_pg_in_wordline(conv_ftl, &new_ppa)) {
			gcw.cmd = NAND_WRITE;
			gcw.xfer_size = spp->pgsz * spp->pgs_per_oneshotpg;
		}

		nsecs = ssd_advance_nand(conv_ftl->ssd, &gcw);
		if (relhost)
			schedule_internal_operation(pu_internal_sqid(), nsecs,
						    conv_ftl->ssd->write_buffer,
						    (size_t)relhost * spp->pgsz);
	} else if (relhost) {
		buffer_release(conv_ftl->ssd->write_buffer, (size_t)relhost * spp->pgsz);
	}

	/* advance per-ch gc_endtime as well */
#if 0
	new_ch = get_ch(conv_ftl, &new_ppa);
	new_ch->gc_endtime = new_ch->next_ch_avail_time;

	new_lun = get_lun(conv_ftl, &new_ppa);
	new_lun->gc_endtime = new_lun->next_lun_avail_time;
#endif

	return 0;
}

/* [instrumentation] channel (a)-ii: validity distribution of the whole victim
 * pool.  pqueue holds its binary heap in d[1 .. size-1]; we walk it linearly
 * and ignore heap order because only the distribution matters.  Cost is one
 * walk per 1024 GCs, amortizing to well under one operation per GC, and
 * nothing here touches the heap or the victim choice. */
static void pool_validity_snapshot(struct conv_ftl *conv_ftl)
{
	struct ssdparams *spp = &conv_ftl->ssd->sp;
	pqueue_t *pq = conv_ftl->lm.victim_line_pq;
	uint64_t walked = 0;
	size_t i;

	if (!pq)
		return;

	for (i = 1; i < pq->size; i++) {
		struct line *ln = pq->d[i];

		if (!ln)
			continue;
		cstats.pool_hist[validity_bucket(ln->vpc, spp->pgs_per_line)]++;
		if (ln->vpc > 0)
			cstats.pool_vpc_sum += (uint64_t)ln->vpc;
		else
			cstats.pool_zero_n++; /* (a)-iii: exact reservoir depth */
		walked++;
	}

	cstats.pool_lines_sum += walked;
	if (walked != (uint64_t)conv_ftl->lm.victim_line_cnt)
		cstats.pool_cnt_mismatch++;
	cstats.pool_snaps++;
}

static struct line *select_victim_line(struct conv_ftl *conv_ftl, bool force)
{
	struct ssdparams *spp = &conv_ftl->ssd->sp;
	struct line_mgmt *lm = &conv_ftl->lm;
	struct line *victim_line = NULL;

	victim_line = pqueue_peek(lm->victim_line_pq);
	if (!victim_line) {
		return NULL;
	}

	if (!force && (victim_line->vpc > (spp->pgs_per_line / 8))) {
		return NULL;
	}

	pqueue_pop(lm->victim_line_pq);
	victim_line->pos = 0;
	lm->victim_line_cnt--;

	/* [instrumentation] channel (a)-i: validity of the line about to be
	 * erased.  Counter-only -- the choice above is untouched. */
	cstats.vic_hist[validity_bucket(victim_line->vpc, spp->pgs_per_line)]++;
	if (victim_line->vpc > 0)
		cstats.vic_vpc_sum += (uint64_t)victim_line->vpc;
	cstats.vic_n++;

	/* victim_line is a danggling node now */
	return victim_line;
}

/* here ppa identifies the block we want to clean */
static void clean_one_block(struct conv_ftl *conv_ftl, struct ppa *ppa)
{
	struct ssdparams *spp = &conv_ftl->ssd->sp;
	struct nand_page *pg_iter = NULL;
	int cnt = 0;
	int pg;

	for (pg = 0; pg < spp->pgs_per_blk; pg++) {
		ppa->g.pg = pg;
		pg_iter = get_pg(conv_ftl->ssd, ppa);
		/* there shouldn't be any free page in victim blocks */
		NVMEV_ASSERT(pg_iter->status != PG_FREE);
		if (pg_iter->status == PG_VALID) {
			gc_read_page(conv_ftl, ppa);
			/* delay the maptbl update until "write" happens */
			gc_write_page(conv_ftl, ppa);
			cnt++;
		}
	}

	NVMEV_ASSERT(get_blk(conv_ftl->ssd, ppa)->vpc == cnt);
}

/* here ppa identifies the block we want to clean */
static void clean_one_flashpg(struct conv_ftl *conv_ftl, struct ppa *ppa)
{
	struct ssdparams *spp = &conv_ftl->ssd->sp;
	struct convparams *cpp = &conv_ftl->cp;
	struct nand_page *pg_iter = NULL;
	int cnt = 0, i = 0;
	uint64_t completed_time = 0;
	struct ppa ppa_copy = *ppa;

	for (i = 0; i < spp->pgs_per_flashpg; i++) {
		pg_iter = get_pg(conv_ftl->ssd, &ppa_copy);
		/* there shouldn't be any free page in victim blocks */
		NVMEV_ASSERT(pg_iter->status != PG_FREE);
		if (pg_iter->status == PG_VALID)
			cnt++;

		ppa_copy.g.pg++;
	}

	ppa_copy = *ppa;

	if (cnt <= 0)
		return;

	cstats.gc_rd_pgs += cnt;

	if (cpp->enable_gc_delay) {
		struct nand_cmd gcr = {
			.type = GC_IO,
			.cmd = NAND_READ,
			.stime = 0,
			.xfer_size = spp->pgsz * cnt,
			.interleave_pci_dma = false,
			.ppa = &ppa_copy,
		};
		completed_time = ssd_advance_nand(conv_ftl->ssd, &gcr);
	}

	for (i = 0; i < spp->pgs_per_flashpg; i++) {
		pg_iter = get_pg(conv_ftl->ssd, &ppa_copy);

		/* there shouldn't be any free page in victim blocks */
		if (pg_iter->status == PG_VALID) {
			/* delay the maptbl update until "write" happens */
			gc_write_page(conv_ftl, &ppa_copy);
		}

		ppa_copy.g.pg++;
	}
}

static void mark_line_free(struct conv_ftl *conv_ftl, struct ppa *ppa)
{
	struct line_mgmt *lm = &conv_ftl->lm;
	struct line *line = get_line(conv_ftl, ppa);
	line->ipc = 0;
	line->vpc = 0;
	/* move this line to free line list */
	list_add_tail(&line->entry, &lm->free_line_list);
	lm->free_line_cnt++;
}

static int do_gc(struct conv_ftl *conv_ftl, bool force)
{
	struct line *victim_line = NULL;
	struct ssdparams *spp = &conv_ftl->ssd->sp;
	struct ppa ppa;
	int flashpg;

	/* [instrumentation] channel (a)-ii: sample before the pop, so the
	 * snapshot is the pool as the argmin selector sees it (victim included).
	 * The gate is "gc_execs has advanced >= 1024 since the last snapshot"
	 * rather than a modulo, so a run of victim-less calls cannot turn into a
	 * sampling storm. */
	if (cstats.pool_snaps * 1024 <= cstats.gc_execs)
		pool_validity_snapshot(conv_ftl);

	victim_line = select_victim_line(conv_ftl, force);
	if (!victim_line) {
		return -1;
	}

	cstats.gc_execs++;
	/* [instrumentation] kind 0: the victim, and the pool head it beat */
	if (ftlsim_evt) {
		struct line *ru = pqueue_peek(conv_ftl->lm.victim_line_pq);

		ftlsim_evt(0, cstats.host_wr_pgs, victim_line->id, victim_line->vpc,
			   victim_line->ipc, conv_ftl->lm.free_line_cnt,
			   conv_ftl->lm.victim_line_cnt, conv_ftl->lm.full_line_cnt,
			   (long)conv_ftl->wfc.write_credits, ru ? ru->vpc : -1);
	}
	ppa.g.blk = victim_line->id;
	NVMEV_DEBUG_VERBOSE("GC-ing line:%d,ipc=%d(%d),victim=%d,full=%d,free=%d\n", ppa.g.blk,
		    victim_line->ipc, victim_line->vpc, conv_ftl->lm.victim_line_cnt,
		    conv_ftl->lm.full_line_cnt, conv_ftl->lm.free_line_cnt);

	conv_ftl->wfc.credits_to_refill = victim_line->ipc;

	/* copy back valid data */
	for (flashpg = 0; flashpg < spp->flashpgs_per_blk; flashpg++) {
		int ch, lun;

		ppa.g.pg = flashpg * spp->pgs_per_flashpg;
		for (ch = 0; ch < spp->nchs; ch++) {
			for (lun = 0; lun < spp->luns_per_ch; lun++) {
				struct nand_lun *lunp;

				ppa.g.ch = ch;
				ppa.g.lun = lun;
				ppa.g.pl = 0;
				lunp = get_lun(conv_ftl->ssd, &ppa);
				clean_one_flashpg(conv_ftl, &ppa);

				if (flashpg == (spp->flashpgs_per_blk - 1)) {
					struct convparams *cpp = &conv_ftl->cp;

					mark_block_free(conv_ftl, &ppa);

					if (cpp->enable_gc_delay) {
						struct nand_cmd gce = {
							.type = GC_IO,
							.cmd = NAND_ERASE,
							.stime = 0,
							.interleave_pci_dma = false,
							.ppa = &ppa,
						};
						ssd_advance_nand(conv_ftl->ssd, &gce);
					}

					lunp->gc_endtime = lunp->next_lun_avail_time;
				}
			}
		}
	}

	/* update line status */
	mark_line_free(conv_ftl, &ppa);

	return 0;
}

static void foreground_gc(struct conv_ftl *conv_ftl)
{
	if (should_gc_high(conv_ftl)) {
		uint64_t t0 = ktime_get_ns();
		int guard = 64;

		NVMEV_DEBUG_VERBOSE("should_gc_high passed");
		/* perform GC here until !should_gc(conv_ftl) */
		do_gc(conv_ftl, true);
		while (gc_hyst_extra && guard-- &&
		       conv_ftl->lm.free_line_cnt <= conv_ftl->cp.gc_thres_lines + gc_hyst_extra) {
			if (do_gc(conv_ftl, true) < 0)
				break;
		}
		cstats.gc_stall_ns += ktime_get_ns() - t0;
	}
}

/* ---------------- y-axis PI/PU machinery (pu_mode, S2) ---------------- */

/* advance the die cursor of a PU; true = the PU is now fully programmed */
static bool pu_advance_cursor(struct conv_ftl *ftl, struct pu *pu, uint32_t die)
{
	struct ssdparams *spp = &ftl->ssd->sp;

	/* PARKED is reachable via internal-fill of a parked evictee */
	NVMEV_ASSERT(pu->state == PU_ST_OPEN || pu->state == PU_ST_PARKED);
	NVMEV_ASSERT(pu->die_pg[die] < (uint32_t)spp->pgs_per_blk);
	{ /* keep full_pgs / pad_debt in step with the cursor */
		uint32_t osp = spp->pgs_per_oneshotpg;
		uint32_t was = (osp - pu->die_pg[die] % osp) % osp;

		pu->die_pg[die]++;
		pu->full_pgs++;
		pu->pad_debt += (osp - pu->die_pg[die] % osp) % osp;
		pu->pad_debt -= was;
	}
	if (pu->die_pg[die] == (uint32_t)spp->pgs_per_blk) {
		pu->full_dies++;
		if (pu->full_dies == nr_dies(ftl))
			return true;
	}
	return false;
}

/* open a fresh PU from the free line pool (caller ensures room/pressure) */
static struct pu *pu_open_new(struct conv_ftl *ftl, uint64_t pi, uint8_t temp, bool gc_dest)
{
	struct pu_mgmt *pum = ftl->pum;
	struct line *line;
	struct pu *pu;

	/* the host open spends the line reserved at the previous seal; a GC
	 * destination has its own always-open slot (pu_gc_dest_hold) */
	if (!gc_dest && pum->line_hold) {
		line = pum->line_hold;
		pum->line_hold = NULL;
	} else {
		line = get_next_free_line(ftl);
	}

	/* collapse fix: never BUG on an empty free pool. The GC-reserve invariant
	 * (host gate in pu_get_target + pu_gc_reserve(), plus pu_do_gc's pre-check)
	 * guarantees a line is available whenever this is reached in practice; a
	 * NULL here is the graceful terminal (genuine device-full) that the host
	 * caller propagates into an NVME_SC_CAP_EXCEEDED completion. */
	if (!line)
		return NULL;
	pu = &pum->pus[line->id];
	NVMEV_ASSERT(pu->state == PU_ST_FREE);
	NVMEV_ASSERT(line->vpc == 0 && line->ipc == 0);
	NVMEV_ASSERT(list_empty(&pu->res_list)); /* residents released at prior seal/GC */
	memset(pu->die_pg, 0, sizeof(uint32_t) * nr_dies(ftl));
	memset(pu->wl_host, 0, nr_dies(ftl));
	if (pum->tag_seen) /* census bitmap: cleared at census, this is defensive */
		memset(&pum->tag_seen[(uint64_t)pu->id * 32], 0, 32);
	pu->state = PU_ST_OPEN;
	pu->temp = temp;
	pu->gc_dest = gc_dest;
	pu->gc_written = gc_dest;
	pu->rr_die = 0; /* fresh line: write-order RR starts at die 0 */
	pu->full_dies = 0;
	pu->park_t_ns = 0;
	pu->full_pgs = 0;  /* delta 5: fresh line -- all cursors 0 */
	pu->pad_debt = 0;  /* ... and every die is oneshot-aligned at 0 */
	pu->park_cnt = 0;
	pu->owner_pi = pi;
	pu->n_resident = 0;
	pu->lru_tick = ++pum->tick;
	if (!gc_dest) {
		hash_add(pum->pi_hash, &pu->hnode, pi);
		list_add_tail(&pu->lent, &pum->open_list);
		pum->n_open++;
		pum->n_active++;
		cstats.pu_opens++;
		if (pi < PU_PI_SLOTS && pum->pi_opens[pi] != 0xffff)
			pum->pi_opens[pi]++;
	}
	return pu;
}

/*
 * Program dummy pages up to the wordline (oneshot) boundary on every die so
 * the staging buffer can be released (park / early-seal).
 * Charged to pad_pgs -- the space-amplification axis, kept separate from the
 * host WAF (waf_x1000 excludes pads by design).
 */
static void pu_pad_wordlines(struct conv_ftl *ftl, struct pu *pu)
{
	struct ssdparams *spp = &ftl->ssd->sp;
	struct line *line = &ftl->lm.lines[pu->id];
	uint32_t d, n = nr_dies(ftl);
	/* F2b: aggregate the refund across dies -- ONE scheduled work item per
	 * pad call (at the latest pad completion) instead of one per die, so a
	 * park/seal storm cannot flood the io-worker queues. */
	uint32_t tot_hostpgs = 0;
	uint64_t max_nsecs = 0;

	for (d = 0; d < n; d++) {
		uint32_t rem = pu->die_pg[d] % spp->pgs_per_oneshotpg;
		uint32_t npad, i, ch, lun;
		struct ppa ppa;

		uint32_t hostpgs;

		if (rem == 0)
			continue;
		npad = spp->pgs_per_oneshotpg - rem;
		/* the pad completes this wordline: the host bytes staged in it
		 * would otherwise be stranded in the write buffer forever. The
		 * refund rides the pad's NAND completion (honest-refund contract,
		 * schedule_internal_operation) -- a synchronous release here
		 * recycles the buffer ahead of the emulated drain and defeats
		 * admission pacing under saturation. */
		hostpgs = pu->wl_host[d];
		pu->wl_host[d] = 0;
		die_to_chlun(ftl, d, &ch, &lun);
		ppa.ppa = 0;
		ppa.g.ch = ch;
		ppa.g.lun = lun;
		ppa.g.pl = 0;
		ppa.g.blk = pu->id;
		for (i = 0; i < npad; i++) {
			struct nand_page *pg;

			ppa.g.pg = pu->die_pg[d];
			pg = get_pg(ftl->ssd, &ppa);
			NVMEV_ASSERT(pg->status == PG_FREE);
			pg->status = PG_INVALID;
			/* a pad holds no lpn: without this the slot keeps the
			 * previous erase cycle's entry, which the seal-time grid
			 * census (pu_seal_grid_census) would read as a real page */
			set_rmap_ent(ftl, INVALID_LPN, &ppa);
			get_blk(ftl->ssd, &ppa)->ipc++;
			line->ipc++;
			pu->die_pg[d]++;
			pu->full_pgs++; /* delta 5 (pad path); pad_debt settled below */
		}
		pu->pad_debt -= npad; /* this die is now oneshot-aligned: debt 0 */
		if (pu->die_pg[d] == (uint32_t)spp->pgs_per_blk)
			pu->full_dies++;
		cstats.pad_pgs += npad;
		tot_hostpgs += hostpgs;
		/* the dummy fill completes this wordline: charge its program */
		if (ftl->cp.enable_gc_delay) {
			struct nand_cmd pad = {
				.type = GC_IO,
				.cmd = NAND_WRITE,
				.stime = 0,
				.xfer_size = spp->pgsz * spp->pgs_per_oneshotpg,
				.interleave_pci_dma = false,
				.ppa = &ppa,
			};
			uint64_t nsecs = ssd_advance_nand(ftl->ssd, &pad);

			if (nsecs > max_nsecs)
				max_nsecs = nsecs;
		}
	}

	if (tot_hostpgs) {
		if (ftl->cp.enable_gc_delay && max_nsecs)
			schedule_internal_operation(pu_internal_sqid(), max_nsecs,
						    ftl->ssd->write_buffer,
						    (size_t)tot_hostpgs * spp->pgsz);
		else
			buffer_release(ftl->ssd->write_buffer,
				       (size_t)tot_hostpgs * spp->pgsz);
	}
}

/* seal: pad partial wordlines (early), forfeit the untouched remainder, and
 * hand the PU to the GC victim pqueue. natural = fully programmed already.
 * Early (!natural) seals are only a safety net -- the normal path
 * seals PUs naturally at full and relieves pool pressure via park + GC. */
static void pu_seal(struct conv_ftl *ftl, struct pu *pu, bool natural)
{
	struct pu_mgmt *pum = ftl->pum;
	struct ssdparams *spp = &ftl->ssd->sp;
	struct line_mgmt *lm = &ftl->lm;
	struct line *line = &lm->lines[pu->id];
	uint32_t d, n = nr_dies(ftl);

	NVMEV_ASSERT(pu->state == PU_ST_OPEN || pu->state == PU_ST_PARKED);
	pu_park_exit(pu);
	dctag_pu_census(ftl, pu);
	if (!natural) {
		pu_pad_wordlines(ftl, pu);
		for (d = 0; d < n; d++)
			cstats.forfeit_pgs += spp->pgs_per_blk - pu->die_pg[d];
		cstats.pu_seals_early++;
	} else {
		cstats.pu_seals_nat++;
	}
	if (!pu->gc_dest) {
		hash_del(&pu->hnode);
		list_del_init(&pu->lent);
		if (pu->state == PU_ST_OPEN)
			pum->n_open--;
		pum->n_active--;
	}
	/* host appends park their nodes on res_list; pu_res_free unhashes
	 * them.  A gc_dest has an empty list. */
	pu_release_residents(ftl, pu);
	pu->state = PU_ST_SEALED;
	/* a parked PU is already a victim-pq member -- just re-key it to the
	 * max-invalid priority; a freshly (open->sealed) one is inserted. */
	if (line->pos) {
		pqueue_change_priority(lm->victim_line_pq,
				       spp->pgs_per_line - line->ipc, line);
	} else if (line->vpc == spp->pgs_per_line) {
		/* Nothing to reclaim in it yet.  advance_write_pointer() parks
		 * such a line on full_line_list rather than in the pq, and the
		 * null arm has to match: an all-valid line sits at the pq's max
		 * key and can never be selected, but its presence still perturbs
		 * the heap layout and therefore the order in which equal-priority
		 * victims come out.  mark_page_invalid() admits it on the first
		 * invalidation. */
		NVMEV_ASSERT(line->ipc == 0);
		list_add_tail(&line->entry, &lm->full_line_list);
		lm->full_line_cnt++;
	} else {
		line->gc_pri = spp->pgs_per_line - line->ipc;
		/* [instrumentation] census when the victim pq nears tt_lines: a
		 * genuine all-sealed device-full has victim + n_open + (n_active -
		 * n_open parked) + free + gc_open == tt_lines with victim <
		 * tt_lines; victim reaching tt_lines means a double-insert. */
		if (lm->victim_line_cnt + 1 >= spp->tt_lines) {
			static bool pq_seal_censused;

			if (!pq_seal_censused) {
				pq_seal_censused = true;
				NVMEV_ERROR("[pq-census] seal insert near-full: victim=%u tt_lines=%u n_open=%u n_active=%u free=%u\n",
					    lm->victim_line_cnt, (unsigned)spp->tt_lines,
					    pum->n_open, pum->n_active, lm->free_line_cnt);
			}
		}
		pqueue_insert(lm->victim_line_pq, line);
		lm->victim_line_cnt++;
	}
	/* [instrumentation] kind 2/3, the PU-path counterpart of the hook in
	 * advance_write_pointer(): same event, same fields. */
	if (ftlsim_evt)
		ftlsim_evt(pu->gc_dest ? 3 : 2, cstats.host_wr_pgs, line->id, line->vpc,
			   line->ipc, lm->free_line_cnt, lm->victim_line_cnt,
			   lm->full_line_cnt, (long)ftl->wfc.write_credits, -1);
}


/*
 * Close host PUs that have outlived the residency budget.  O(1) amortised:
 * open_list is strict LRU (conv_write does list_move_tail on every write), so
 * only the head can be stale, and one head check per write suffices.  The walk
 * is bounded anyway so a burst of expiries cannot stretch a single write.
 *
 * Safety: pu_seal() releases residents, re-keys the victim pq and accounts
 * the unprogrammed remainder into forfeit_pgs.  gc_dest PUs never enter
 * open_list.  n_open > 1 keeps the pool from going empty underneath the caller.
 */
static void pu_close_stale(struct conv_ftl *ftl)
{
	struct pu_mgmt *pum = ftl->pum;
	int budget = 8;

	while (budget-- > 0 && pum->n_open > 1 && !list_empty(&pum->open_list)) {
		struct pu *head = list_first_entry(&pum->open_list, struct pu, lent);

		if (pum->tick - head->lru_tick < PU_STALE_TICKS)
			break;
		cstats.pu_seals_stale++;
		pu_seal(ftl, head, false);
	}
}

/*
 * Window-boundary barrier (measurement instrument, distinct from the residency
 * limit above).  Each cell runs a static fill and then the measured window;
 * without this, the measured window inherits whatever open PUs the fill left,
 * and that inheritance is correlated with the swept variable (measured: PUs
 * stalled at 256 pgs handed over = 119 at window 2 but 0 at window inf), which
 * confounds every window-marginal counter.  Sealing at reset makes every
 * window start on a pristine pool.  Called BEFORE the counter reset so the
 * barrier's own pad cost is charged to the discarded pre-window.
 */
static void pu_barrier_seal_all(void)
{
	uint32_t i;

	pu_barrier_seals_last = 0;
	for (i = 0; i < g_nr_parts && g_conv_ftls; i++) {
		struct conv_ftl *ftl = &g_conv_ftls[i];
		struct pu_mgmt *pum = ftl->pum;

		if (!pum)
			continue;
		while (!list_empty(&pum->open_list)) {
			struct pu *pu = list_first_entry(&pum->open_list,
							 struct pu, lent);

			pu_barrier_seals_last++;
			pu_seal(ftl, pu, false);
		}
		while (!list_empty(&pum->parked_list)) {
			struct pu *pu = list_first_entry(&pum->parked_list,
							 struct pu, lent);

			pu_barrier_seals_last++;
			pu_seal(ftl, pu, false);
		}
	}
}

/* eviction lever 1: park -- release the narrow resources (staging buffer via
 * wordline pad) but keep the P_active slot; the same PU resumes on reopen,
 * removing the slow-writer temporal dicing */
/* close a park interval (PARKED -> reopen / seal / GC reclaim).  Instrumentation
 * only: no placement effect. */
static void pu_park_exit(struct pu *pu)
{
	uint64_t dns, dpg;
	int b = 0;

	if (pu->state != PU_ST_PARKED || !pu->park_t_ns)
		return;
	dns = ktime_get_ns() - pu->park_t_ns;
	dpg = cstats.host_wr_pgs - pu->park_hostpgs;
	cstats.park_dur_n++;
	cstats.park_ns_sum += dns;
	if (dns > cstats.park_ns_max)
		cstats.park_ns_max = dns;
	cstats.park_pgs_sum += dpg;
	if (dpg > cstats.park_pgs_max)
		cstats.park_pgs_max = dpg;
	while (b < 7 && dpg >= (1024ULL << (2 * b)))
		b++;
	cstats.park_hist[b]++;
	pu->park_t_ns = 0;
}

static void pu_park(struct conv_ftl *ftl, struct pu *pu)
{
	struct pu_mgmt *pum = ftl->pum;
	struct line_mgmt *lm = &ftl->lm;
	struct line *line = &lm->lines[pu->id];

	NVMEV_ASSERT(pu->state == PU_ST_OPEN && !pu->gc_dest);
	pu_pad_wordlines(ftl, pu);
	if (pu->full_dies == nr_dies(ftl)) {
		/* the pad completed the block: nothing left to resume.  This is the
		 * park->seal degeneration -- counted here because pu_seal charges it
		 * to pu_seals_nat, where it is indistinguishable from a PU the host
		 * filled itself (see the cstats probe note). */
		cstats.pu_park_degen++;
		pu_seal(ftl, pu, true);
		return;
	}
	pu->state = PU_ST_PARKED;
	list_move_tail(&pu->lent, &pum->parked_list);
	pum->n_open--;
	pu->park_cnt++;
	pu->park_t_ns = ktime_get_ns();      /* residency probe start */
	pu->park_hostpgs = cstats.host_wr_pgs;
	cstats.pu_parks++;
	/* a parked PU keeps its P_active slot but is a GC victim candidate
	 * (max-invalid key). Reopen pulls it back out of the pq. This is what
	 * prevents naive-park starvation (victim-exempt parked lines would
	 * accumulate until a forced early-seal). */
	NVMEV_ASSERT(line->pos == 0);
	line->gc_pri = ftl->ssd->sp.pgs_per_line - line->ipc;
	pqueue_insert(lm->victim_line_pq, line);
	lm->victim_line_cnt++;
}

static void pu_reopen(struct conv_ftl *ftl, struct pu *pu)
{
	struct pu_mgmt *pum = ftl->pum;
	struct line_mgmt *lm = &ftl->lm;
	struct line *line = &lm->lines[pu->id];

	NVMEV_ASSERT(pu->state == PU_ST_PARKED);
	pu_park_exit(pu);
	/* leaving the victim pool -- the host resumes writing to it */
	if (line->pos) {
		pqueue_remove(lm->victim_line_pq, line);
		line->pos = 0;
		lm->victim_line_cnt--;
	}
	pu->state = PU_ST_OPEN;
	pu->lru_tick = ++pum->tick;
	list_move_tail(&pu->lent, &pum->open_list);
	pum->n_open++;
	cstats.pu_reopens++;
}

/* the open PU that a park would evict right now (NULL if none is open) */
static struct pu *pu_pick_park_victim(struct conv_ftl *ftl)
{
	struct pu_mgmt *pum = ftl->pum;

	if (list_empty(&pum->open_list))
		return NULL;
	return list_first_entry(&pum->open_list, struct pu, lent);
}

static void pu_evict_one_open(struct conv_ftl *ftl)
{
	struct pu *v;

	NVMEV_ASSERT(!list_empty(&ftl->pum->open_list));
	v = pu_pick_park_victim(ftl);
	/* park-and-reopen; safety-net seal at the park cap */
	if (v->park_cnt >= PU_PARK_MAX) {
		cstats.pu_seals_safety++;
		pu_seal(ftl, v, false);
	} else {
		pu_park(ftl, v);
	}
}

/* make room for opening one more host PU (both pool bounds).
 * Cross-PI append normally avoids reaching P_active pressure; when
 * it is reached (direct-mapped arm, or no append target with room on the pinned
 * die) an active PU must retire. Reclamation of parked partial PUs happens on
 * the normal pu_do_gc path; here the fallback is a *bounded safety-net*
 * early-seal of the LRU active PU (counted separately, expected ~0). Seal is
 * used rather than in-line relocation because it needs no free line and is thus
 * collapse-safe at this point (the GC-reserve gate has not run yet). */
static void pu_make_room(struct conv_ftl *ftl)
{
	struct pu_mgmt *pum = ftl->pum;
	int guard;

	/* P_active */
	guard = 2 * pu_p_active + 8;
	while (pum->n_active >= (uint32_t)pu_p_active && guard--) {
		struct pu *v;

		if (!list_empty(&pum->parked_list))
			v = list_first_entry(&pum->parked_list, struct pu, lent);
		else if (!list_empty(&pum->open_list))
			v = list_first_entry(&pum->open_list, struct pu, lent);
		else
			break; /* only gc_dest PUs active -- cannot reduce further */
		if (v->full_dies == nr_dies(ftl)) {
			pu_seal(ftl, v, true); /* already full: natural, no forfeit */
		} else {
			cstats.pu_seals_safety++;
			pu_seal(ftl, v, false);
		}
	}
	/* P_open: park the LRU open PUs down to the bound (lever 1, no forfeit) */
	guard = 2 * pu_p_open + 8;
	while (pum->n_open >= (uint32_t)pu_p_open && guard-- &&
	       !list_empty(&pum->open_list))
		pu_evict_one_open(ftl);
}

/* per-temperature GC destination PU with room on the pinned die.
 * A dest whose needed die is full is NOT early-sealed (whole-line
 * forfeit); it is retained in the per-temp gc_open chain to keep filling its
 * other dies, and a fresh dest serves the full die (bounded to pu_gc_dest_max
 * concurrent dests/temp). Only at the cap is the fullest dest retired -- as a
 * natural seal if complete, else a bounded safety-net forfeit. */
static struct pu *pu_get_gc_dest(struct conv_ftl *ftl, uint8_t temp, uint32_t die)
{
	struct pu_mgmt *pum = ftl->pum;
	struct pu *dest, *fullest = NULL;
	uint32_t n = nr_dies(ftl), fullest_prog = 0;

	list_for_each_entry(dest, &pum->gc_open[temp], lent) {
		uint32_t d, prog = 0;

		if (pu_die_for(ftl, dest, die) >= 0)
			return dest;
		for (d = 0; d < n; d++)
			prog += dest->die_pg[d];
		if (!fullest || prog > fullest_prog) {
			fullest = dest;
			fullest_prog = prog;
		}
	}
	if ((int)pum->gc_open_cnt[temp] >= pu_gc_dest_max && fullest) {
		list_del_init(&fullest->lent);
		pum->gc_open_cnt[temp]--;
		if (fullest->full_dies == n) {
			pu_seal(ftl, fullest, true);
		} else {
			cstats.pu_seals_safety++;
			pu_seal(ftl, fullest, false);
		}
	}
	dest = pu_open_new(ftl, PU_PI_NONE, temp, true);
	if (!dest)
		return NULL; /* genuine device-full: caller degrades gracefully */
	list_add_tail(&dest->lent, &pum->gc_open[temp]);
	pum->gc_open_cnt[temp]++;
	return dest;
}

/* Hold one open GC destination per temperature at all times, the way vanilla
 * holds gc_wp.
 *
 * conv_init_ftl() calls prepare_write_pointer(GC_IO) at load, so the vanilla arm
 * withholds a line for GC from t=0 and takes its replacement the instant the old
 * one fills (advance_write_pointer -> get_next_free_line).  A PU path that
 * opened a destination only when a copy needed one and gave the line back at
 * seal would run its free pool one line richer over those windows and land the
 * first reclaim two lines later than vanilla's (host_wr 16,793,568 vs
 * 16,777,152 at S=32.06 MiB) -- a standing phase offset between arms that are
 * supposed to be the same device.  At pu_p_open=1 that offset is not
 * attributable to cohort separation, so the PU path holds one as well.
 *
 * One per temperature, not pu_gc_dest_max: the always-held destination is the
 * gc_wp analogue, and any additional concurrent destination stays on demand.
 * A failure to open is left to the caller's existing device-full path. */
/* Reserve the successor host line, the way advance_write_pointer(USER_IO) takes
 * curline the instant the old line fills.
 *
 * Why a line and not an open PU: the accounting that has to match vanilla is the
 * free-line count seen by the write-credit check at the end of the sealing
 * write.  Reserving the line satisfies that exactly, at every instant --
 *
 *   mid-line   vanilla {wp, gc_wp} free F      PU {open PU, gc dest} free F
 *   at seal    takes curline -> F-1           takes the hold  -> F-1
 *   credit chk sees F-1                        sees F-1          <- the one
 *   next write uses curline, free F-1          opens from hold, free F-1
 *
 * -- while leaving the PU slot free the moment the PU seals.  Opening a
 * PI-bound PU there instead (the first attempt at this) kept all pu_p_open
 * slots permanently occupied, so a lane whose tag never wrote again sat open
 * until pu_close_stale() expired it and forfeited its unwritten line: 0 ->
 * up to 2.88 M forfeited pages across the p_open sweep, and WAF blowups to
 * 12.1 at S=512 MiB.  Nothing binds an identity here, so that cannot happen.
 *
 * The gate is the minimum that keeps pu_do_gc() able to run (it bails below
 * pu_nr_temps free lines).  vanilla needs no gate at all -- get_next_free_line()
 * is unconditional there -- so the gate must stay inert for the arms to match;
 * the p_open=1 equivalence check is what confirms it does. */
static void pu_line_hold_refill(struct conv_ftl *ftl)
{
	struct pu_mgmt *pum = ftl->pum;

	if (pum->line_hold)
		return;
	if (ftl->lm.free_line_cnt <= pu_nr_temps)
		return; /* the next host write drives GC through pu_get_target() */
	pum->line_hold = get_next_free_line(ftl);
}

static void pu_gc_dest_hold(struct conv_ftl *ftl, uint8_t temp)
{
	struct pu_mgmt *pum = ftl->pum;
	struct pu *dest;

	if (pum->gc_open_cnt[temp] > 0)
		return;
	dest = pu_open_new(ftl, PU_PI_NONE, temp, true);
	if (!dest)
		return;
	list_add_tail(&dest->lent, &pum->gc_open[temp]);
	pum->gc_open_cnt[temp]++;
}

/* die-cursor-aware flashpg clean: clean_one_flashpg minus the no-PG_FREE
 * assumption (early-sealed PUs legitimately carry free tail pages) */
static void pu_clean_flashpg(struct conv_ftl *ftl, struct ppa *ppa)
{
	struct ssdparams *spp = &ftl->ssd->sp;
	int i, cnt = 0;
	struct ppa p = *ppa;

	for (i = 0; i < spp->pgs_per_flashpg; i++) {
		if (get_pg(ftl->ssd, &p)->status == PG_VALID)
			cnt++;
		p.g.pg++;
	}
	if (cnt == 0)
		return;

	cstats.gc_rd_pgs += cnt;
	if (ftl->cp.enable_gc_delay) {
		struct nand_cmd gcr = {
			.type = GC_IO,
			.cmd = NAND_READ,
			.stime = 0,
			.xfer_size = spp->pgsz * cnt,
			.interleave_pci_dma = false,
			.ppa = ppa,
		};
		ssd_advance_nand(ftl->ssd, &gcr);
	}

	p = *ppa;
	for (i = 0; i < spp->pgs_per_flashpg; i++) {
		if (get_pg(ftl->ssd, &p)->status == PG_VALID)
			gc_write_page(ftl, &p);
		p.g.pg++;
	}
}

/* per-PU greedy GC: victim = min-vpc sealed PU, valid copies stay
 * die-pinned and flow into the per-temperature GC destination */
static int pu_do_gc(struct conv_ftl *ftl)
{
	struct line_mgmt *lm = &ftl->lm;
	struct ssdparams *spp = &ftl->ssd->sp;
	struct line *victim = pqueue_peek(lm->victim_line_pq);
	struct pu *vpu;
	uint32_t d, n = nr_dies(ftl);

	/* [instrumentation] channel (a)-ii on the PU path -- same pool, same
	 * pacing, sampled before the pop for the same reason as in do_gc. */
	if (cstats.pool_snaps * 1024 <= cstats.gc_execs)
		pool_validity_snapshot(ftl);

	if (!victim || victim->vpc >= (int)spp->pgs_per_line)
		return -1; /* nothing reclaimable: every sealed PU fully valid */
	/* collapse fix: guarantee this pass can open its (<=pu_nr_temps) GC
	 * destination PUs before erasing the victim. The host-side GC-reserve gate
	 * keeps free_line_cnt above this floor; a shortfall means the reserve
	 * invariant was violated -- bail without touching the victim (no data loss)
	 * so the caller degrades to a graceful capacity-exceeded completion rather
	 * than underrunning the free pool mid-relocation. */
	if (lm->free_line_cnt < pu_nr_temps)
		return -1;
	pqueue_pop(lm->victim_line_pq);
	victim->pos = 0;
	lm->victim_line_cnt--;

	/* Feed the write-credit controller, exactly as do_gc() does: the credit a
	 * reclaim buys is the space it actually recovered, so GC frequency
	 * self-adjusts to victim validity instead of to a fixed watermark. */
	ftl->wfc.credits_to_refill = victim->ipc;

	/* [instrumentation] channel (a)-i on the PU path.  Kept in its own
	 * counters rather than folded into vic_*: the conv identity gate is
	 * vic_n == gc_execs, and merging the two paths would let that gate pass
	 * on a mixed run while hiding which path produced which victim.  With the
	 * split, vic_n + vic_pu_n == gc_execs holds whenever do_gc_die is idle,
	 * and each path's weighted mean stays separately checkable. */
	cstats.vic_pu_hist[validity_bucket(victim->vpc, spp->pgs_per_line)]++;
	if (victim->vpc > 0)
		cstats.vic_pu_vpc_sum += (uint64_t)victim->vpc;
	cstats.vic_pu_n++;

	/* [instrumentation] channel (a)-iii.  (1) the exact zero: bucket 0 mixes
	 * vpc == 0 with vpc in [1, pgs_per_line/16), so the wholly-invalid count
	 * has to be counted, not read off the histogram.  (2) the runner-up: the
	 * new pool head after the pop is the victim this GC would have taken next,
	 * so its validity says whether the wholly-invalid supply is one line deep
	 * or many.  Counter-only -- the pop above already happened and nothing
	 * here inspects or alters the choice. */
	if (victim->vpc <= 0)
		cstats.vic_pu_zero_n++;
	{
		struct line *runnerup = pqueue_peek(lm->victim_line_pq);

		if (runnerup) {
			cstats.runnerup_vpc_hist[validity_bucket(runnerup->vpc,
								 spp->pgs_per_line)]++;
			if (runnerup->vpc <= 0)
				cstats.runnerup_zero_n++;
			cstats.runnerup_n++;
		}
		/* [instrumentation] kind 1: the do_gc() hook's counterpart */
		if (ftlsim_evt)
			ftlsim_evt(1, cstats.host_wr_pgs, victim->id, victim->vpc,
				   victim->ipc, lm->free_line_cnt, lm->victim_line_cnt,
				   lm->full_line_cnt, (long)ftl->wfc.write_credits,
				   runnerup ? runnerup->vpc : -1);
	}

	vpu = &ftl->pum->pus[victim->id];

	if (vpu->state == PU_ST_PARKED) {
		/* GC-ing an active parked PU -- unbind it (frees its
		 * P_active slot + append bindings) before physical reclaim. */
		pu_park_exit(vpu);
		dctag_pu_census(ftl, vpu);
		hash_del(&vpu->hnode);
		list_del_init(&vpu->lent);
		pu_release_residents(ftl, vpu);
		ftl->pum->n_active--;
	} else {
		NVMEV_ASSERT(vpu->state == PU_ST_SEALED);
	}
	cstats.gc_execs++;

	/* Walk the victim the way do_gc() does: one flash-page offset across
	 * every die, then the next offset.  That is the order the host wrote
	 * these pages in, so survivors reach the GC destination in write order
	 * and a destination line collects one contiguous slice of the victim's
	 * death-time range instead of four interleaved sweeps of the whole range.
	 *
	 * A die-major walk (drain and erase die 0, then die 1, ...) copies
	 * the same page set and issues the same erases, but its
	 * destination lines are death-time incoherent: they linger partly
	 * valid and have to be re-collected.  Measured at S=32.06 MiB, pu_p_open=1,
	 * against the vanilla arm on the same trace, die-major ->
	 * this walk: mean space recovered per erase 5538.2 -> 5778.8 pages (vanilla 5823.7),
	 * WAF 1.4380 -> 1.3820 (vanilla 1.3720), and the share of victims erased
	 * while still >75%% valid 23.9%% -> 9.2%% (vanilla 7.5%%): 84.9%% of the
	 * null-arm-vs-vanilla residual, in one variable.
	 *
	 * A die's block is erased in the iteration that cleans its last flash
	 * page, which is where do_gc() erases it too (flashpg ==
	 * flashpgs_per_blk - 1).  nfpg is computed rather than taken from
	 * flashpgs_per_blk because an early-sealed PU leaves dies partly
	 * programmed, and an unprogrammed die-block must not be walked. */
	{
		uint32_t fpg, nfpg = 0;

		for (d = 0; d < n; d++) {
			uint32_t f = (vpu->die_pg[d] + spp->pgs_per_flashpg - 1) /
				     spp->pgs_per_flashpg;
			if (f > nfpg)
				nfpg = f;
		}
		for (fpg = 0; fpg < nfpg; fpg++) {
			for (d = 0; d < n; d++) {
				uint32_t ch, lun;
				struct ppa ppa;

				/* past this die's programmed extent (covers the
				 * never-programmed die_pg[d] == 0 case): nothing
				 * to clean and nothing to erase */
				if (fpg * spp->pgs_per_flashpg >= vpu->die_pg[d])
					continue;

				die_to_chlun(ftl, d, &ch, &lun);
				ppa.ppa = 0;
				ppa.g.ch = ch;
				ppa.g.lun = lun;
				ppa.g.pl = 0;
				ppa.g.blk = vpu->id;
				ppa.g.pg = fpg * spp->pgs_per_flashpg;
				pu_clean_flashpg(ftl, &ppa);

				if ((fpg + 1) * spp->pgs_per_flashpg < vpu->die_pg[d])
					continue;
				mark_block_free(ftl, &ppa);
				if (ftl->cp.enable_gc_delay) {
					struct nand_cmd gce = {
						.type = GC_IO,
						.cmd = NAND_ERASE,
						.stime = 0,
						.interleave_pci_dma = false,
						.ppa = &ppa,
					};
					ssd_advance_nand(ftl->ssd, &gce);
				}
			}
		}
	}

	/* reset the line accounting and return the PU to the free pool */
	victim->ipc = 0;
	victim->vpc = 0;
	list_add_tail(&victim->entry, &lm->free_line_list);
	lm->free_line_cnt++;
	vpu->state = PU_ST_FREE;
	return 0;
}

/* PU-path mirror of check_and_refill_write_credit(): same trigger
 * (gc_thres_lines_high), same one reclaim per trigger, same ipc-based refill. */
static inline void pu_check_and_refill_write_credit(struct conv_ftl *ftl)
{
	struct write_flow_control *wfc = &ftl->wfc;

	if (wfc->write_credits <= 0) {
		if (ftl->lm.free_line_cnt <= ftl->cp.gc_thres_lines_high) {
			int guard = 64;

			pu_do_gc(ftl);
			/* same batch hysteresis as foreground_gc() on the vanilla arm */
			while (gc_hyst_extra && guard-- &&
			       ftl->lm.free_line_cnt <= ftl->cp.gc_thres_lines + gc_hyst_extra) {
				if (pu_do_gc(ftl) < 0)
					break;
			}
		}
		wfc->write_credits += wfc->credits_to_refill;
	}
}

/* ---- three-tier placement policy: default lane, promotion, reclamation ---- */

/* does `pi` still found a host PU (open or parked)?  Membership in pi_hash is
 * exactly that: gc_dest PUs never enter it and pu_seal removes the node. */
static bool pu_tag_has_home(struct conv_ftl *ftl, uint64_t pi)
{
	struct pu_mgmt *pum = ftl->pum;
	struct pu *p;

	hash_for_each_possible(pum->pi_hash, p, hnode, pi)
		if (p->owner_pi == pi)
			return true;
	return false;
}

/*
 * Static partition: the default
 * lane keeps ONE always-available PU; promoted tags share the remaining
 * P_open-1 slots.  A dedicated founding may take the last free slot only
 * while the lane already holds an open PU -- when the lane is between PUs
 * (its PU just sealed), that slot is the lane's, so the lane can always
 * refound on its next write and never reaches the cross-tag append (step 3).
 * Used by both pu_route_pi (can the tag found now?) and pu_epoch_boundary
 * (is there slot pressure to resolve?), so the two can never disagree.
 */
static bool pu_ded_can_found(struct conv_ftl *ftl)
{
	struct pu_mgmt *pum = ftl->pum;

	if (pum->n_open >= (uint32_t)pu_p_open || pum->n_active >= (uint32_t)pu_p_active)
		return false;
	if (pu_tag_has_home(ftl, PU_PI_DEFAULT))
		return true;
	return pum->n_open + 1 < (uint32_t)pu_p_open;
}

/*
 * Reclamation by succession handover: the victim's open PU is rekeyed to the SUCCESSOR tag in place,
 * and the victim's promotion is dropped.  Deliberately NOT a seal: sealing
 * would pad the whole untouched remainder (a certain write cost, up to a
 * full PU for the 7-page squatters observed in the confirmed cell), and NOT
 * a hand-back to the lane either: the lane would fill the remainder with
 * arrival-order traffic, leaving victim-tail + many-tag soup, whereas the
 * successor leaves exactly two coherent cohorts (victim tail + successor
 * head), one PU per succession boundary.  Promotion latency is zero -- the
 * successor writes into the inherited PU immediately, no drain wait.
 *
 * Under write-order RR (pu_die_policy=1) a full PU seals at once, so the
 * victim holds at most one open PU and the handover target is unique; the
 * loop form still handles any count, rekeying all of them.
 */
static void pu_handover_tag(struct conv_ftl *ftl, uint32_t vic, uint32_t cand)
{
	struct pu_mgmt *pum = ftl->pum;
	struct hlist_node *tmp;
	struct pu *p;

	pum->tstat[vic].promoted = false;
	cstats.pu_demotions++;
	hash_for_each_possible_safe(pum->pi_hash, p, tmp, hnode, (uint64_t)vic) {
		if (p->owner_pi != (uint64_t)vic)
			continue;
		cstats.pu_handover_inherit_pgs += p->full_pgs;
		/* the lane may already sit here as an appended resident
		 * (policy-0 die overflow); owning transfers, bindings drop */
		pu_release_residents(ftl, p);
		hash_del(&p->hnode);
		p->owner_pi = (uint64_t)cand;
		hash_add(pum->pi_hash, &p->hnode, (uint64_t)cand);
	}
}

/*
 * Epoch boundary (one PU-worth of host writes): refresh every tag's EWMA
 * share, run the promotion gate, and -- only under slot pressure -- reclaim
 * one dedicated PU.  One 256-entry sweep per `epoch_len` pages, off the
 * per-page path.
 *
 * Promotion is lazy: the gate only marks the tag, and the PU is founded by
 * that tag's next write, so a tag that dies at the gate never consumes a slot.
 */
static void pu_epoch_boundary(struct conv_ftl *ftl)
{
	struct pu_mgmt *pum = ftl->pum;
	struct tag_stat *cand = NULL, *vic = NULL;
	uint32_t promote_thres, vic_tag = 0, cand_tag = 0, t;
	int sh = pu_ewma_lambda_shift;

	pum->epoch_pgs = 0;
	promote_thres = (uint32_t)div_u64((uint64_t)pu_share_promote_pm << 16, 1000);

	for (t = 0; t < 256; t++) {
		struct tag_stat *ts = &pum->tstat[t];
		uint32_t sample = (uint32_t)div_u64((uint64_t)ts->epoch_pgs << 16,
						    pum->epoch_len);

		ts->epoch_pgs = 0;
		ts->ewma_share = ts->ewma_share - (ts->ewma_share >> sh) + (sample >> sh);
		/* tag 0 is not a cohort but the sum of everything untagged; a
		 * dedicated PU for it would be a second arrival-order lane, so
		 * it is never promoted (its EWMA is still tracked above). */
		if (t != 0 && !ts->promoted && ts->ewma_share >= promote_thres) {
			ts->promoted = true;
			cstats.pu_promotions++;
		}
	}

	/* No slot pressure: a promotion once granted is respected, however
	 * empty or idle its PU is.  Reclamation exists to resolve a conflict,
	 * and with no conflict there is nothing to resolve.  The founding
	 * gate here is the same predicate pu_route_pi uses, lane reservation
	 * included, so a starving candidate is never left unresolvable. */
	if (pu_ded_can_found(ftl))
		return;

	/* Demand = a promoted tag with no home PU (starving in the default
	 * lane); victim = the least active tag that holds one.  Free space in
	 * the victim's PU is deliberately NOT part of the key: a tag that is
	 * still writing must keep its PU however empty it is, so activity is
	 * the whole of the decision. */
	for (t = 0; t < 256; t++) {
		struct tag_stat *ts = &pum->tstat[t];

		if (!ts->promoted)
			continue;
		if (pu_tag_has_home(ftl, t)) {
			if (!vic || ts->ewma_share < vic->ewma_share) {
				vic = ts;
				vic_tag = t;
			}
		} else if (!cand || ts->ewma_share > cand->ewma_share) {
			cand = ts;
			cand_tag = t;
		}
	}
	if (!cand || !vic)
		return;
	/* Thrash guard.  A uniform-rate carrier (Kafka's 16 partitions measure
	 * 1.01x apart) would otherwise cycle its partitions through eviction
	 * forever; the candidate has to dominate, and at most one PU changes
	 * hands per epoch. */
	if ((uint64_t)cand->ewma_share <=
	    (uint64_t)vic->ewma_share * (uint64_t)pu_evict_margin)
		return;
	pu_handover_tag(ftl, vic_tag, cand_tag);
}

/* per-host-page accounting; drives the epoch boundary above */
static void pu_tag_account(struct conv_ftl *ftl, uint32_t tag)
{
	struct pu_mgmt *pum = ftl->pum;
	struct tag_stat *ts;

	if (!pum || !pum->tstat || !pum->epoch_len)
		return;
	ts = &pum->tstat[tag & 0xFF];
	ts->pgs_total++;
	ts->epoch_pgs++;
	ts->last_seen_tick = pum->tick;
	if (++pum->epoch_pgs >= pum->epoch_len)
		pu_epoch_boundary(ftl);
}

/*
 * Tier routing.  An unpromoted tag -- or a promoted one that can neither
 * resume a home PU nor found a fresh one right now -- writes as the
 * arrival-order default lane.  Two consequences carry the design:
 *
 *   - with the gate disabled every write lands in one arrival-order log, which
 *     is the vanilla lower bound the policy family is anchored to (P=1 limit);
 *   - no PI other than the lane can ever be bound as a foreign resident, since
 *     pu_get_target's cross-tag append is unreachable for any other PI.  A
 *     promoted tag waiting for a slot therefore cannot pick up a binding that
 *     would later pull it back into somebody else's PU.
 */
static uint64_t pu_route_pi(struct conv_ftl *ftl, uint64_t pi, uint8_t temp, uint32_t die)
{
	struct pu_mgmt *pum = ftl->pum;

	if (pi >= 256 || !pum->tstat)
		return pi;
	if (!pum->tstat[pi].promoted)
		return PU_PI_DEFAULT;
	if (pu_lookup_bound(ftl, pi, temp, die))
		return pi; /* home PU, with room on the pinned die */
	if (pu_ded_can_found(ftl))
		return pi; /* pool has room past the lane reservation: found now */
	return PU_PI_DEFAULT; /* wait out the handover epoch in the lane */
}

/* reopen a parked target for the host, making the necessary P_open room first */
static void pu_reopen_for_host(struct conv_ftl *ftl, struct pu *found)
{
	struct pu_mgmt *pum = ftl->pum;

	if (found->state != PU_ST_PARKED)
		return;
	while (pum->n_open >= (uint32_t)pu_p_open && !list_empty(&pum->open_list) &&
	       list_first_entry(&pum->open_list, struct pu, lent) != found)
		pu_evict_one_open(ftl);
	pu_reopen(ftl, found);
}

/* host write target for (pi, temp, die). Priority:
 *   1. exact-tag: the open/parked PU already hosting `pi` with room on the
 *      pinned die (founding/overflow-chain via pi_hash, or an earlier append
 *      via binding_hash) -- binding persistence.
 *   2. free-PU-first: pool has room -> open a fresh PU for `pi`.
 *   3. pool full: fill-greedy append into an existing open/parked PU instead
 *      of forcing a seal+pad.
 */
static struct pu *pu_get_target(struct conv_ftl *ftl, uint64_t pi, uint8_t temp, uint32_t die)
{
	struct pu_mgmt *pum = ftl->pum;
	struct pu *found;
	bool pool_has_room;

	/* step 1: exact-tag (binding persistence) -- an exact hit means "the
	 * cohort this page belongs to is open here". */
	cstats.pu_target_calls++;
	pi = pu_route_pi(ftl, pi, temp, die);
	found = pu_lookup_bound(ftl, pi, temp, die);
	if (found) {
		cstats.pu_bound_hits++;
		pu_reopen_for_host(ftl, found);
		return found;
	}

	pool_has_room = (pum->n_open < (uint32_t)pu_p_open &&
			 pum->n_active < (uint32_t)pu_p_active);

	/* step 3 (checked before opening fresh): pool full -> cross-tag append
	 * (fill-greedy) into an existing open/parked PU with room on the pinned
	 * die.  Falls through to open-fresh only if no such target exists (die
	 * full everywhere), preserving correctness. */
	if (!pool_has_room) {
		found = pu_pick_append_target(ftl, pi, temp, die);
		if (found) {
			pu_bind_resident(ftl, pi, found);
			pu_reopen_for_host(ftl, found);
			return found;
		}
	}

	/* step 2 (pool has room) or step 3 fallback: open a fresh PU. If the
	 * pool is full make room, then honor the GC-reserve gate before
	 * consuming a free line. */
	if (!pool_has_room)
		pu_make_room(ftl);
	/* GC-reserve gate (collapse fix): the host allocator must never consume the
	 * free lines GC needs to relocate a victim before erasing it. Drive GC
	 * (bounded) until the host open can leave >=pu_nr_temps free lines for the
	 * next GC pass's destination opens. While OP>0 a reclaimable victim (vpc <
	 * pgs_per_line) always exists so this converges; the guard only bounds a
	 * pathological near-zero-yield thrash so the dispatcher cannot soft-lock.
	 * If GC still cannot free enough (genuine device-full, unreachable while
	 * OP>0), return NULL -> conv_write completes with capacity-exceeded status,
	 * never a kernel BUG. */
	{
		int guard = 256;
		/* [instrumentation] reserve-gate cost per call */
		int dbg_iters = 0;
		uint64_t dbg_t0 = ktime_get_ns(), dbg_dt;

		/* ...unless this open is already funded.  The line reserved at the
		 * previous seal (pu_line_hold_refill) was taken while the reserve
		 * still held, so spending it cannot dip into GC's lines and the
		 * gate has nothing to protect.  Running it anyway would make the free
		 * pool's post-seal dip look like pressure and reclaim on a
		 * schedule vanilla does not have. */
		if (pum->line_hold)
			guard = 0;
		while (ftl->lm.free_line_cnt <= pu_gc_reserve() && guard--) {
			if (pu_do_gc(ftl) < 0)
				break;
			dbg_iters++;
		}

		dbg_dt = ktime_get_ns() - dbg_t0;
		cstats.resgate_calls++;
		cstats.resgate_iters += dbg_iters;
		cstats.resgate_ns += dbg_dt;
		if ((uint64_t)dbg_iters > cstats.resgate_iters_max)
			cstats.resgate_iters_max = dbg_iters;
		if (dbg_dt > cstats.resgate_ns_max)
			cstats.resgate_ns_max = dbg_dt;
		if (dbg_dt > NSEC_PER_SEC && !cstats.resgate_logged) {
			cstats.resgate_logged = 1;
			NVMEV_ERROR("[dbg-firstvio] resgate %llu ms in one call: iters=%d free_lines=%d n_open=%u n_active=%u\n",
				    dbg_dt / 1000000, dbg_iters, ftl->lm.free_line_cnt,
				    ftl->pum->n_open, ftl->pum->n_active);
		}
	}
	if (!pum->line_hold && ftl->lm.free_line_cnt < pu_nr_temps + 1)
		return NULL;
	return pu_open_new(ftl, pi, temp, false);
}

static void init_pu_mgmt(struct conv_ftl *ftl)
{
	struct ssdparams *spp = &ftl->ssd->sp;
	struct pu_mgmt *pum;
	uint32_t i, n = nr_dies(ftl);

	pum = vmalloc(sizeof(*pum));
	memset(pum, 0, sizeof(*pum));
	ftl->pum = pum;

	pum->pus = vmalloc(sizeof(struct pu) * spp->tt_lines);
	memset(pum->pus, 0, sizeof(struct pu) * spp->tt_lines);
	pum->cursors = vmalloc(sizeof(uint32_t) * spp->tt_lines * n);
	pum->wl_hosts = vmalloc((uint64_t)spp->tt_lines * n);
	memset(pum->wl_hosts, 0, (uint64_t)spp->tt_lines * n);
	for (i = 0; i < spp->tt_lines; i++) {
		pum->pus[i].id = i;
		pum->pus[i].state = PU_ST_FREE;
		pum->pus[i].die_pg = &pum->cursors[(uint64_t)i * n];
		pum->pus[i].wl_host = &pum->wl_hosts[(uint64_t)i * n];
		INIT_LIST_HEAD(&pum->pus[i].lent);
		INIT_LIST_HEAD(&pum->pus[i].res_list);
	}
	INIT_LIST_HEAD(&pum->open_list);
	INIT_LIST_HEAD(&pum->parked_list);
	hash_init(pum->pi_hash);
	hash_init(pum->binding_hash);
	for (i = 0; i < PU_MAX_TEMPS; i++) { /* init every slot, live or not */
		INIT_LIST_HEAD(&pum->gc_open[i]);
		pum->gc_open_cnt[i] = 0;
	}
	pum->pi_opens = vmalloc(sizeof(uint16_t) * PU_PI_SLOTS);
	memset(pum->pi_opens, 0, sizeof(uint16_t) * PU_PI_SLOTS);

	/* append-binding pool: one pu_res per (foreign tag, PU) residency.
	 * Bounded by pgs_per_line distinct tags per active PU; capped so a large
	 * P_active cannot blow up memory (graceful skip beyond -> the append still
	 * succeeds, just re-routed by policy on the next write, no persistence). */
	pum->res_cap = (uint32_t)min_t(uint64_t,
				       (uint64_t)spp->pgs_per_line * (uint64_t)pu_p_active,
				       128ULL * 1024ULL);
	if (pum->res_cap < 1)
		pum->res_cap = 1;
	pum->res_pool = vmalloc(sizeof(struct pu_res) * pum->res_cap);
	INIT_LIST_HEAD(&pum->res_free);
	for (i = 0; i < pum->res_cap; i++) {
		INIT_HLIST_NODE(&pum->res_pool[i].hnode);
		list_add(&pum->res_pool[i].rent, &pum->res_free);
	}

	/* per-tag statistics table for the promotion gate / reclamation victim
	 * choice.  Its epoch is one PU-worth of host writes, so the gate asks
	 * "could this tag alone have filled a PU over the recent past". */
	pum->tstat = vmalloc(sizeof(struct tag_stat) * 256);
	memset(pum->tstat, 0, sizeof(struct tag_stat) * 256);
	pum->epoch_pgs = 0;
	pum->epoch_len = (uint32_t)spp->pgs_per_line;
	if (!pum->epoch_len)
		pum->epoch_len = 1;

	/* per-PU tag census bitmap (purity witness; the seal histogram is the
	 * metric arms are compared on) */
	pum->tag_seen = vmalloc((uint64_t)spp->tt_lines * 32);
	memset(pum->tag_seen, 0, (uint64_t)spp->tt_lines * 32);

	/* conv_init_ftl() calls prepare_write_pointer() for USER_IO and then for
	 * GC_IO, so the vanilla arm has both lines in hand before the first host
	 * write.  Same two reservations, same order. */
	pu_line_hold_refill(ftl);
	for (i = 0; i < (uint32_t)pu_nr_temps; i++)
		pu_gc_dest_hold(ftl, (uint8_t)i);

	/* Print every parameter the decode depends on, derived values included:
	 * a knob that does not appear in the log cannot be reconstructed from a
	 * saved run. */
	NVMEV_INFO("DCTAG: w=%u tag_bits=%u key_mask=0x%llx sec_mask=0x%llx "
		   "cap=2^%u sectors | PUs=%lu p_open=%d p_active=%d "
		   "gc_affinity=%d parts=%d res_cap=%u | promote_pm=%d "
		   "lambda_shift=%d evict_margin=%d epoch_pgs=%u\n",
		   nvmev_dctag_w, DCTAG_TAG_BITS, nvmev_dctag_pg_mask,
		   nvmev_dctag_sec_mask,
		   nvmev_dctag_w + DCTAG_TAG_BITS + (CAPADV_PAGE_SHIFT - LBA_BITS),
		   spp->tt_lines, pu_p_open, pu_p_active, gc_affinity,
		   SSD_PARTITIONS, pum->res_cap, pu_share_promote_pm,
		   pu_ewma_lambda_shift, pu_evict_margin, pum->epoch_len);
}

static void remove_pu_mgmt(struct conv_ftl *ftl)
{
	if (!ftl->pum)
		return;
	vfree(ftl->pum->tag_seen);
	vfree(ftl->pum->tstat);
	vfree(ftl->pum->res_pool);
	vfree(ftl->pum->pi_opens);
	vfree(ftl->pum->wl_hosts);
	vfree(ftl->pum->cursors);
	vfree(ftl->pum->pus);
	vfree(ftl->pum);
	ftl->pum = NULL;
}

/* ------------------ end y-axis PI/PU machinery ------------------ */

static bool is_same_flash_page(struct conv_ftl *conv_ftl, struct ppa ppa1, struct ppa ppa2)
{
	struct ssdparams *spp = &conv_ftl->ssd->sp;
	uint32_t ppa1_page = ppa1.g.pg / spp->pgs_per_flashpg;
	uint32_t ppa2_page = ppa2.g.pg / spp->pgs_per_flashpg;

	return (ppa1.h.blk_in_ssd == ppa2.h.blk_in_ssd) && (ppa1_page == ppa2_page);
}

static bool conv_read(struct nvmev_ns *ns, struct nvmev_request *req, struct nvmev_result *ret)
{
	struct conv_ftl *conv_ftls = (struct conv_ftl *)ns->ftls;
	struct conv_ftl *conv_ftl = &conv_ftls[0];
	/* spp are shared by all instances*/
	struct ssdparams *spp = &conv_ftl->ssd->sp;

	struct nvme_command *cmd = req->cmd;
	uint64_t lba = cmd->rw.slba;
	uint64_t nr_lba = (cmd->rw.length + 1);
	uint64_t start_lpn = lba / spp->secs_per_pg;
	uint64_t end_lpn = (lba + nr_lba - 1) / spp->secs_per_pg;
	uint64_t lpn;
	uint64_t nsecs_start = req->nsecs_start;
	uint64_t nsecs_completed, nsecs_latest = nsecs_start;
	uint32_t xfer_size, i;
	uint32_t nr_parts = ns->nr_parts;

	struct ppa prev_ppa;
	struct nand_cmd srd = {
		.type = USER_IO,
		.cmd = NAND_READ,
		.stime = nsecs_start,
		.interleave_pci_dma = true,
	};

	NVMEV_ASSERT(conv_ftls);

	/* order-tag strip, timing/mapping layer.  Reads do
	 * not place, so the tag is simply discarded; everything downstream (the
	 * range check, the readahead detector, maptbl/rmap) is key domain. */
	start_lpn = nvmev_dctag_key_pg(start_lpn);
	end_lpn = nvmev_dctag_key_pg(end_lpn);

	NVMEV_DEBUG_VERBOSE("%s: start_lpn=%lld, len=%lld, end_lpn=%lld", __func__, start_lpn, nr_lba, end_lpn);
	if ((end_lpn / nr_parts) >= spp->tt_logical_pgs) {
		/* Key space 2^W can exceed LC (any non-power-of-two SKU, e.g.
		 * LC 15G under W=22): the key-space top is addressable but
		 * unbacked.  Complete with LBA Out of Range (capadv_proc_write
		 * pattern) -- returning false would drop the command without a
		 * completion, and the 60s host timeout escalates to a
		 * controller reset nvmev does not survive (observed on the GPT
		 * end-of-device probe). */
		NVMEV_ERROR("%s: lpn passed FTL range (start_lpn=%lld > tt_logical_pgs=%ld)\n", __func__,
			    start_lpn, spp->tt_logical_pgs);
		ret->status = NVME_SC_LBA_RANGE | NVME_SC_DNR;
		return true;
	}

	/* Sequential-read prefetch (readahead-buffer) model. Detect an in-order
	 * read stream; once it is established, serve from the controller readahead
	 * buffer at fw + host-DMA latency only -- bypassing NAND read, channel
	 * transfer, and per-lun serialization (which otherwise make oneshot-
	 * clustered sequential reads slower than random at low QD). conv_ftls[0]
	 * holds the shared detector; single dispatcher -> no lock needed. */
	if (spp->seq_readahead_threshold > 0) {
		if (conv_ftl->ra_last_end_lpn != (~0ULL) &&
		    start_lpn == conv_ftl->ra_last_end_lpn + 1)
			conv_ftl->ra_run_len++;
		else
			conv_ftl->ra_run_len = 0;
		conv_ftl->ra_last_end_lpn = end_lpn;

		if (conv_ftl->ra_run_len >= spp->seq_readahead_threshold) {
			nsecs_latest = ssd_advance_readahead(conv_ftl->ssd, nsecs_start,
							     LBA_TO_BYTE(nr_lba));
			ret->nsecs_target = nsecs_latest;
			ret->status = NVME_SC_SUCCESS;
			return true;
		}
	}

	if (LBA_TO_BYTE(nr_lba) <= (KB(4) * nr_parts)) {
		srd.stime += spp->fw_4kb_rd_lat;
	} else {
		srd.stime += spp->fw_rd_lat;
	}

	for (i = 0; (i < nr_parts) && (start_lpn <= end_lpn); i++, start_lpn++) {
		conv_ftl = &conv_ftls[start_lpn % nr_parts];
		xfer_size = 0;
		prev_ppa = get_maptbl_ent(conv_ftl, start_lpn / nr_parts);

		/* normal IO read path */
		for (lpn = start_lpn; lpn <= end_lpn; lpn += nr_parts) {
			uint64_t local_lpn;
			struct ppa cur_ppa;

			local_lpn = lpn / nr_parts;
			cur_ppa = get_maptbl_ent(conv_ftl, local_lpn);
			if (!mapped_ppa(&cur_ppa) || !valid_ppa(conv_ftl, &cur_ppa)) {
				NVMEV_DEBUG_VERBOSE("lpn 0x%llx not mapped to valid ppa\n", local_lpn);
				NVMEV_DEBUG_VERBOSE("Invalid ppa,ch:%d,lun:%d,blk:%d,pl:%d,pg:%d\n",
					    cur_ppa.g.ch, cur_ppa.g.lun, cur_ppa.g.blk,
					    cur_ppa.g.pl, cur_ppa.g.pg);
				continue;
			}

			// aggregate read io in same flash page
			if (mapped_ppa(&prev_ppa) &&
			    is_same_flash_page(conv_ftl, cur_ppa, prev_ppa)) {
				xfer_size += spp->pgsz;
				continue;
			}

			if (xfer_size > 0) {
				srd.xfer_size = xfer_size;
				srd.ppa = &prev_ppa;
				nsecs_completed = ssd_advance_nand(conv_ftl->ssd, &srd);
				nsecs_latest = max(nsecs_completed, nsecs_latest);
			}

			xfer_size = spp->pgsz;
			prev_ppa = cur_ppa;
		}

		// issue remaining io
		if (xfer_size > 0) {
			srd.xfer_size = xfer_size;
			srd.ppa = &prev_ppa;
			nsecs_completed = ssd_advance_nand(conv_ftl->ssd, &srd);
			nsecs_latest = max(nsecs_completed, nsecs_latest);
		}
	}

	ret->nsecs_target = nsecs_latest;
	ret->status = NVME_SC_SUCCESS;
	return true;
}

static bool conv_write(struct nvmev_ns *ns, struct nvmev_request *req, struct nvmev_result *ret)
{
	struct conv_ftl *conv_ftls = (struct conv_ftl *)ns->ftls;
	struct conv_ftl *conv_ftl = &conv_ftls[0];

	/* wbuf and spp are shared by all instances */
	struct ssdparams *spp = &conv_ftl->ssd->sp;
	struct buffer *wbuf = conv_ftl->ssd->write_buffer;

	struct nvme_command *cmd = req->cmd;
	uint64_t lba = cmd->rw.slba;
	uint64_t nr_lba = (cmd->rw.length + 1);
	uint64_t start_lpn = lba / spp->secs_per_pg;
	uint64_t end_lpn = (lba + nr_lba - 1) / spp->secs_per_pg;

	uint64_t lpn;
	uint32_t nr_parts = ns->nr_parts;
	uint32_t dctag;

	uint64_t nsecs_latest;
	uint64_t nsecs_xfer_completed;
	uint32_t allocated_buf_size;

	struct nand_cmd swr = {
		.type = USER_IO,
		.cmd = NAND_WRITE,
		.interleave_pci_dma = false,
		.xfer_size = spp->pgsz * spp->pgs_per_oneshotpg,
	};

	/* dctag strip, timing/mapping layer.  Unlike a read, the tag is what
	 * places this write, so keep it before masking.  A command cannot
	 * straddle a tag boundary: the whole filesystem lives below 2^W, so
	 * contiguous tagged sectors share one tag -- assert it rather than
	 * assume it. */
	dctag = nvmev_dctag_tag(start_lpn);
	if (unlikely(nvmev_dctag_w && nvmev_dctag_tag(end_lpn) != dctag))
		WARN_ONCE(1, "dctag: command straddles a tag boundary (%u != %u)\n",
			  dctag, nvmev_dctag_tag(end_lpn));
	start_lpn = nvmev_dctag_key_pg(start_lpn);
	end_lpn = nvmev_dctag_key_pg(end_lpn);

	NVMEV_DEBUG_VERBOSE("%s: start_lpn=%lld, len=%lld, end_lpn=%lld", __func__, start_lpn, nr_lba, end_lpn);
	if ((end_lpn / nr_parts) >= spp->tt_logical_pgs) {
		/* Same unbacked key-space-top contract as conv_read: complete
		 * with an error, never drop.  (With capadv enabled its own
		 * range gate normally fires first; this covers the
		 * capadv-disabled path.) */
		NVMEV_ERROR("%s: lpn passed FTL range (start_lpn=%lld > tt_logical_pgs=%ld)\n",
				__func__, start_lpn, spp->tt_logical_pgs);
		ret->status = NVME_SC_LBA_RANGE | NVME_SC_DNR;
		return true;
	}

	allocated_buf_size = buffer_allocate(wbuf, LBA_TO_BYTE(nr_lba));
	if (allocated_buf_size < LBA_TO_BYTE(nr_lba))
		return false;

	nsecs_latest =
		ssd_advance_write_buffer(conv_ftl->ssd, req->nsecs_start, LBA_TO_BYTE(nr_lba));
	nsecs_xfer_completed = nsecs_latest;

	swr.stime = nsecs_latest;

	for (lpn = start_lpn; lpn <= end_lpn; lpn++) {
		uint64_t local_lpn;
		uint64_t nsecs_completed = 0;
		struct ppa ppa;
		bool was_mapped = false;
		uint32_t release_pgs = spp->pgs_per_oneshotpg;

		conv_ftl = &conv_ftls[lpn % nr_parts];
		local_lpn = lpn / nr_parts;
		ppa = get_maptbl_ent(
			conv_ftl, local_lpn); // Check whether the given LPN has been written before
		if (mapped_ppa(&ppa)) {
			/* update old page information first */
			was_mapped = true;
			mark_page_invalid(conv_ftl, &ppa);
			set_rmap_ent(conv_ftl, INVALID_LPN, &ppa);
			NVMEV_DEBUG("%s: %lld is invalid, ", __func__, ppa2pgidx(conv_ftl, &ppa));
		}

		/* new write */
		if (nvmev_dctag_w) {
			struct pu_mgmt *pum = conv_ftl->pum;
			uint32_t die = die_of_lpn(conv_ftl, local_lpn);
			uint64_t pi = dctag_place_pi(conv_ftl, dctag, true);
			uint8_t temp = PU_TEMP_COLD;
			struct pu *pu;

			/* retire PUs past the open-block residency budget
			 * BEFORE choosing a target, so the slot they free is
			 * available to this write's founding. */
			pu_close_stale(conv_ftl);

			pu = pu_get_target(conv_ftl, pi, temp, die);
			if (unlikely(!pu)) {
				/* collapse fix: GC could not free a line for this
				 * host page (genuine device-full; unreachable while
				 * OP>0). Complete the command with a capacity-
				 * exceeded status instead of a kernel BUG, and give
				 * back the write-buffer bytes still held for the
				 * unwritten pages [lpn, end_lpn]. */
				NVMEV_ERROR("%s: no free line (device full) at local_lpn %lld\n",
					    __func__, local_lpn);
				buffer_release(wbuf, (end_lpn - lpn + 1) * spp->pgsz);
				ret->status = NVME_SC_CAP_EXCEEDED | NVME_SC_DNR;
				ret->nsecs_target = nsecs_latest;
				return true;
			}
			/* policy 1: the PU, not the LBA, names the die.  No-op
			 * under policy 0 -- pu_die_for returns `die` itself. */
			if (pu_die_policy) {
				int d = pu_die_for(conv_ftl, pu, die);

				NVMEV_ASSERT(d >= 0);
				die = (uint32_t)d;
				pu_advance_rr(conv_ftl, pu, die);
			}
			ppa.ppa = 0;
			ppa.g.ch = die % conv_ftl->ssd->sp.nchs;
			ppa.g.lun = die / conv_ftl->ssd->sp.nchs;
			ppa.g.pl = 0;
			ppa.g.blk = pu->id;
			ppa.g.pg = pu->die_pg[die];
			set_maptbl_ent(conv_ftl, local_lpn, &ppa);
			set_rmap_ent(conv_ftl, local_lpn, &ppa);
			/* OOB tag persist: the L2P key is tag-stripped, so this
			 * is the only way a GC copy can recover the identity it
			 * was written under. */
			set_tag_ent(conv_ftl, (uint8_t)dctag, &ppa);
			/* tag census: which tags this PU carries (popcount
			 * histogrammed at seal) */
			if (pum->tag_seen)
				pum->tag_seen[(uint64_t)pu->id * 32 +
					      ((dctag & 0xFF) >> 3)] |=
					1u << (dctag & 7);
			mark_page_valid(conv_ftl, &ppa);
			/* write-buffer residency is per host page in the current
			 * partial wordline; the wordline completer releases it */
			pu->wl_host[die]++;
			if (last_pg_in_wordline(conv_ftl, &ppa)) {
				release_pgs = pu->wl_host[die];
				pu->wl_host[die] = 0;
			}
			pu->lru_tick = ++pum->tick;
			list_move_tail(&pu->lent, &pum->open_list);
			if (pu_advance_cursor(conv_ftl, pu, die)) {
				pu_seal(conv_ftl, pu, true);
				/* Reserve the successor line NOW, the way
				 * advance_write_pointer(USER_IO) does (curline =
				 * get_next_free_line() at the seal).  Leaving it to the
				 * next host write left the free pool one line richer for
				 * exactly the write that just sealed -- and that write is
				 * the one whose write-credit check decides whether to
				 * reclaim, so the PU arm skipped the reclaim vanilla
				 * performs and ran a whole line behind it (first GC at
				 * host_wr 16,785,360 vs 16,777,152). */
				pu_line_hold_refill(conv_ftl);
			}
		} else {
			ppa = get_new_page(conv_ftl, USER_IO);
			/* update maptbl */
			set_maptbl_ent(conv_ftl, local_lpn, &ppa);
			NVMEV_DEBUG("%s: got new ppa %lld, ", __func__,
				    ppa2pgidx(conv_ftl, &ppa));
			/* update rmap */
			set_rmap_ent(conv_ftl, local_lpn, &ppa);

			mark_page_valid(conv_ftl, &ppa);

			/* need to advance the write pointer here */
			advance_write_pointer(conv_ftl, USER_IO);
		}

		cstats.host_wr_pgs++;

		/* Aggregate write io in flash page */
		if (last_pg_in_wordline(conv_ftl, &ppa)) {
			swr.ppa = &ppa;

			nsecs_completed = ssd_advance_nand(conv_ftl->ssd, &swr);
			nsecs_latest = max(nsecs_completed, nsecs_latest);

			schedule_internal_operation(req->sq_id, nsecs_completed, wbuf,
						    release_pgs * spp->pgsz);
		}

		if (!nvmev_dctag_w) {
			consume_write_credit(conv_ftl);
			check_and_refill_write_credit(conv_ftl);
		} else {
			consume_write_credit(conv_ftl);
			pu_check_and_refill_write_credit(conv_ftl);
		}
	}

	if ((cmd->rw.control & NVME_RW_FUA) || (spp->write_early_completion == 0)) {
		/* Wait all flash operations */
		ret->nsecs_target = nsecs_latest;
	} else {
		/* Early completion */
		ret->nsecs_target = nsecs_xfer_completed;
	}
	ret->status = NVME_SC_SUCCESS;

	return true;
}

static void conv_flush(struct nvmev_ns *ns, struct nvmev_request *req, struct nvmev_result *ret)
{
	uint64_t start, latest;
	uint32_t i;
	struct conv_ftl *conv_ftls = (struct conv_ftl *)ns->ftls;

	start = local_clock();
	latest = start;
	for (i = 0; i < ns->nr_parts; i++) {
		latest = max(latest, ssd_next_idle_time(conv_ftls[i].ssd));
	}

	NVMEV_DEBUG_VERBOSE("%s: latency=%llu\n", __func__, latest - start);

	ret->status = NVME_SC_SUCCESS;
	ret->nsecs_target = latest;
	return;
}

/*
 * DSM deallocate (conv timing layer): invalidate the maptbl for fully-covered
 * trimmed pages so GC stops migrating them and the line valid-page accounting
 * reflects the freed space. The data layer (pool return + capacity) is handled
 * by capadv_proc_dsm; this mirrors its range parsing (page granularity == 4 KiB ==
 * secs_per_pg). Dispatcher-thread context, serialized like the write path.
 */
static void conv_proc_dsm(struct nvmev_ns *ns, struct nvme_command *cmd)
{
	struct conv_ftl *conv_ftls = (struct conv_ftl *)ns->ftls;
	struct ssdparams *spp = &conv_ftls[0].ssd->sp;
	uint32_t nr_parts = ns->nr_parts;
	uint64_t secs_per_pg = spp->secs_per_pg;
	uint64_t tt_logical = (uint64_t)spp->tt_logical_pgs * nr_parts;
	struct nvme_dsm_cmd *dsm = (struct nvme_dsm_cmd *)cmd;
	int nr_ranges = (le32_to_cpu(dsm->nr) & 0xFF) + 1;
	uint64_t paddr = le64_to_cpu(dsm->prp1);
	struct nvme_dsm_range *ranges;
	struct ppa unmapped;
	void *map;
	bool is_memremap = false;
	int i;

	if (!(le32_to_cpu(dsm->attributes) & NVME_DSMGMT_AD))
		return; /* only deallocate is meaningful here */

	if (pfn_valid(paddr >> PAGE_SHIFT)) {
		map = kmap_atomic_pfn(PRP_PFN(paddr));
	} else {
		map = memremap(paddr, PAGE_SIZE, MEMREMAP_WT);
		is_memremap = true;
	}
	if (!map)
		return;
	ranges = map + (paddr & PAGE_OFFSET_MASK);

	unmapped.ppa = UNMAPPED_PPA;

	for (i = 0; i < nr_ranges; i++) {
		/* order-tag strip, timing/mapping layer:
		 * a tagged range would clamp to the end of the maptbl and trim
		 * the wrong pages */
		uint64_t raw_slba = le64_to_cpu(ranges[i].slba);
		uint64_t slba = nvmev_dctag_key_lba(raw_slba);
		uint32_t nlb = le32_to_cpu(ranges[i].nlb);
		uint64_t first, last, lpn;

		if (!nlb)
			continue;

		nvmev_trace_rec(NVMEV_TRACE_OP_DSM, raw_slba, nlb);

		/* pages fully inside [slba, slba + nlb) */
		first = (slba + secs_per_pg - 1) / secs_per_pg;
		if (((slba + nlb) / secs_per_pg) == 0)
			continue;
		last = ((slba + nlb) / secs_per_pg) - 1;
		if (last >= tt_logical)
			last = tt_logical - 1;

		for (lpn = first; lpn <= last; lpn++) {
			struct conv_ftl *cf = &conv_ftls[lpn % nr_parts];
			uint64_t local_lpn = lpn / nr_parts;
			struct ppa ppa = get_maptbl_ent(cf, local_lpn);

			if (!mapped_ppa(&ppa))
				continue;
			mark_page_invalid(cf, &ppa);
			set_rmap_ent(cf, INVALID_LPN, &ppa);
			set_maptbl_ent(cf, local_lpn, &unmapped);
			cstats.dsm_trim_pgs++;
		}
	}

	if (is_memremap)
		memunmap(map);
	else
		kunmap_atomic(map);
}

bool conv_proc_nvme_io_cmd(struct nvmev_ns *ns, struct nvmev_request *req, struct nvmev_result *ret)
{
	struct nvme_command *cmd = req->cmd;

	NVMEV_ASSERT(ns->csi == NVME_CSI_NVM);

	switch (cmd->common.opcode) {
	case nvme_cmd_write:
		/* capadv admission gates the write before conv consumes any page;
		 * Capacity Exceeded completes with error status (ret->nsecs_target
		 * defaults to nsecs_start = immediate). Mirrors simple_ftl. */
		if (capadv_is_enabled()) {
			ret->status = capadv_proc_write(cmd->rw.slba, cmd->rw.length + 1);
			if (ret->status != NVME_SC_SUCCESS)
				break;
		}
		if (!conv_write(ns, req, ret))
			return false;
		/* after conv_write: a false return re-dispatches the same command,
		 * and recording at entry would double-count it.  slba is raw --
		 * the dctag tag is still in the top bits (trace.h). */
		if (ret->status == NVME_SC_SUCCESS)
			nvmev_trace_rec(NVMEV_TRACE_OP_WRITE, cmd->rw.slba,
					cmd->rw.length + 1);
		break;
	case nvme_cmd_read:
		if (!conv_read(ns, req, ret))
			return false;
		if (ret->status == NVME_SC_SUCCESS)
			nvmev_trace_rec(NVMEV_TRACE_OP_READ, cmd->rw.slba,
					cmd->rw.length + 1);
		break;
	case nvme_cmd_dsm:
		/* capadv advertises ONCS.DSM, so the host (mkfs/-o discard/fstrim)
		 * may issue trim. Data layer: pool return + capacity (capadv); timing
		 * layer: maptbl invalidation (conv). */
		if (capadv_is_enabled())
			ret->status = capadv_proc_dsm(cmd); /* data layer: pool return + capacity */
		/* timing/mapping layer: unconditional -- a DSM that reached us must be
		 * honored (maptbl unmap + mark_page_invalid) whether or not capadv owns
		 * the data layer.  ret.status is pre-initialized to NVME_SC_SUCCESS by
		 * the dispatcher (io.c:683), so the non-capadv path needs no status write. */
		conv_proc_dsm(ns, cmd);
		break;
	case nvme_cmd_flush:
		conv_flush(ns, req, ret);
		break;
	default:
		NVMEV_ERROR("%s: command not implemented: %s (0x%x)\n", __func__,
				nvme_opcode_string(cmd->common.opcode), cmd->common.opcode);
		break;
	}

	return true;
}
