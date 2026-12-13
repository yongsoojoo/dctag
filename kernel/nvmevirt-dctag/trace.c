// SPDX-License-Identifier: GPL-2.0-only
/* New file for DCTAG (FAST '27 artifact), 2026; not part of NVMeVirt. */

#include <linux/kernel.h>
#include <linux/module.h>
#include <linux/vmalloc.h>
#include <linux/spinlock.h>
#include <linux/uaccess.h>
#include <linux/version.h>

#include "nvmev.h"
#include "trace.h"

static struct nvmev_trace_rec *tr_buf;
static size_t tr_cap; /* records */
static size_t tr_nr; /* records used */
static u64 tr_dropped;
static bool tr_reads;
static DEFINE_SPINLOCK(tr_lock);

void nvmev_trace_init(unsigned int bufmb, bool reads)
{
	size_t bytes;

	tr_buf = NULL;
	tr_cap = tr_nr = 0;
	tr_dropped = 0;
	tr_reads = reads;

	if (!bufmb)
		return;

	bytes = (size_t)bufmb << 20;
	tr_buf = vzalloc(bytes);
	if (!tr_buf) {
		NVMEV_ERROR("trace: failed to allocate %u MiB ring, capture disabled\n", bufmb);
		return;
	}
	tr_cap = bytes / sizeof(struct nvmev_trace_rec);
	NVMEV_INFO("trace: capture armed, %u MiB = %zu records, reads=%d\n", bufmb, tr_cap,
		   reads ? 1 : 0);
}

void nvmev_trace_final(void)
{
	unsigned long flags;
	void *p;

	spin_lock_irqsave(&tr_lock, flags);
	p = tr_buf;
	tr_buf = NULL;
	tr_cap = tr_nr = 0;
	spin_unlock_irqrestore(&tr_lock, flags);

	vfree(p);
}

void nvmev_trace_rec(__u8 op, __u64 slba, __u32 nlb)
{
	unsigned long flags;
	struct nvmev_trace_rec *r;

	if (!tr_buf)
		return;
	if (op == NVMEV_TRACE_OP_READ && !tr_reads)
		return;

	spin_lock_irqsave(&tr_lock, flags);
	if (unlikely(!tr_buf)) {
		spin_unlock_irqrestore(&tr_lock, flags);
		return;
	}
	if (unlikely(tr_nr >= tr_cap)) {
		tr_dropped++;
		spin_unlock_irqrestore(&tr_lock, flags);
		return;
	}
	r = &tr_buf[tr_nr++];
	r->slba = slba;
	r->nlb = nlb;
	r->op = op;
	spin_unlock_irqrestore(&tr_lock, flags);
}

/* ---- proc interface -------------------------------------------------- */

/* Binary drain.  A snapshot of the used length is taken per call, so draining
 * a still-growing capture yields a valid prefix rather than a torn record. */
static ssize_t trace_read(struct file *file, char __user *ubuf, size_t count, loff_t *ppos)
{
	unsigned long flags;
	size_t used;

	spin_lock_irqsave(&tr_lock, flags);
	used = tr_buf ? tr_nr * sizeof(struct nvmev_trace_rec) : 0;
	spin_unlock_irqrestore(&tr_lock, flags);

	if (!tr_buf)
		return 0;

	return simple_read_from_buffer(ubuf, count, ppos, tr_buf, used);
}

static ssize_t trace_stat_read(struct file *file, char __user *ubuf, size_t count, loff_t *ppos)
{
	unsigned long flags;
	size_t nr, cap;
	u64 dropped;
	char buf[512];
	int n;

	spin_lock_irqsave(&tr_lock, flags);
	nr = tr_nr;
	cap = tr_cap;
	dropped = tr_dropped;
	spin_unlock_irqrestore(&tr_lock, flags);

	n = scnprintf(buf, sizeof(buf),
		      "magic %u\n"
		      "version %u\n"
		      "rec_bytes %zu\n"
		      "enabled %d\n"
		      "reads %d\n"
		      "records %zu\n"
		      "capacity %zu\n"
		      "bytes %zu\n"
		      "dropped %llu\n"
		      "dctag_w %u\n",
		      NVMEV_TRACE_MAGIC, NVMEV_TRACE_VERSION, sizeof(struct nvmev_trace_rec),
		      tr_buf ? 1 : 0, tr_reads ? 1 : 0, nr, cap,
		      nr * sizeof(struct nvmev_trace_rec), dropped, nvmev_dctag_w);

	return simple_read_from_buffer(ubuf, count, ppos, buf, n);
}

#if LINUX_VERSION_CODE > KERNEL_VERSION(5, 0, 0)
static const struct proc_ops trace_fops = {
	.proc_read = trace_read,
	.proc_lseek = default_llseek,
};
static const struct proc_ops trace_stat_fops = {
	.proc_read = trace_stat_read,
	.proc_lseek = default_llseek,
};
#else
static const struct file_operations trace_fops = {
	.read = trace_read,
	.llseek = default_llseek,
};
static const struct file_operations trace_stat_fops = {
	.read = trace_stat_read,
	.llseek = default_llseek,
};
#endif

void nvmev_trace_proc_create(struct proc_dir_entry *root)
{
	proc_create("trace", 0444, root, &trace_fops);
	proc_create("trace_stat", 0444, root, &trace_stat_fops);
}

void nvmev_trace_proc_remove(struct proc_dir_entry *root)
{
	remove_proc_entry("trace", root);
	remove_proc_entry("trace_stat", root);
}
