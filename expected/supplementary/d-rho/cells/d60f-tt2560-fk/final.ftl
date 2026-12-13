host_wr_pgs: 259222601
gc_wr_pgs: 178998
gc_rd_pgs: 178998
gc_execs: 29049
gc_erases: 116196
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1000
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 29049
vic_pu_vpc_sum: 178998
vic_pu_hist: 28997 52 0 0 0 0 0 0 0 0 0 0 0 0 0 0
pool_snaps: 29
pool_lines_sum: 57802
pool_vpc_sum: 228204006
pool_cnt_mismatch: 0
pool_hist: 19885 1508 1490 1526 1290 1742 1626 1464 1544 1324 1353 1211 1036 906 811 19086
vic_pu_zero_n: 22516
pool_zero_n: 6495
runnerup_n: 29049
runnerup_zero_n: 16029
runnerup_vpc_hist: 28921 128 0 0 0 0 0 0 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 5899155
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
dbg_die_spread: ahead 4/4 max_ms 5899156 p2_ms 5899154 mean_ms 5899154 hot p0/c0/l0
dbg_resgate: calls 31585 iters 1537 iters_max 2 ms_total 0 ms_max 0
pu: p_open=6 p_active=6 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~85 pool generations at p_open=6) barrier_seals=0
pu_opens: 31585
pu_route: calls 259222601 bound_hits 259191016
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
pu_seals_natural: 31600
pu_seals_early: 2
pu_seals_safety: 0
pu_seals_stale: 2
pad_pgs: 16
forfeit_pgs: 4644
dctag: w=24 pgs total 259222601 meta 129590473 data 129632128
tag_hist: 1:43193174 2:43194430 3:43202869 4:43205527 5:43208234 6:43218367
seal_ntags_hist: 29276 1843 461 1 0 0 0 0 0
gcseal_ntags_hist: 0 0 0 21 0 0 0 0 0
seal_idle_hist: 31579 0 0 0 0 0 0 2
gc_copy_src: host 178100 gc 898
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 1464 demotions 1459 handover_inherit_pgs 5984874
open_pus: 3:2199:2228288 1:1103:5086 2:3813:1155170 6:3298:0
tag_tiers: 1:2993:1:5087 2:3:1:1155171 3:3:1:2228289 4:3:1:4327704 5:3:0:13422579 6:62546:1:1
pool_now: 89 59 85 87 76 107 95 72 90 67 73 61 52 49 49 984
part 0 pu: open 4 parked 0 active 4 sealed 2095 free 2 | tags_touched 7 pu_per_tag_x100 451214 max 5130
part 0: free_lines 2 (min 0) victim 2095 full 458 write_credits 6985
busy_ns ch0: 6316873303064
busy_ns ch1: 6316871639064
busy_ns ch2: 6316869685064
busy_ns ch3: 6316870391064
