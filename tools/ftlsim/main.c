// SPDX-License-Identifier: GPL-2.0-only
/* Links the FTL sources of kernel/nvmevirt-dctag/, a modified copy of NVMeVirt
 * (https://github.com/snu-csl/nvmevirt). */
/*
 * ftlsim -- drive the real dctag FTL from a captured trace, in userspace.
 *
 * The FTL sources are compiled unmodified from kernel/nvmevirt-dctag/, so the
 * placement and GC decisions here are the shipped ones.  What this driver
 * removes is everything that is not a decision: the kernel NVMe stack, the
 * workload, and the io_worker completion path.
 *
 * Input is the /proc/nvmev/trace capture: headerless 16 B records
 * { u64 slba (RAW, tag in-band); u32 nlb (sector count); u8 op; u8 rsvd[3] },
 * op 1=WRITE 2=DSM(one range) 3=READ.
 *
 * Usage:
 *   ftlsim --trace F.trace [--dump-at H1,H2,...] [--mask-w W] [--out DIR]
 *          ns_logical_size=B lc_capacity=B phys_pool_size=B [key=val ...]
 *
 * --dump-at cuts are DECLARED host_wr page counts: an at<N>.ftl snapshot is
 * written the moment the driver-side host-page counter crosses each cut (the
 * span reconstruction start=slba/8, end=(slba+nlb-1)/8 reproduces the FTL's
 * host_wr_pgs with zero error).
 *
 * --mask-w W strips the in-band tag (sector-domain key mask, W+3 bits) from
 * every replayed address, deriving the untagged stream from a tagged capture.
 *
 * key=val arguments are applied exactly like `insmod nvmev.ko key=val`.
 */
#include "kcompat.h"
#include <sys/mman.h>
#include <unistd.h>

/* ---- globals the FTL links against ------------------------------------- */
uint64_t ftlsim_now_ns;
int ftlsim_verbose;
ftlsim_show_fn ftlsim_show;
unsigned long long ftlsim_rel_calls, ftlsim_rel_bytes;
static uint64_t g_nak, g_status_err; static uint32_t g_last_status;
static int g_allow_status;
const struct proc_ops *ftlsim_proc_ops;

static struct nvmev_dev __vdev = { .config = { .cpu_nr_dispatcher = 0, .nr_io_workers = 1 },
				   .proc_root = (struct proc_dir_entry *)1 };
struct nvmev_dev *nvmev_vdev = &__vdev;

/* dctag key masks are owned by nvmev main.c in the kernel build; the driver
 * owns them here and computes them from dctag_w with the kernel's formula. */
uint32_t nvmev_dctag_w;
uint64_t nvmev_dctag_pg_mask = BITMASK64_ALL;
uint64_t nvmev_dctag_sec_mask = BITMASK64_ALL;

unsigned long long nvmev_raw_busy_until_ns;
unsigned long long nvmev_dbg_gate_breaks, nvmev_dbg_gate_stall_max_ns, nvmev_dbg_gate_stall_ge10s;
unsigned long long nvmev_dbg_sq_consumed, nvmev_dbg_disp_dbs_max_ns, nvmev_dbg_disp_gap_max_ns;
unsigned long long nvmev_dbg_admin_cmds, nvmev_dbg_admin_aborts;
unsigned long long nvmev_dbg_chmodel_ahead_max_ns, nvmev_dbg_chmodel_walk_max;
unsigned long long nvmev_dbg_rawgate_breaks, nvmev_dbg_rawgate_stall_max_ns;
unsigned long long nvmev_dbg_wqgate_breaks, nvmev_dbg_wq_inflight_max, nvmev_dbg_enq_drops;
unsigned long long nvmev_dbg_sojourn_max_ns, nvmev_dbg_sojourn_ge10s, nvmev_dbg_sojourn_ge20s;
bool nvmev_dbg_firstvio_latched;

void nvmev_signal_irq(int msi_index) { (void)msi_index; }
/* trace.c is capture apparatus; the sim consumes a trace, it never produces one */
void nvmev_trace_rec(u8 op, u64 slba, u32 nlb) { (void)op; (void)slba; (void)nlb; }

/* ---- FTL entry points --------------------------------------------------- */
void conv_init_namespace(struct nvmev_ns *ns, uint32_t id, uint64_t size, void *mapped_addr,
			 uint32_t cpu_nr_dispatcher);
bool conv_proc_nvme_io_cmd(struct nvmev_ns *ns, struct nvmev_request *req,
			   struct nvmev_result *ret);
int conv_tag_check(void);
int conv_gc_affinity_mode(void);
/* AS/LC/PC are module_param_cb in the kernel main.c; the driver supplies them */
int CAPADV_INIT(uint64_t as_bytes, uint64_t lc_bytes, uint64_t pool_bytes,
		unsigned int enospc_mode);

/* ---- module_param registry (mirrors insmod key=val) --------------------- */
#define MAX_PARAMS 128
static struct { const char *name, *type; void *addr; } g_params[MAX_PARAMS];
static int g_nparams;

void ftlsim_param_register(const char *name, void *addr, const char *type)
{
	if (g_nparams < MAX_PARAMS)
		g_params[g_nparams++] = (__typeof__(g_params[0])){ name, type, addr };
}

static int param_apply(const char *kv)
{
	const char *eq = strchr(kv, '=');
	if (!eq) return -1;
	size_t n = (size_t)(eq - kv);
	for (int i = 0; i < g_nparams; i++) {
		if (strlen(g_params[i].name) != n || strncmp(g_params[i].name, kv, n))
			continue;
		const char *v = eq + 1, *t = g_params[i].type;
		void *a = g_params[i].addr;
		if (!strcmp(t, "int"))            *(int *)a = (int)strtoll(v, NULL, 0);
		else if (!strcmp(t, "uint"))      *(unsigned *)a = (unsigned)strtoull(v, NULL, 0);
		else if (!strcmp(t, "long"))      *(long *)a = strtol(v, NULL, 0);
		else if (!strcmp(t, "ulong"))     *(unsigned long *)a = strtoul(v, NULL, 0);
		else if (!strcmp(t, "ullong") || !strcmp(t, "ulonglong"))
			*(unsigned long long *)a = strtoull(v, NULL, 0);
		else if (!strcmp(t, "bool"))      *(bool *)a = (v[0] == '1' || v[0] == 'y' || v[0] == 'Y');
		else if (!strcmp(t, "charp"))     *(const char **)a = v;
		else { fprintf(stderr, "ftlsim: param %.*s has unhandled type %s\n", (int)n, kv, t); return -1; }
		return 0;
	}
	fprintf(stderr, "ftlsim: unknown parameter %.*s\n", (int)n, kv);
	return -1;
}

/* ---- /proc/nvmev/ftl dump ---------------------------------------------- */
static void dump_ftl(const char *path)
{
	if (!ftlsim_show && ftlsim_proc_ops && ftlsim_proc_ops->proc_open)
		((int (*)(struct inode *, struct file *))ftlsim_proc_ops->proc_open)(NULL, NULL);
	if (!ftlsim_show) { fprintf(stderr, "ftlsim: no /proc show fn captured\n"); return; }
	FILE *f = path ? fopen(path, "w") : stdout;
	if (!f) { perror("fopen"); return; }
	struct seq_file m = { .f = f };
	ftlsim_show(&m, NULL);
	if (path) fclose(f);
}

/* ---- event log (--evlog, instrumentation) ------------------------------- */
/* The FTL calls this once per GC pop and once per line seal.  Two arms that
 * are behaviourally identical must produce byte-identical logs, so `diff`
 * locates the FIRST divergence instead of leaving only aggregate deltas.
 * Without --evlog the hook stays NULL and nothing is logged. */
extern void (*ftlsim_evt)(int kind, uint64_t host_wr, int line_id, int vpc, int ipc,
			  int free_cnt, int victim_cnt, int full_cnt, long credits,
			  int runnerup_vpc);
static FILE *g_evlog;
static uint64_t g_ev_seq[4];   /* per-kind sequence number */
static const char *const EV_KIND[4] = { "gcpop", "gcpop", "seal", "sealgc" };

static void evlog_sink(int kind, uint64_t host_wr, int line_id, int vpc, int ipc,
		       int free_cnt, int victim_cnt, int full_cnt, long credits,
		       int runnerup_vpc)
{
	/* kinds 0 and 1 are the same event on the two code paths: they share a
	 * sequence counter and a label so the logs are directly comparable. */
	int slot = (kind == 1) ? 0 : kind;

	fprintf(g_evlog, "%s\t%llu\t%llu\t%d\t%d\t%d\t%d\t%d\t%d\t%ld\t%d\n",
		EV_KIND[kind], (unsigned long long)g_ev_seq[slot]++,
		(unsigned long long)host_wr, line_id, vpc, ipc, free_cnt, victim_cnt,
		full_cnt, credits, runnerup_vpc);
}

/* ---- binary trace replay ------------------------------------------------ */
struct trace_rec { uint64_t slba; uint32_t nlb; uint8_t op; uint8_t rsvd[3]; };
enum { TR_OP_WRITE = 1, TR_OP_DSM = 2, TR_OP_READ = 3 };

#define MAX_CUTS 64
static uint64_t g_cut[MAX_CUTS];
static int g_ncuts, g_cut_next;
static uint64_t g_host_pgs;      /* driver-side span reconstruction */
static uint64_t g_mask_sec = BITMASK64_ALL;   /* --mask-w */
static const char *g_outdir;

static void maybe_dump_at_cut(void)
{
	char path[512];
	while (g_cut_next < g_ncuts && g_host_pgs >= g_cut[g_cut_next]) {
		if (g_host_pgs != g_cut[g_cut_next])
			fprintf(stderr, "ftlsim: WARNING cut %llu crossed mid-record at %llu\n",
				(unsigned long long)g_cut[g_cut_next], (unsigned long long)g_host_pgs);
		snprintf(path, sizeof(path), "%s/at%llu.ftl", g_outdir ? g_outdir : ".",
			 (unsigned long long)g_cut[g_cut_next]);
		dump_ftl(path);
		fprintf(stderr, "[ftlsim] cut %llu: dumped %s\n",
			(unsigned long long)g_cut[g_cut_next], path);
		g_cut_next++;
	}
}

static uint64_t replay(const char *path, struct nvmev_ns *ns)
{
	FILE *f = fopen(path, "rb");
	if (!f) { fprintf(stderr, "ftlsim: cannot open %s\n", path); exit(1); }
	static char buf[1 << 20];
	setvbuf(f, buf, _IOFBF, sizeof(buf));
	struct trace_rec rec;
	uint64_t n = 0;
	while (fread(&rec, sizeof(rec), 1, f) == 1) {
		struct nvme_command cmd;
		static struct nvme_dsm_range range;   /* one range per trim command */
		memset(&cmd, 0, sizeof(cmd));
		uint64_t slba = rec.slba & g_mask_sec;
		if (rec.op == TR_OP_DSM) {
			/* DSM shares offset 40 between rw.slba and dsm.nr/attributes, so
			 * the rw fields must NOT be used here: writing slba would leave
			 * attributes = slba>>32 = 0 and conv_ftl drops the trim silently. */
			range.slba = slba; range.nlb = rec.nlb; range.cattr = 0;
			cmd.dsm.opcode = nvme_cmd_dsm;
			cmd.dsm.nr = 0;                       /* (nr & 0xFF) + 1 == 1 range */
			cmd.dsm.attributes = NVME_DSMGMT_AD;
			cmd.dsm.prp1 = (uint64_t)(uintptr_t)&range;
		} else if (rec.op == TR_OP_WRITE || rec.op == TR_OP_READ) {
			cmd.rw.opcode = (rec.op == TR_OP_WRITE) ? nvme_cmd_write : nvme_cmd_read;
			cmd.rw.slba = slba;
			if (rec.nlb - 1 > 0xFFFF) { fprintf(stderr, "ftlsim: nlb overflow in %s\n", path); exit(1); }
			cmd.rw.length = (uint16_t)(rec.nlb - 1);   /* NVMe NLB is 0-based */
		} else {
			fprintf(stderr, "ftlsim: unknown op %u at record %llu\n", rec.op,
				(unsigned long long)n);
			exit(1);
		}
		struct nvmev_request req = { .cmd = &cmd, .sq_id = 1, .nsecs_start = ftlsim_now_ns };
		struct nvmev_result ret = { 0 };
		bool ok = conv_proc_nvme_io_cmd(ns, &req, &ret);
		/* nvmev's dispatcher retries a false return and surfaces a non-zero
		 * status to the host; the sim has neither, so swallowing them would
		 * silently drop commands. */
		if (!ok) g_nak++;
		if (ret.status != 0) { g_status_err++; g_last_status = ret.status; }
		if (ret.nsecs_target > ftlsim_now_ns) ftlsim_now_ns = ret.nsecs_target;
		if (rec.op == TR_OP_WRITE) {
			/* span, not nlb/8: partial pages count (validated formula) */
			g_host_pgs += (slba + rec.nlb - 1) / 8 - slba / 8 + 1;
			maybe_dump_at_cut();
		}
		n++;
	}
	fclose(f);
	return n;
}

int main(int argc, char **argv)
{
	const char *trace = NULL;
	uint64_t ns_size = 0, lc_bytes = 0, pool_bytes = 0;
	unsigned enospc_mode = 0;
	int mask_w = 0;
	const char *evlog_path = NULL;

	for (int i = 1; i < argc; i++) {
		if (!strcmp(argv[i], "--trace") && i + 1 < argc) trace = argv[++i];
		else if (!strcmp(argv[i], "--out") && i + 1 < argc) g_outdir = argv[++i];
		else if (!strcmp(argv[i], "--dump-at") && i + 1 < argc) {
			for (char *tok = strtok(argv[++i], ","); tok; tok = strtok(NULL, ","))
				if (g_ncuts < MAX_CUTS) g_cut[g_ncuts++] = strtoull(tok, NULL, 0);
		}
		else if (!strcmp(argv[i], "--mask-w") && i + 1 < argc) mask_w = atoi(argv[++i]);
		else if (!strcmp(argv[i], "--evlog") && i + 1 < argc) evlog_path = argv[++i];
		else if (!strcmp(argv[i], "-v")) ftlsim_verbose++;
		else if (!strcmp(argv[i], "--allow-status")) g_allow_status = 1;
		else if (!strncmp(argv[i], "ns_logical_size=", 16)) ns_size = strtoull(argv[i] + 16, NULL, 0);
		else if (!strncmp(argv[i], "lc_capacity=", 12))      lc_bytes = strtoull(argv[i] + 12, NULL, 0);
		else if (!strncmp(argv[i], "phys_pool_size=", 15))   pool_bytes = strtoull(argv[i] + 15, NULL, 0);
		else if (!strncmp(argv[i], "enospc_mode=", 12))      enospc_mode = (unsigned)strtoul(argv[i] + 12, NULL, 0);
		else if (!strncmp(argv[i], "dctag_w=", 8))           nvmev_dctag_w = (uint32_t)strtoul(argv[i] + 8, NULL, 0);
		else if (!strncmp(argv[i], "memmap_size=", 12))      { /* host-side window: no meaning here */ }
		else if (!strncmp(argv[i], "trace_bufmb=", 12) || !strncmp(argv[i], "trace_reads=", 12))
			{ /* capture apparatus: no meaning here */ }
		else if (strchr(argv[i], '=')) { if (param_apply(argv[i])) return 1; }
		else { fprintf(stderr, "ftlsim: unexpected argument %s\n", argv[i]); return 1; }
	}
	if (!trace || !ns_size) {
		fprintf(stderr, "usage: %s --trace F [--dump-at H1,H2,...] [--mask-w W] [--out DIR] [--evlog F] "
			"ns_logical_size=B lc_capacity=B phys_pool_size=B [key=val ...]\n", argv[0]);
		return 1;
	}
	if (mask_w) {
		/* sector-domain key mask: W + (page shift 12 - LBA shift 9) bits */
		g_mask_sec = (1ULL << (mask_w + 3)) - 1;
		nvmev_dctag_w = 0;   /* the derived stream is an untagged arm */
	}

	/* kernel main.c dctag gate, verbatim semantics */
	if (nvmev_dctag_w) {
		uint64_t as_pgs = ns_size >> 12;
		if (as_pgs > (1ULL << nvmev_dctag_w)) {
			fprintf(stderr, "ftlsim: dctag_w=%u: AS %llu pgs does not fit 2^W\n",
				nvmev_dctag_w, (unsigned long long)as_pgs);
			return 1;
		}
		if (conv_tag_check()) return 1;
		nvmev_dctag_pg_mask = (1ULL << nvmev_dctag_w) - 1;
		nvmev_dctag_sec_mask = (1ULL << (nvmev_dctag_w + 3)) - 1;
	}
	if (!nvmev_dctag_w && conv_gc_affinity_mode()) {
		fprintf(stderr, "ftlsim: gc affinity needs the in-band tag (dctag_w)\n");
		return 1;
	}

	if (evlog_path) {
		g_evlog = fopen(evlog_path, "w");
		if (!g_evlog) { perror("fopen evlog"); return 1; }
		setvbuf(g_evlog, NULL, _IOFBF, 1 << 20);
		fprintf(g_evlog, "#kind\tseq\thost_wr\tline\tvpc\tipc\tfree\tvictim\tfull\tcredits\trunnerup\n");
		ftlsim_evt = evlog_sink;
	}

	static struct nvmev_ns ns;
	/* The data plane: capadv_proc_write() memsets each freshly allocated pool
	 * page, so storage_mapped must span the whole pool.  The sim never reads
	 * data back, so the range is tiled with repeated mappings of ONE small
	 * anonymous file -- every pool page aliases the same physical memory. */
	void *storage = NULL;
	if (pool_bytes) {
		const size_t CHUNK = 256UL << 20;
		int fd = memfd_create("ftlsim-pool", 0);
		if (fd < 0 || ftruncate(fd, CHUNK)) { perror("memfd"); return 1; }
		storage = mmap(NULL, pool_bytes, PROT_NONE,
			       MAP_PRIVATE | MAP_ANONYMOUS | MAP_NORESERVE, -1, 0);
		if (storage == MAP_FAILED) { perror("mmap reserve"); return 1; }
		for (uint64_t off = 0; off < pool_bytes; off += CHUNK) {
			size_t len = (pool_bytes - off < CHUNK) ? (size_t)(pool_bytes - off) : CHUNK;
			if (mmap((char *)storage + off, len, PROT_READ | PROT_WRITE,
				 MAP_SHARED | MAP_FIXED, fd, 0) == MAP_FAILED) {
				perror("mmap tile"); return 1;
			}
		}
		close(fd);
	}
	nvmev_vdev->storage_mapped = storage;
	if (lc_bytes && pool_bytes && CAPADV_INIT(ns_size, lc_bytes, pool_bytes, enospc_mode)) {
		fprintf(stderr, "ftlsim: CAPADV_INIT failed\n"); return 1;
	}
	conv_init_namespace(&ns, 0, ns_size, storage, 0);

	char path[512];
	uint64_t nio = replay(trace, &ns);
	fprintf(stderr, "[ftlsim] trace: %llu ios host_pgs=%llu nak=%llu status_err=%llu "
		"release_calls=%llu bytes=%llu\n",
		(unsigned long long)nio, (unsigned long long)g_host_pgs,
		(unsigned long long)g_nak, (unsigned long long)g_status_err,
		ftlsim_rel_calls, ftlsim_rel_bytes);
	if (g_evlog) { ftlsim_evt = NULL; fclose(g_evlog); g_evlog = NULL; }
	if (g_outdir) { snprintf(path, sizeof(path), "%s/final.ftl", g_outdir); dump_ftl(path); }
	else dump_ftl(NULL);

	if (g_cut_next < g_ncuts)
		fprintf(stderr, "ftlsim: WARNING %d declared cuts never crossed\n",
			g_ncuts - g_cut_next);
	if (g_nak || g_status_err) {
		fprintf(stderr, "ftlsim: %llu commands NAKed, %llu returned status (last 0x%x)\n",
			(unsigned long long)g_nak, (unsigned long long)g_status_err, g_last_status);
		/* A NAK is always a harness bug under synchronous buffer release; a
		 * non-zero status is legitimate only in deliberate near-full runs. */
		if (g_nak || !g_allow_status) return 2;
	}
	return 0;
}
