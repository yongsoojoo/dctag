// SPDX-License-Identifier: GPL-2.0-only
/* Declarations condensed from nvmev.h and nvme.h of kernel/nvmevirt-dctag/
 * (NVMeVirt, modified for DCTAG); nvme.h: Copyright (c) 2011-2014, Intel
 * Corporation. */
/*
 * nvmev.h -- userspace stand-in for kernel/nvmevirt-dctag/nvmev.h.
 *
 * The real header pulls in linux/pci.h, linux/msi.h and asm/apic.h for the
 * virtual-PCI plumbing, none of which the FTL needs.  This shim carries ONLY the
 * declarations that conv_ftl.c and ssd.c actually reference.  The three
 * interface structs are copied verbatim from the real header; tools/ftlsim/
 * check-drift.sh diffs them so a change there cannot pass unnoticed.
 */
#ifndef FTLSIM_NVMEV_H
#define FTLSIM_NVMEV_H

#include "kcompat.h"

/* size helpers + page mask (nvmev.h:68-73, verbatim) */
#define PAGE_OFFSET_MASK (PAGE_SIZE - 1)
#define KB(k) ((k) << 10)
#define MB(m) ((m) << 20)
#define GB(g) ((g) << 30)

/* ---- minimal NVMe command (nvme.h) ------------------------------------- */
enum { nvme_cmd_flush = 0x00, nvme_cmd_write = 0x01, nvme_cmd_read = 0x02,
       nvme_cmd_write_uncor = 0x04, nvme_cmd_compare = 0x05,
       nvme_cmd_write_zeroes = 0x08, nvme_cmd_dsm = 0x09 };
#define NVME_RW_LR         (1 << 15)
#define NVME_RW_FUA        (1 << 14)
#define NVME_SC_SUCCESS       0x0
#define NVME_SC_CAP_EXCEEDED  0x81
#define NVME_SC_DNR           0x4000
#define NVME_CSI_NVM          0
#define NVME_DSMGMT_AD        (1 << 2)
#define NVME_SC_LBA_RANGE     0x80
#define NVME_SC_INTERNAL      0x06
#define ENOMEM 12
#define EINVAL 22
struct nvme_dsm_range { uint32_t cattr; uint32_t nlb; uint64_t slba; };

struct nvme_common_command { uint8_t opcode; uint8_t flags; uint16_t command_id; uint32_t nsid; };
struct nvme_rw_command {
	uint8_t opcode; uint8_t flags; uint16_t command_id; uint32_t nsid;
	uint64_t rsvd2; uint64_t metadata; uint64_t prp1, prp2;
	uint64_t slba; uint16_t length; uint16_t control;
	uint32_t dsmgmt; uint32_t reftag; uint16_t apptag, appmask;
};
struct nvme_dsm_cmd {
	uint8_t opcode; uint8_t flags; uint16_t command_id; uint32_t nsid;
	uint64_t rsvd2[2]; uint64_t prp1, prp2; uint32_t nr, attributes;
};
struct nvme_command {
	union { struct nvme_common_command common;
		struct nvme_rw_command rw;
		struct nvme_dsm_cmd dsm; };
};

/* ---- interface structs (verbatim from nvmev.h) -------------------------- */
struct nvmev_ns;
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
	uint32_t nr_parts;
	void *ftls;
	bool (*proc_io_cmd)(struct nvmev_ns *ns, struct nvmev_request *req,
			    struct nvmev_result *ret);
	bool (*identify_io_cmd)(struct nvmev_ns *ns, struct nvme_command cmd);
	unsigned int (*perform_io_cmd)(struct nvmev_ns *ns, struct nvme_command *cmd,
				       uint32_t *status);
};

/* ---- the two nvmev_vdev fields the FTL reads ---------------------------- */
struct nvmev_config { unsigned int cpu_nr_dispatcher; unsigned int nr_io_workers; };
struct nvmev_dev { struct nvmev_config config; struct proc_dir_entry *proc_root;
		   void *storage_mapped; };
extern struct nvmev_dev *nvmev_vdev;

/* ---- debug counters the FTL's /proc dump reads -------------------------- */
extern unsigned long long nvmev_dbg_gate_breaks, nvmev_dbg_gate_stall_max_ns;
extern unsigned long long nvmev_dbg_gate_stall_ge10s, nvmev_dbg_sq_consumed;
extern unsigned long long nvmev_dbg_disp_dbs_max_ns, nvmev_dbg_disp_gap_max_ns;
extern unsigned long long nvmev_dbg_admin_cmds, nvmev_dbg_admin_aborts;
extern unsigned long long nvmev_dbg_chmodel_ahead_max_ns, nvmev_dbg_chmodel_walk_max;
extern unsigned long long nvmev_dbg_rawgate_breaks, nvmev_dbg_rawgate_stall_max_ns;
extern unsigned long long nvmev_dbg_wqgate_breaks, nvmev_dbg_wq_inflight_max;
extern unsigned long long nvmev_dbg_enq_drops;
extern unsigned long long nvmev_dbg_sojourn_max_ns, nvmev_dbg_sojourn_ge10s, nvmev_dbg_sojourn_ge20s;
extern bool nvmev_dbg_firstvio_latched;
extern unsigned long long nvmev_raw_busy_until_ns;

struct nvmev_dbg_die_spread {
	int n_total, n_ahead;
	unsigned long long max_ns, p2_ns, sum_ns;
	int max_part, max_ch, max_lun;
};
void nvmev_dbg_compute_die_spread(struct nvmev_dbg_die_spread *s);
void nvmev_signal_irq(int msi_index);


/* ---- DCTAG in-band tag (verbatim from kernel/nvmevirt-dctag/nvmev.h) ---- */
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
#define BYTE_TO_LBA(byte) ((byte) >> LBA_BITS)

#include "ssd_config.h"

#endif /* FTLSIM_NVMEV_H */
