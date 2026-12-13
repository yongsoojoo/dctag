host_wr_pgs: 7898254
gc_wr_pgs: 3836593
gc_rd_pgs: 3836593
gc_execs: 1178
gc_erases: 4712
gc_stall_ns: 0
dsm_trim_pgs: 1168454
waf_x1000: 1485
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 1178
vic_pu_vpc_sum: 3836593
vic_pu_hist: 174 7 16 39 46 58 72 300 354 112 0 0 0 0 0 0
pool_snaps: 2
pool_lines_sum: 497
pool_vpc_sum: 2903646
pool_cnt_mismatch: 0
pool_hist: 51 1 3 2 1 3 0 3 57 41 28 13 11 13 220 50
vic_pu_zero_n: 105
pool_zero_n: 32
runnerup_n: 1178
runnerup_zero_n: 57
runnerup_vpc_hist: 159 11 11 4 7 11 15 202 590 168 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 274388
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
dbg_die_spread: ahead 4/4 max_ms 274389 p2_ms 274383 mean_ms 274380 hot p0/c1/l0
dbg_resgate: calls 964 iters 103 iters_max 4 ms_total 0 ms_max 0
pu: p_open=3 p_active=3 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~170 pool generations at p_open=3) barrier_seals=0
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
pu_seals_natural: 1428
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=21 pgs total 7898254 meta 4888644 data 3009610
tag_hist: 0:32877 1:2949905 2:1938739 4:2976701 255:32
seal_ntags_hist: 927 32 2 0 0 0 0 0 0
gcseal_ntags_hist: 21 184 262 0 0 0 0 0 0
seal_idle_hist: 961 0 0 0 0 0 0 0
gc_copy_src: host 2476073 gc 1360520
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 16 demotions 13 handover_inherit_pgs 68563
open_pus: 1:1637:0 256:2218:6296 4:6511:79
tag_tiers: 0:3:0:7866772 1:30412:1:1 2:19582:1:6297 4:15539:1:80 255:3:0:7899653
pool_now: 0 0 0 0 0 0 0 1 57 40 18 13 18 13 59 27
part 0 pu: open 3 parked 0 active 3 sealed 246 free 2 | tags_touched 4 pu_per_tag_x100 24100 max 352
part 0: free_lines 2 (min 0) victim 246 full 4 write_credits 2297
busy_ns ch0: 293321751064
busy_ns ch1: 293342706064
busy_ns ch2: 293336225064
busy_ns ch3: 293335079064
