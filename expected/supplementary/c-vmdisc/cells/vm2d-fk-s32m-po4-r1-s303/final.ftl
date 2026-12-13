host_wr_pgs: 7898254
gc_wr_pgs: 3102816
gc_rd_pgs: 3102816
gc_execs: 1088
gc_erases: 4352
gc_stall_ns: 0
dsm_trim_pgs: 1168454
waf_x1000: 1392
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 1088
vic_pu_vpc_sum: 3102816
vic_pu_hist: 151 26 50 54 67 124 185 211 205 15 0 0 0 0 0 0
pool_snaps: 2
pool_lines_sum: 428
pool_vpc_sum: 2360738
pool_cnt_mismatch: 0
pool_hist: 50 1 0 2 0 1 22 19 43 28 15 13 18 49 149 18
vic_pu_zero_n: 38
pool_zero_n: 13
runnerup_n: 1088
runnerup_zero_n: 22
runnerup_vpc_hist: 102 1 4 22 16 68 231 267 343 34 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 254734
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
dbg_die_spread: ahead 4/4 max_ms 254735 p2_ms 254732 mean_ms 254726 hot p0/c2/l0
dbg_resgate: calls 964 iters 182 iters_max 4 ms_total 0 ms_max 0
pu: p_open=4 p_active=4 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~127 pool generations at p_open=4) barrier_seals=0
pu_opens: 964
pu_route: calls 7898254 bound_hits 7897290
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
pu_seals_natural: 1338
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=21 pgs total 7898254 meta 5763098 data 2135156
tag_hist: 1:1832449 2:2152494 3:1778155 4:2135156
seal_ntags_hist: 898 53 9 0 0 0 0 0 0
gcseal_ntags_hist: 22 117 239 0 0 0 0 0 0
seal_idle_hist: 960 0 0 0 0 0 0 0
gc_copy_src: host 2086118 gc 1016698
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 31 demotions 27 handover_inherit_pgs 70475
open_pus: 4:4597:0 256:3646:140680 1:4555:25 2:5776:85810
tag_tiers: 1:3170:1:26 2:216:1:85811 3:24:1:140681 4:62126:1:1
pool_now: 0 0 0 0 0 0 26 13 47 20 12 11 4 2 37 17
part 0 pu: open 4 parked 0 active 4 sealed 189 free 1 | tags_touched 5 pu_per_tag_x100 19280 max 239
part 0: free_lines 1 (min 0) victim 189 full 61 write_credits 2714
busy_ns ch0: 273671078064
busy_ns ch1: 273671953064
busy_ns ch2: 273688702064
busy_ns ch3: 273686101064
