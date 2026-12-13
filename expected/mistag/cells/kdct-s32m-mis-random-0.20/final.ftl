host_wr_pgs: 38331759
gc_wr_pgs: 1574968
gc_rd_pgs: 1574968
gc_execs: 2820
gc_erases: 11280
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1041
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 2820
vic_pu_vpc_sum: 1574968
vic_pu_hist: 1487 899 382 52 0 0 0 0 0 0 0 0 0 0 0 0
pool_snaps: 3
pool_lines_sum: 2529
pool_vpc_sum: 14653241
pool_cnt_mismatch: 0
pool_hist: 279 170 64 58 40 37 37 38 26 27 33 38 113 208 149 1212
vic_pu_zero_n: 404
pool_zero_n: 200
runnerup_n: 2820
runnerup_zero_n: 258
runnerup_vpc_hist: 1046 1039 619 116 0 0 0 0 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 906727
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
dbg_die_spread: ahead 4/4 max_ms 906728 p2_ms 906726 mean_ms 906720 hot p0/c2/l0
dbg_resgate: calls 4673 iters 610 iters_max 3 ms_total 0 ms_max 0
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
pu_seals_natural: 4855
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 38331759 meta 29628 data 38302131
tag_hist: 0:33397 1:25243 2:4384 3:1 11:4776413 26:4795186 32:4787064 45:3639 70:4765407 163:4775438 172:4795870 185:437 206:4784358 208:4784890 255:32
seal_ntags_hist: 4656 1 3 2 2 0 0 0 0
gcseal_ntags_hist: 0 1 18 167 5 0 0 0 0
seal_idle_hist: 4664 0 0 0 0 0 0 0
gc_copy_src: host 1443324 gc 131644
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 8 demotions 0 handover_inherit_pgs 0
open_pus: 32:6890:2882 208:3513:3306 206:4543:2146 26:5764:514 70:7784:878 172:7159:1618 11:3281:4 163:2895:2626 256:7818:0
tag_tiers: 0:3:0:38303190 1:17:0:1 2:3:0:490641 3:1:0:38302852 11:16872:1:5 26:2982:1:515 32:12761:1:2883 45:5:0:10597 70:3834:1:879 163:3350:1:2627 172:9417:1:1619 185:3:0:87600 206:10420:1:2147 208:5869:1:3307 255:3:0:38336591
pool_now: 0 1 10 48 21 14 14 19 22 8 15 19 40 41 69 528
part 0 pu: open 9 parked 0 active 9 sealed 869 free 3 | tags_touched 9 pu_per_tag_x100 51922 max 584
part 0: free_lines 3 (min 0) victim 869 full 1166 write_credits 3935
busy_ns ch0: 968724061064
busy_ns ch1: 968730605064
busy_ns ch2: 968742063064
busy_ns ch3: 968739616064
