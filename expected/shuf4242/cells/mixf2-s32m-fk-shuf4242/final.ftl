host_wr_pgs: 198659693
gc_wr_pgs: 108928963
gc_rd_pgs: 108928963
gc_execs: 35430
gc_erases: 141720
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1548
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 35430
vic_pu_vpc_sum: 108928963
vic_pu_hist: 627 2412 1008 540 1410 3748 14155 11530 0 0 0 0 0 0 0 0
pool_snaps: 35
pool_lines_sum: 71076
pool_vpc_sum: 426901229
pool_cnt_mismatch: 0
pool_hist: 325 1070 700 329 420 890 2440 6589 6059 5140 4465 3719 3359 7745 13368 14458
vic_pu_zero_n: 0
pool_zero_n: 0
runnerup_n: 35430
runnerup_zero_n: 0
runnerup_vpc_hist: 613 2374 1044 526 1206 3786 13238 12643 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 7377178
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
dbg_die_spread: ahead 4/4 max_ms 7377179 p2_ms 7377136 mean_ms 7377126 hot p0/c0/l0
dbg_resgate: calls 24205 iters 7975 iters_max 4 ms_total 0 ms_max 0
pu: p_open=6 p_active=6 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~85 pool generations at p_open=6) barrier_seals=0
pu_opens: 24205
pu_route: calls 198659693 bound_hits 198635488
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
pu_seals_natural: 37470
pu_seals_early: 2
pu_seals_safety: 0
pu_seals_stale: 2
pad_pgs: 15
forfeit_pgs: 1800
dctag: w=24 pgs total 198659693 meta 102231722 data 96427971
tag_hist: 1:33643459 2:34205003 3:34383260 4:34078082 5:32650945 6:29698944
seal_ntags_hist: 23928 266 5 2 0 0 0 0 0
gcseal_ntags_hist: 51 966 4588 7666 0 0 0 0 0
seal_idle_hist: 24199 0 0 0 0 0 0 2
gc_copy_src: host 65835311 gc 43093652
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 70 demotions 64 handover_inherit_pgs 250794
open_pus: 6:1059:0 3:6412:3417597 1:7180:13277 2:5049:1265655
tag_tiers: 1:509:1:13278 2:3:1:1265656 3:3:1:3417598 4:3:1:6911129 5:3:1:12734883 6:65028:1:1
pool_now: 0 0 0 0 0 0 60 235 172 141 72 91 69 327 462 404
part 0 pu: open 4 parked 0 active 4 sealed 2033 free 1 | tags_touched 7 pu_per_tag_x100 345785 max 3847
part 0: free_lines 1 (min 0) victim 2033 full 9 write_credits 728
busy_ns ch0: 7697321301064
busy_ns ch1: 7697243766064
busy_ns ch2: 7697230069064
busy_ns ch3: 7697278564064
