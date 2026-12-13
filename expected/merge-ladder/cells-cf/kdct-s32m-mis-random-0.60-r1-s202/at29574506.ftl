host_wr_pgs: 29574510
gc_wr_pgs: 3737322
gc_rd_pgs: 3737322
gc_execs: 2018
gc_erases: 8072
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1126
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 2018
vic_pu_vpc_sum: 3737322
vic_pu_hist: 291 137 350 404 224 273 265 74 0 0 0 0 0 0 0 0
pool_snaps: 2
pool_lines_sum: 2145
pool_vpc_sum: 12684697
pool_cnt_mismatch: 0
pool_hist: 229 37 10 28 72 91 66 69 78 75 63 47 45 43 23 1169
vic_pu_zero_n: 224
pool_zero_n: 195
runnerup_n: 2018
runnerup_zero_n: 211
runnerup_vpc_hist: 275 91 269 457 268 231 315 112 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 763845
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
dbg_die_spread: ahead 4/4 max_ms 763846 p2_ms 763833 mean_ms 763834 hot p0/c3/l0
dbg_resgate: calls 3608 iters 505 iters_max 4 ms_total 0 ms_max 0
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
pu_seals_natural: 4054
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 29574510 meta 22613 data 29551897
tag_hist: 0:33397 1:19335 2:3277 3:1 11:3696799 26:3694629 32:3687010 45:2633 70:3669694 163:3699333 172:3716279 185:582 206:3660473 208:3691036 255:32
seal_ntags_hist: 3591 1 2 4 1 0 0 0 0
gcseal_ntags_hist: 0 17 221 215 2 0 0 0 0
seal_idle_hist: 3599 0 0 0 0 0 0 0
gc_copy_src: host 3157232 gc 580090
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 8 demotions 0 handover_inherit_pgs 0
open_pus: 32:5971:64 26:3863:192 172:2536:535 256:3348:13959 70:4495:471 206:3977:769 163:1472:0 11:6991:2231 208:1265:256
tag_tiers: 0:3:0:29545140 1:32:0:13960 2:3:0:337975 3:1:0:29544802 11:8206:1:2232 26:9761:1:193 32:9293:1:65 45:3:0:18642 70:7725:1:472 163:7305:1:1 172:7532:1:536 185:3:0:810427 206:7372:1:770 208:8306:1:257 255:3:0:29578541
pool_now: 0 0 0 0 0 0 0 41 93 89 73 91 42 34 19 623
part 0 pu: open 9 parked 0 active 9 sealed 1105 free 2 | tags_touched 9 pu_per_tag_x100 40088 max 453
part 0: free_lines 2 (min 0) victim 1105 full 931 write_credits 542
busy_ns ch0: 811657066064
busy_ns ch1: 811647058064
busy_ns ch2: 811656475064
busy_ns ch3: 811669317064
