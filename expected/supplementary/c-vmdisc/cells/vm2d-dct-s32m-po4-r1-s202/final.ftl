host_wr_pgs: 7898254
gc_wr_pgs: 3785278
gc_rd_pgs: 3785278
gc_execs: 1172
gc_erases: 4688
gc_stall_ns: 0
dsm_trim_pgs: 1168454
waf_x1000: 1479
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 1172
vic_pu_vpc_sum: 3785278
vic_pu_hist: 185 9 18 29 29 51 78 345 344 84 0 0 0 0 0 0
pool_snaps: 2
pool_lines_sum: 494
pool_vpc_sum: 2902667
pool_cnt_mismatch: 0
pool_hist: 54 1 2 1 1 1 1 1 54 35 32 11 15 11 225 49
vic_pu_zero_n: 111
pool_zero_n: 34
runnerup_n: 1172
runnerup_zero_n: 58
runnerup_vpc_hist: 176 9 4 4 3 2 12 276 538 148 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 273123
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
dbg_die_spread: ahead 4/4 max_ms 273124 p2_ms 273116 mean_ms 273114 hot p0/c2/l0
dbg_resgate: calls 965 iters 107 iters_max 4 ms_total 0 ms_max 0
pu: p_open=4 p_active=4 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~127 pool generations at p_open=4) barrier_seals=0
pu_opens: 965
pu_route: calls 7898254 bound_hits 7897289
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
pu_seals_natural: 1422
pu_seals_early: 1
pu_seals_safety: 0
pu_seals_stale: 1
pad_pgs: 5
forfeit_pgs: 7548
dctag: w=21 pgs total 7898254 meta 4888644 data 3009610
tag_hist: 0:32877 1:2949905 2:1938738 3:1 251:2976701 255:32
seal_ntags_hist: 959 1 2 0 0 0 0 0 0
gcseal_ntags_hist: 27 198 236 0 0 0 0 0 0
seal_idle_hist: 961 0 0 0 0 0 0 1
gc_copy_src: host 2477071 gc 1308207
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 3 demotions 0 handover_inherit_pgs 0
open_pus: 251:3834:79 1:3311:0 2:2566:6296
tag_tiers: 0:3:0:7866767 1:30412:1:1 2:19582:1:6297 3:1:0:7813565 251:15539:1:80 255:3:0:7899648
pool_now: 1 0 0 0 0 0 0 0 69 28 17 16 15 12 57 31
part 0 pu: open 3 parked 0 active 3 sealed 246 free 1 | tags_touched 4 pu_per_tag_x100 24125 max 362
part 0: free_lines 1 (min 0) victim 246 full 5 write_credits 4269
busy_ns ch0: 292069737064
busy_ns ch1: 292059617064
busy_ns ch2: 292077758064
busy_ns ch3: 292062406064
