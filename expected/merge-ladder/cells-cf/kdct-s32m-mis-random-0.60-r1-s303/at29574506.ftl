host_wr_pgs: 29574510
gc_wr_pgs: 3731335
gc_rd_pgs: 3731335
gc_execs: 2017
gc_erases: 8068
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1126
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 2017
vic_pu_vpc_sum: 3731335
vic_pu_hist: 295 128 349 377 297 236 282 53 0 0 0 0 0 0 0 0
pool_snaps: 2
pool_lines_sum: 2158
pool_vpc_sum: 12792858
pool_cnt_mismatch: 0
pool_hist: 226 39 11 29 81 78 71 55 82 73 68 56 39 48 22 1180
vic_pu_zero_n: 229
pool_zero_n: 193
runnerup_n: 2017
runnerup_zero_n: 212
runnerup_vpc_hist: 276 91 295 378 332 236 307 102 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 763682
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
dbg_die_spread: ahead 4/4 max_ms 763683 p2_ms 763681 mean_ms 763677 hot p0/c3/l0
dbg_resgate: calls 3608 iters 477 iters_max 4 ms_total 0 ms_max 0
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
pu_seals_natural: 4053
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 29574510 meta 22613 data 29551897
tag_hist: 0:33397 1:19335 2:3277 3:1 11:3692366 26:3695319 32:3690813 45:2615 70:3672041 163:3701011 172:3712477 185:582 206:3660300 208:3690944 255:32
seal_ntags_hist: 3591 1 2 4 1 0 0 0 0
gcseal_ntags_hist: 0 18 210 223 3 0 0 0 0
seal_idle_hist: 3599 0 0 0 0 0 0 0
gc_copy_src: host 3164077 gc 567258
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 8 demotions 0 handover_inherit_pgs 0
open_pus: 208:1041:256 172:6878:535 163:3185:0 32:1566:64 256:2511:13959 26:6057:192 70:6851:471 206:3804:769 11:2025:2231
tag_tiers: 0:3:0:29545139 1:32:0:13960 2:3:0:337975 3:1:0:29544801 11:7976:1:2232 26:9555:1:193 32:9453:1:65 45:3:0:18642 70:7626:1:472 163:7570:1:1 172:7510:1:536 185:3:0:810424 206:7380:1:770 208:8429:1:257 255:3:0:29578540
pool_now: 0 0 0 0 0 0 0 35 91 94 86 79 45 38 26 620
part 0 pu: open 9 parked 0 active 9 sealed 1114 free 2 | tags_touched 9 pu_per_tag_x100 40088 max 452
part 0: free_lines 2 (min 0) victim 1114 full 922 write_credits 397
busy_ns ch0: 811500330064
busy_ns ch1: 811504499064
busy_ns ch2: 811492238064
busy_ns ch3: 811506650064
