host_wr_pgs: 259222601
gc_wr_pgs: 1180923695
gc_rd_pgs: 1180923695
gc_execs: 173414
gc_erases: 693656
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 5555
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 173414
vic_pu_vpc_sum: 1180923695
vic_pu_hist: 54 1055 899 263 213 272 334 1051 1189 1457 2485 4546 10331 148741 524 0
pool_snaps: 170
pool_lines_sum: 341657
pool_vpc_sum: 2582479746
pool_cnt_mismatch: 0
pool_hist: 42 428 567 155 139 145 185 352 509 670 938 1739 3624 34051 148291 149822
vic_pu_zero_n: 0
pool_zero_n: 0
runnerup_n: 173414
runnerup_zero_n: 0
runnerup_vpc_hist: 49 1051 897 267 213 268 307 1074 1138 1479 2475 4440 10095 148528 1133 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 36830260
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
dbg_die_spread: ahead 4/4 max_ms 36830261 p2_ms 36830236 mean_ms 36830208 hot p0/c0/l0
dbg_resgate: calls 31585 iters 40037 iters_max 16 ms_total 0 ms_max 0
pu: p_open=6 p_active=6 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~85 pool generations at p_open=6) barrier_seals=0
pu_opens: 31585
pu_route: calls 259222601 bound_hits 259191016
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
pu_seals_natural: 175453
pu_seals_early: 3
pu_seals_safety: 0
pu_seals_stale: 3
pad_pgs: 25
forfeit_pgs: 15192
dctag: w=24 pgs total 259222601 meta 134483506 data 124739095
tag_hist: 1:44217916 2:45048485 3:45217105 4:44510377 5:42239402 6:37989316
seal_ntags_hist: 31246 327 7 2 0 0 0 0 0
gcseal_ntags_hist: 1220 7139 14839 120676 0 0 0 0 0
seal_idle_hist: 31579 0 0 0 0 0 0 3
gc_copy_src: host 189499771 gc 991423924
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 105 demotions 100 handover_inherit_pgs 393096
open_pus: 2:5351:2325239 6:2478:0 1:4933:44632
tag_tiers: 1:91:1:44633 2:3:1:2325240 3:3:1:5484398 4:3:1:9877925 5:3:0:16830233 6:65447:1:1
pool_now: 1 0 0 0 0 0 0 0 0 0 0 0 0 4 1023 973
part 0 pu: open 3 parked 0 active 3 sealed 2001 free 2 | tags_touched 7 pu_per_tag_x100 451214 max 5299
part 0: free_lines 2 (min 0) victim 2001 full 41 write_credits 365
busy_ns ch0: 37247977722032
busy_ns ch1: 37247953098336
busy_ns ch2: 37247863195224
busy_ns ch3: 37247907096912
