host_wr_pgs: 29574510
gc_wr_pgs: 3065915
gc_rd_pgs: 3065915
gc_execs: 1933
gc_erases: 7732
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1103
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 1933
vic_pu_vpc_sum: 3065915
vic_pu_hist: 382 84 475 213 489 154 136 0 0 0 0 0 0 0 0 0
pool_snaps: 2
pool_lines_sum: 1194
pool_vpc_sum: 4841878
pool_cnt_mismatch: 0
pool_hist: 262 5 38 6 82 62 94 71 82 91 38 27 15 55 11 255
vic_pu_zero_n: 317
pool_zero_n: 239
runnerup_n: 1933
runnerup_zero_n: 286
runnerup_vpc_hist: 324 28 447 190 591 142 211 0 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 746295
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
dbg_die_spread: ahead 4/4 max_ms 746296 p2_ms 746294 mean_ms 746290 hot p0/c3/l0
dbg_resgate: calls 3605 iters 32 iters_max 4 ms_total 0 ms_max 0
pu: p_open=9 p_active=9 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~56 pool generations at p_open=9) barrier_seals=0
pu_opens: 3605
pu_route: calls 29574510 bound_hits 29570905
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
pu_seals_natural: 3975
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 29574510 meta 22613 data 29551897
tag_hist: 0:33397 1:19335 2:3277 3:1 45:2730 172:25858109 185:316 206:3657313 255:32
seal_ntags_hist: 3597 1 3 1 0 0 0 0 0
gcseal_ntags_hist: 234 136 1 2 0 0 0 0 0
seal_idle_hist: 3602 0 0 0 0 0 0 0
gc_copy_src: host 2719228 gc 346687
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 2 demotions 0 handover_inherit_pgs 0
open_pus: 206:1130:2001 256:584:13958 172:7580:0
tag_tiers: 0:3:0:29545055 1:32:0:13959 2:3:0:337967 3:1:0:29544717 45:3:0:18641 172:61788:1:1 185:3:0:33759 206:3712:1:2002 255:3:0:29578456
pool_now: 0 0 0 0 0 0 34 79 81 84 45 39 26 17 26 155
part 0 pu: open 3 parked 0 active 3 sealed 586 free 2 | tags_touched 3 pu_per_tag_x100 120166 max 3150
part 0: free_lines 2 (min 0) victim 586 full 1456 write_credits 2811
busy_ns ch0: 794105121064
busy_ns ch1: 794111742064
busy_ns ch2: 794117471064
busy_ns ch3: 794120023064
