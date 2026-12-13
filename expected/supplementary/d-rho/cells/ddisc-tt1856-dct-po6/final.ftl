host_wr_pgs: 260314936
gc_wr_pgs: 10168886
gc_rd_pgs: 10168886
gc_execs: 31104
gc_erases: 124416
gc_stall_ns: 0
dsm_trim_pgs: 246700856
waf_x1000: 1039
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 31104
vic_pu_vpc_sum: 10168886
vic_pu_hist: 27851 275 272 314 394 384 380 401 326 171 183 119 34 0 0 0
pool_snaps: 31
pool_lines_sum: 41923
pool_vpc_sum: 146926754
pool_cnt_mismatch: 0
pool_hist: 16717 377 464 577 789 1019 1390 1698 2026 1690 1906 1417 1174 810 863 9006
vic_pu_zero_n: 26757
pool_zero_n: 12467
runnerup_n: 31104
runnerup_zero_n: 26386
runnerup_vpc_hist: 27606 295 302 349 434 415 410 424 349 179 185 119 37 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 6187214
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
dbg_die_spread: ahead 4/4 max_ms 6187215 p2_ms 6187207 mean_ms 6187205 hot p0/c0/l0
dbg_resgate: calls 31718 iters 623 iters_max 5 ms_total 0 ms_max 0
pu: p_open=6 p_active=6 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~85 pool generations at p_open=6) barrier_seals=0
pu_opens: 31718
pu_route: calls 260314936 bound_hits 260283218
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
pu_seals_natural: 32950
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 260314936 meta 133909 data 260181027
tag_hist: 0:32877 1:116300 2:17608 3:1 26:7 88:84709768 121:38109683 163:21032404 166:95302818 199:20993438 255:32
seal_ntags_hist: 31691 16 3 2 0 0 0 0 0
gcseal_ntags_hist: 624 382 229 3 0 0 0 0 0
seal_idle_hist: 31712 0 0 0 0 0 0 0
gc_copy_src: host 7844760 gc 2324126
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 5 demotions 0 handover_inherit_pgs 0
open_pus: 163:3776:8 256:1218:0 166:1825:37 88:7320:7 199:6228:58715 121:2473:52
tag_tiers: 0:3:0:260314979 1:28:0:1 2:3:0:370349 3:1:0:259205534 26:3:0:260314439 88:51693:1:8 121:3:1:53 163:8847:1:9 166:14:1:38 199:4958:1:58716 255:3:0:260347860
pool_now: 61 3 3 7 5 12 9 25 29 52 52 47 83 85 95 481
part 0 pu: open 6 parked 0 active 6 sealed 1049 free 3 | tags_touched 6 pu_per_tag_x100 528633 max 11611
part 0: free_lines 3 (min 0) victim 1049 full 797 write_credits 5173
busy_ns ch0: 6606726049064
busy_ns ch1: 6606714582064
busy_ns ch2: 6606717840064
busy_ns ch3: 6606706348064
