// SPDX-License-Identifier: GPL-2.0-only
/* Modified for DCTAG (FAST '27 artifact), 2026, from NVMeVirt commit 61c90f7;
 * see README.md in this directory. */

#ifndef _NVMEVIRT_SSD_CONFIG_H
#define _NVMEVIRT_SSD_CONFIG_H

/* SSD Model */
#define SAMSUNG_970PRO 1
#define SKHYNIX_P31 5
#define SKHYNIX_P31_128G 7

/* SSD Type */
#define SSD_TYPE_CONV 1

/* Cell Mode */
#define CELL_MODE_UNKNOWN 0
#define CELL_MODE_SLC 1
#define CELL_MODE_MLC 2
#define CELL_MODE_TLC 3
#define CELL_MODE_QLC 4

/* Select one conventional-SSD profile in Kbuild (SSD_PROFILE) */

#if (BASE_SSD == SAMSUNG_970PRO)
#define NR_NAMESPACES 1

#define NS_SSD_TYPE_0 SSD_TYPE_CONV
#define NS_CAPACITY_0 (0)
#define NS_SSD_TYPE_1 NS_SSD_TYPE_0
#define NS_CAPACITY_1 (0)
#define MDTS (6)
#define CELL_MODE (CELL_MODE_MLC)

#define SSD_PARTITIONS (4)
#define NAND_CHANNELS (8)
#define LUNS_PER_NAND_CH (2)
#define PLNS_PER_LUN (1)
#define FLASH_PAGE_SIZE KB(32)
#define ONESHOT_PAGE_SIZE (FLASH_PAGE_SIZE * 1)
#define BLKS_PER_PLN (8192)
#define BLK_SIZE (0) /*BLKS_PER_PLN should not be 0 */
static_assert((ONESHOT_PAGE_SIZE % FLASH_PAGE_SIZE) == 0);

#define MAX_CH_XFER_SIZE KB(16) /* to overlap with pcie transfer */
#define WRITE_UNIT_SIZE (512)

#define NAND_CHANNEL_BANDWIDTH (800ull) //MB/s
#define PCIE_BANDWIDTH (3360ull) //MB/s

#define NAND_4KB_READ_LATENCY_LSB (35760 - 6000) //ns
#define NAND_4KB_READ_LATENCY_MSB (35760 + 6000) //ns
#define NAND_4KB_READ_LATENCY_CSB (0) //not used
#define NAND_READ_LATENCY_LSB (36013 - 6000)
#define NAND_READ_LATENCY_MSB (36013 + 6000)
#define NAND_READ_LATENCY_CSB (0) //not used
#define NAND_PROG_LATENCY (185000)
#define NAND_ERASE_LATENCY (0)

#define FW_4KB_READ_LATENCY (21500)
#define FW_READ_LATENCY (30490)
#define FW_WBUF_LATENCY0 (4000)
#define FW_WBUF_LATENCY1 (460)
#define FW_CH_XFER_LATENCY (0)
#define OP_AREA_PERCENT (0.07)

#define GLOBAL_WB_SIZE (NAND_CHANNELS * LUNS_PER_NAND_CH * ONESHOT_PAGE_SIZE * 2)
#define WRITE_EARLY_COMPLETION 1

#define LBA_BITS (9)
#define LBA_SIZE (1 << LBA_BITS)

#elif (BASE_SSD == SKHYNIX_P31 || BASE_SSD == SKHYNIX_P31_128G)
/*
 * SK hynix Gold P31 (SHGP31-1000GM-2, 1TB) -- conv_ftl TLC profile.
 * Spec: Cepheus (ACNT038) 4-channel controller, PCIe 3.0 x4 NVMe 1.3,
 *       128-layer 4D TLC, 1GB LPDDR4 onboard DRAM. L2P is full-map resident
 *       (by design), so the mapping-cache (DRAM/HMB) miss penalty
 *       is intentionally NOT modeled.
 * Calibration targets (vanilla emulator ~ real P31, +-10%; steady-state, NOT
 * the datasheet SLC-cache burst of 3500/3200 MB/s, 570K/600K IOPS):
 *   C1 rand-read QD1 D2C ~80us  C2 seq-read ~2600 MB/s
 *   C3 rand-read @op-QD ~1600-1900 MB/s  C4 write drain ~545-728 MB/s  C5 cp wall
 * The values below are calibrated against these targets with fio.
 */
#define NR_NAMESPACES 1

#define NS_SSD_TYPE_0 SSD_TYPE_CONV
#define NS_CAPACITY_0 (0)
#define NS_SSD_TYPE_1 NS_SSD_TYPE_0
#define NS_CAPACITY_1 (0)
#define MDTS (6) /* device id-ctrl: mdts=6 */
#define CELL_MODE (CELL_MODE_TLC)

#define SSD_PARTITIONS (1) /* single FTL: write-order striping only, no static lpn%n interleave */
#define PLNS_PER_LUN (1) /* multi-plane = fidelity backlog */
#define FLASH_PAGE_SIZE KB(16) /* consumer TLC page */
#define ONESHOT_PAGE_SIZE (FLASH_PAGE_SIZE * 3) /* TLC 3-page oneshot */
#define BLK_SIZE (0) /*BLKS_PER_PLN should not be 0 */

/* Die geometry vs capacity.  ssd_init_params derives the block size from the
 * backing capacity (blk_size = capacity / (BLKS_PER_PLN * luns * chs)), so
 * running the 1TB die/block counts against a small backing shrinks the BLOCK --
 * which is not a real product axis.  Block geometry (pages/block, and hence
 * oneshot units per block) is a property of the NAND die and is identical
 * across SKUs of a family; a smaller product uses fewer dies and/or a smaller
 * die (fewer blocks), never a smaller block.
 *
 * Measured consequence of the shrink: at 18 GiB backing the 1TB
 * counts give oneshotpgs_per_blk = 3 (vs 171 real), so padding a PU that is
 * >69.4% full completes its block -- 97.2% of park attempts degenerated into
 * seals and the P_active > P_open tier could not be populated at all.
 *
 *   P31       : 16 die (4ch x 4lun), 512 Gb die (8192 blk) -> 1 TiB
 *   P31_128G  :  4 die (4ch x 1lun), 256 Gb die (4096 blk) -> 128.25 GiB
 *                8 MiB block / 171 oneshot units in BOTH, so pad fraction
 *                (0.54%), park-dead threshold (99.5%) and PI-slot/PU (1.996)
 *                match the real device.  Fits the 136 GiB memmap reservation;
 *                P_active=512 costs 12.5% of tt_lines (real 1TB: 6.25%).
 */
#if (BASE_SSD == SKHYNIX_P31_128G)
#define NAND_CHANNELS (4) /* Cepheus 4-channel, 1 die per channel */
#define LUNS_PER_NAND_CH (1)
#ifdef NVMEV_BLKS_PER_PLN
/* Scaled verification SKU: fewer blocks per die, SAME 8 MiB
 * block (171 oneshot units) and SAME die stripe (4), so the PU size
 * S = 4 x 8.02 MiB = 32.06 MiB matches the canonical 128G device exactly.
 * e.g. NVMEV_BLKS_PER_PLN=512 with a 16G pool -> PC 16.03 GiB, tt_lines 512. */
#define BLKS_PER_PLN (NVMEV_BLKS_PER_PLN)
#else
#define BLKS_PER_PLN (4096) /* 256 Gb die: 4096 x 8 MiB = 32 GiB per die */
#endif
#else
#define NAND_CHANNELS (4) /* Cepheus 4-channel */
#define LUNS_PER_NAND_CH (4) /* 1TB / 512Gb die = 16 die / 4 ch */
#ifdef NVMEV_BLKS_PER_PLN
/* S-axis build: the GC/allocation unit of real devices is the
 * superblock (block x die stripe), hundreds of MiB to GiB on 1-8 TB products
 * (ZN540 zone 1077 MiB, FDP RU up to 6 GB, SepBIT segment 512 MiB), while
 * line = backing/tt_lines here.  This override decouples S from the backing
 * size so a small pool can carry a realistic S.  Set on the make line. */
#define BLKS_PER_PLN (NVMEV_BLKS_PER_PLN)
#else
#define BLKS_PER_PLN (8192)
#endif
#endif
static_assert((ONESHOT_PAGE_SIZE % FLASH_PAGE_SIZE) == 0);

#define MAX_CH_XFER_SIZE KB(16) /* to overlap with pcie transfer */
#define WRITE_UNIT_SIZE (512)

#define NAND_CHANNEL_BANDWIDTH (800ull) //MB/s (4 ch x 800 = 3200 aggregate; C2/C3 tune)
#define PCIE_BANDWIDTH (3500ull) //MB/s (PCIe 3.0 x4 effective; theoretical ~3940)

/* C1 read: tuned to real-P31 clean QD1 randread (4k 45us, 16k 70us).
 * 970PRO seed (~73us) matched operational-D2C (queueing), not clean QD1 -> lowered.
 * TLC uses all 3 cell types; uniform, differentiate only if median residual demands. */
#define NAND_4KB_READ_LATENCY_LSB (21000)
#define NAND_4KB_READ_LATENCY_MSB (21000)
#define NAND_4KB_READ_LATENCY_CSB (21000)
#define NAND_READ_LATENCY_LSB (27000)
#define NAND_READ_LATENCY_MSB (27000)
#define NAND_READ_LATENCY_CSB (27000)
/* C4 drain seed: back-calc 16 lun x 48KB oneshot / (ch_xfer + prog) ~= 634 MB/s in [545,728]. */
#define NAND_PROG_LATENCY (1150000)
#define NAND_ERASE_LATENCY (3500000) /* typical TLC block erase (upstream
	leaves it 0, unmodeled). Same value in the MQSim reference configs. */

#define FW_4KB_READ_LATENCY (9500)  /* +1.5us -> C1 4k QD1 ~45us (real 45.0) */
#define FW_READ_LATENCY (11300)     /* +3.3us -> C1 16k QD1 ~69.8us (real 69.8); also slows cp read (C5) */
#define FW_WBUF_LATENCY0 (4000)
#define FW_WBUF_LATENCY1 (460)
#define FW_CH_XFER_LATENCY (0)
#define OP_AREA_PERCENT (0.07) /* consumer ~7% over-provisioning */

/* Sequential-read prefetch (readahead-buffer) model (bandwidth-cap).
 * Real P31 controller readahead serves in-stream sequential reads from its
 * buffer, hiding NAND read latency and per-lun serialization (the prefetch is
 * issued ahead of the host read) -- so low-QD seq is fast (~22us clat at QD4).
 * But the data still flows through a bandwidth-limited prefetch pipe, so the
 * high-QD seq peak saturates at the real seq-read bandwidth (~2747 MB/s), NOT
 * the PCIe ceiling. Modelled as: fw_readahead_lat (latency) + READAHEAD_BANDWIDTH
 * pipe (aggregate cap) + PCIe DMA. Without it conv_ftl charges full NAND latency
 * + lun serialization, so oneshot-clustered sequential reads run SLOWER than
 * random at low QD (opposite of real P31). THRESHOLD 0 = disabled. */
#define SEQ_READAHEAD_THRESHOLD (8) /* consecutive seq reads before readahead-hit (cp short-run decouple vs C2 long-stream) */
#define FW_READAHEAD_LATENCY (7000) /* readahead-hit fw latency (ns); low-QD seq clat */
#define READAHEAD_BANDWIDTH (2800) /* readahead-buffer prefetch pipe BW (MB/s); caps aggregate
				    * seq-read throughput to real P31 seq peak ~2747 (bandwidth-cap
				    * model: NAND latency + lun serialization hidden, transfer BW kept) */

#define GLOBAL_WB_SIZE (NAND_CHANNELS * LUNS_PER_NAND_CH * ONESHOT_PAGE_SIZE * 2)
#define WRITE_EARLY_COMPLETION 1

#define LBA_BITS (9)
#define LBA_SIZE (1 << LBA_BITS)

#endif
///////////////////////////////////////////////////////////////////////////

/* Sequential-read prefetch defaults (disabled unless a profile opts in). */
#ifndef SEQ_READAHEAD_THRESHOLD
#define SEQ_READAHEAD_THRESHOLD (0)
#endif
#ifndef FW_READAHEAD_LATENCY
#define FW_READAHEAD_LATENCY (0)
#endif
#ifndef READAHEAD_BANDWIDTH
#define READAHEAD_BANDWIDTH (0)
#endif

static const uint32_t ns_ssd_type[] = { NS_SSD_TYPE_0, NS_SSD_TYPE_1 };
static const uint64_t ns_capacity[] = { NS_CAPACITY_0, NS_CAPACITY_1 };

#define NS_SSD_TYPE(ns) (ns_ssd_type[ns])
#define NS_CAPACITY(ns) (ns_capacity[ns])

/* Still only support NR_NAMESPACES <= 2 */
static_assert(NR_NAMESPACES <= 2);

#define SUPPORTED_SSD_TYPE(type) \
	(NS_SSD_TYPE_0 == SSD_TYPE_##type || NS_SSD_TYPE_1 == SSD_TYPE_##type)

#endif
