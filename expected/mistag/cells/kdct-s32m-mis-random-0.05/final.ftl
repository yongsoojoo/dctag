host_wr_pgs: 38331759
gc_wr_pgs: 262661
gc_rd_pgs: 262661
gc_execs: 2660
gc_erases: 10640
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1006
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 2660
vic_pu_vpc_sum: 262661
vic_pu_hist: 2660 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
pool_snaps: 3
pool_lines_sum: 2176
pool_vpc_sum: 11786424
pool_cnt_mismatch: 0
pool_hist: 544 45 21 17 25 24 32 44 33 16 14 24 14 11 56 1256
vic_pu_zero_n: 804
pool_zero_n: 226
runnerup_n: 2660
runnerup_zero_n: 392
runnerup_vpc_hist: 2660 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 872439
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
dbg_die_spread: ahead 4/4 max_ms 872440 p2_ms 872437 mean_ms 872436 hot p0/c1/l0
dbg_resgate: calls 4674 iters 568 iters_max 3 ms_total 0 ms_max 0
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
tag_hist: 0:33397 1:25243 2:4384 3:1 11:4781466 26:4782219 32:4786149 45:3437 70:4780165 163:4780568 172:4789764 185:457 206:4784439 208:4780038 255:32
seal_ntags_hist: 4656 1 3 4 1 0 0 0 0
gcseal_ntags_hist: 0 0 0 28 4 0 0 0 0
seal_idle_hist: 4665 0 0 0 0 0 0 0
gc_copy_src: host 262394 gc 267
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 8 demotions 0 handover_inherit_pgs 0
open_pus: 206:3778:878 32:5820:2882 256:367:0 26:799:12676 11:7765:4 172:475:7696 70:6747:3306 163:8019:1618 208:7669:3798
tag_tiers: 0:3:0:38303032 1:17:0:1 2:3:0:490641 3:1:0:38302694 11:19552:1:5 26:2112:1:12677 32:13659:1:2883 45:5:0:10599 70:2320:1:3307 163:2539:1:1619 172:8659:1:7697 185:3:0:87600 206:11660:1:879 208:5010:1:3799 255:3:0:38336433
pool_now: 25 33 23 14 14 13 10 14 9 13 8 12 7 5 25 486
part 0 pu: open 9 parked 0 active 9 sealed 711 free 1 | tags_touched 9 pu_per_tag_x100 51933 max 584
part 0: free_lines 1 (min 0) victim 711 full 1326 write_credits 1155
busy_ns ch0: 934449125064
busy_ns ch1: 934454125064
busy_ns ch2: 934450650064
busy_ns ch3: 934444098064
