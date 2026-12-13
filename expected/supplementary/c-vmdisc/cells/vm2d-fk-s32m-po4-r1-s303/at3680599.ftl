host_wr_pgs: 3680599
gc_wr_pgs: 405172
gc_rd_pgs: 405172
gc_execs: 246
gc_erases: 984
gc_stall_ns: 0
dsm_trim_pgs: 390187
waf_x1000: 1110
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 246
vic_pu_vpc_sum: 405172
vic_pu_hist: 105 6 13 19 15 15 19 54 0 0 0 0 0 0 0 0
pool_snaps: 1
pool_lines_sum: 238
pool_vpc_sum: 1339530
pool_cnt_mismatch: 0
pool_hist: 49 1 0 2 0 1 1 2 4 2 2 3 9 40 112 10
vic_pu_zero_n: 35
pool_zero_n: 13
runnerup_n: 246
runnerup_zero_n: 22
runnerup_vpc_hist: 102 1 2 17 2 15 20 87 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 91509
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
dbg_die_spread: ahead 4/4 max_ms 91510 p2_ms 91505 mean_ms 91505 hot p0/c2/l0
dbg_resgate: calls 450 iters 39 iters_max 4 ms_total 0 ms_max 0
pu: p_open=4 p_active=4 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~127 pool generations at p_open=4) barrier_seals=0
pu_opens: 450
pu_route: calls 3680599 bound_hits 3680149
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
pu_seals_natural: 495
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=21 pgs total 3680599 meta 2426644 data 1253955
tag_hist: 1:228574 2:1108480 3:1089590 4:1253955
seal_ntags_hist: 422 22 2 0 0 0 0 0 0
gcseal_ntags_hist: 4 23 22 0 0 0 0 0 0
seal_idle_hist: 446 0 0 0 0 0 0 0
gc_copy_src: host 361211 gc 43961
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 15 demotions 12 handover_inherit_pgs 13975
open_pus: 3:1053:7 2:5668:15 4:6203:0 256:6907:329
tag_tiers: 1:6850:0:330 2:35984:1:16 3:14558:1:8 4:8144:1:1
pool_now: 0 0 0 0 0 0 0 7 37 16 5 115 11 7 9 11
part 0 pu: open 4 parked 0 active 4 sealed 218 free 2 | tags_touched 5 pu_per_tag_x100 9000 max 150
part 0: free_lines 2 (min 0) victim 218 full 31 write_credits 909
busy_ns ch0: 99575652064
busy_ns ch1: 99576333064
busy_ns ch2: 99583332064
busy_ns ch3: 99578461064
