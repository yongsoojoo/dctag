host_wr_pgs: 29574510
gc_wr_pgs: 4456218
gc_rd_pgs: 4456218
gc_execs: 2106
gc_erases: 8424
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1150
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 2106
vic_pu_vpc_sum: 4456218
vic_pu_hist: 258 55 117 463 471 351 294 97 0 0 0 0 0 0 0 0
pool_snaps: 3
pool_lines_sum: 3637
pool_vpc_sum: 23514339
pool_cnt_mismatch: 0
pool_hist: 217 38 21 14 25 84 132 172 152 166 139 106 81 60 45 2185
vic_pu_zero_n: 207
pool_zero_n: 188
runnerup_n: 2106
runnerup_zero_n: 204
runnerup_vpc_hist: 252 53 89 385 520 381 300 126 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 782621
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
dbg_die_spread: ahead 4/4 max_ms 782622 p2_ms 782621 mean_ms 782615 hot p0/c3/l0
dbg_resgate: calls 3609 iters 526 iters_max 4 ms_total 0 ms_max 0
pu: p_open=9 p_active=9 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~56 pool generations at p_open=9) barrier_seals=0
pu_opens: 3609
pu_route: calls 29574510 bound_hits 29570901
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
pu_seals_natural: 4142
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 29574510 meta 22613 data 29551897
tag_hist: 0:33397 1:19335 2:3277 3:1 11:3713807 26:3683897 32:3683416 45:3085 70:3676037 163:3699531 172:3697051 185:468 206:3682106 208:3679070 255:32
seal_ntags_hist: 3592 1 2 3 2 0 0 0 0
gcseal_ntags_hist: 1 25 287 228 1 0 0 0 0
seal_idle_hist: 3600 0 0 0 0 0 0 0
gc_copy_src: host 3723004 gc 733214
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 8 demotions 0 handover_inherit_pgs 0
open_pus: 208:5469:384 70:3404:64 163:1552:256 26:2407:1618 11:7214:0 206:1279:320 256:1481:13961 32:2777:192 172:127:615
tag_tiers: 0:3:0:29545228 1:32:0:13962 2:3:0:337976 3:1:0:29544890 11:8045:1:1 26:8786:1:1619 32:8807:1:193 45:3:0:18645 70:7409:1:65 163:7884:1:257 172:8814:1:616 185:3:0:344086 206:8936:1:321 208:6817:1:385 255:3:0:29578629
pool_now: 0 0 0 0 0 0 0 71 75 93 68 57 50 28 29 757
part 0 pu: open 9 parked 0 active 9 sealed 1228 free 2 | tags_touched 9 pu_per_tag_x100 40100 max 452
part 0: free_lines 2 (min 0) victim 1228 full 808 write_credits 890
busy_ns ch0: 830431701064
busy_ns ch1: 830432830064
busy_ns ch2: 830444894064
busy_ns ch3: 830445183064
