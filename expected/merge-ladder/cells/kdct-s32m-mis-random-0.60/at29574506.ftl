host_wr_pgs: 29574510
gc_wr_pgs: 3749853
gc_rd_pgs: 3749853
gc_execs: 2019
gc_erases: 8076
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1126
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 2019
vic_pu_vpc_sum: 3749853
vic_pu_hist: 290 138 314 423 241 292 274 47 0 0 0 0 0 0 0 0
pool_snaps: 2
pool_lines_sum: 2175
pool_vpc_sum: 12925194
pool_cnt_mismatch: 0
pool_hist: 227 39 8 30 77 87 76 59 72 74 76 46 37 41 24 1202
vic_pu_zero_n: 226
pool_zero_n: 194
runnerup_n: 2019
runnerup_zero_n: 210
runnerup_vpc_hist: 271 103 257 439 276 263 333 77 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 764163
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
dbg_die_spread: ahead 4/4 max_ms 764164 p2_ms 764159 mean_ms 764158 hot p0/c1/l0
dbg_resgate: calls 3607 iters 480 iters_max 4 ms_total 0 ms_max 0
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
pu_seals_natural: 4054
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 29574510 meta 22613 data 29551897
tag_hist: 0:33397 1:19335 2:3277 3:1 11:3694043 26:3696239 32:3690740 45:2664 70:3671334 163:3692282 172:3713636 185:582 206:3662617 208:3694331 255:32
seal_ntags_hist: 3590 1 2 4 1 0 0 0 0
gcseal_ntags_hist: 0 16 230 207 3 0 0 0 0
seal_idle_hist: 3598 0 0 0 0 0 0 0
gc_copy_src: host 3174092 gc 575761
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 8 demotions 0 handover_inherit_pgs 0
open_pus: 70:6139:471 11:4428:2231 208:4492:256 32:1493:64 163:2669:0 256:3314:13958 172:7973:535 26:5497:192 206:6121:769
tag_tiers: 0:3:0:29545140 1:32:0:13959 2:3:0:337972 3:1:0:29544802 11:8128:1:2232 26:9540:1:193 32:9442:1:65 45:3:0:18640 70:7569:1:472 163:7360:1:1 172:7582:1:536 185:3:0:810422 206:7384:1:770 208:8495:1:257 255:3:0:29578541
pool_now: 0 0 0 0 0 0 0 40 100 80 88 78 46 24 22 634
part 0 pu: open 9 parked 0 active 9 sealed 1112 free 3 | tags_touched 9 pu_per_tag_x100 40077 max 452
part 0: free_lines 3 (min 0) victim 1112 full 923 write_credits 1054
busy_ns ch0: 811982942064
busy_ns ch1: 811987321064
busy_ns ch2: 811977783064
busy_ns ch3: 811978789064
