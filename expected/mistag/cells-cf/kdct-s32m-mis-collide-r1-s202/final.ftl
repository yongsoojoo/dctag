host_wr_pgs: 38331759
gc_wr_pgs: 9320
gc_rd_pgs: 9320
gc_execs: 2631
gc_erases: 10524
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1000
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 2631
vic_pu_vpc_sum: 9320
vic_pu_hist: 2631 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
pool_snaps: 3
pool_lines_sum: 1643
pool_vpc_sum: 7390864
pool_cnt_mismatch: 0
pool_hist: 499 12 12 22 29 27 32 141 102 31 16 16 13 3 1 687
vic_pu_zero_n: 2432
pool_zero_n: 380
runnerup_n: 2631
runnerup_zero_n: 2059
runnerup_vpc_hist: 2631 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 865823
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
dbg_die_spread: ahead 4/4 max_ms 865824 p2_ms 865820 mean_ms 865819 hot p0/c0/l0
dbg_resgate: calls 4676 iters 501 iters_max 2 ms_total 0 ms_max 0
pu: p_open=9 p_active=9 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~56 pool generations at p_open=9) barrier_seals=0
pu_opens: 4676
pu_route: calls 38331759 bound_hits 38327083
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
pu_seals_natural: 4669
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 38331759 meta 29628 data 38302131
tag_hist: 0:33397 1:25243 2:4384 3:1 11:4783116 32:4783106 45:3430 70:4783113 163:4783115 172:9566239 185:411 206:4783076 208:4783096 255:32
seal_ntags_hist: 4660 1 3 3 1 0 0 0 0
gcseal_ntags_hist: 0 0 0 0 1 0 0 0 0
seal_idle_hist: 4668 0 0 0 0 0 0 0
gc_copy_src: host 9320 gc 0
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 7 demotions 0 handover_inherit_pgs 0
open_pus: 70:2947:12328 32:2525:2883 256:1545:0 206:2397:5277 208:2519:10600 11:1465:4 172:803:7697 163:2614:11976
tag_tiers: 0:3:0:38303003 1:17:0:1 2:3:0:490642 3:1:0:38302665 11:20241:1:5 32:14403:1:2884 45:5:0:10600 70:1691:1:12329 163:2358:1:11977 172:10754:1:7698 185:3:0:87601 206:11278:1:5278 208:4791:1:10601 255:3:0:38336404
pool_now: 31 12 9 23 16 11 7 35 34 11 12 4 10 4 4 262
part 0 pu: open 8 parked 0 active 8 sealed 485 free 1 | tags_touched 8 pu_per_tag_x100 58450 max 1166
part 0: free_lines 1 (min 0) victim 485 full 1553 write_credits 5934
busy_ns ch0: 927837408064
busy_ns ch1: 927834009064
busy_ns ch2: 927830031064
busy_ns ch3: 927829262064
