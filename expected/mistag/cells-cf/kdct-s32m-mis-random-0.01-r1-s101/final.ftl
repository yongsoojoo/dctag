host_wr_pgs: 38331759
gc_wr_pgs: 42049
gc_rd_pgs: 42049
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
vic_pu_vpc_sum: 42049
vic_pu_hist: 2634 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
pool_snaps: 3
pool_lines_sum: 1899
pool_vpc_sum: 9497542
pool_cnt_mismatch: 0
pool_hist: 592 17 15 16 31 23 25 33 26 26 22 19 13 7 7 1027
vic_pu_zero_n: 1877
pool_zero_n: 282
runnerup_n: 2634
runnerup_zero_n: 1332
runnerup_vpc_hist: 2634 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 866675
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
dbg_die_spread: ahead 4/4 max_ms 866676 p2_ms 866673 mean_ms 866672 hot p0/c0/l0
dbg_resgate: calls 4674 iters 486 iters_max 3 ms_total 0 ms_max 0
pu: p_open=9 p_active=9 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~56 pool generations at p_open=9) barrier_seals=0
pu_opens: 4674
pu_route: calls 38331759 bound_hits 38327085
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
pu_seals_natural: 4670
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 38331759 meta 29628 data 38302131
tag_hist: 0:33397 1:25243 2:4384 3:1 11:4780841 26:4788456 32:4781389 45:3463 70:4783096 163:4780122 172:4783852 185:408 206:4783568 208:4783507 255:32
seal_ntags_hist: 4657 1 3 3 1 0 0 0 0
gcseal_ntags_hist: 0 0 0 2 3 0 0 0 0
seal_idle_hist: 4665 0 0 0 0 0 0 0
gc_copy_src: host 42049 gc 0
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 8 demotions 0 handover_inherit_pgs 0
open_pus: 11:7329:4 206:2889:5277 26:7175:12676 32:806:2882 70:2918:12327 172:1358:7696 163:7765:11911 208:2994:10599 256:8205:0
tag_tiers: 0:3:0:38303005 1:17:0:1 2:3:0:490639 3:1:0:38302667 11:20162:1:5 26:1974:1:12677 32:14346:1:2883 45:5:0:10599 70:1702:1:12328 163:2536:1:11912 172:8823:1:7697 185:3:0:87599 206:11287:1:5278 208:4686:1:10600 255:3:0:38336406
pool_now: 62 10 12 12 15 9 7 19 13 9 6 6 6 9 12 356
part 0 pu: open 9 parked 0 active 9 sealed 563 free 2 | tags_touched 9 pu_per_tag_x100 51933 max 583
part 0: free_lines 2 (min 0) victim 563 full 1473 write_credits 5189
busy_ns ch0: 928689424064
busy_ns ch1: 928686562064
busy_ns ch2: 928685454064
busy_ns ch3: 928680089064
