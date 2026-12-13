host_wr_pgs: 259222601
gc_wr_pgs: 1180668613
gc_rd_pgs: 1180668613
gc_execs: 173383
gc_erases: 693532
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 5554
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 173383
vic_pu_vpc_sum: 1180668613
vic_pu_hist: 52 1021 910 265 188 283 309 1145 1165 1294 2630 4438 10678 148262 743 0
pool_snaps: 170
pool_lines_sum: 341716
pool_vpc_sum: 2582887396
pool_cnt_mismatch: 0
pool_hist: 42 407 589 150 148 125 193 354 502 687 957 1699 3734 34078 147803 150248
vic_pu_zero_n: 0
pool_zero_n: 0
runnerup_n: 173383
runnerup_zero_n: 0
runnerup_vpc_hist: 51 996 921 270 194 277 302 1140 1122 1285 2628 4344 10353 148092 1408 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 36823620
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
dbg_die_spread: ahead 4/4 max_ms 36823621 p2_ms 36823613 mean_ms 36823587 hot p0/c0/l0
dbg_resgate: calls 31585 iters 40531 iters_max 16 ms_total 0 ms_max 0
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
pu_seals_natural: 175422
pu_seals_early: 3
pu_seals_safety: 0
pu_seals_stale: 3
pad_pgs: 18
forfeit_pgs: 14352
dctag: w=24 pgs total 259222601 meta 134549129 data 124673472
tag_hist: 1:44238580 2:45059482 3:45251067 4:44474779 5:42231407 6:37967286
seal_ntags_hist: 31187 386 7 2 0 0 0 0 0
gcseal_ntags_hist: 1192 7158 14571 120922 0 0 0 0 0
seal_idle_hist: 31579 0 0 0 0 0 0 3
gc_copy_src: host 189634139 gc 991034474
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 120 demotions 115 handover_inherit_pgs 468788
open_pus: 1:3797:31875 2:6269:2327784 6:1849:0
tag_tiers: 1:188:1:31876 2:3:1:2327785 3:3:1:5472030 4:3:1:9880802 5:3:0:16812966 6:65350:1:1
pool_now: 1 0 0 0 0 0 0 0 0 0 0 0 0 2 1006 999
part 0 pu: open 3 parked 0 active 3 sealed 2008 free 2 | tags_touched 7 pu_per_tag_x100 451214 max 5289
part 0: free_lines 2 (min 0) victim 2008 full 34 write_credits 770
busy_ns ch0: 37241338345544
busy_ns ch1: 37241330379096
busy_ns ch2: 37241219290520
busy_ns ch3: 37241328840032
