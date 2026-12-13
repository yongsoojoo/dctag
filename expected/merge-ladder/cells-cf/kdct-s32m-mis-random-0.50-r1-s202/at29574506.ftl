host_wr_pgs: 29574510
gc_wr_pgs: 2873459
gc_rd_pgs: 2873459
gc_execs: 1913
gc_erases: 7652
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1097
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 1913
vic_pu_vpc_sum: 2873459
vic_pu_hist: 346 235 551 234 169 237 130 11 0 0 0 0 0 0 0 0
pool_snaps: 2
pool_lines_sum: 2124
pool_vpc_sum: 12512344
pool_cnt_mismatch: 0
pool_hist: 240 32 26 59 93 48 35 43 53 64 77 78 50 47 34 1145
vic_pu_zero_n: 232
pool_zero_n: 189
runnerup_n: 1913
runnerup_zero_n: 210
runnerup_vpc_hist: 297 148 576 287 144 264 176 21 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 741279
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
dbg_die_spread: ahead 4/4 max_ms 741280 p2_ms 741278 mean_ms 741273 hot p0/c2/l0
dbg_resgate: calls 3608 iters 435 iters_max 4 ms_total 0 ms_max 0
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
pu_seals_natural: 3949
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 29574510 meta 22613 data 29551897
tag_hist: 0:33397 1:19335 2:3277 3:1 11:3703096 26:3693486 32:3685836 45:3166 70:3670452 163:3683121 172:3698650 185:466 206:3686137 208:3694058 255:32
seal_ntags_hist: 3591 1 2 4 1 0 0 0 0
gcseal_ntags_hist: 0 13 143 191 3 0 0 0 0
seal_idle_hist: 3599 0 0 0 0 0 0 0
gc_copy_src: host 2504523 gc 368936
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 8 demotions 0 handover_inherit_pgs 0
open_pus: 206:4774:64 11:4183:384 163:1958:192 172:606:320 208:3261:0 256:6488:13960 70:5359:471 32:3888:557 26:3401:256
tag_tiers: 0:3:0:29545035 1:32:0:13961 2:3:0:337972 3:1:0:29544697 11:9017:1:385 26:9041:1:257 32:9194:1:558 45:3:0:18642 70:7793:1:472 163:8049:1:193 172:9280:1:321 185:3:0:413276 206:5555:1:65 208:7572:1:1 255:3:0:29578436
pool_now: 0 0 0 0 0 0 0 46 81 82 93 63 67 38 23 568
part 0 pu: open 9 parked 0 active 9 sealed 1061 free 2 | tags_touched 9 pu_per_tag_x100 40088 max 451
part 0: free_lines 2 (min 0) victim 1061 full 975 write_credits 3997
busy_ns ch0: 789089090064
busy_ns ch1: 789090928064
busy_ns ch2: 789103756064
busy_ns ch3: 789101557064
