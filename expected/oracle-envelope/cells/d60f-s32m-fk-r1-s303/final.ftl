host_wr_pgs: 259222601
gc_wr_pgs: 77328688
gc_rd_pgs: 77328688
gc_execs: 38962
gc_erases: 155848
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1298
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 38962
vic_pu_vpc_sum: 77328688
vic_pu_hist: 17903 694 834 1072 1509 2010 2623 3143 3803 3584 1787 0 0 0 0 0
pool_snaps: 39
pool_lines_sum: 57392
pool_vpc_sum: 329748609
pool_cnt_mismatch: 0
pool_hist: 11264 441 368 427 447 496 556 608 620 763 2253 3298 3019 2573 2182 28077
vic_pu_zero_n: 13863
pool_zero_n: 3859
runnerup_n: 38962
runnerup_zero_n: 9789
runnerup_vpc_hist: 16318 279 258 297 475 690 1192 2101 4411 7441 5500 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 7913277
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
dbg_die_spread: ahead 4/4 max_ms 7913278 p2_ms 7913173 mean_ms 7913107 hot p0/c3/l0
dbg_resgate: calls 31586 iters 2709 iters_max 6 ms_total 0 ms_max 0
pu: p_open=6 p_active=6 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~85 pool generations at p_open=6) barrier_seals=0
pu_opens: 31586
pu_route: calls 259222601 bound_hits 259191015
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
pu_seals_natural: 41001
pu_seals_early: 2
pu_seals_safety: 0
pu_seals_stale: 2
pad_pgs: 8
forfeit_pgs: 15168
dctag: w=24 pgs total 259222601 meta 129590471 data 129632130
tag_hist: 1:43193108 2:43194494 3:43202869 4:43205527 5:43208234 6:43218369
seal_ntags_hist: 29283 1830 468 1 0 0 0 0 0
gcseal_ntags_hist: 331 1887 5485 1718 0 0 0 0 0
seal_idle_hist: 31580 0 0 0 0 0 0 2
gc_copy_src: host 39675290 gc 37653398
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 1463 demotions 1458 handover_inherit_pgs 5934157
open_pus: 1:1705:5086 6:4422:0 3:6121:2228485 2:473:1155273
tag_tiers: 1:2993:1:5087 2:3:1:1155274 3:3:1:2228486 4:3:1:4328102 5:3:0:13424003 6:62546:1:1
pool_now: 2 0 0 0 0 0 0 0 2 12 55 164 116 105 81 1028
part 0 pu: open 4 parked 0 active 4 sealed 1565 free 2 | tags_touched 7 pu_per_tag_x100 451228 max 5128
part 0: free_lines 2 (min 0) victim 1565 full 476 write_credits 6420
busy_ns ch0: 8330642187064
busy_ns ch1: 8330767814064
busy_ns ch2: 8330890468064
busy_ns ch3: 8330995530064
