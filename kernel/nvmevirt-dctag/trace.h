// SPDX-License-Identifier: GPL-2.0-only
/* New file for DCTAG (FAST '27 artifact), 2026; not part of NVMeVirt. */

#ifndef _NVMEVIRT_TRACE_H
#define _NVMEVIRT_TRACE_H

#include <linux/types.h>
#include <linux/proc_fs.h>

/*
 * nvmev trace -- capture of the FTL-visible host request stream.
 *
 * The WAF evaluation sweeps device-side coordinates (line size S, tt_lines,
 * PC, victim policy, P_open).  None of those change the host request stream,
 * so re-running the workload once per coordinate re-pays a cost that is
 * dominated by RocksDB compaction rather than by the emulated device (v1:
 * 143 MiB/s host writes against a 3.2 GB/s NAND model).  Capturing the stream
 * once turns the coordinate sweep into an offline replay.
 *
 * slba is recorded RAW -- before the dctag strip -- so the tag is still in the
 * top bits.  Masking it offline reproduces the exact untagged stream, which
 * means both arms replay from a single capture and pair perfectly; two
 * separate emulation runs cannot (multi-threaded compaction diverges).
 *
 * This is measurement apparatus in the device model, not host-visible
 * mechanism: it is not counted against the host XFS patch minimality claim.
 */

#define NVMEV_TRACE_MAGIC   0x4754434Eu /* "NCTG" */
#define NVMEV_TRACE_VERSION 1

enum nvmev_trace_op {
	NVMEV_TRACE_OP_WRITE = 1,
	NVMEV_TRACE_OP_DSM = 2,
	NVMEV_TRACE_OP_READ = 3,
};

/* 16 B fixed-width record; nlb is a sector COUNT (write: rw.length + 1). */
struct nvmev_trace_rec {
	__u64 slba;
	__u32 nlb;
	__u8 op;
	__u8 rsvd[3];
} __packed;

/*
 * Records are appended, never wrapped: on exhaustion capture STOPS and the
 * overflow is counted.  A wrapped ring would hand the replayer a corrupted
 * middle, whereas a truncated prefix is still a valid trace with a declared
 * cut point.
 */
void nvmev_trace_init(unsigned int bufmb, bool reads);
void nvmev_trace_final(void);
void nvmev_trace_rec(__u8 op, __u64 slba, __u32 nlb);
void nvmev_trace_proc_create(struct proc_dir_entry *root);
void nvmev_trace_proc_remove(struct proc_dir_entry *root);

#endif /* _NVMEVIRT_TRACE_H */
