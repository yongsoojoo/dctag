host_wr_pgs: 92693090
gc_wr_pgs: 45
gc_rd_pgs: 45
gc_execs: 9249
gc_erases: 36996
gc_stall_ns: 0
dsm_trim_pgs: 80288954
waf_x1000: 1000
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 9249
vic_pu_vpc_sum: 45
vic_pu_hist: 9249 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
pool_snaps: 10
pool_lines_sum: 18178
pool_vpc_sum: 44332523
pool_cnt_mismatch: 0
pool_hist: 10041 288 274 359 413 452 457 564 445 431 366 451 335 304 325 2673
vic_pu_zero_n: 9205
pool_zero_n: 8350
runnerup_n: 9249
runnerup_zero_n: 9204
runnerup_vpc_hist: 9249 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 2103714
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
dbg_die_spread: ahead 4/4 max_ms 2103715 p2_ms 2103714 mean_ms 2103713 hot p0/c0/l0
dbg_resgate: calls 11294 iters 0 iters_max 0 ms_total 0 ms_max 0
pu: p_open=3 p_active=3 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~170 pool generations at p_open=3) barrier_seals=0
pu_opens: 11294
pu_route: calls 92693090 bound_hits 92681796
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
pu_seals_natural: 11292
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 92693090 meta 51607 data 92641483
tag_hist: 0:32877 1:45133 2:6474 4:92608574 255:32
seal_ntags_hist: 11284 7 1 0 0 0 0 0 0
gcseal_ntags_hist: 0 0 0 0 0 0 0 0 0
seal_idle_hist: 11292 0 0 0 0 0 0 0
gc_copy_src: host 45 gc 0
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 1 demotions 0 handover_inherit_pgs 0
open_pus: 256:1806:21302 4:6548:0
tag_tiers: 0:3:0:92671471 1:22:0:21303 2:3:0:716622 4:65516:1:1 255:3:0:92704352
pool_now: 159 29 35 42 60 83 58 123 73 47 34 48 36 35 39 678
part 0 pu: open 2 parked 0 active 2 sealed 1579 free 2 | tags_touched 2 pu_per_tag_x100 564700 max 11282
part 0: free_lines 2 (min 1) victim 1579 full 464 write_credits 8017
busy_ns ch0: 2253166159064
busy_ns ch1: 2253165114064
busy_ns ch2: 2253164048064
busy_ns ch3: 2253162772064
