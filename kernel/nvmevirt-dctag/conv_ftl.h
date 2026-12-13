// SPDX-License-Identifier: GPL-2.0-only
/* Modified for DCTAG (FAST '27 artifact), 2026, from NVMeVirt commit 61c90f7;
 * see README.md in this directory. */

#ifndef _NVMEVIRT_CONV_FTL_H
#define _NVMEVIRT_CONV_FTL_H

#include <linux/types.h>
#include "pqueue/pqueue.h"
#include "ssd_config.h"
#include "ssd.h"

struct convparams {
	uint32_t gc_thres_lines;
	uint32_t gc_thres_lines_high;
	bool enable_gc_delay;

	double op_area_pcent;
	int pba_pcent; /* (physical space / logical space) * 100*/
};

struct line {
	int id; /* line id, the same as corresponding block id */
	int ipc; /* invalid page count in this line */
	int vpc; /* valid page count in this line */
	int gc_pri; /* victim-pq sort key: conv = vpc (min-valid greedy);
		     * PU mode = pgs_per_line - ipc (max-invalid). Kept
		     * separate from vpc so vpc stays the pure valid-page count. */
	struct list_head entry;
	/* position in the priority queue for victim lines */
	size_t pos;
};

/* wp: record next write addr */
struct write_pointer {
	struct line *curline;
	uint32_t ch;
	uint32_t lun;
	uint32_t pg;
	uint32_t blk;
	uint32_t pl;
};

struct line_mgmt {
	struct line *lines;

	/* free line list, we only need to maintain a list of blk numbers */
	struct list_head free_line_list;
	pqueue_t *victim_line_pq;
	struct list_head full_line_list;

	uint32_t tt_lines;
	uint32_t free_line_cnt;
	uint32_t victim_line_cnt;
	uint32_t full_line_cnt;
};

struct write_flow_control {
	uint32_t write_credits;
	uint32_t credits_to_refill;
};

struct pu_mgmt; /* y-axis PU placement (conv_ftl.c) */

struct conv_ftl {
	struct ssd *ssd;

	struct convparams cp;
	struct ppa *maptbl; /* page level mapping table */
	uint64_t *rmap; /* reverse mapptbl, assume it's stored in OOB */
	uint8_t *tag_map; /* dctag per physical page, OOB alongside the rmap:
			   * the L2P key is tag-stripped, so this is the only
			   * way a GC copy can recover the identity it was
			   * written under.  0xff = never written (debugging
			   * aid only; page status is authoritative). */
	struct write_pointer wp;
	struct write_pointer gc_wp;
	struct line_mgmt lm;
	struct write_flow_control wfc;
	struct pu_mgmt *pum; /* dctag mode only */
	uint32_t n_as; /* page-address bit width = ceil(log2(tt_logical_pgs)) */

	/* sequential-read prefetch (readahead) detector; single dispatcher -> no lock */
	uint64_t ra_last_end_lpn; /* end_lpn of previous read ((~0ULL) = none yet) */
	uint32_t ra_run_len; /* consecutive sequential read count */
};

void conv_init_namespace(struct nvmev_ns *ns, uint32_t id, uint64_t size, void *mapped_addr,
			 uint32_t cpu_nr_dispatcher);

void conv_remove_namespace(struct nvmev_ns *ns);

bool conv_proc_nvme_io_cmd(struct nvmev_ns *ns, struct nvmev_request *req,
			   struct nvmev_result *ret);

/* W4: true when ONCS.DSM must be advertised without the decoupled capacity
 * advertisement (module param) */
bool conv_dsm_forced(void);

/* dctag: FTL-policy half of the load-time contract.  Returns -EINVAL (having
 * logged every violation) when dctag_w is set but a policy knob contradicts
 * it.  The address-space half is in main.c. */
int conv_tag_check(void);

/* the realized gc_affinity mode, so main.c can reject a non-dctag load that
 * sets it (an inert knob would be recorded as an arm that never ran) */
int conv_gc_affinity_mode(void);

#endif
