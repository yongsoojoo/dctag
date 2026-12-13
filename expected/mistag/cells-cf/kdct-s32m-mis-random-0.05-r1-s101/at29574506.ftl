host_wr_pgs: 29574510
gc_wr_pgs: 122222
gc_rd_pgs: 122222
gc_execs: 1580
gc_erases: 6320
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1004
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 1580
vic_pu_vpc_sum: 122222
vic_pu_hist: 1580 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
pool_snaps: 2
pool_lines_sum: 1438
pool_vpc_sum: 7003964
pool_cnt_mismatch: 0
pool_hist: 505 16 5 6 7 13 12 25 18 9 9 8 7 3 27 768
vic_pu_zero_n: 538
pool_zero_n: 229
runnerup_n: 1580
runnerup_zero_n: 331
runnerup_vpc_hist: 1580 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 669426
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
dbg_die_spread: ahead 4/4 max_ms 669427 p2_ms 669425 mean_ms 669425 hot p0/c0/l0
dbg_resgate: calls 3610 iters 380 iters_max 3 ms_total 0 ms_max 0
pu: p_open=9 p_active=9 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~56 pool generations at p_open=9) barrier_seals=0
pu_opens: 3610
pu_route: calls 29574510 bound_hits 29570900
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
pu_seals_natural: 3615
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 29574510 meta 22613 data 29551897
tag_hist: 0:33397 1:19335 2:3277 3:1 11:3693464 26:3689896 32:3697836 45:2710 70:3690028 163:3690923 172:3700697 185:366 206:3660847 208:3691701 255:32
seal_ntags_hist: 3593 1 2 4 1 0 0 0 0
gcseal_ntags_hist: 0 0 0 12 2 0 0 0 0
seal_idle_hist: 3601 0 0 0 0 0 0 0
gc_copy_src: host 122222 gc 0
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 8 demotions 0 handover_inherit_pgs 0
open_pus: 11:3219:64 163:1766:192 32:963:0 26:140:256 172:3072:320 256:742:13959 206:4682:2003 208:2788:128 70:130:384
tag_tiers: 0:3:0:29544701 1:32:0:13960 2:3:0:337951 3:1:0:29544363 11:9161:1:65 26:9701:1:257 32:9386:1:1 45:3:0:18642 70:8150:1:385 163:8172:1:193 172:8937:1:321 185:3:0:33760 206:3941:1:2004 208:8049:1:129 255:3:0:29578102
pool_now: 66 25 11 10 12 16 14 16 10 12 11 4 12 7 26 502
part 0 pu: open 9 parked 0 active 9 sealed 754 free 3 | tags_touched 9 pu_per_tag_x100 40111 max 451
part 0: free_lines 3 (min 0) victim 754 full 1281 write_credits 7186
busy_ns ch0: 717250401064
busy_ns ch1: 717247984064
busy_ns ch2: 717249104064
busy_ns ch3: 717248283064
