host_wr_pgs: 29574510
gc_wr_pgs: 2009922
gc_rd_pgs: 2009922
gc_execs: 1807
gc_erases: 7228
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1067
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 1807
vic_pu_vpc_sum: 2009922
vic_pu_hist: 402 524 412 174 209 86 0 0 0 0 0 0 0 0 0 0
pool_snaps: 2
pool_lines_sum: 1982
pool_vpc_sum: 11377179
pool_cnt_mismatch: 0
pool_hist: 251 33 63 104 40 35 27 12 30 47 56 94 65 55 53 1017
vic_pu_zero_n: 252
pool_zero_n: 199
runnerup_n: 1807
runnerup_zero_n: 220
runnerup_vpc_hist: 320 421 529 161 220 156 0 0 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 718727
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
dbg_die_spread: ahead 4/4 max_ms 718728 p2_ms 718727 mean_ms 718724 hot p0/c0/l0
dbg_resgate: calls 3607 iters 437 iters_max 3 ms_total 0 ms_max 0
pu: p_open=9 p_active=9 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~56 pool generations at p_open=9) barrier_seals=0
pu_opens: 3607
pu_route: calls 29574510 bound_hits 29570903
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
pu_seals_natural: 3842
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 29574510 meta 22613 data 29551897
tag_hist: 0:33397 1:19335 2:3277 3:1 11:3684638 26:3696479 32:3690348 45:3028 70:3684804 163:3679066 172:3697651 185:439 206:3674656 208:3707359 255:32
seal_ntags_hist: 3590 1 2 3 2 0 0 0 0
gcseal_ntags_hist: 0 4 54 184 2 0 0 0 0
seal_idle_hist: 3598 0 0 0 0 0 0 0
gc_copy_src: host 1818626 gc 191296
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 8 demotions 0 handover_inherit_pgs 0
open_pus: 32:7957:833 163:6704:0 26:6878:256 208:1516:977 206:1121:1361 256:4583:13957 11:2719:384 70:3782:471 172:6866:64
tag_tiers: 0:3:0:29544928 1:32:0:13958 2:3:0:337960 3:1:0:29544590 11:8237:1:385 26:9658:1:257 32:9317:1:834 45:3:0:18640 70:8317:1:472 163:7869:1:1 172:8307:1:65 185:3:0:338735 206:6022:1:1362 208:7772:1:978 255:3:0:29578329
pool_now: 0 0 0 0 0 4 34 39 47 69 76 80 85 42 17 499
part 0 pu: open 9 parked 0 active 9 sealed 992 free 3 | tags_touched 9 pu_per_tag_x100 40077 max 452
part 0: free_lines 3 (min 0) victim 992 full 1043 write_credits 2594
busy_ns ch0: 766552020064
busy_ns ch1: 766544564064
busy_ns ch2: 766543862064
busy_ns ch3: 766550949064
