host_wr_pgs: 38331759
gc_wr_pgs: 1638815
gc_rd_pgs: 1638815
gc_execs: 2828
gc_erases: 11312
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1042
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 2828
vic_pu_vpc_sum: 1638815
vic_pu_hist: 1456 867 416 89 0 0 0 0 0 0 0 0 0 0 0 0
pool_snaps: 3
pool_lines_sum: 2514
pool_vpc_sum: 14532752
pool_cnt_mismatch: 0
pool_hist: 277 164 72 57 37 48 32 36 26 29 34 37 91 228 147 1199
vic_pu_zero_n: 406
pool_zero_n: 198
runnerup_n: 2828
runnerup_zero_n: 254
runnerup_vpc_hist: 1011 987 620 210 0 0 0 0 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 908396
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
dbg_die_spread: ahead 4/4 max_ms 908397 p2_ms 908387 mean_ms 908388 hot p0/c3/l0
dbg_resgate: calls 4674 iters 550 iters_max 3 ms_total 0 ms_max 0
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
pu_seals_natural: 4864
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 38331759 meta 29628 data 38302131
tag_hist: 0:33397 1:25243 2:4384 3:1 11:4775442 26:4795997 32:4786955 45:3639 70:4766181 163:4776234 172:4795556 185:519 206:4784433 208:4783746 255:32
seal_ntags_hist: 4657 1 3 2 2 0 0 0 0
gcseal_ntags_hist: 0 1 20 173 5 0 0 0 0
seal_idle_hist: 4665 0 0 0 0 0 0 0
gc_copy_src: host 1496631 gc 142184
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 8 demotions 0 handover_inherit_pgs 0
open_pus: 206:4618:2146 172:6909:1618 208:2433:3306 163:3691:2626 26:6383:514 70:542:878 32:6781:2882 11:2384:4 256:7698:0
tag_tiers: 0:3:0:38303199 1:17:0:1 2:3:0:490642 3:1:0:38302861 11:16887:1:5 26:2896:1:515 32:12804:1:2883 45:5:0:10599 70:3896:1:879 163:3346:1:2627 172:9499:1:1619 185:3:0:87601 206:10560:1:2147 208:5619:1:3307 255:3:0:38336600
pool_now: 0 1 13 33 24 24 16 22 16 14 20 13 29 55 61 517
part 0 pu: open 9 parked 0 active 9 sealed 858 free 2 | tags_touched 9 pu_per_tag_x100 51933 max 584
part 0: free_lines 2 (min 0) victim 858 full 1178 write_credits 3361
busy_ns ch0: 970400521064
busy_ns ch1: 970395556064
busy_ns ch2: 970399367064
busy_ns ch3: 970411198064
