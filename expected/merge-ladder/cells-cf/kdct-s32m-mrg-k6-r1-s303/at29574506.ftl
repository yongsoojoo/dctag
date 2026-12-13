host_wr_pgs: 29574510
gc_wr_pgs: 2380351
gc_rd_pgs: 2380351
gc_execs: 1850
gc_erases: 7400
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1080
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 1850
vic_pu_vpc_sum: 2380351
vic_pu_hist: 568 104 468 211 218 280 1 0 0 0 0 0 0 0 0 0
pool_snaps: 2
pool_lines_sum: 1183
pool_vpc_sum: 4785484
pool_cnt_mismatch: 0
pool_hist: 287 5 13 10 60 143 43 77 78 54 24 16 35 40 10 288
vic_pu_zero_n: 453
pool_zero_n: 269
runnerup_n: 1850
runnerup_zero_n: 360
runnerup_vpc_hist: 439 65 525 221 187 410 3 0 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 728384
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
dbg_die_spread: ahead 4/4 max_ms 728385 p2_ms 728374 mean_ms 728375 hot p0/c3/l0
dbg_resgate: calls 3605 iters 127 iters_max 3 ms_total 0 ms_max 0
pu: p_open=9 p_active=9 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~56 pool generations at p_open=9) barrier_seals=0
pu_opens: 3605
pu_route: calls 29574510 bound_hits 29570905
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
pu_seals_natural: 3891
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 29574510 meta 22613 data 29551897
tag_hist: 0:33397 1:19335 2:3277 3:1 45:2730 172:22163411 185:316 206:3657313 208:3694698 255:32
seal_ntags_hist: 3596 1 2 1 1 0 0 0 0
gcseal_ntags_hist: 88 145 53 4 0 0 0 0 0
seal_idle_hist: 3601 0 0 0 0 0 0 0
gc_copy_src: host 2182982 gc 197369
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 3 demotions 0 handover_inherit_pgs 0
open_pus: 208:5785:128 206:1130:2001 256:4103:13958 172:6484:0
tag_tiers: 0:3:0:29544972 1:32:0:13959 2:3:0:337964 3:1:0:29544634 45:3:0:18642 172:53053:1:1 185:3:0:33760 206:3712:1:2002 208:8734:1:129 255:3:0:29578373
pool_now: 0 0 0 0 1 11 67 58 58 41 76 48 19 19 18 176
part 0 pu: open 4 parked 0 active 4 sealed 592 free 2 | tags_touched 4 pu_per_tag_x100 90125 max 2700
part 0: free_lines 2 (min 0) victim 592 full 1449 write_credits 290
busy_ns ch0: 776192149064
busy_ns ch1: 776195826064
busy_ns ch2: 776197266064
busy_ns ch3: 776208498064
