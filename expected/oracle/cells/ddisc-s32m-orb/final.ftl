host_wr_pgs: 260314936
gc_wr_pgs: 650784
gc_rd_pgs: 650784
gc_execs: 29751
gc_erases: 119004
gc_stall_ns: 0
dsm_trim_pgs: 246700856
waf_x1000: 1002
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 29751
vic_pu_vpc_sum: 650784
vic_pu_hist: 29447 47 51 53 69 69 15 0 0 0 0 0 0 0 0 0
pool_snaps: 30
pool_lines_sum: 49299
pool_vpc_sum: 164881626
pool_cnt_mismatch: 0
pool_hist: 23898 495 549 547 661 740 1045 1208 1234 1168 814 750 562 568 424 14636
vic_pu_zero_n: 25218
pool_zero_n: 7466
runnerup_n: 29751
runnerup_zero_n: 24593
runnerup_vpc_hist: 29431 54 50 59 70 70 17 0 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 5938090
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
dbg_die_spread: ahead 4/4 max_ms 5938091 p2_ms 5938090 mean_ms 5938090 hot p0/c0/l0
dbg_resgate: calls 31717 iters 1058 iters_max 3 ms_total 0 ms_max 0
pu: p_open=6 p_active=6 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~85 pool generations at p_open=6) barrier_seals=0
pu_opens: 31717
pu_route: calls 260314936 bound_hits 260283219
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
pu_seals_natural: 31790
pu_seals_early: 1
pu_seals_safety: 0
pu_seals_stale: 1
pad_pgs: 3
forfeit_pgs: 2928
dctag: w=24 pgs total 260314936 meta 130138233 data 130176703
tag_hist: 1:43374251 2:43385717 3:43378265 4:43387937 5:43388573 6:43400193
seal_ntags_hist: 30244 1211 257 0 0 0 0 0 0
gcseal_ntags_hist: 34 27 8 10 0 0 0 0 0
seal_idle_hist: 31711 0 0 0 0 0 0 1
gc_copy_src: host 647377 gc 3407
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 887 demotions 882 handover_inherit_pgs 3695523
open_pus: 4:7049:2079688 2:3878:576518 3:7004:1043088 1:1467:5510 6:6373:0
tag_tiers: 1:8801:1:5511 2:3:1:576519 3:3:1:1043089 4:3:1:2079689 5:3:0:5155969 6:56736:1:1
pool_now: 165 7 3 3 4 2 54 95 93 90 70 52 31 48 33 805
part 0 pu: open 5 parked 0 active 5 sealed 1555 free 2 | tags_touched 7 pu_per_tag_x100 453100 max 5231
part 0: free_lines 2 (min 0) victim 1555 full 485 write_credits 2726
busy_ns ch0: 6357601857064
busy_ns ch1: 6357601080064
busy_ns ch2: 6357601355064
busy_ns ch3: 6357599860064
