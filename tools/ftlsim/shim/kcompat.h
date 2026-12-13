// SPDX-License-Identifier: GPL-2.0-only
/* The NVMEV_* and unit-conversion macros below are taken from NVMeVirt's
 * nvmev.h (kernel/nvmevirt-dctag/). */
/*
 * kcompat.h -- userspace stand-ins for the kernel API surface that
 * kernel/nvmevirt-dctag/{conv_ftl.c,ssd.c,pqueue/pqueue.c} touch.
 *
 * The point of this harness is that the FTL sources are compiled UNMODIFIED and
 * UNCOPIED (the Makefile reaches into kernel/nvmevirt-dctag/ directly), so the
 * placement and GC decisions are the shipped ones by construction rather than by
 * reimplementation.  Everything here is therefore deliberately thin: allocation,
 * intrusive lists, the hash table, log2 helpers, the seq_file printer used by the
 * /proc/nvmev/ftl dump, and a virtual clock.  Nothing here may encode policy.
 *
 * Force-included via -include; the stub headers under shim/linux exist only so
 * the #include lines in the FTL sources resolve.
 */
#ifndef FTLSIM_KCOMPAT_H
#define FTLSIM_KCOMPAT_H

#include <stdint.h>
#include <stdbool.h>
#include <stddef.h>
#include <stdlib.h>
#include <stdio.h>
#include <string.h>
#include <assert.h>
#include <limits.h>

/* ---- kernel scalar types ---------------------------------------------- */
typedef uint8_t u8;    typedef int8_t  s8;
typedef uint16_t u16;  typedef int16_t s16;
typedef uint32_t u32;  typedef int32_t s32;
typedef unsigned long long u64;  typedef long long s64;
typedef uint64_t sector_t;

/* dctag additions: trace.h uses the uapi-style names; conv_ftl.c l2pq proc */
typedef uint8_t __u8;   typedef uint16_t __u16;
typedef uint32_t __u32; typedef uint64_t __u64;
#ifndef __packed
#define __packed __attribute__((packed))
#endif
#define EFAULT 14
static inline unsigned long copy_from_user(void *to, const void *from, unsigned long n)
{ memcpy(to, from, n); return 0; }

#define PAGE_SHIFT 12
#define PAGE_SIZE (1UL << PAGE_SHIFT)

#define likely(x)   __builtin_expect(!!(x), 1)
#define unlikely(x) __builtin_expect(!!(x), 0)
#define __init
#define __exit
#define __user

#ifndef offsetof
#define offsetof(t, m) __builtin_offsetof(t, m)
#endif
#define container_of(ptr, type, member) \
	((type *)((char *)(ptr) - offsetof(type, member)))

#define min_t(t, a, b) ({ t _a = (a), _b = (b); _a < _b ? _a : _b; })
#define max_t(t, a, b) ({ t _a = (a), _b = (b); _a > _b ? _a : _b; })
#ifndef min
#define min(a, b) ((a) < (b) ? (a) : (b))
#define max(a, b) ((a) > (b) ? (a) : (b))
#endif

#define BUG_ON(x)  assert(!(x))
#define WARN_ON(x) ({ int _c = !!(x); if (_c) fprintf(stderr, "WARN_ON(%s)\n", #x); _c; })

/* ---- allocation -------------------------------------------------------- */
typedef unsigned gfp_t;
#define GFP_KERNEL 0
#define GFP_ATOMIC 0
#define GFP_NOWAIT 0
#define __GFP_ZERO 1

static inline void *kmalloc(size_t n, gfp_t f)  { return (f & __GFP_ZERO) ? calloc(1, n) : malloc(n); }
static inline void *kzalloc(size_t n, gfp_t f)  { (void)f; return calloc(1, n); }
static inline void *kcalloc(size_t n, size_t s, gfp_t f) { (void)f; return calloc(n, s); }
static inline void *kvmalloc(size_t n, gfp_t f) { return kmalloc(n, f); }
static inline void *kvzalloc(size_t n, gfp_t f) { (void)f; return calloc(1, n); }
static inline void *vmalloc(size_t n)           { return malloc(n); }
static inline void *vzalloc(size_t n)           { return calloc(1, n); }
static inline void kfree(const void *p)         { free((void *)p); }
static inline void kvfree(const void *p)        { free((void *)p); }
static inline void vfree(const void *p)         { free((void *)p); }

#define MEMREMAP_WB 1
#define MEMREMAP_WT 2
#define MEMREMAP_WC 4
/* The call sites (capadv.c, conv_ftl.c DSM) map a host-supplied range-list page.
 * The driver hands real userspace pointers as the "physical" address, so the
 * mapping is the identity on the page base -- the caller then re-adds
 * (paddr & PAGE_OFFSET_MASK).  Returning fresh zeroed memory instead (the first
 * cut) made every DSM range read as slba=0/nlb=0 and silently drop the trim. */
static inline void *memremap(uint64_t off, size_t sz, int flags)
{ (void)sz; (void)flags; return (void *)(uintptr_t)(off & ~(uint64_t)0xFFF); }
static inline void memunmap(void *p) { (void)p; }   /* identity map: nothing to free */

/* ---- log2 -------------------------------------------------------------- */
static inline unsigned int hweight8(uint8_t w) { return (unsigned)__builtin_popcount(w); }
static inline unsigned int hweight32(uint32_t w) { return (unsigned)__builtin_popcount(w); }
static inline unsigned int hweight64(uint64_t w) { return (unsigned)__builtin_popcountll(w); }
static inline int ilog2(uint64_t v) { return v ? 63 - __builtin_clzll(v) : 0; }
static inline bool is_power_of_2(uint64_t v) { return v && !(v & (v - 1)); }
static inline uint64_t roundup_pow_of_two(uint64_t v)
{ return v <= 1 ? 1 : 1ULL << (64 - __builtin_clzll(v - 1)); }
static inline int order_base_2(uint64_t v) { return v <= 1 ? 0 : 64 - __builtin_clzll(v - 1); }

/* ---- virtual clock ----------------------------------------------------- */
extern uint64_t ftlsim_now_ns;   /* advanced by the driver, never by the FTL */
static inline uint64_t ktime_get_ns(void) { return ftlsim_now_ns; }
static inline uint64_t local_clock(void)  { return ftlsim_now_ns; }
static inline void cond_resched(void) {}
static inline void schedule(void) {}

/* ---- intrusive list ---------------------------------------------------- */
struct list_head { struct list_head *next, *prev; };
#define LIST_HEAD_INIT(n) { &(n), &(n) }
static inline void INIT_LIST_HEAD(struct list_head *l) { l->next = l->prev = l; }
static inline void __list_add(struct list_head *n, struct list_head *p, struct list_head *x)
{ x->prev = n; n->next = x; n->prev = p; p->next = n; }
static inline void list_add(struct list_head *n, struct list_head *h) { __list_add(n, h, h->next); }
static inline void list_add_tail(struct list_head *n, struct list_head *h) { __list_add(n, h->prev, h); }
static inline void list_del(struct list_head *e)
{ e->prev->next = e->next; e->next->prev = e->prev; e->next = e->prev = e; }
static inline int list_empty(const struct list_head *h) { return h->next == h; }
#define list_entry(p, type, member) container_of(p, type, member)
#define list_first_entry(h, type, member) list_entry((h)->next, type, member)
#define list_first_entry_or_null(h, type, member) \
	({ struct list_head *__h = (h); list_empty(__h) ? NULL : list_first_entry(__h, type, member); })
#define list_for_each_entry(pos, head, member)                                  \
	for (pos = list_entry((head)->next, __typeof__(*pos), member);          \
	     &pos->member != (head);                                            \
	     pos = list_entry(pos->member.next, __typeof__(*pos), member))
#define list_for_each_entry_safe(pos, n, head, member)                          \
	for (pos = list_entry((head)->next, __typeof__(*pos), member),          \
	     n = list_entry(pos->member.next, __typeof__(*pos), member);        \
	     &pos->member != (head);                                            \
	     pos = n, n = list_entry(n->member.next, __typeof__(*n), member))

/* ---- hlist + hashtable ------------------------------------------------- */
struct hlist_node { struct hlist_node *next, **pprev; };
struct hlist_head { struct hlist_node *first; };
#define HLIST_HEAD_INIT { .first = NULL }
static inline void INIT_HLIST_NODE(struct hlist_node *n) { n->next = NULL; n->pprev = NULL; }
static inline int hlist_unhashed(const struct hlist_node *n) { return !n->pprev; }
static inline void hlist_add_head(struct hlist_node *n, struct hlist_head *h)
{ n->next = h->first; if (h->first) h->first->pprev = &n->next; h->first = n; n->pprev = &h->first; }
static inline void hlist_del_init(struct hlist_node *n)
{ if (n->pprev) { *n->pprev = n->next; if (n->next) n->next->pprev = n->pprev; INIT_HLIST_NODE(n); } }
#define hlist_entry(p, type, member) container_of(p, type, member)
#define hlist_for_each_entry(pos, head, member)                                  \
	for (struct hlist_node *__n = (head)->first;                             \
	     __n && (pos = hlist_entry(__n, __typeof__(*pos), member), 1);       \
	     __n = __n->next)

#define GOLDEN_RATIO_64 0x61C8864680B583EBull
#define ARRAY_SIZE(a) (sizeof(a) / sizeof((a)[0]))
#define HASH_BITS(t) ilog2(ARRAY_SIZE(t))
static inline uint32_t hash_min_bits(uint64_t k, unsigned bits)
{ return bits ? (uint32_t)((k * GOLDEN_RATIO_64) >> (64 - bits)) : 0; }
#define hash_min(k, bits) hash_min_bits(k, bits)
#define DECLARE_HASHTABLE(name, bits) struct hlist_head name[1 << (bits)]
#define hash_init(t) do { for (size_t __i = 0; __i < ARRAY_SIZE(t); __i++) (t)[__i].first = NULL; } while (0)
#define hash_add(t, node, key) hlist_add_head(node, &(t)[hash_min_bits(key, HASH_BITS(t))])
#define hash_del(node) hlist_del_init(node)
#define hash_hashed(node) (!hlist_unhashed(node))
#define hash_for_each_possible(t, obj, member, key) \
	hlist_for_each_entry(obj, &(t)[hash_min_bits(key, HASH_BITS(t))], member)
#define hlist_for_each_entry_safe(pos, n, head, member)                          \
	for (pos = (head)->first ? hlist_entry((head)->first, __typeof__(*pos), member) : NULL; \
	     pos && ((n) = pos->member.next, 1);                                 \
	     pos = (n) ? hlist_entry(n, __typeof__(*pos), member) : NULL)
#define hash_for_each_possible_safe(t, obj, tmp, member, key)                    \
	hlist_for_each_entry_safe(obj, tmp, &(t)[hash_min_bits(key, HASH_BITS(t))], member)

/* ---- seq_file / proc: the /proc/nvmev/ftl dump ------------------------- */
struct seq_file { FILE *f; };
#define seq_printf(m, ...) fprintf((m)->f, __VA_ARGS__)
#define seq_puts(m, s)     fputs((s), (m)->f)
struct inode; struct file; struct proc_dir_entry;
typedef int (*ftlsim_show_fn)(struct seq_file *, void *);
struct proc_ops {
	void *proc_open, *proc_read, *proc_write, *proc_lseek, *proc_release;
};
/* capture the FTL's seq_file show function so the driver can print the same
 * /proc/nvmev/ftl text without touching the (static) function directly */
extern ftlsim_show_fn ftlsim_show;
static inline int single_open(struct file *f, ftlsim_show_fn s, void *d)
{ (void)f; (void)d; ftlsim_show = s; return 0; }
static inline int single_release(struct inode *i, struct file *f) { (void)i; (void)f; return 0; }
static inline void *seq_read(void)  { return NULL; }
static inline void *seq_lseek(void) { return NULL; }
extern const struct proc_ops *ftlsim_proc_ops;
static inline struct proc_dir_entry *proc_create(const char *n, int m,
	struct proc_dir_entry *p, const struct proc_ops *o)
{ (void)m; (void)p; if (n && !strcmp(n, "ftl")) ftlsim_proc_ops = o; return (struct proc_dir_entry *)1; }

/* ---- NVMeVirt logging / assertions ------------------------------------- */
extern int ftlsim_verbose;
#define NVMEV_INFO(fmt, ...)  do { if (ftlsim_verbose > 0) fprintf(stderr, "[info] " fmt, ##__VA_ARGS__); } while (0)
#define NVMEV_ERROR(fmt, ...) fprintf(stderr, "[err ] " fmt, ##__VA_ARGS__)
#define NVMEV_DEBUG(fmt, ...) do { if (ftlsim_verbose > 1) fprintf(stderr, "[dbg ] " fmt, ##__VA_ARGS__); } while (0)
#define NVMEV_DEBUG_VERBOSE(fmt, ...) do { if (ftlsim_verbose > 2) fprintf(stderr, "[dbgv] " fmt, ##__VA_ARGS__); } while (0)
#define NVMEV_ASSERT(x) assert(x)
#define KERN_INFO ""
#define KERN_ERR  ""
#define pr_info(...)  NVMEV_INFO(__VA_ARGS__)
#define pr_err(...)   NVMEV_ERROR(__VA_ARGS__)

/* ---- remaining kernel helpers the FTL/pqueue reference ------------------ */
#define NVMEV_DRV_NAME "nvmev"
#define pr_info_once(...) do { static int __o; if (!__o) { __o = 1; NVMEV_INFO(__VA_ARGS__); } } while (0)
#define DIV_ROUND_UP(n, d) (((n) + (d) - 1) / (d))
#define roundup(x, y) (DIV_ROUND_UP(x, y) * (y))
#define BYTE_TO_KB(b) ((b) >> 10)
#define BYTE_TO_MB(b) ((b) >> 20)
#define BYTE_TO_GB(b) ((b) >> 30)
#define LBA_TO_BYTE(l) ((l) << LBA_BITS)
#define PRP_PFN(x) ((unsigned long)((x) >> PAGE_SHIFT))
static inline uint32_t le32_to_cpu(uint32_t v) { return v; }
static inline uint64_t le64_to_cpu(uint64_t v) { return v; }
static inline void cpu_relax(void) {}
static inline uint64_t cpu_clock(int c) { (void)c; return ktime_get_ns(); }
static inline void dump_stack(void) {}
#define spin_trylock(l) ((void)(l), 1)
static inline bool pfn_valid(unsigned long p) { (void)p; return false; }
static inline void *kmap_atomic_pfn(unsigned long p) { (void)p; return NULL; }
static inline void kunmap_atomic(void *p) { (void)p; }
static inline const char *nvme_opcode_string(uint8_t op) { (void)op; return "?"; }
static inline void remove_proc_entry(const char *n, struct proc_dir_entry *p) { (void)n; (void)p; }
static inline void list_del_init(struct list_head *e) { list_del(e); }
static inline void list_move_tail(struct list_head *e, struct list_head *h)
{ list_del(e); list_add_tail(e, h); }
/* In the kernel this hands the buffer release to an io_worker that runs it at
 * the NAND completion time.  The sim has no async completion path, so the
 * release must happen here -- leaving it a no-op starves the write buffer after
 * ~P_open staging pages and every subsequent write is rejected. */
struct buffer;
bool buffer_release(struct buffer *buf, size_t size);
static inline void schedule_internal_operation(int sqid, uint64_t nsecs_target,
					       void *wbuf, size_t buffs_to_release)
{ (void)sqid; (void)nsecs_target; extern unsigned long long ftlsim_rel_calls, ftlsim_rel_bytes;
  ftlsim_rel_calls++; ftlsim_rel_bytes += buffs_to_release;
  if (wbuf && buffs_to_release) buffer_release(wbuf, buffs_to_release); }

#define READ_ONCE(x)  (*(volatile __typeof__(x) *)&(x))
#define WRITE_ONCE(x, v) (*(volatile __typeof__(x) *)&(x) = (v))
#define WARN(c, ...)      ({ int _c = !!(c); if (_c) fprintf(stderr, __VA_ARGS__); _c; })
#define WARN_ONCE(c, ...) ({ static int _o; int _c = !!(c); if (_c && !_o) { _o = 1; fprintf(stderr, __VA_ARGS__); } _c; })

/* nvmev.h:79-81 -- unit helpers are function-like */
#define MS_PER_SEC(s) ((s) * 1000)
#define US_PER_SEC(s) (MS_PER_SEC(s) * 1000)
#define NS_PER_SEC(s) (US_PER_SEC(s) * 1000)
/* The kernel macro is printk_ratelimited; mapping it to a plain print let
 * channel_model's "Need to increase array size" fire once per request and grow
 * a single run's log to hundreds of MB, filling the disk.  Cap it per call site. */
#define NVMEV_ERROR_RL(string, args...)                                        \
	do {                                                                   \
		static unsigned long __rl;                                     \
		if (__rl++ < 8) NVMEV_ERROR(string, ##args);                   \
		else if (__rl == 8) NVMEV_ERROR("(further messages from this site suppressed)\n"); \
	} while (0)

#define NSEC_PER_SEC  1000000000ULL
#define NSEC_PER_MSEC 1000000ULL
#define NSEC_PER_USEC 1000ULL

/* ---- locking: conv_ftl.c has none; ssd.h carries one unused field ------- */
typedef struct { int __unused; } spinlock_t;
#define spin_lock_init(l)   do { (void)(l); } while (0)
#define spin_lock(l)        do { (void)(l); } while (0)
#define spin_unlock(l)      do { (void)(l); } while (0)
#define spin_lock_irqsave(l, f)      do { (void)(l); (f) = 0; } while (0)
#define spin_unlock_irqrestore(l, f) do { (void)(l); (void)(f); } while (0)

/* ---- module_param: mirror `insmod nvmev.ko key=val` --------------------
 * Each module_param() emits a constructor that registers the variable's address
 * under its own name, so the driver can apply `key=val` arguments exactly the
 * way insmod does -- the knobs stay `static` in the FTL and are never poked
 * directly, which keeps the harness honest about what it is configuring.
 */
void ftlsim_param_register(const char *name, void *addr, const char *type);
#define __FTLSIM_REG(n, t)                                                     \
	static void __attribute__((constructor)) __ftlsim_reg_##n(void)        \
	{ ftlsim_param_register(#n, (void *)&n, #t); }
#define module_param(n, t, p)              __FTLSIM_REG(n, t)
#define module_param_named(nm, n, t, p)    __FTLSIM_REG(n, t)
#define MODULE_PARM_DESC(n, d)
#define MODULE_LICENSE(x)
#define MODULE_AUTHOR(x)
#define MODULE_DESCRIPTION(x)
#define MODULE_VERSION(x)
#define module_init(f)
#define module_exit(f)
#define EXPORT_SYMBOL(x)
#define EXPORT_SYMBOL_GPL(x)

/* Neutralise the real nvmev.h (it pulls in linux/pci.h, linux/msi.h and
 * asm/apic.h for the virtual-PCI plumbing) and supply the FTL-facing subset. */
#define _LIB_NVMEV_H
#include "nvmev.h"

#endif /* FTLSIM_KCOMPAT_H */
