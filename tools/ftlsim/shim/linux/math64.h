/* userspace stand-ins for the 64-bit division helpers the FTL uses */
#ifndef FTLSIM_MATH64_H
#define FTLSIM_MATH64_H
static inline uint64_t div_u64_rem(uint64_t n, uint32_t d, uint32_t *rem)
{ *rem = (uint32_t)(n % d); return n / d; }
static inline uint64_t div_u64(uint64_t n, uint32_t d) { return n / d; }
static inline uint64_t div64_u64(uint64_t n, uint64_t d) { return n / d; }
static inline uint64_t div64_u64_rem(uint64_t n, uint64_t d, uint64_t *rem)
{ *rem = n % d; return n / d; }
#define do_div(n, d) ({ uint32_t __r = (uint32_t)((n) % (d)); (n) /= (d); __r; })
#endif
