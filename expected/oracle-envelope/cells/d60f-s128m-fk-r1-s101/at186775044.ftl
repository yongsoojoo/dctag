host_wr_pgs: 186775102
gc_wr_pgs: 57948588
gc_rd_pgs: 57948588
gc_execs: 6947
gc_erases: 27788
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1310
pgs_per_line: 32832
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 6947
vic_pu_vpc_sum: 57948588
vic_pu_hist: 3571 150 133 145 119 179 223 298 393 485 600 540 111 0 0 0
pool_snaps: 7
pool_lines_sum: 3272
pool_vpc_sum: 70807742
pool_cnt_mismatch: 0
pool_hist: 625 53 66 62 43 51 57 94 81 80 53 108 157 146 138 1458
vic_pu_zero_n: 1680
pool_zero_n: 208
runnerup_n: 6947
runnerup_zero_n: 905
runnerup_vpc_hist: 3322 187 145 159 100 154 178 222 278 322 630 974 276 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 5684737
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
dbg_die_spread: ahead 4/4 max_ms 5684738 p2_ms 5684734 mean_ms 5684721 hot p0/c2/l0
dbg_resgate: calls 5692 iters 934 iters_max 6 ms_total 0 ms_max 0
pu: p_open=6 p_active=6 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~21 pool generations at p_open=6) barrier_seals=0
pu_opens: 5692
pu_route: calls 186775102 bound_hits 186769410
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
pu_seals_natural: 7451
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 186775102 meta 91767696 data 95007406
tag_hist: 1:30517322 2:29813366 3:31437008 4:32650762 5:35745330 6:26611314
seal_ntags_hist: 4613 832 239 2 0 0 0 0 0
gcseal_ntags_hist: 42 309 933 481 0 0 0 0 0
seal_idle_hist: 5686 0 0 0 0 0 0 0
gc_copy_src: host 26760706 gc 31187882
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 711 demotions 705 handover_inherit_pgs 11926509
open_pus: 1:31772:3337 3:13071:26774 256:2575:2434 2:19461:36102 4:24172:0 6:1299:64
tag_tiers: 1:7696:1:3338 2:14443:1:36103 3:32252:1:26775 4:3708:1:1 5:2975:1:2435 6:4461:1:65
pool_now: 0 0 0 0 0 0 0 0 0 0 1 1 47 67 57 282
part 0 pu: open 6 parked 0 active 6 sealed 455 free 1 | tags_touched 7 pu_per_tag_x100 81314 max 1042
part 0: free_lines 1 (min 0) victim 455 full 49 write_credits 8942
busy_ns ch0: 5985657252064
busy_ns ch1: 5985678843064
busy_ns ch2: 5985700099064
busy_ns ch3: 5985695595064
