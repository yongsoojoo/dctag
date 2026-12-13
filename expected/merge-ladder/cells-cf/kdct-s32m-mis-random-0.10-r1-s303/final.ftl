host_wr_pgs: 38331759
gc_wr_pgs: 600748
gc_rd_pgs: 600748
gc_execs: 2703
gc_erases: 10812
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1015
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 2703
vic_pu_vpc_sum: 600748
vic_pu_hist: 2472 231 0 0 0 0 0 0 0 0 0 0 0 0 0 0
pool_snaps: 3
pool_lines_sum: 2306
pool_vpc_sum: 12858077
pool_cnt_mismatch: 0
pool_hist: 449 95 42 34 26 26 26 45 22 30 25 20 13 33 237 1183
vic_pu_zero_n: 570
pool_zero_n: 211
runnerup_n: 2703
runnerup_zero_n: 292
runnerup_vpc_hist: 2202 501 0 0 0 0 0 0 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 881279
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
dbg_die_spread: ahead 4/4 max_ms 881280 p2_ms 881279 mean_ms 881278 hot p0/c0/l0
dbg_resgate: calls 4676 iters 560 iters_max 3 ms_total 0 ms_max 0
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
pu_seals_natural: 4740
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 38331759 meta 29628 data 38302131
tag_hist: 0:33397 1:25243 2:4384 3:1 11:4773633 26:4785337 32:4789782 45:3711 70:4776501 163:4774038 172:4801554 185:434 206:4780828 208:4782884 255:32
seal_ntags_hist: 4658 1 4 2 2 0 0 0 0
gcseal_ntags_hist: 0 0 1 67 5 0 0 0 0
seal_idle_hist: 4667 0 0 0 0 0 0 0
gc_copy_src: host 588383 gc 12365
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 8 demotions 0 handover_inherit_pgs 0
open_pus: 172:4417:7697 208:2154:4240 11:8151:4 163:1722:878 256:431:0 32:1385:2882 26:3384:1618 206:295:514 70:3084:2402
tag_tiers: 0:3:0:38303075 1:17:0:1 2:3:0:490644 3:1:0:38302737 11:19071:1:5 26:2220:1:1619 32:13016:1:2883 45:5:0:10599 70:2436:1:2403 163:2982:1:879 172:8885:1:7698 185:3:0:87601 206:11884:1:515 208:5014:1:4241 255:3:0:38336476
pool_now: 2 25 31 24 15 14 12 14 14 13 14 14 5 18 68 486
part 0 pu: open 9 parked 0 active 9 sealed 769 free 1 | tags_touched 9 pu_per_tag_x100 51955 max 585
part 0: free_lines 1 (min 0) victim 769 full 1268 write_credits 1316
busy_ns ch0: 943294143064
busy_ns ch1: 943291346064
busy_ns ch2: 943292730064
busy_ns ch3: 943287775064
