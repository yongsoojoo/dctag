/* Match the kernel the module is actually built against (6.14.0) so the
 * FTL compiles the same #if branches here as it does in-tree.  An empty stub
 * silently selects the legacy branch -- that is a fidelity bug, not a warning. */
#define KERNEL_VERSION(a, b, c) (((a) << 16) + ((b) << 8) + (c))
#define LINUX_VERSION_CODE KERNEL_VERSION(6, 14, 0)
