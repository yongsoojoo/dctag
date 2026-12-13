host_wr_pgs: 29393609
gc_wr_pgs: 2792086
gc_rd_pgs: 2792086
gc_execs: 1877
gc_erases: 7508
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1094
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 1877
vic_pu_vpc_sum: 2792086
vic_pu_hist: 0 0 1281 596 0 0 0 0 0 0 0 0 0 0 0 0
pool_snaps: 2
pool_lines_sum: 4080
pool_vpc_sum: 25166005
pool_cnt_mismatch: 0
pool_hist: 0 0 268 412 112 31 13 3 0 0 0 30 55 1572 1441 143
vic_pu_zero_n: 0
pool_zero_n: 0
runnerup_n: 1877
runnerup_zero_n: 0
runnerup_vpc_hist: 0 0 1279 598 0 0 0 0 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 723211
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
dbg_die_spread: ahead 4/4 max_ms 723212 p2_ms 723210 mean_ms 723198 hot p0/c0/l0
dbg_resgate: calls 3583 iters 0 iters_max 0 ms_total 0 ms_max 0
pu: p_open=2 p_active=2 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~255 pool generations at p_open=2) barrier_seals=0
pu_opens: 3583
pu_route: calls 29393609 bound_hits 29390026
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
pu_seals_natural: 3921
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 29393609 meta 708 data 29392901
tag_hist: 0:32877 1:632 2:75 3:1 185:29359992 255:32
seal_ntags_hist: 3579 1 1 0 0 0 0 0 0
gcseal_ntags_hist: 340 0 0 0 0 0 0 0 0
seal_idle_hist: 3581 0 0 0 0 0 0 0
gc_copy_src: host 2792086 gc 0
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 1 demotions 0 handover_inherit_pgs 0
open_pus: 256:187:199304 185:574:0
tag_tiers: 0:3:0:29364619 1:3:0:199309 2:3:0:199305 3:1:0:28168419 185:65536:1:1 255:3:0:29397500
pool_now: 0 0 0 82 63 15 5 1 0 28 110 74 1184 440 23 16
part 0 pu: open 2 parked 0 active 2 sealed 2041 free 1 | tags_touched 2 pu_per_tag_x100 179150 max 3577
part 0: free_lines 1 (min 0) victim 2041 full 3 write_credits 4777
busy_ns ch0: 786280116064
busy_ns ch1: 786245756064
busy_ns ch2: 786260903064
busy_ns ch3: 786278016064
