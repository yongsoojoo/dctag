host_wr_pgs: 29574510
gc_wr_pgs: 4371971
gc_rd_pgs: 4371971
gc_execs: 2094
gc_erases: 8376
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1147
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 2094
vic_pu_vpc_sum: 4371971
vic_pu_hist: 255 49 144 476 471 337 271 91 0 0 0 0 0 0 0 0
pool_snaps: 3
pool_lines_sum: 3640
pool_vpc_sum: 23532273
pool_cnt_mismatch: 0
pool_hist: 218 34 26 10 26 89 126 164 186 142 146 107 81 47 49 2189
vic_pu_zero_n: 201
pool_zero_n: 189
runnerup_n: 2094
runnerup_zero_n: 199
runnerup_vpc_hist: 252 45 99 407 542 347 266 136 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 780419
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
dbg_die_spread: ahead 4/4 max_ms 780420 p2_ms 780418 mean_ms 780410 hot p0/c2/l0
dbg_resgate: calls 3607 iters 521 iters_max 4 ms_total 0 ms_max 0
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
pu_seals_natural: 4130
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 29574510 meta 22613 data 29551897
tag_hist: 0:33397 1:19335 2:3277 3:1 11:3714325 26:3684649 32:3681399 45:3126 70:3673021 163:3699356 172:3695636 185:468 206:3686141 208:3680347 255:32
seal_ntags_hist: 3590 1 2 3 2 0 0 0 0
gcseal_ntags_hist: 1 20 300 209 2 0 0 0 0
seal_idle_hist: 3598 0 0 0 0 0 0 0
gc_copy_src: host 3696914 gc 675057
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 8 demotions 0 handover_inherit_pgs 0
open_pus: 172:6920:384 206:5250:320 26:3272:1617 163:1441:256 70:7389:128 208:6746:535 256:2793:13959 11:7619:0 32:696:64
tag_tiers: 0:3:0:29545216 1:32:0:13960 2:3:0:337975 3:1:0:29544878 11:8006:1:1 26:8788:1:1618 32:8541:1:65 45:3:0:18641 70:7652:1:129 163:7855:1:257 172:8680:1:385 185:3:0:344086 206:9098:1:321 208:6880:1:536 255:3:0:29578617
pool_now: 0 0 0 0 0 0 1 64 100 81 68 54 41 34 33 758
part 0 pu: open 9 parked 0 active 9 sealed 1234 free 2 | tags_touched 9 pu_per_tag_x100 40077 max 452
part 0: free_lines 2 (min 0) victim 1234 full 802 write_credits 64
busy_ns ch0: 828224828064
busy_ns ch1: 828225625064
busy_ns ch2: 828243300064
busy_ns ch3: 828241148064
