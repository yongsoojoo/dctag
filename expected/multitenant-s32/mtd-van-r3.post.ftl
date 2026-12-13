host_wr_pgs: 315763843
gc_wr_pgs: 17722137
gc_rd_pgs: 17722137
gc_execs: 38585
gc_erases: 154340
gc_stall_ns: 0
dsm_trim_pgs: 301383452
waf_x1000: 1056
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 38585
vic_pu_vpc_sum: 17722137
vic_pu_hist: 31636 650 671 894 1197 1407 929 1201 0 0 0 0 0 0 0 0
pool_snaps: 38
pool_lines_sum: 62574
pool_vpc_sum: 320278859
pool_cnt_mismatch: 0
pool_hist: 10718 372 447 577 995 1285 1248 6282 4760 2679 2692 2508 2236 2297 2123 21355
vic_pu_zero_n: 14795
pool_zero_n: 1297
runnerup_n: 38585
runnerup_zero_n: 13972
runnerup_vpc_hist: 31358 666 694 916 1250 1459 972 1270 0 0 0 0 0 0 0 0
dbg_gate_breaks: 37796118542
dbg_gate_stall_max_ms: 1457
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 7038078
dbg_disp_dbs_max_ms: 26
dbg_disp_gap_max_ms: 4
dbg_admin_cmds: 52
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 1735
dbg_chmodel_walk_max: 2759
dbg_rawgate_breaks: 0
dbg_rawgate_stall_max_ms: 0
dbg_wqgate_breaks: 0
dbg_wq_inflight_max: 4040
dbg_enq_drops: 0
dbg_sojourn_max_ms: 1510
dbg_sojourn_ge10s: 0
dbg_sojourn_ge20s: 0
dbg_firstvio_latched: 0
dbg_die_spread: ahead 0/4 max_ms 0 p2_ms 0 mean_ms 0 hot p0/c0/l0
dbg_resgate: calls 38471 iters 0 iters_max 0 ms_total 0 ms_max 0
pu: p_open=8 p_active=8 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~63 pool generations at p_open=8) barrier_seals=0
pu_opens: 38471
pu_route: calls 315763843 bound_hits 315725372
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
pu_seals_natural: 40629
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 315763843 meta 0 data 315763843
tag_hist: 0:315763811 255:32
seal_ntags_hist: 38469 1 0 0 0 0 0 0 0
gcseal_ntags_hist: 2159 0 0 0 0 0 0 0 0
seal_idle_hist: 38470 0 0 0 0 0 0 0
gc_copy_src: host 14006996 gc 3715141
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 0 demotions 0 handover_inherit_pgs 0
open_pus: 256:2083:0
tag_tiers: 0:65536:0:1 255:3:0:315804441
pool_now: 75 5 4 6 16 16 12 100 134 81 64 59 66 44 53 722
part 0 pu: open 1 parked 0 active 1 sealed 1457 free 2 | tags_touched 1 pu_per_tag_x100 3847100 max 38471
part 0: free_lines 2 (min 1) victim 1457 full 587 write_credits 5059
busy_ns ch0: 8650026186576
busy_ns ch1: 8650028727160
busy_ns ch2: 8649989755504
busy_ns ch3: 8649912890768
