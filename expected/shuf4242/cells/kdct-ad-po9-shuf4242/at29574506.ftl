host_wr_pgs: 29574554
gc_wr_pgs: 21679602
gc_rd_pgs: 21679602
gc_execs: 4204
gc_erases: 16816
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1733
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 4204
vic_pu_vpc_sum: 21679602
vic_pu_hist: 0 0 0 0 1 10 242 541 499 386 871 1215 439 0 0 0
pool_snaps: 5
pool_lines_sum: 10100
pool_vpc_sum: 67175225
pool_cnt_mismatch: 0
pool_hist: 0 0 0 0 1 9 116 236 384 454 606 965 1653 1794 1960 1922
vic_pu_zero_n: 0
pool_zero_n: 0
runnerup_n: 4204
runnerup_zero_n: 0
runnerup_vpc_hist: 0 0 0 0 0 9 238 543 501 377 872 1200 464 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 1233171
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
dbg_die_spread: ahead 4/4 max_ms 1233172 p2_ms 1233158 mean_ms 1233159 hot p0/c0/l0
dbg_resgate: calls 3608 iters 1074 iters_max 8 ms_total 0 ms_max 0
pu: p_open=9 p_active=9 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~56 pool generations at p_open=9) barrier_seals=0
pu_opens: 3608
pu_route: calls 29574554 bound_hits 29570946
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
pu_seals_natural: 6240
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 29574554 meta 22864 data 29551690
tag_hist: 0:24871 1:19408 2:3455 3:1 11:3691363 26:3685097 32:3684754 45:2610 70:3687218 163:3690894 172:3699830 185:307 206:3690978 208:3693768
seal_ntags_hist: 3590 0 0 6 3 0 0 0 0
gcseal_ntags_hist: 62 765 1522 284 8 0 0 0 0
seal_idle_hist: 3599 0 0 0 0 0 0 0
gc_copy_src: host 14087813 gc 7591789
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 8 demotions 0 handover_inherit_pgs 0
open_pus: 32:3459:0 172:1953:336 70:6465:400 208:4045:786 206:1377:256 163:2114:1658 26:5149:1187 256:7334:9021 11:2066:64
tag_tiers: 0:14:0:85395 1:50:0:9022 2:3:0:17419 3:1:0:5026993 11:7480:1:65 26:8391:1:1188 32:7674:1:1 45:6:0:17612 70:8249:1:401 163:7422:1:1659 172:10624:1:337 185:3:0:42761 206:7158:1:257 208:8458:1:787
pool_now: 0 0 0 0 0 0 0 0 0 0 0 0 334 521 603 551
part 0 pu: open 9 parked 0 active 9 sealed 2009 free 2 | tags_touched 9 pu_per_tag_x100 40088 max 451
part 0: free_lines 2 (min 0) victim 2009 full 27 write_credits 171
busy_ns ch0: 1281017784064
busy_ns ch1: 1281003855064
busy_ns ch2: 1280995647064
busy_ns ch3: 1281004373064
