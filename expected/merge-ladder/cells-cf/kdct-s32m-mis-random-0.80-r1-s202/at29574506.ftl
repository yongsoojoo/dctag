host_wr_pgs: 29574510
gc_wr_pgs: 4284862
gc_rd_pgs: 4284862
gc_execs: 2084
gc_erases: 8336
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1144
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 2084
vic_pu_vpc_sum: 4284862
vic_pu_hist: 253 56 133 472 497 378 250 45 0 0 0 0 0 0 0 0
pool_snaps: 3
pool_lines_sum: 3636
pool_vpc_sum: 23510857
pool_cnt_mismatch: 0
pool_hist: 217 38 24 11 21 95 120 179 172 141 138 112 76 55 53 2184
vic_pu_zero_n: 201
pool_zero_n: 186
runnerup_n: 2084
runnerup_zero_n: 200
runnerup_vpc_hist: 250 52 99 392 557 399 257 78 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 778142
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
dbg_die_spread: ahead 4/4 max_ms 778143 p2_ms 778141 mean_ms 778138 hot p0/c0/l0
dbg_resgate: calls 3608 iters 518 iters_max 3 ms_total 0 ms_max 0
pu: p_open=9 p_active=9 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~56 pool generations at p_open=9) barrier_seals=0
pu_opens: 3608
pu_route: calls 29574510 bound_hits 29570902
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
pu_seals_natural: 4121
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 29574510 meta 22613 data 29551897
tag_hist: 0:33397 1:19335 2:3277 3:1 11:3715080 26:3685815 32:3680868 45:3094 70:3671086 163:3699730 172:3702041 185:469 206:3678602 208:3681683 255:32
seal_ntags_hist: 3591 1 2 3 2 0 0 0 0
gcseal_ntags_hist: 0 24 279 218 1 0 0 0 0
seal_idle_hist: 3599 0 0 0 0 0 0 0
gc_copy_src: host 3626386 gc 658476
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 8 demotions 0 handover_inherit_pgs 0
open_pus: 70:6661:128 172:4989:615 11:279:0 26:4389:1618 163:1751:256 206:6047:64 32:165:192 208:8122:679 256:1515:13961
tag_tiers: 0:3:0:29545207 1:32:0:13962 2:3:0:337976 3:1:0:29544869 11:7838:1:1 26:8868:1:1619 32:8706:1:193 45:3:0:18643 70:7799:1:129 163:7949:1:257 172:8862:1:616 185:3:0:344088 206:8586:1:65 208:6889:1:680 255:3:0:29578608
pool_now: 0 0 0 0 0 0 0 62 100 79 72 57 35 38 32 750
part 0 pu: open 9 parked 0 active 9 sealed 1225 free 1 | tags_touched 9 pu_per_tag_x100 40088 max 453
part 0: free_lines 1 (min 0) victim 1225 full 812 write_credits 2226
busy_ns ch0: 825966730064
busy_ns ch1: 825964549064
busy_ns ch2: 825958014064
busy_ns ch3: 825955291064
