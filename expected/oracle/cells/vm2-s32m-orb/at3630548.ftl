host_wr_pgs: 3630550
gc_wr_pgs: 400032
gc_rd_pgs: 400032
gc_execs: 240
gc_erases: 960
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1110
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 240
vic_pu_vpc_sum: 400032
vic_pu_hist: 103 8 7 20 13 8 40 37 4 0 0 0 0 0 0 0
pool_snaps: 1
pool_lines_sum: 238
pool_vpc_sum: 1333995
pool_cnt_mismatch: 0
pool_hist: 47 0 2 2 0 3 1 3 4 3 1 2 4 53 97 16
vic_pu_zero_n: 35
pool_zero_n: 10
runnerup_n: 240
runnerup_zero_n: 23
runnerup_vpc_hist: 102 0 2 7 17 2 42 60 8 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 90272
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
dbg_die_spread: ahead 4/4 max_ms 90273 p2_ms 90273 mean_ms 90272 hot p0/c0/l0
dbg_resgate: calls 445 iters 34 iters_max 3 ms_total 0 ms_max 0
pu: p_open=4 p_active=4 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~127 pool generations at p_open=4) barrier_seals=0
pu_opens: 445
pu_route: calls 3630550 bound_hits 3630105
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
pu_seals_natural: 489
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=21 pgs total 3630550 meta 2411679 data 1218871
tag_hist: 1:237199 2:1069352 3:1105128 4:1218871
seal_ntags_hist: 424 12 5 0 0 0 0 0 0
gcseal_ntags_hist: 1 27 20 0 0 0 0 0 0
seal_idle_hist: 441 0 0 0 0 0 0 0
gc_copy_src: host 362378 gc 37654
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 12 demotions 8 handover_inherit_pgs 23812
open_pus: 256:5330:260 2:1206:0 3:2090:12 1:2196:8
tag_tiers: 1:9780:1:9 2:32966:1:1 3:11630:1:13 4:11158:1:261
pool_now: 0 0 0 0 0 0 0 1 49 11 9 67 51 6 13 9
part 0 pu: open 4 parked 0 active 4 sealed 216 free 2 | tags_touched 5 pu_per_tag_x100 8900 max 146
part 0: free_lines 2 (min 0) victim 216 full 33 write_credits 4459
busy_ns ch0: 98216448064
busy_ns ch1: 98213754064
busy_ns ch2: 98216114064
busy_ns ch3: 98213848064
