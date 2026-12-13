host_wr_pgs: 38331759
gc_wr_pgs: 7337776
gc_rd_pgs: 7337776
gc_execs: 3520
gc_erases: 14080
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1191
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 3520
vic_pu_vpc_sum: 7337776
vic_pu_hist: 431 103 550 319 843 512 690 72 0 0 0 0 0 0 0 0
pool_snaps: 4
pool_lines_sum: 2359
pool_vpc_sum: 11682387
pool_cnt_mismatch: 0
pool_hist: 262 5 38 6 82 98 139 191 234 222 143 103 61 185 58 532
vic_pu_zero_n: 353
pool_zero_n: 239
runnerup_n: 3520
runnerup_zero_n: 286
runnerup_vpc_hist: 332 26 456 249 896 524 888 149 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 1057223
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
dbg_die_spread: ahead 4/4 max_ms 1057225 p2_ms 1057219 mean_ms 1057214 hot p0/c2/l0
dbg_resgate: calls 4672 iters 76 iters_max 3 ms_total 0 ms_max 0
pu: p_open=9 p_active=9 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~56 pool generations at p_open=9) barrier_seals=0
pu_opens: 4672
pu_route: calls 38331759 bound_hits 38327087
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
pu_seals_natural: 5562
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 38331759 meta 29628 data 38302131
tag_hist: 0:33397 1:25243 2:4384 3:1 45:3430 172:33481785 185:411 206:4783076 255:32
seal_ntags_hist: 4663 1 4 1 0 0 0 0 0
gcseal_ntags_hist: 610 281 0 2 0 0 0 0 0
seal_idle_hist: 4669 0 0 0 0 0 0 0
gc_copy_src: host 5455659 gc 1882117
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 2 demotions 0 handover_inherit_pgs 0
open_pus: 256:186:0 172:6024:4 206:2397:5276
tag_tiers: 0:3:0:38303891 1:17:0:1 2:3:0:490662 3:1:0:38303553 45:5:0:10599 172:54235:1:5 185:3:0:87603 206:11278:1:5277 255:3:0:38337292
pool_now: 0 0 0 0 0 0 42 72 50 41 24 19 20 113 41 132
part 0 pu: open 3 parked 0 active 3 sealed 554 free 2 | tags_touched 3 pu_per_tag_x100 155733 max 4079
part 0: free_lines 2 (min 0) victim 554 full 1488 write_credits 3484
busy_ns ch0: 1119211759064
busy_ns ch1: 1119232737064
busy_ns ch2: 1119238247064
busy_ns ch3: 1119228453064
