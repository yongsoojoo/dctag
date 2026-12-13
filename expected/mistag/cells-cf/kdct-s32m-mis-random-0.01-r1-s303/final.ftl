host_wr_pgs: 38331759
gc_wr_pgs: 42351
gc_rd_pgs: 42351
gc_execs: 2634
gc_erases: 10536
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1001
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 2634
vic_pu_vpc_sum: 42351
vic_pu_hist: 2634 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
pool_snaps: 3
pool_lines_sum: 1896
pool_vpc_sum: 9474134
pool_cnt_mismatch: 0
pool_hist: 590 14 17 19 28 24 26 33 25 28 23 14 15 11 7 1022
vic_pu_zero_n: 1875
pool_zero_n: 281
runnerup_n: 2634
runnerup_zero_n: 1340
runnerup_vpc_hist: 2634 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 866681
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
dbg_die_spread: ahead 4/4 max_ms 866682 p2_ms 866680 mean_ms 866679 hot p0/c0/l0
dbg_resgate: calls 4675 iters 512 iters_max 3 ms_total 0 ms_max 0
pu: p_open=9 p_active=9 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~56 pool generations at p_open=9) barrier_seals=0
pu_opens: 4675
pu_route: calls 38331759 bound_hits 38327084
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
pu_seals_natural: 4671
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 38331759 meta 29628 data 38302131
tag_hist: 0:33397 1:25243 2:4384 3:1 11:4781256 26:4788334 32:4782081 45:3463 70:4782022 163:4780128 172:4783559 185:408 206:4783499 208:4783952 255:32
seal_ntags_hist: 4657 1 4 3 1 0 0 0 0
gcseal_ntags_hist: 0 0 0 3 2 0 0 0 0
seal_idle_hist: 4666 0 0 0 0 0 0 0
gc_copy_src: host 42351 gc 0
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 8 demotions 0 handover_inherit_pgs 0
open_pus: 163:7771:11912 206:2820:5278 172:1065:7697 256:2:0 11:7739:5 208:3439:10600 26:7053:12677 70:1844:12328 32:1498:2883
tag_tiers: 0:3:0:38303006 1:17:0:1 2:3:0:490641 3:1:0:38302668 11:20162:1:6 26:1974:1:12678 32:14346:1:2884 45:5:0:10600 70:1724:1:12329 163:2514:1:11913 172:8823:1:7698 185:3:0:87600 206:11287:1:5279 208:4685:1:10601 255:3:0:38336407
pool_now: 61 10 10 15 16 10 11 12 10 14 7 6 5 6 15 360
part 0 pu: open 9 parked 0 active 9 sealed 568 free 1 | tags_touched 9 pu_per_tag_x100 51944 max 583
part 0: free_lines 1 (min 0) victim 568 full 1469 write_credits 3017
busy_ns ch0: 928695771064
busy_ns ch1: 928694188064
busy_ns ch2: 928692693064
busy_ns ch3: 928688673064
