// SPDX-License-Identifier: GPL-2.0-only
/* New file for DCTAG (FAST '27 artifact), 2026; not part of NVMeVirt. */

#include <linux/vmalloc.h>
#include <linux/highmem.h>
#include <linux/io.h>
#include <linux/seq_file.h>

#include "nvmev.h"
#include "capadv.h"

#define LBAS_PER_PAGE_SHIFT (CAPADV_PAGE_SHIFT - LBA_BITS)
#define LBAS_PER_PAGE (1ULL << LBAS_PER_PAGE_SHIFT)

#define capadv_UNMAPPED ((uint32_t)0xFFFFFFFF)

struct capadv_stats {
	unsigned long long alloc_pages;     /* pool pages allocated by writes */
	unsigned long long zero_fills;      /* fresh pages zeroed (partial cover) */
	unsigned long long dsm_ranges;      /* deallocate ranges processed */
	unsigned long long dsm_pages_freed; /* pages returned by deallocate */
	unsigned long long enospc_count;    /* writes rejected: Capacity Exceeded */
};

struct capadv_state {
	bool enabled;
	unsigned int enospc_mode; /* 0: return status only, 1: status + WARN */

	uint64_t as_bytes;   /* advertised namespace size (NSZE basis) */
	uint64_t lc_bytes;   /* capacity commitment (NCAP basis) */
	uint64_t pool_bytes; /* physical capacity (PC), fixed at init */

	uint64_t nr_pages;   /* AS in 4 KiB pages (L2P map size) */
	uint64_t lc_pages;   /* LC in 4 KiB pages (admission bound) */
	uint64_t pool_pages; /* PC in 4 KiB pages (pool size) */
	uint64_t used_pages;
	uint64_t used_pages_peak;

	/* L2P map: logical page -> pool page, AS-linked (conv maptbl
	 * pattern); capadv_UNMAPPED = not backed */
	uint32_t *map;

	/* PC-fixed pool: free-list stack of pool page numbers */
	uint32_t *free_stack;
	uint64_t free_top; /* number of free entries on the stack */

	struct capadv_stats stats;
};

static struct capadv_state cadv;

bool capadv_is_enabled(void)
{
	return cadv.enabled;
}

uint64_t capadv_lc_bytes(void)
{
	return cadv.lc_bytes;
}

uint64_t capadv_pc_bytes(void)
{
	return cadv.pool_bytes;
}

uint64_t capadv_used_pages(void)
{
	return READ_ONCE(cadv.used_pages);
}

int CAPADV_INIT(uint64_t as_bytes, uint64_t lc_bytes, uint64_t pool_bytes,
	     unsigned int enospc_mode)
{
	uint64_t i;

	memset(&cadv, 0x00, sizeof(cadv));

	if (!as_bytes)
		return 0; /* capadv off -- legacy 1:1 behavior throughout */

	cadv.as_bytes = as_bytes;
	cadv.lc_bytes = lc_bytes;
	cadv.pool_bytes = pool_bytes;
	cadv.nr_pages = as_bytes >> CAPADV_PAGE_SHIFT;
	cadv.lc_pages = lc_bytes >> CAPADV_PAGE_SHIFT;
	cadv.pool_pages = pool_bytes >> CAPADV_PAGE_SHIFT;
	cadv.enospc_mode = enospc_mode;

	cadv.map = vmalloc(cadv.nr_pages * sizeof(uint32_t));
	if (!cadv.map) {
		NVMEV_ERROR("capadv: failed to allocate L2P map (%llu pages)\n",
			    cadv.nr_pages);
		return -ENOMEM;
	}
	memset(cadv.map, 0xFF, cadv.nr_pages * sizeof(uint32_t)); /* all capadv_UNMAPPED */

	cadv.free_stack = vmalloc(cadv.pool_pages * sizeof(uint32_t));
	if (!cadv.free_stack) {
		NVMEV_ERROR("capadv: failed to allocate pool free stack (%llu pages)\n",
			    cadv.pool_pages);
		vfree(cadv.map);
		cadv.map = NULL;
		return -ENOMEM;
	}
	for (i = 0; i < cadv.pool_pages; i++)
		cadv.free_stack[i] = cadv.pool_pages - 1 - i; /* pop ascending */
	cadv.free_top = cadv.pool_pages;

	cadv.enabled = true;
	NVMEV_INFO("capadv stage 2: AS %llu MiB / LC %llu MiB / PC %llu MiB "
		   "(map %llu KiB, pool %llu pages), enospc_mode %u\n",
		   BYTE_TO_MB(as_bytes), BYTE_TO_MB(lc_bytes), BYTE_TO_MB(pool_bytes),
		   (cadv.nr_pages * sizeof(uint32_t)) >> 10, cadv.pool_pages, enospc_mode);

	return 0;
}

void CAPADV_FINAL(void)
{
	if (cadv.map)
		vfree(cadv.map);
	if (cadv.free_stack)
		vfree(cadv.free_stack);
	memset(&cadv, 0x00, sizeof(cadv));
}

static inline void *__pool_page_vaddr(uint32_t ppn)
{
	return nvmev_vdev->storage_mapped + ((uint64_t)ppn << CAPADV_PAGE_SHIFT);
}

/*
 * Account and back a host write at dispatch time. All-or-nothing: a write
 * that would push the accounted usage above LC is rejected without
 * allocating any page. Fresh pool pages that the command covers only
 * partially are zero-filled (the copy overwrites fully covered ones), so a
 * read never exposes a previous owner's data.
 */
uint16_t capadv_proc_write(uint64_t slba, uint32_t nr_lba)
{
	/* order-tag strip, data layer.  Applied here rather
	 * than at the two call sites so every caller is covered by construction;
	 * it is idempotent, so a caller that already stripped is unaffected. */
	uint64_t first, last;

	slba = nvmev_dctag_key_lba(slba);
	first = slba >> LBAS_PER_PAGE_SHIFT;
	last = (slba + nr_lba - 1) >> LBAS_PER_PAGE_SHIFT;
	uint64_t lpn;
	uint64_t nr_new = 0;

	if (!nr_lba || last >= cadv.nr_pages)
		return NVME_SC_LBA_RANGE | NVME_SC_DNR;

	for (lpn = first; lpn <= last; lpn++) {
		if (cadv.map[lpn] == capadv_UNMAPPED)
			nr_new++;
	}

	if (cadv.used_pages + nr_new > cadv.lc_pages) {
		cadv.stats.enospc_count++;
		WARN(cadv.enospc_mode == 1,
		     "capadv capacity exceeded: used %llu + new %llu > LC %llu pages\n",
		     cadv.used_pages, nr_new, cadv.lc_pages);
		return NVME_SC_CAP_EXCEEDED | NVME_SC_DNR;
	}

	/* LC <= PC and the dummy has no stale lag, so the pool cannot run
	 * out before LC admission does -- defensive only */
	if (WARN_ONCE(nr_new > cadv.free_top,
		      "capadv pool underrun: new %llu > free %llu (LC <= PC violated?)\n",
		      nr_new, cadv.free_top))
		return NVME_SC_CAP_EXCEEDED | NVME_SC_DNR;

	for (lpn = first; lpn <= last; lpn++) {
		uint32_t ppn;
		bool partial;

		if (cadv.map[lpn] != capadv_UNMAPPED)
			continue;

		ppn = cadv.free_stack[--cadv.free_top];

		/* only the head/tail page of the command can be partial */
		partial = (lpn == first && (slba & (LBAS_PER_PAGE - 1))) ||
			  (lpn == last && ((slba + nr_lba) & (LBAS_PER_PAGE - 1)));
		if (partial) {
			memset(__pool_page_vaddr(ppn), 0x00, CAPADV_PAGE_SIZE);
			cadv.stats.zero_fills++;
		}

		WRITE_ONCE(cadv.map[lpn], ppn);
		cadv.used_pages++;
		cadv.stats.alloc_pages++;
	}
	if (cadv.used_pages > cadv.used_pages_peak)
		cadv.used_pages_peak = cadv.used_pages;

	return NVME_SC_SUCCESS;
}

/*
 * DSM deallocate: only pages fully covered by a range are released
 * (conservative for unaligned edges). Released pages return to the pool;
 * the map entry turns capadv_UNMAPPED, so subsequent reads are zero-filled by
 * the copy-path translation (DLFEAT = 001b).
 */
uint16_t capadv_proc_dsm(struct nvme_command *cmd)
{
	struct nvme_dsm_cmd *dsm = (struct nvme_dsm_cmd *)cmd;
	int nr_ranges = (le32_to_cpu(dsm->nr) & 0xFF) + 1;
	uint64_t paddr = le64_to_cpu(dsm->prp1);
	struct nvme_dsm_range *ranges;
	void *map;
	bool is_memremap = false;
	int i;

	if (!(le32_to_cpu(dsm->attributes) & NVME_DSMGMT_AD))
		return NVME_SC_SUCCESS; /* only deallocate is meaningful here */

	/* The range list (<= 256 * 16 B) fits in a single page; map it the
	 * same way the copy path maps PRP pages */
	if (pfn_valid(paddr >> PAGE_SHIFT)) {
		map = kmap_atomic_pfn(PRP_PFN(paddr));
	} else {
		map = memremap(paddr, PAGE_SIZE, MEMREMAP_WT);
		is_memremap = true;
	}
	if (!map)
		return NVME_SC_INTERNAL | NVME_SC_DNR;
	ranges = map + (paddr & PAGE_OFFSET_MASK);

	for (i = 0; i < nr_ranges; i++) {
		/* order-tag strip, data layer: without it a
		 * tagged range lands past cadv.nr_pages and the trim silently
		 * returns nothing to the pool */
		uint64_t slba = nvmev_dctag_key_lba(le64_to_cpu(ranges[i].slba));
		uint32_t nlb = le32_to_cpu(ranges[i].nlb);
		uint64_t first, last, lpn;

		cadv.stats.dsm_ranges++;

		if (!nlb)
			continue;

		/* pages fully inside [slba, slba + nlb) */
		first = (slba + LBAS_PER_PAGE - 1) >> LBAS_PER_PAGE_SHIFT;
		if (((slba + nlb) >> LBAS_PER_PAGE_SHIFT) == 0)
			continue;
		last = ((slba + nlb) >> LBAS_PER_PAGE_SHIFT) - 1;
		if (last >= cadv.nr_pages)
			last = cadv.nr_pages - 1;

		for (lpn = first; lpn <= last; lpn++) {
			uint32_t ppn = cadv.map[lpn];

			if (ppn == capadv_UNMAPPED)
				continue;

			WRITE_ONCE(cadv.map[lpn], capadv_UNMAPPED);
			cadv.free_stack[cadv.free_top++] = ppn;
			cadv.used_pages--;
			cadv.stats.dsm_pages_freed++;
		}
	}

	if (is_memremap)
		memunmap(map);
	else
		kunmap_atomic(map);

	return NVME_SC_SUCCESS;
}

bool capadv_translate(uint64_t offset, uint64_t *backing, size_t *run)
{
	uint64_t lpn = offset >> CAPADV_PAGE_SHIFT;
	uint64_t in_page = offset & (CAPADV_PAGE_SIZE - 1);
	uint32_t ppn;

	*run = CAPADV_PAGE_SIZE - in_page;

	if (lpn >= cadv.nr_pages)
		return false;

	ppn = READ_ONCE(cadv.map[lpn]);
	if (ppn == capadv_UNMAPPED)
		return false;

	*backing = ((uint64_t)ppn << CAPADV_PAGE_SHIFT) | in_page;
	return true;
}

void capadv_proc_show(struct seq_file *m)
{
	seq_printf(m, "enabled %d\n", cadv.enabled);
	seq_printf(m, "as_bytes %llu\n", cadv.as_bytes);
	seq_printf(m, "lc_bytes %llu\n", cadv.lc_bytes);
	seq_printf(m, "pool_bytes %llu\n", cadv.pool_bytes);
	seq_printf(m, "page_size %lu\n", CAPADV_PAGE_SIZE);
	seq_printf(m, "lc_pages %llu\n", cadv.lc_pages);
	seq_printf(m, "pool_pages %llu\n", cadv.pool_pages);
	seq_printf(m, "pool_pages_free %llu\n", cadv.free_top);
	seq_printf(m, "used_pages %llu\n", cadv.used_pages);
	seq_printf(m, "used_pages_peak %llu\n", cadv.used_pages_peak);
	seq_printf(m, "alloc_pages %llu\n", cadv.stats.alloc_pages);
	seq_printf(m, "zero_fills %llu\n", cadv.stats.zero_fills);
	seq_printf(m, "dsm_ranges %llu\n", cadv.stats.dsm_ranges);
	seq_printf(m, "dsm_pages_freed %llu\n", cadv.stats.dsm_pages_freed);
	seq_printf(m, "enospc_count %llu\n", cadv.stats.enospc_count);
}

void capadv_stats_reset(void)
{
	memset(&cadv.stats, 0x00, sizeof(cadv.stats));
}
