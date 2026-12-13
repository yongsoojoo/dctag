host_wr_pgs: 29574510
gc_wr_pgs: 3059812
gc_rd_pgs: 3059812
gc_execs: 1933
gc_erases: 7732
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1103
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 1933
vic_pu_vpc_sum: 3059812
vic_pu_hist: 374 87 488 207 508 134 135 0 0 0 0 0 0 0 0 0
pool_snaps: 2
pool_lines_sum: 1193
pool_vpc_sum: 4830185
pool_cnt_mismatch: 0
pool_hist: 262 5 38 6 82 61 93 76 84 85 40 26 10 61 16 248
vic_pu_zero_n: 315
pool_zero_n: 239
runnerup_n: 1933
runnerup_zero_n: 286
runnerup_vpc_hist: 322 25 436 198 618 129 205 0 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 746139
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
dbg_die_spread: ahead 4/4 max_ms 746140 p2_ms 746135 mean_ms 746131 hot p0/c3/l0
dbg_resgate: calls 3605 iters 40 iters_max 3 ms_total 0 ms_max 0
pu: p_open=9 p_active=9 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~56 pool generations at p_open=9) barrier_seals=0
pu_opens: 3605
pu_route: calls 29574510 bound_hits 29570905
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
pu_seals_natural: 3974
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 29574510 meta 22613 data 29551897
tag_hist: 0:33397 1:19335 2:3277 3:1 45:2730 172:25858109 185:316 206:3657313 255:32
seal_ntags_hist: 3597 1 3 1 0 0 0 0 0
gcseal_ntags_hist: 232 138 0 2 0 0 0 0 0
seal_idle_hist: 3602 0 0 0 0 0 0 0
gc_copy_src: host 2728045 gc 331767
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 2 demotions 0 handover_inherit_pgs 0
open_pus: 206:1130:2001 172:7580:0 256:584:13958
tag_tiers: 0:3:0:29545054 1:32:0:13959 2:3:0:337968 3:1:0:29544716 45:3:0:18642 172:61788:1:1 185:3:0:33760 206:3712:1:2002 255:3:0:29578455
pool_now: 0 0 0 0 0 0 34 75 78 84 48 45 27 26 14 154
part 0 pu: open 3 parked 0 active 3 sealed 585 free 3 | tags_touched 3 pu_per_tag_x100 120166 max 3150
part 0: free_lines 3 (min 0) victim 585 full 1456 write_credits 3501
busy_ns ch0: 793946813064
busy_ns ch1: 793951031064
busy_ns ch2: 793958545064
busy_ns ch3: 793964046064
