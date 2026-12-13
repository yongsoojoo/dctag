host_wr_pgs: 29574510
gc_wr_pgs: 2984997
gc_rd_pgs: 2984997
gc_execs: 1926
gc_erases: 7704
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1100
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 1926
vic_pu_vpc_sum: 2984997
vic_pu_hist: 331 235 541 260 144 219 155 41 0 0 0 0 0 0 0 0
pool_snaps: 2
pool_lines_sum: 2115
pool_vpc_sum: 12435354
pool_cnt_mismatch: 0
pool_hist: 240 27 32 60 93 49 37 42 49 58 81 83 47 47 32 1138
vic_pu_zero_n: 232
pool_zero_n: 192
runnerup_n: 1926
runnerup_zero_n: 215
runnerup_vpc_hist: 295 151 554 310 147 207 197 65 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 744189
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
dbg_die_spread: ahead 4/4 max_ms 744190 p2_ms 744190 mean_ms 744184 hot p0/c2/l0
dbg_resgate: calls 3607 iters 457 iters_max 4 ms_total 0 ms_max 0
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
pu_seals_natural: 3961
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 29574510 meta 22613 data 29551897
tag_hist: 0:33397 1:19335 2:3277 3:1 11:3703094 26:3694584 32:3687645 45:3127 70:3668609 163:3686491 172:3695458 185:465 206:3685245 208:3693750 255:32
seal_ntags_hist: 3590 1 2 4 1 0 0 0 0
gcseal_ntags_hist: 1 9 133 218 2 0 0 0 0
seal_idle_hist: 3598 0 0 0 0 0 0 0
gc_copy_src: host 2566992 gc 418005
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 8 demotions 0 handover_inherit_pgs 0
open_pus: 172:5558:320 32:5761:557 70:3580:471 11:4801:384 256:4996:13956 208:3828:0 163:5328:192 26:4456:256 206:3818:64
tag_tiers: 0:3:0:29545047 1:32:0:13957 2:3:0:337972 3:1:0:29544709 11:8791:1:385 26:9109:1:257 32:9231:1:558 45:3:0:18638 70:7850:1:472 163:8097:1:193 172:9355:1:321 185:3:0:413275 206:5559:1:65 208:7507:1:1 255:3:0:29578448
pool_now: 0 0 0 0 0 3 0 35 99 89 81 60 60 38 14 576
part 0 pu: open 9 parked 0 active 9 sealed 1055 free 3 | tags_touched 9 pu_per_tag_x100 40077 max 451
part 0: free_lines 3 (min 0) victim 1055 full 980 write_credits 3692
busy_ns ch0: 792002436064
busy_ns ch1: 792001829064
busy_ns ch2: 792013344064
busy_ns ch3: 792013251064
