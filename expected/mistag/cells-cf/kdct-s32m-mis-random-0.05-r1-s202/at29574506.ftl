host_wr_pgs: 29574510
gc_wr_pgs: 121004
gc_rd_pgs: 121004
gc_execs: 1577
gc_erases: 6308
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1004
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 1577
vic_pu_vpc_sum: 121004
vic_pu_hist: 1577 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
pool_snaps: 2
pool_lines_sum: 1432
pool_vpc_sum: 6962617
pool_cnt_mismatch: 0
pool_hist: 495 23 7 5 9 10 20 22 11 11 11 8 7 3 26 764
vic_pu_zero_n: 519
pool_zero_n: 228
runnerup_n: 1577
runnerup_zero_n: 329
runnerup_vpc_hist: 1577 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 669387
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
dbg_die_spread: ahead 4/4 max_ms 669388 p2_ms 669383 mean_ms 669383 hot p0/c0/l0
dbg_resgate: calls 3608 iters 360 iters_max 3 ms_total 0 ms_max 0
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
pu_seals_natural: 3613
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 29574510 meta 22613 data 29551897
tag_hist: 0:33397 1:19335 2:3277 3:1 11:3694508 26:3689751 32:3699392 45:2710 70:3691546 163:3691379 172:3699430 185:365 206:3658952 208:3690435 255:32
seal_ntags_hist: 3592 1 2 2 2 0 0 0 0
gcseal_ntags_hist: 0 0 0 12 2 0 0 0 0
seal_idle_hist: 3599 0 0 0 0 0 0 0
gc_copy_src: host 121004 gc 0
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 8 demotions 0 handover_inherit_pgs 0
open_pus: 208:1586:128 32:2519:0 163:2286:192 70:2903:384 26:8203:256 256:6837:13957 11:4263:64 206:2787:2001 172:2534:320
tag_tiers: 0:3:0:29544699 1:32:0:13958 2:3:0:337949 3:1:0:29544361 11:9137:1:65 26:9536:1:257 32:9521:1:1 45:3:0:18641 70:8338:1:385 163:8394:1:193 172:8679:1:321 185:3:0:33759 206:3841:1:2002 208:8051:1:129 255:3:0:29578100
pool_now: 69 26 9 12 13 12 18 11 9 13 10 10 11 3 30 503
part 0 pu: open 9 parked 0 active 9 sealed 759 free 2 | tags_touched 9 pu_per_tag_x100 40088 max 451
part 0: free_lines 2 (min 0) victim 759 full 1277 write_credits 1094
busy_ns ch0: 717211448064
busy_ns ch1: 717206993064
busy_ns ch2: 717204502064
busy_ns ch3: 717203970064
