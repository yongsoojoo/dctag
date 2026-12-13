host_wr_pgs: 38331759
gc_wr_pgs: 4551919
gc_rd_pgs: 4551919
gc_execs: 3182
gc_erases: 12728
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1118
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 3182
vic_pu_vpc_sum: 4551919
vic_pu_hist: 1009 138 374 731 252 350 328 0 0 0 0 0 0 0 0 0
pool_snaps: 4
pool_lines_sum: 2275
pool_vpc_sum: 11278026
pool_cnt_mismatch: 0
pool_hist: 309 4 2 81 26 45 303 120 89 280 99 46 88 52 24 707
vic_pu_zero_n: 856
pool_zero_n: 295
runnerup_n: 3182
runnerup_zero_n: 651
runnerup_vpc_hist: 726 51 297 903 241 379 585 0 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 984421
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
dbg_die_spread: ahead 4/4 max_ms 984422 p2_ms 984420 mean_ms 984417 hot p0/c3/l0
dbg_resgate: calls 4673 iters 376 iters_max 4 ms_total 0 ms_max 0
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
pu_seals_natural: 5222
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 38331759 meta 29628 data 38302131
tag_hist: 0:33397 1:25243 2:4384 3:1 32:4783106 45:3430 172:23915583 185:411 206:4783076 208:4783096 255:32
seal_ntags_hist: 4661 1 4 1 1 0 0 0 0
gcseal_ntags_hist: 144 213 190 7 0 0 0 0 0
seal_idle_hist: 4668 0 0 0 0 0 0 0
gc_copy_src: host 3624207 gc 927712
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 4 demotions 0 handover_inherit_pgs 0
open_pus: 172:6835:4 206:2397:5276 208:2519:10598 32:2525:2882 256:2539:0
tag_tiers: 0:3:0:38303553 1:17:0:1 2:3:0:490647 3:1:0:38303215 32:14403:1:2883 45:5:0:10598 172:35041:1:5 185:3:0:87600 206:11278:1:5277 208:4791:1:10599 255:3:0:38336954
pool_now: 1 0 1 9 17 10 97 35 9 28 25 11 25 17 4 187
part 0 pu: open 5 parked 0 active 5 sealed 476 free 2 | tags_touched 5 pu_per_tag_x100 93460 max 2913
part 0: free_lines 2 (min 0) victim 476 full 1564 write_credits 1128
busy_ns ch0: 1046424414064
busy_ns ch1: 1046434108064
busy_ns ch2: 1046428685064
busy_ns ch3: 1046435955064
