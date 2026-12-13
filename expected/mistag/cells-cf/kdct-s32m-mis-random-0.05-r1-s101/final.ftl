host_wr_pgs: 38331759
gc_wr_pgs: 263631
gc_rd_pgs: 263631
gc_execs: 2661
gc_erases: 10644
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1006
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 2661
vic_pu_vpc_sum: 263631
vic_pu_hist: 2661 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
pool_snaps: 3
pool_lines_sum: 2181
pool_vpc_sum: 11831982
pool_cnt_mismatch: 0
pool_hist: 552 42 13 17 23 28 30 45 27 22 25 14 18 10 47 1268
vic_pu_zero_n: 830
pool_zero_n: 229
runnerup_n: 2661
runnerup_zero_n: 383
runnerup_vpc_hist: 2661 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 872465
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
dbg_die_spread: ahead 4/4 max_ms 872466 p2_ms 872464 mean_ms 872464 hot p0/c0/l0
dbg_resgate: calls 4675 iters 576 iters_max 3 ms_total 0 ms_max 0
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
pu_seals_natural: 4698
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 38331759 meta 29628 data 38302131
tag_hist: 0:33397 1:25243 2:4384 3:1 11:4782290 26:4782513 32:4786832 45:3438 70:4778973 163:4778385 172:4790833 185:458 206:4784489 208:4780491 255:32
seal_ntags_hist: 4657 1 3 4 1 0 0 0 0
gcseal_ntags_hist: 0 0 0 28 4 0 0 0 0
seal_idle_hist: 4666 0 0 0 0 0 0 0
gc_copy_src: host 263364 gc 267
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 8 demotions 0 handover_inherit_pgs 0
open_pus: 11:381:4 26:1093:12676 206:3828:879 256:369:0 172:1544:7696 163:5772:1619 32:6503:2883 208:8122:3799 70:5619:3307
tag_tiers: 0:3:0:38303033 1:17:0:1 2:3:0:490640 3:1:0:38302695 11:19552:1:5 26:2106:1:12677 32:13565:1:2884 45:5:0:10599 70:2406:1:3308 163:2543:1:1620 172:8651:1:7697 185:3:0:87600 206:11670:1:880 208:5017:1:3800 255:3:0:38336434
pool_now: 30 27 17 19 15 10 10 16 11 13 11 7 8 7 20 488
part 0 pu: open 9 parked 0 active 9 sealed 709 free 1 | tags_touched 9 pu_per_tag_x100 51944 max 584
part 0: free_lines 1 (min 0) victim 709 full 1328 write_credits 152
busy_ns ch0: 934479657064
busy_ns ch1: 934475652064
busy_ns ch2: 934477559064
busy_ns ch3: 934477772064
