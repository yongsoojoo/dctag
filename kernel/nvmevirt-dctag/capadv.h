// SPDX-License-Identifier: GPL-2.0-only
/* New file for DCTAG (FAST '27 artifact), 2026; not part of NVMeVirt. */

#ifndef _NVMEVIRT_CAPADV_H
#define _NVMEVIRT_CAPADV_H

#include <linux/types.h>

/*
 * capadv -- decoupled capacity advertisement: the advertised namespace size
 * is independent of the physical backing, which is what lets the device
 * advertise 2^(W+8) sectors so the host can carry an in-band tag above bit W
 * and derive W from the advertised capacity.
 *
 * The physical backing is a page pool fixed at PC (phys_pool_size) at init
 * time; the advertised namespace size (AS = NSZE) is bounded only by the
 * L2P map memory (4 B per 4 KiB logical page, host vmalloc), so AS may far
 * exceed the reserved backing memory:
 *   - L2P map: AS-linked flat array (conv FTL maptbl pattern); a PC-linked
 *     sparse map structure is registered as a long-term item
 *   - physical pool: PC-fixed free-list stack; pages are allocated on first
 *     write at dispatch time and returned by DSM deallocate
 *   - capacity interface: NSZE != NCAP (= LC), NUSE, NSFEAT
 *     thin provisioning, Capacity Exceeded on LC-exhausted writes, DSM
 *   - deallocated/unwritten reads return zeros (DLFEAT = 001b), enforced by
 *     the copy-path translation (unmapped -> zero fill) and zero-fill of
 *     partially covered fresh pool pages
 *
 * Load-time contract: LC <= PC <= storage area.  Deallocate returns pages
 * immediately, so LC admission always precedes pool exhaustion; the
 * pool-empty check is a defensive WARN only. */

/* Map/accounting granularity: 4 KiB */
#define CAPADV_PAGE_SHIFT (12)
#define CAPADV_PAGE_SIZE (1UL << CAPADV_PAGE_SHIFT)

struct nvme_command;
struct seq_file;

bool capadv_is_enabled(void);
uint64_t capadv_lc_bytes(void);
uint64_t capadv_pc_bytes(void);
uint64_t capadv_used_pages(void);

int CAPADV_INIT(uint64_t as_bytes, uint64_t lc_bytes, uint64_t pool_bytes,
	     unsigned int enospc_mode);
void CAPADV_FINAL(void);

/* Called from the dispatcher thread only (mutations are serialized there,
 * following the existing nvmevirt dispatch-time map update pattern) */
uint16_t capadv_proc_write(uint64_t slba, uint32_t nr_lba);
uint16_t capadv_proc_dsm(struct nvme_command *cmd);

/* Copy-path translation (io worker context; map reads only).
 * Returns true and the backing byte offset if the logical page holding
 * @offset is mapped; false otherwise. @run is always set to the number of
 * bytes from @offset to the end of its logical page (segment clamp). */
bool capadv_translate(uint64_t offset, uint64_t *backing, size_t *run);

void capadv_proc_show(struct seq_file *m);
void capadv_stats_reset(void);

#endif /* _NVMEVIRT_CAPADV_H */
