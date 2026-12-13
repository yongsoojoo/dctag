host_wr_pgs: 186775102
gc_wr_pgs: 57127342
gc_rd_pgs: 57127342
gc_execs: 6922
gc_erases: 27688
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1305
pgs_per_line: 32832
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 6922
vic_pu_vpc_sum: 57127342
vic_pu_hist: 3547 160 145 135 126 180 240 352 400 439 591 470 137 0 0 0
pool_snaps: 7
pool_lines_sum: 3266
pool_vpc_sum: 70730417
pool_cnt_mismatch: 0
pool_hist: 625 55 67 48 48 52 56 95 84 75 58 117 137 145 130 1474
vic_pu_zero_n: 1679
pool_zero_n: 208
runnerup_n: 6922
runnerup_zero_n: 912
runnerup_vpc_hist: 3285 174 200 173 97 136 164 300 314 321 548 886 324 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 5663587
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
dbg_die_spread: ahead 4/4 max_ms 5663588 p2_ms 5663587 mean_ms 5663578 hot p0/c3/l0
dbg_resgate: calls 5691 iters 947 iters_max 7 ms_total 0 ms_max 0
pu: p_open=6 p_active=6 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~21 pool generations at p_open=6) barrier_seals=0
pu_opens: 5691
pu_route: calls 186775102 bound_hits 186769411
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
pu_seals_natural: 7424
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 186775102 meta 91767681 data 95007421
tag_hist: 1:30517307 2:29813366 3:31437008 4:32650762 5:35745330 6:26611329
seal_ntags_hist: 4605 843 235 2 0 0 0 0 0
gcseal_ntags_hist: 39 285 997 418 0 0 0 0 0
seal_idle_hist: 5685 0 0 0 0 0 0 0
gc_copy_src: host 26577650 gc 30549692
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 711 demotions 705 handover_inherit_pgs 11811138
open_pus: 6:29217:64 4:26172:0 2:22238:36098 1:17406:3335 3:13024:26770 256:17125:2433
tag_tiers: 1:7696:1:3336 2:14443:1:36099 3:32252:1:26771 4:3708:1:1 5:2975:1:2434 6:4461:1:65
pool_now: 0 0 0 0 0 0 0 0 1 0 1 3 36 70 66 277
part 0 pu: open 6 parked 0 active 6 sealed 454 free 3 | tags_touched 7 pu_per_tag_x100 81300 max 1044
part 0: free_lines 3 (min 0) victim 454 full 48 write_credits 4057
busy_ns ch0: 5964523450064
busy_ns ch1: 5964535210064
busy_ns ch2: 5964548990064
busy_ns ch3: 5964550350064
