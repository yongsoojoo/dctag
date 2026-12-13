host_wr_pgs: 29574510
gc_wr_pgs: 2965461
gc_rd_pgs: 2965461
gc_execs: 1924
gc_erases: 7696
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1100
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 1924
vic_pu_vpc_sum: 2965461
vic_pu_hist: 331 223 544 254 178 218 164 12 0 0 0 0 0 0 0 0
pool_snaps: 2
pool_lines_sum: 2110
pool_vpc_sum: 12397235
pool_cnt_mismatch: 0
pool_hist: 237 30 30 58 98 47 44 38 52 55 83 66 59 44 40 1129
vic_pu_zero_n: 232
pool_zero_n: 193
runnerup_n: 1924
runnerup_zero_n: 215
runnerup_vpc_hist: 287 159 556 281 177 223 218 23 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 743685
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
dbg_die_spread: ahead 4/4 max_ms 743686 p2_ms 743676 mean_ms 743674 hot p0/c3/l0
dbg_resgate: calls 3608 iters 453 iters_max 4 ms_total 0 ms_max 0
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
pu_seals_natural: 3960
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 29574510 meta 22613 data 29551897
tag_hist: 0:33397 1:19335 2:3277 3:1 11:3704972 26:3692149 32:3688286 45:3155 70:3668920 163:3682614 172:3698956 185:464 206:3685621 208:3693331 255:32
seal_ntags_hist: 3591 1 2 4 1 0 0 0 0
gcseal_ntags_hist: 0 10 134 215 2 0 0 0 0
seal_idle_hist: 3599 0 0 0 0 0 0 0
gc_copy_src: host 2555267 gc 410194
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 8 demotions 0 handover_inherit_pgs 0
open_pus: 11:6798:384 172:784:320 206:4258:64 256:5648:13961 70:4005:471 32:6402:557 163:1451:192 208:2598:0 26:1974:256
tag_tiers: 0:3:0:29545046 1:32:0:13962 2:3:0:337972 3:1:0:29544708 11:8940:1:385 26:9224:1:257 32:9460:1:558 45:3:0:18644 70:7752:1:472 163:7827:1:193 172:9040:1:321 185:3:0:413276 206:5678:1:65 208:7576:1:1 255:3:0:29578447
pool_now: 0 0 0 0 0 0 0 42 85 77 96 73 67 32 18 577
part 0 pu: open 9 parked 0 active 9 sealed 1067 free 2 | tags_touched 9 pu_per_tag_x100 40088 max 451
part 0: free_lines 2 (min 0) victim 1067 full 969 write_credits 937
busy_ns ch0: 791499472064
busy_ns ch1: 791492628064
busy_ns ch2: 791488728064
busy_ns ch3: 791509329064
