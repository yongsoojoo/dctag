host_wr_pgs: 38331759
gc_wr_pgs: 1656329
gc_rd_pgs: 1656329
gc_execs: 2830
gc_erases: 11320
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1043
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 2830
vic_pu_vpc_sum: 1656329
vic_pu_hist: 1462 876 389 103 0 0 0 0 0 0 0 0 0 0 0 0
pool_snaps: 3
pool_lines_sum: 2521
pool_vpc_sum: 14585470
pool_cnt_mismatch: 0
pool_hist: 277 171 56 51 56 38 39 34 28 31 41 24 101 219 156 1199
vic_pu_zero_n: 411
pool_zero_n: 199
runnerup_n: 2830
runnerup_zero_n: 243
runnerup_vpc_hist: 1034 995 562 239 0 0 0 0 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 908854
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
dbg_die_spread: ahead 4/4 max_ms 908855 p2_ms 908844 mean_ms 908844 hot p0/c3/l0
dbg_resgate: calls 4675 iters 572 iters_max 3 ms_total 0 ms_max 0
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
pu_seals_natural: 4867
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 38331759 meta 29628 data 38302131
tag_hist: 0:33397 1:25243 2:4384 3:1 11:4776769 26:4794588 32:4785606 45:3643 70:4765997 163:4774901 172:4797446 185:519 206:4784662 208:4784571 255:32
seal_ntags_hist: 4658 1 3 2 2 0 0 0 0
gcseal_ntags_hist: 0 1 16 179 5 0 0 0 0
seal_idle_hist: 4666 0 0 0 0 0 0 0
gc_copy_src: host 1503713 gc 152616
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 8 demotions 0 handover_inherit_pgs 0
open_pus: 32:5432:2882 11:3701:4 206:4847:2146 26:4961:514 172:540:1618 70:294:878 208:3258:3306 163:2358:2626 256:7840:0
tag_tiers: 0:3:0:38303202 1:17:0:1 2:3:0:490642 3:1:0:38302864 11:17058:1:5 26:2862:1:515 32:12759:1:2883 45:5:0:10599 70:3738:1:879 163:3383:1:2627 172:9493:1:1619 185:3:0:87603 206:10571:1:2147 208:5642:1:3307 255:3:0:38336603
pool_now: 1 0 11 40 23 22 15 13 21 10 22 20 28 48 64 517
part 0 pu: open 9 parked 0 active 9 sealed 855 free 1 | tags_touched 9 pu_per_tag_x100 51944 max 585
part 0: free_lines 1 (min 0) victim 855 full 1182 write_credits 1721
busy_ns ch0: 970854036064
busy_ns ch1: 970849311064
busy_ns ch2: 970857222064
busy_ns ch3: 970868526064
