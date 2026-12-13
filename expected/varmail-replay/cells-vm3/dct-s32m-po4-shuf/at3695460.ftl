host_wr_pgs: 3695462
gc_wr_pgs: 994
gc_rd_pgs: 994
gc_execs: 200
gc_erases: 800
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1000
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 200
vic_pu_vpc_sum: 994
vic_pu_hist: 200 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
pool_snaps: 1
pool_lines_sum: 249
pool_vpc_sum: 677620
pool_cnt_mismatch: 0
pool_hist: 122 10 5 3 3 4 2 8 9 7 8 4 11 22 22 9
vic_pu_zero_n: 99
pool_zero_n: 60
runnerup_n: 200
runnerup_zero_n: 97
runnerup_vpc_hist: 200 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 80536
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
dbg_die_spread: ahead 4/4 max_ms 80537 p2_ms 80536 mean_ms 80535 hot p0/c1/l0
dbg_resgate: calls 452 iters 48 iters_max 2 ms_total 0 ms_max 0
pu: p_open=4 p_active=4 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~127 pool generations at p_open=4) barrier_seals=0
pu_opens: 452
pu_route: calls 3695462 bound_hits 3695010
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
pu_seals_natural: 448
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=21 pgs total 3695462 meta 2288491 data 1406971
tag_hist: 0:16001 1:1489687 2:798804 221:676540 251:714398 255:32
seal_ntags_hist: 345 66 37 0 0 0 0 0 0
gcseal_ntags_hist: 0 0 0 0 0 0 0 0 0
seal_idle_hist: 448 0 0 0 0 0 0 0
gc_copy_src: host 994 gc 0
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 17 demotions 13 handover_inherit_pgs 35214
open_pus: 1:4930:15 2:2458:0 221:4307:4 256:6583:45
tag_tiers: 0:263:0:13285 1:27133:1:16 2:13861:1:1 221:11899:1:5 251:12350:1:46 255:27:0:30416
pool_now: 42 11 6 4 20 15 10 11 10 8 9 22 28 25 16 11
part 0 pu: open 4 parked 0 active 4 sealed 248 free 3 | tags_touched 5 pu_per_tag_x100 9040 max 170
part 0: free_lines 3 (min 1) victim 248 full 0 write_credits 5347
busy_ns ch0: 89285487112
busy_ns ch1: 89286054112
busy_ns ch2: 89282697112
busy_ns ch3: 89283081112
