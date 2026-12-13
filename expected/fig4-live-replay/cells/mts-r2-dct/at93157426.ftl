host_wr_pgs: 93157447
gc_wr_pgs: 5709011
gc_rd_pgs: 5709011
gc_execs: 10004
gc_erases: 40016
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1061
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 10004
vic_pu_vpc_sum: 5709011
vic_pu_hist: 7890 213 195 233 302 310 303 343 215 0 0 0 0 0 0 0
pool_snaps: 10
pool_lines_sum: 15833
pool_vpc_sum: 49737339
pool_cnt_mismatch: 0
pool_hist: 7200 296 273 381 342 382 403 493 520 430 442 332 270 245 216 3608
vic_pu_zero_n: 7471
pool_zero_n: 5875
runnerup_n: 10004
runnerup_zero_n: 7142
runnerup_vpc_hist: 7490 148 130 167 269 334 388 450 628 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 2263233
dbg_chmodel_walk_max: 18
dbg_rawgate_breaks: 0
dbg_rawgate_stall_max_ms: 0
dbg_wqgate_breaks: 0
dbg_wq_inflight_max: 0
dbg_enq_drops: 0
dbg_sojourn_max_ms: 0
dbg_sojourn_ge10s: 0
dbg_sojourn_ge20s: 0
dbg_firstvio_latched: 0
dbg_die_spread: ahead 4/4 max_ms 2263234 p2_ms 2263233 mean_ms 2263229 hot p0/c2/l0
dbg_resgate: calls 11355 iters 418 iters_max 4 ms_total 0 ms_max 0
pu: p_open=8 p_active=8 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~63 pool generations at p_open=8) barrier_seals=0
pu_opens: 11355
pu_route: calls 93157447 bound_hits 93146092
pu_appends: 0
pu_resident_max: 0
pu_reopens: 0
pu_parks: 0
park_dur_n: 0
park_pgs_sum: 0
park_pgs_max: 0
park_ns_sum: 0
park_ns_max: 0
park_hist: 0 0 0 0 0 0 0 0
pu_park_degen: 0
pu_seals_natural: 12042
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 93157447 meta 52694 data 93104753
tag_hist: 0:32877 1:45509 2:7184 3:1 55:1247571 88:15717016 89:3880 121:14585251 133:1247570 140:1247548 151:1247570 163:7 166:35990283 173:1247560 184:1247536 185:439 199:8411028 217:1247567 230:8383440 249:1247578 255:32
seal_ntags_hist: 10335 430 289 272 21 0 0 0 0
gcseal_ntags_hist: 20 102 298 246 29 0 0 0 0
seal_idle_hist: 11347 0 0 0 0 0 0 0
gc_copy_src: host 4170561 gc 1538450
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 695 demotions 687 handover_inherit_pgs 2746359
open_pus: 249:3100:212309 166:147:0 121:6992:285078 256:957:5058 55:3631:212244 173:1267:211715 88:397:64 140:4780:211242
tag_tiers: 0:3:0:93136584 1:30:0:5059 2:3:0:211113 3:1:0:92061678 55:3:1:212245 88:23848:1:65 89:4:0:5128 121:5:1:285079 133:3:1:213144 140:3:1:211243 151:3:0:213209 163:3:0:93136043 166:41647:1:1 173:3:1:211716 184:3:0:211308 185:3:0:115766 199:3:0:677975 217:3:0:211781 230:3:0:52401 249:3:1:212310 255:3:0:93169465
pool_now: 0 0 0 0 0 0 0 0 10 104 101 83 77 62 64 841
part 0 pu: open 8 parked 0 active 8 sealed 1342 free 1 | tags_touched 14 pu_per_tag_x100 81107 max 4373
part 0: free_lines 1 (min 0) victim 1342 full 696 write_credits 1874
busy_ns ch0: 2413449497064
busy_ns ch1: 2413452399064
busy_ns ch2: 2413459759064
busy_ns ch3: 2413459410064
