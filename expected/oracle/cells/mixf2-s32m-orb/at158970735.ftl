host_wr_pgs: 158970794
gc_wr_pgs: 27010
gc_rd_pgs: 27010
gc_execs: 17330
gc_erases: 69320
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1000
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 17330
vic_pu_vpc_sum: 27010
vic_pu_hist: 17330 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
pool_snaps: 17
pool_lines_sum: 27485
pool_vpc_sum: 93509986
pool_cnt_mismatch: 0
pool_hist: 12604 529 481 502 531 558 510 556 540 495 450 378 397 372 345 8237
vic_pu_zero_n: 13978
pool_zero_n: 4759
runnerup_n: 17330
runnerup_zero_n: 10427
runnerup_vpc_hist: 17330 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 3613905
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
dbg_die_spread: ahead 4/4 max_ms 3613906 p2_ms 3613906 mean_ms 3613904 hot p0/c1/l0
dbg_resgate: calls 19371 iters 873 iters_max 2 ms_total 0 ms_max 0
pu: p_open=6 p_active=6 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~85 pool generations at p_open=6) barrier_seals=0
pu_opens: 19371
pu_route: calls 158970794 bound_hits 158951423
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
pu_seals_natural: 19368
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 158970794 meta 70117630 data 88853164
tag_hist: 1:17867323 2:26983612 3:25266695 4:29341298 5:30016276 6:29495590
seal_ntags_hist: 17683 1390 291 1 0 0 0 0 0
gcseal_ntags_hist: 0 0 0 3 0 0 0 0 0
seal_idle_hist: 19365 0 0 0 0 0 0 0
gc_copy_src: host 27010 gc 0
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 1027 demotions 1022 handover_inherit_pgs 4293130
open_pus: 4:966:86017 256:2442:59786 6:3309:7873 5:7066:86014 1:5127:128 3:3964:0
tag_tiers: 1:43545:1:129 2:4:0:59787 3:21366:1:1 4:14:1:86018 5:12:1:86015 6:600:1:7874
pool_now: 190 50 50 37 43 45 44 55 67 49 35 19 32 37 30 808
part 0 pu: open 6 parked 0 active 6 sealed 1591 free 3 | tags_touched 7 pu_per_tag_x100 276728 max 3580
part 0: free_lines 3 (min 0) victim 1591 full 447 write_credits 7873
busy_ns ch0: 3870067190064
busy_ns ch1: 3870067220064
busy_ns ch2: 3870064770064
busy_ns ch3: 3870061896064
