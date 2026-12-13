host_wr_pgs: 38331759
gc_wr_pgs: 265957
gc_rd_pgs: 265957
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
vic_pu_vpc_sum: 265957
vic_pu_hist: 2661 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
pool_snaps: 3
pool_lines_sum: 2189
pool_vpc_sum: 11887863
pool_cnt_mismatch: 0
pool_hist: 547 43 11 23 32 28 29 33 27 26 22 19 20 10 45 1274
vic_pu_zero_n: 821
pool_zero_n: 228
runnerup_n: 2661
runnerup_zero_n: 388
runnerup_vpc_hist: 2661 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 872525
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
dbg_die_spread: ahead 4/4 max_ms 872526 p2_ms 872525 mean_ms 872524 hot p0/c0/l0
dbg_resgate: calls 4674 iters 580 iters_max 3 ms_total 0 ms_max 0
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
pu_seals_natural: 4697
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 38331759 meta 29628 data 38302131
tag_hist: 0:33397 1:25243 2:4384 3:1 11:4782894 26:4782001 32:4788269 45:3437 70:4778763 163:4780474 172:4788910 185:457 206:4783617 208:4779880 255:32
seal_ntags_hist: 4656 1 3 4 1 0 0 0 0
gcseal_ntags_hist: 0 0 0 28 4 0 0 0 0
seal_idle_hist: 4665 0 0 0 0 0 0 0
gc_copy_src: host 265595 gc 362
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 8 demotions 0 handover_inherit_pgs 0
open_pus: 206:2956:5277 32:7940:2883 208:7511:3799 163:7925:1619 26:581:12675 11:980:4 70:5473:3307 172:7829:878 256:244:0
tag_tiers: 0:3:0:38303032 1:17:0:1 2:3:0:490641 3:1:0:38302694 11:19551:1:5 26:2096:1:12676 32:13564:1:2884 45:5:0:10598 70:2324:1:3308 163:2554:1:1620 172:8759:1:879 185:3:0:87598 206:11559:1:5278 208:5105:1:3800 255:3:0:38336433
pool_now: 21 34 20 20 16 9 12 11 10 8 14 10 11 9 20 488
part 0 pu: open 9 parked 0 active 9 sealed 713 free 2 | tags_touched 9 pu_per_tag_x100 51933 max 583
part 0: free_lines 2 (min 0) victim 713 full 1323 write_credits 5310
busy_ns ch0: 934539771064
busy_ns ch1: 934536972064
busy_ns ch2: 934535945064
busy_ns ch3: 934538833064
