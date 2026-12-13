host_wr_pgs: 3695462
gc_wr_pgs: 675
gc_rd_pgs: 675
gc_execs: 199
gc_erases: 796
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1000
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 199
vic_pu_vpc_sum: 675
vic_pu_hist: 199 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
pool_snaps: 1
pool_lines_sum: 251
pool_vpc_sum: 687714
pool_cnt_mismatch: 0
pool_hist: 123 9 6 2 4 3 3 2 4 3 19 21 14 15 14 9
vic_pu_zero_n: 105
pool_zero_n: 62
runnerup_n: 199
runnerup_zero_n: 101
runnerup_vpc_hist: 199 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 80524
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
dbg_die_spread: ahead 4/4 max_ms 80525 p2_ms 80523 mean_ms 80524 hot p0/c0/l0
dbg_resgate: calls 452 iters 0 iters_max 0 ms_total 0 ms_max 0
pu: p_open=3 p_active=3 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~170 pool generations at p_open=3) barrier_seals=0
pu_opens: 452
pu_route: calls 3695462 bound_hits 3695010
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
pu_seals_natural: 449
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=21 pgs total 3695462 meta 2288491 data 1406971
tag_hist: 0:16001 1:1489687 2:798804 4:1390938 255:32
seal_ntags_hist: 311 107 31 0 0 0 0 0 0
gcseal_ntags_hist: 0 0 0 0 0 0 0 0 0
seal_idle_hist: 449 0 0 0 0 0 0 0
gc_copy_src: host 675 gc 0
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 4 demotions 1 handover_inherit_pgs 2850
open_pus: 2:5347:0 1:336:15 256:4387:4
tag_tiers: 0:263:0:13285 1:27133:1:16 2:13861:1:1 4:24250:1:5 255:27:0:30417
pool_now: 43 9 7 5 5 4 6 19 29 27 23 21 14 20 8 10
part 0 pu: open 3 parked 0 active 3 sealed 250 free 2 | tags_touched 4 pu_per_tag_x100 11300 max 160
part 0: free_lines 2 (min 1) victim 250 full 0 write_credits 5671
busy_ns ch0: 89274286112
busy_ns ch1: 89271971112
busy_ns ch2: 89272586112
busy_ns ch3: 89272346112
