host_wr_pgs: 29574510
gc_wr_pgs: 4267225
gc_rd_pgs: 4267225
gc_execs: 2082
gc_erases: 8328
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1144
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 2082
vic_pu_vpc_sum: 4267225
vic_pu_hist: 255 69 134 519 419 346 279 61 0 0 0 0 0 0 0 0
pool_snaps: 3
pool_lines_sum: 3639
pool_vpc_sum: 23536903
pool_cnt_mismatch: 0
pool_hist: 216 38 21 15 23 87 150 174 171 139 114 100 78 57 64 2192
vic_pu_zero_n: 203
pool_zero_n: 187
runnerup_n: 2082
runnerup_zero_n: 200
runnerup_vpc_hist: 251 55 93 455 502 351 266 109 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 777686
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
dbg_die_spread: ahead 4/4 max_ms 777687 p2_ms 777683 mean_ms 777678 hot p0/c0/l0
dbg_resgate: calls 3608 iters 566 iters_max 4 ms_total 0 ms_max 0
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
pu_seals_natural: 4118
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 29574510 meta 22613 data 29551897
tag_hist: 0:33397 1:19335 2:3277 3:1 11:3712720 26:3685018 32:3685119 45:3101 70:3673475 163:3697965 172:3696836 185:468 206:3681686 208:3682080 255:32
seal_ntags_hist: 3591 1 2 3 2 0 0 0 0
gcseal_ntags_hist: 0 16 293 209 1 0 0 0 0
seal_idle_hist: 3599 0 0 0 0 0 0 0
gc_copy_src: host 3605959 gc 661266
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 8 demotions 0 handover_inherit_pgs 0
open_pus: 172:8120:615 11:5999:0 206:923:320 32:4480:192 256:1561:13960 208:335:679 26:3528:64 70:778:128 163:8194:256
tag_tiers: 0:3:0:29545204 1:32:0:13961 2:3:0:337972 3:1:0:29544866 11:7946:1:1 26:8691:1:65 32:9045:1:193 45:3:0:18642 70:7538:1:129 163:7809:1:257 172:8773:1:616 185:3:0:344083 206:9028:1:321 208:6668:1:680 255:3:0:29578605
pool_now: 0 0 0 0 0 0 0 75 88 83 64 54 37 29 42 754
part 0 pu: open 9 parked 0 active 9 sealed 1226 free 2 | tags_touched 9 pu_per_tag_x100 40088 max 452
part 0: free_lines 2 (min 0) victim 1226 full 810 write_credits 1372
busy_ns ch0: 825510277064
busy_ns ch1: 825492750064
busy_ns ch2: 825498359064
busy_ns ch3: 825506829064
