host_wr_pgs: 38331759
gc_wr_pgs: 266391
gc_rd_pgs: 266391
gc_execs: 2662
gc_erases: 10648
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1006
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 2662
vic_pu_vpc_sum: 266391
vic_pu_hist: 2662 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
pool_snaps: 3
pool_lines_sum: 2176
pool_vpc_sum: 11789810
pool_cnt_mismatch: 0
pool_hist: 545 44 19 20 22 23 43 38 18 24 22 18 19 8 49 1264
vic_pu_zero_n: 807
pool_zero_n: 228
runnerup_n: 2662
runnerup_zero_n: 376
runnerup_vpc_hist: 2662 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 872540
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
dbg_die_spread: ahead 4/4 max_ms 872541 p2_ms 872541 mean_ms 872538 hot p0/c0/l0
dbg_resgate: calls 4675 iters 570 iters_max 3 ms_total 0 ms_max 0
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
tag_hist: 0:33397 1:25243 2:4384 3:1 11:4783666 26:4781600 32:4788545 45:3436 70:4780231 163:4778919 172:4789613 185:457 206:4782660 208:4779575 255:32
seal_ntags_hist: 4658 1 3 2 2 0 0 0 0
gcseal_ntags_hist: 0 0 0 29 3 0 0 0 0
seal_idle_hist: 4666 0 0 0 0 0 0 0
gc_copy_src: host 265789 gc 602
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 8 demotions 0 handover_inherit_pgs 0
open_pus: 26:180:12678 172:1053:7698 163:6370:1619 206:1999:5278 70:8132:3308 11:1757:4 208:7270:3800 32:8:878 256:6462:0
tag_tiers: 0:3:0:38303033 1:17:0:1 2:3:0:490642 3:1:0:38302695 11:19551:1:5 26:2091:1:12679 32:13787:1:879 45:5:0:10601 70:2310:1:3309 163:2533:1:1620 172:8651:1:7699 185:3:0:87600 206:11537:1:5279 208:5048:1:3801 255:3:0:38336434
pool_now: 30 25 21 19 16 10 8 11 9 10 17 10 6 5 24 493
part 0 pu: open 9 parked 0 active 9 sealed 714 free 2 | tags_touched 9 pu_per_tag_x100 51944 max 584
part 0: free_lines 2 (min 0) victim 714 full 1322 write_credits 7857
busy_ns ch0: 934555200064
busy_ns ch1: 934554484064
busy_ns ch2: 934547946064
busy_ns ch3: 934548813064
