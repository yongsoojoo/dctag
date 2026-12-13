host_wr_pgs: 158970794
gc_wr_pgs: 26937
gc_rd_pgs: 26937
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
vic_pu_vpc_sum: 26937
vic_pu_hist: 17330 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
pool_snaps: 17
pool_lines_sum: 27475
pool_vpc_sum: 93444009
pool_cnt_mismatch: 0
pool_hist: 12601 523 462 522 545 541 495 562 552 515 458 373 373 377 343 8233
vic_pu_zero_n: 13989
pool_zero_n: 4764
runnerup_n: 17330
runnerup_zero_n: 10473
runnerup_vpc_hist: 17330 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 3613904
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
dbg_die_spread: ahead 4/4 max_ms 3613905 p2_ms 3613902 mean_ms 3613902 hot p0/c0/l0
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
dctag: w=24 pgs total 158970794 meta 70117645 data 88853149
tag_hist: 1:17867466 2:26983420 3:25266759 4:29341298 5:30016276 6:29495575
seal_ntags_hist: 17686 1381 297 1 0 0 0 0 0
gcseal_ntags_hist: 0 0 0 3 0 0 0 0 0
seal_idle_hist: 19365 0 0 0 0 0 0 0
gc_copy_src: host 26937 gc 0
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 1027 demotions 1022 handover_inherit_pgs 4343706
open_pus: 256:2186:59785 6:1821:7873 4:5734:86017 5:2386:86014 1:5114:128 3:5633:0
tag_tiers: 1:43545:1:129 2:4:0:59786 3:21366:1:1 4:14:1:86018 5:12:1:86015 6:600:1:7874
pool_now: 194 41 36 42 46 50 44 71 66 55 33 22 25 26 26 817
part 0 pu: open 6 parked 0 active 6 sealed 1594 free 3 | tags_touched 7 pu_per_tag_x100 276728 max 3575
part 0: free_lines 3 (min 0) victim 1594 full 444 write_credits 8004
busy_ns ch0: 3870066608064
busy_ns ch1: 3870063096064
busy_ns ch2: 3870062964064
busy_ns ch3: 3870060668064
