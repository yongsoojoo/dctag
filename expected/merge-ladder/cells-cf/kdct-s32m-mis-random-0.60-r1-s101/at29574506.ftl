host_wr_pgs: 29574510
gc_wr_pgs: 3839227
gc_rd_pgs: 3839227
gc_execs: 2030
gc_erases: 8120
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1129
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 2030
vic_pu_vpc_sum: 3839227
vic_pu_hist: 294 120 344 394 264 225 295 94 0 0 0 0 0 0 0 0
pool_snaps: 2
pool_lines_sum: 2169
pool_vpc_sum: 12876457
pool_cnt_mismatch: 0
pool_hist: 228 37 11 30 72 82 85 56 65 85 64 50 49 43 17 1195
vic_pu_zero_n: 224
pool_zero_n: 194
runnerup_n: 2030
runnerup_zero_n: 211
runnerup_vpc_hist: 273 86 271 431 306 203 301 159 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 766496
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
dbg_die_spread: ahead 4/4 max_ms 766498 p2_ms 766494 mean_ms 766492 hot p0/c0/l0
dbg_resgate: calls 3607 iters 455 iters_max 4 ms_total 0 ms_max 0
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
pu_seals_natural: 4065
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 29574510 meta 22613 data 29551897
tag_hist: 0:33397 1:19335 2:3277 3:1 11:3695939 26:3695323 32:3685745 45:2614 70:3670582 163:3697148 172:3717169 185:548 206:3662797 208:3690603 255:32
seal_ntags_hist: 3590 1 2 4 1 0 0 0 0
gcseal_ntags_hist: 0 18 228 219 2 0 0 0 0
seal_idle_hist: 3598 0 0 0 0 0 0 0
gc_copy_src: host 3229793 gc 609434
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 8 demotions 0 handover_inherit_pgs 0
open_pus: 172:3298:535 206:6301:769 11:5649:2231 26:6012:192 70:5328:471 32:4706:64 163:7471:0 208:892:256 256:2469:13957
tag_tiers: 0:3:0:29545151 1:32:0:13958 2:3:0:337973 3:1:0:29544813 11:8279:1:2232 26:9618:1:193 32:9393:1:65 45:3:0:18640 70:7698:1:472 163:7256:1:1 172:7653:1:536 185:3:0:810430 206:7400:1:770 208:8203:1:257 255:3:0:29578552
pool_now: 0 0 0 0 0 0 1 38 94 97 68 90 37 39 16 629
part 0 pu: open 9 parked 0 active 9 sealed 1109 free 3 | tags_touched 9 pu_per_tag_x100 40077 max 453
part 0: free_lines 3 (min 0) victim 1109 full 926 write_credits 2816
busy_ns ch0: 814321191064
busy_ns ch1: 814314726064
busy_ns ch2: 814308554064
busy_ns ch3: 814317466064
