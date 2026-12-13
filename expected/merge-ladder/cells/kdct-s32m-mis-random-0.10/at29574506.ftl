host_wr_pgs: 29574510
gc_wr_pgs: 273253
gc_rd_pgs: 273253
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
vic_pu_vpc_sum: 273253
vic_pu_hist: 1591 6 0 0 0 0 0 0 0 0 0 0 0 0 0 0
pool_snaps: 2
pool_lines_sum: 1523
pool_vpc_sum: 7702237
pool_cnt_mismatch: 0
pool_hist: 445 58 22 10 10 10 10 21 10 11 13 11 7 11 145 729
vic_pu_zero_n: 374
pool_zero_n: 210
runnerup_n: 1597
runnerup_zero_n: 256
runnerup_vpc_hist: 1585 12 0 0 0 0 0 0 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 673372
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
dbg_die_spread: ahead 4/4 max_ms 673373 p2_ms 673369 mean_ms 673368 hot p0/c0/l0
dbg_resgate: calls 3608 iters 355 iters_max 3 ms_total 0 ms_max 0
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
tag_hist: 0:33397 1:19335 2:3277 3:1 11:3687726 26:3695217 32:3701983 45:2924 70:3691431 163:3682224 172:3702977 185:346 206:3661101 208:3692539 255:32
seal_ntags_hist: 3591 1 2 4 1 0 0 0 0
gcseal_ntags_hist: 0 0 0 31 2 0 0 0 0
seal_idle_hist: 3599 0 0 0 0 0 0 0
gc_copy_src: host 273253 gc 0
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 8 demotions 0 handover_inherit_pgs 0
open_pus: 26:4928:256 172:5712:320 208:3473:0 32:5250:743 70:1406:384 11:5641:64 206:5064:2423 163:1572:192 256:872:13958
tag_tiers: 0:3:0:29544718 1:32:0:13959 2:3:0:337948 3:1:0:29544380 11:8837:1:65 26:9099:1:257 32:9940:1:744 45:3:0:18640 70:8063:1:385 163:8554:1:193 172:8980:1:321 185:3:0:188556 206:3940:1:2424 208:8086:1:1 255:3:0:29578119
pool_now: 1 66 20 15 17 13 16 9 16 13 17 14 8 16 131 420
part 0 pu: open 9 parked 0 active 9 sealed 792 free 3 | tags_touched 9 pu_per_tag_x100 40088 max 451
part 0: free_lines 3 (min 0) victim 792 full 1243 write_credits 4497
busy_ns ch0: 721196792064
busy_ns ch1: 721192193064
busy_ns ch2: 721188764064
busy_ns ch3: 721189230064
