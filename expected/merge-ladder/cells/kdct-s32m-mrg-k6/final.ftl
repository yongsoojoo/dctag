host_wr_pgs: 38331759
gc_wr_pgs: 5905433
gc_rd_pgs: 5905433
gc_execs: 3346
gc_erases: 13384
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1154
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 3346
vic_pu_vpc_sum: 5905433
vic_pu_hist: 668 134 620 380 507 715 240 82 0 0 0 0 0 0 0 0
pool_snaps: 4
pool_lines_sum: 2301
pool_vpc_sum: 11351854
pool_cnt_mismatch: 0
pool_hist: 287 5 13 9 59 170 112 209 225 143 154 71 91 95 41 617
vic_pu_zero_n: 530
pool_zero_n: 269
runnerup_n: 3346
runnerup_zero_n: 365
runnerup_vpc_hist: 450 78 636 330 429 918 338 167 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 1019798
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
dbg_die_spread: ahead 4/4 max_ms 1019799 p2_ms 1019782 mean_ms 1019775 hot p0/c3/l0
dbg_resgate: calls 4672 iters 218 iters_max 3 ms_total 0 ms_max 0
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
pu_seals_natural: 5387
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 38331759 meta 29628 data 38302131
tag_hist: 0:33397 1:25243 2:4384 3:1 45:3430 172:28698689 185:411 206:4783076 208:4783096 255:32
seal_ntags_hist: 4662 1 3 1 1 0 0 0 0
gcseal_ntags_hist: 295 313 100 11 0 0 0 0 0
seal_idle_hist: 4668 0 0 0 0 0 0 0
gc_copy_src: host 4498938 gc 1406495
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 3 demotions 0 handover_inherit_pgs 0
open_pus: 208:2519:10598 256:3705:0 172:8194:4 206:2397:5276
tag_tiers: 0:3:0:38303717 1:17:0:1 2:3:0:490651 3:1:0:38303379 45:5:0:10598 172:49445:1:5 185:3:0:87602 206:11278:1:5277 208:4791:1:10599 255:3:0:38337118
pool_now: 1 0 0 0 2 23 30 60 78 17 17 11 31 81 9 155
part 0 pu: open 4 parked 0 active 4 sealed 515 free 2 | tags_touched 4 pu_per_tag_x100 116800 max 3496
part 0: free_lines 2 (min 0) victim 515 full 1526 write_credits 946
busy_ns ch0: 1081771642064
busy_ns ch1: 1081775400064
busy_ns ch2: 1081795292064
busy_ns ch3: 1081813038064
