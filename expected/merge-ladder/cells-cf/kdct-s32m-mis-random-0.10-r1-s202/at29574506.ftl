host_wr_pgs: 29574510
gc_wr_pgs: 275899
gc_rd_pgs: 275899
gc_execs: 1597
gc_erases: 6388
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1009
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 1597
vic_pu_vpc_sum: 275899
vic_pu_hist: 1587 10 0 0 0 0 0 0 0 0 0 0 0 0 0 0
pool_snaps: 2
pool_lines_sum: 1527
pool_vpc_sum: 7736322
pool_cnt_mismatch: 0
pool_hist: 446 57 18 11 15 8 11 19 11 14 10 5 11 22 133 736
vic_pu_zero_n: 365
pool_zero_n: 213
runnerup_n: 1597
runnerup_zero_n: 259
runnerup_vpc_hist: 1568 29 0 0 0 0 0 0 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 673437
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
dbg_die_spread: ahead 4/4 max_ms 673438 p2_ms 673437 mean_ms 673436 hot p0/c0/l0
dbg_resgate: calls 3608 iters 304 iters_max 3 ms_total 0 ms_max 0
pu: p_open=9 p_active=9 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~56 pool generations at p_open=9) barrier_seals=0
pu_opens: 3608
pu_route: calls 29574510 bound_hits 29570902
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
pu_seals_natural: 3632
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 29574510 meta 22613 data 29551897
tag_hist: 0:33397 1:19335 2:3277 3:1 11:3687647 26:3694696 32:3700916 45:2923 70:3693253 163:3683624 172:3703502 185:346 206:3660140 208:3691421 255:32
seal_ntags_hist: 3591 1 2 4 1 0 0 0 0
gcseal_ntags_hist: 0 0 0 31 2 0 0 0 0
seal_idle_hist: 3599 0 0 0 0 0 0 0
gc_copy_src: host 275541 gc 358
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 8 demotions 0 handover_inherit_pgs 0
open_pus: 70:4480:384 26:4471:256 208:2300:0 32:4183:743 172:6237:320 163:1646:192 206:4103:2423 256:869:13957 11:5629:64
tag_tiers: 0:3:0:29544718 1:32:0:13958 2:3:0:337949 3:1:0:29544380 11:8903:1:65 26:9089:1:257 32:9979:1:744 45:3:0:18639 70:8076:1:385 163:8348:1:193 172:9019:1:321 185:3:0:188555 206:3972:1:2424 208:8114:1:1 255:3:0:29578119
pool_now: 1 67 19 13 21 11 13 12 13 16 15 15 13 21 121 422
part 0 pu: open 9 parked 0 active 9 sealed 793 free 3 | tags_touched 9 pu_per_tag_x100 40088 max 451
part 0: free_lines 3 (min 0) victim 793 full 1242 write_credits 100
busy_ns ch0: 721261424064
busy_ns ch1: 721261147064
busy_ns ch2: 721260778064
busy_ns ch3: 721254061064
