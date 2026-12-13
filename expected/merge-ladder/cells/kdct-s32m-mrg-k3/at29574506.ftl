host_wr_pgs: 29574510
gc_wr_pgs: 154882
gc_rd_pgs: 154882
gc_execs: 1580
gc_erases: 6320
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1005
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 1580
vic_pu_vpc_sum: 154882
vic_pu_hist: 1488 29 16 14 33 0 0 0 0 0 0 0 0 0 0 0
pool_snaps: 2
pool_lines_sum: 1152
pool_vpc_sum: 4641277
pool_cnt_mismatch: 0
pool_hist: 362 10 8 9 44 162 23 20 19 17 53 17 3 3 0 402
vic_pu_zero_n: 1368
pool_zero_n: 317
runnerup_n: 1580
runnerup_zero_n: 1220
runnerup_vpc_hist: 1435 48 19 19 59 0 0 0 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 670262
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
dbg_die_spread: ahead 4/4 max_ms 670263 p2_ms 670263 mean_ms 670260 hot p0/c1/l0
dbg_resgate: calls 3606 iters 327 iters_max 3 ms_total 0 ms_max 0
pu: p_open=9 p_active=9 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~56 pool generations at p_open=9) barrier_seals=0
pu_opens: 3606
pu_route: calls 29574510 bound_hits 29570904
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
pu_seals_natural: 3617
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 29574510 meta 22613 data 29551897
tag_hist: 0:33397 1:19335 2:3277 3:1 32:3695474 45:2730 70:3692966 163:3693883 172:11081088 185:316 206:3657313 208:3694698 255:32
seal_ntags_hist: 3593 1 2 2 1 0 0 0 0
gcseal_ntags_hist: 1 3 7 6 1 0 0 0 0
seal_idle_hist: 3599 0 0 0 0 0 0 0
gc_copy_src: host 152296 gc 2586
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 6 demotions 0 handover_inherit_pgs 0
open_pus: 163:5046:192 70:4464:384 208:5785:128 256:6410:13957 32:6557:0 206:1130:2001 172:4526:64
tag_tiers: 0:3:0:29544701 1:32:0:13958 2:3:0:337953 3:1:0:29544363 32:9861:1:1 45:3:0:18639 70:8270:1:385 163:7897:1:193 172:27023:1:65 185:3:0:33757 206:3712:1:2002 208:8734:1:129 255:3:0:29578102
pool_now: 0 0 0 1 30 139 21 12 9 14 64 15 5 2 5 244
part 0 pu: open 7 parked 0 active 7 sealed 561 free 3 | tags_touched 7 pu_per_tag_x100 51514 max 1350
part 0: free_lines 3 (min 0) victim 561 full 1476 write_credits 6034
busy_ns ch0: 718086621064
busy_ns ch1: 718086857064
busy_ns ch2: 718080897064
busy_ns ch3: 718082064064
