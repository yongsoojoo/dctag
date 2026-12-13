host_wr_pgs: 260314936
gc_wr_pgs: 213723
gc_rd_pgs: 213723
gc_execs: 1736
gc_erases: 6944
gc_stall_ns: 0
dsm_trim_pgs: 246700856
waf_x1000: 1000
pgs_per_line: 131088
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 1736
vic_pu_vpc_sum: 213723
vic_pu_hist: 1725 11 0 0 0 0 0 0 0 0 0 0 0 0 0 0
pool_snaps: 2
pool_lines_sum: 491
pool_vpc_sum: 13042520
pool_cnt_mismatch: 0
pool_hist: 309 15 19 15 12 7 9 7 10 9 9 15 6 6 2 41
vic_pu_zero_n: 1422
pool_zero_n: 176
runnerup_n: 1736
runnerup_zero_n: 1218
runnerup_vpc_hist: 1723 13 0 0 0 0 0 0 0 0 0 0 0 0 0 0
dbg_gate_breaks: 1088511145
dbg_gate_stall_max_ms: 1076
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 4164991
dbg_disp_dbs_max_ms: 22
dbg_disp_gap_max_ms: 4
dbg_admin_cmds: 42
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 1126
dbg_chmodel_walk_max: 2938
dbg_rawgate_breaks: 0
dbg_rawgate_stall_max_ms: 0
dbg_wqgate_breaks: 0
dbg_wq_inflight_max: 2125
dbg_enq_drops: 0
dbg_sojourn_max_ms: 1126
dbg_sojourn_ge10s: 0
dbg_sojourn_ge20s: 0
dbg_firstvio_latched: 0
dbg_die_spread: ahead 0/4 max_ms 0 p2_ms 0 mean_ms 0 hot p0/c0/l0
dbg_resgate: calls 1988 iters 162 iters_max 2 ms_total 65 ms_max 1
pu: p_open=8 p_active=8 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~3 pool generations at p_open=8) barrier_seals=0
pu_opens: 1988
pu_route: calls 260314936 bound_hits 260312948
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
pu_seals_natural: 1983
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 260314936 meta 133909 data 260181027
tag_hist: 0:32877 1:116300 2:17608 3:1 26:7 88:84709768 121:38109683 163:21032404 166:95302818 199:20993438 255:32
seal_ntags_hist: 1977 0 3 2 0 0 0 0 0
gcseal_ntags_hist: 0 0 0 1 0 0 0 0 0
seal_idle_hist: 1982 0 0 0 0 0 0 0
gc_copy_src: host 213723 gc 0
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 125 lambda_shift 2 evict_margin 2 promotions 5 demotions 0 handover_inherit_pgs 0
open_pus: 121:128287:52 163:108565:8 199:66664:58704 166:122687:37 256:42531:0 88:29786:7
tag_tiers: 0:3:0:260284016 1:35:0:1 2:11:0:370267 3:0:0:259174699 26:0:0:260283476 88:33434:1:8 121:5514:1:53 163:4242:1:9 166:17155:1:38 199:5146:1:58705 255:3:0:260316893
pool_now: 20 20 33 23 21 19 18 17 10 9 8 8 4 4 4 29
part 0 pu: open 6 parked 0 active 6 sealed 247 free 2 | tags_touched 6 pu_per_tag_x100 33133 max 726
part 0: free_lines 2 (min 1) victim 247 full 0 write_credits 65503
busy_ns ch0: 6468740024456
busy_ns ch1: 6468739481288
busy_ns ch2: 6468731472528
busy_ns ch3: 6468721937056
