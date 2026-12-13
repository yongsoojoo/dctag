host_wr_pgs: 29574510
gc_wr_pgs: 654996
gc_rd_pgs: 654996
gc_execs: 1642
gc_erases: 6568
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1022
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 1642
vic_pu_vpc_sum: 654996
vic_pu_hist: 1117 495 30 0 0 0 0 0 0 0 0 0 0 0 0 0
pool_snaps: 2
pool_lines_sum: 1698
pool_vpc_sum: 9142037
pool_cnt_mismatch: 0
pool_hist: 278 168 47 28 16 11 13 16 13 18 6 11 53 110 108 802
vic_pu_zero_n: 305
pool_zero_n: 200
runnerup_n: 1642
runnerup_zero_n: 239
runnerup_vpc_hist: 896 689 57 0 0 0 0 0 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 683339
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
dbg_die_spread: ahead 4/4 max_ms 683340 p2_ms 683339 mean_ms 683338 hot p0/c0/l0
dbg_resgate: calls 3607 iters 326 iters_max 3 ms_total 0 ms_max 0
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
pu_seals_natural: 3677
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 29574510 meta 22613 data 29551897
tag_hist: 0:33397 1:19335 2:3277 3:1 11:3685845 26:3697037 32:3700595 45:3024 70:3680253 163:3688684 172:3702270 185:396 206:3659524 208:3700840 255:32
seal_ntags_hist: 3590 1 3 2 2 0 0 0 0
gcseal_ntags_hist: 0 0 0 76 3 0 0 0 0
seal_idle_hist: 3598 0 0 0 0 0 0 0
gc_copy_src: host 646927 gc 8069
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 8 demotions 0 handover_inherit_pgs 0
open_pus: 163:7805:192 70:5894:0 208:3034:128 256:187:13956 32:3877:594 206:4205:833 11:4441:64 26:7511:256 172:5172:320
tag_tiers: 0:3:0:29544763 1:32:0:13957 2:3:0:337951 3:1:0:29544425 11:8989:1:65 26:9612:1:257 32:9030:1:595 45:3:0:18638 70:8232:1:1 163:8072:1:193 172:8056:1:321 185:3:0:188557 206:4336:1:834 208:9172:1:129 255:3:0:29578164
pool_now: 0 3 40 21 18 26 18 17 16 21 12 29 58 105 90 402
part 0 pu: open 9 parked 0 active 9 sealed 876 free 3 | tags_touched 9 pu_per_tag_x100 40077 max 451
part 0: free_lines 3 (min 0) victim 876 full 1159 write_credits 5437
busy_ns ch0: 731163751064
busy_ns ch1: 731162181064
busy_ns ch2: 731160066064
busy_ns ch3: 731159386064
