host_wr_pgs: 158970794
gc_wr_pgs: 27527
gc_rd_pgs: 27527
gc_execs: 17328
gc_erases: 69312
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1000
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 17328
vic_pu_vpc_sum: 27527
vic_pu_hist: 17328 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
pool_snaps: 17
pool_lines_sum: 27500
pool_vpc_sum: 93677175
pool_cnt_mismatch: 0
pool_hist: 12605 507 493 527 509 565 505 533 549 526 442 397 362 363 345 8272
vic_pu_zero_n: 13988
pool_zero_n: 4753
runnerup_n: 17328
runnerup_zero_n: 10450
runnerup_vpc_hist: 17328 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 3613911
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
dbg_die_spread: ahead 4/4 max_ms 3613912 p2_ms 3613911 mean_ms 3613910 hot p0/c0/l0
dbg_resgate: calls 19370 iters 865 iters_max 2 ms_total 0 ms_max 0
pu: p_open=6 p_active=6 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~85 pool generations at p_open=6) barrier_seals=0
pu_opens: 19370
pu_route: calls 158970794 bound_hits 158951424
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
pu_seals_natural: 19367
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 158970794 meta 70117571 data 88853223
tag_hist: 1:17867328 2:26983612 3:25266631 4:29341554 5:30016084 6:29495585
seal_ntags_hist: 17693 1367 303 1 0 0 0 0 0
gcseal_ntags_hist: 0 0 0 3 0 0 0 0 0
seal_idle_hist: 19364 0 0 0 0 0 0 0
gc_copy_src: host 27527 gc 0
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 1026 demotions 1021 handover_inherit_pgs 4331688
open_pus: 3:280:0 4:5665:86018 5:5991:86015 256:7207:59787 1:5123:128 6:6816:7873
tag_tiers: 1:43545:1:129 2:4:0:59788 3:21366:1:1 4:14:1:86019 5:12:1:86016 6:600:1:7874
pool_now: 202 54 44 40 36 46 43 48 58 51 38 23 25 38 33 814
part 0 pu: open 6 parked 0 active 6 sealed 1593 free 2 | tags_touched 7 pu_per_tag_x100 276714 max 3581
part 0: free_lines 2 (min 1) victim 1593 full 446 write_credits 7416
busy_ns ch0: 3870073497064
busy_ns ch1: 3870071942064
busy_ns ch2: 3870071959064
busy_ns ch3: 3870069917064
