host_wr_pgs: 38331759
gc_wr_pgs: 4471822
gc_rd_pgs: 4471822
gc_execs: 3173
gc_erases: 12692
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1116
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 3173
vic_pu_vpc_sum: 4471822
vic_pu_hist: 1035 156 370 691 236 362 323 0 0 0 0 0 0 0 0 0
pool_snaps: 4
pool_lines_sum: 2264
pool_vpc_sum: 11194483
pool_cnt_mismatch: 0
pool_hist: 311 4 2 80 26 52 285 113 102 278 103 57 80 50 21 700
vic_pu_zero_n: 872
pool_zero_n: 297
runnerup_n: 3173
runnerup_zero_n: 649
runnerup_vpc_hist: 740 66 317 884 202 398 566 0 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 982335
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
dbg_die_spread: ahead 4/4 max_ms 982336 p2_ms 982332 mean_ms 982330 hot p0/c1/l0
dbg_resgate: calls 4673 iters 377 iters_max 4 ms_total 0 ms_max 0
pu: p_open=9 p_active=9 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~56 pool generations at p_open=9) barrier_seals=0
pu_opens: 4673
pu_route: calls 38331759 bound_hits 38327086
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
pu_seals_natural: 5212
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 38331759 meta 29628 data 38302131
tag_hist: 0:33397 1:25243 2:4384 3:1 32:4783106 45:3430 172:23915583 185:411 206:4783076 208:4783096 255:32
seal_ntags_hist: 4661 1 4 1 1 0 0 0 0
gcseal_ntags_hist: 149 197 194 4 0 0 0 0 0
seal_idle_hist: 4668 0 0 0 0 0 0 0
gc_copy_src: host 3598590 gc 873232
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 4 demotions 0 handover_inherit_pgs 0
open_pus: 208:2519:10598 172:6835:4 206:2397:5276 32:2525:2882 256:2539:0
tag_tiers: 0:3:0:38303543 1:17:0:1 2:3:0:490647 3:1:0:38303205 32:14403:1:2883 45:5:0:10598 172:35041:1:5 185:3:0:87601 206:11278:1:5277 208:4791:1:10599 255:3:0:38336944
pool_now: 1 0 0 9 9 13 92 42 13 27 27 13 27 17 4 183
part 0 pu: open 5 parked 0 active 5 sealed 477 free 3 | tags_touched 5 pu_per_tag_x100 93460 max 2913
part 0: free_lines 3 (min 0) victim 477 full 1562 write_credits 6282
busy_ns ch0: 1044336170064
busy_ns ch1: 1044349476064
busy_ns ch2: 1044344312064
busy_ns ch3: 1044345296064
