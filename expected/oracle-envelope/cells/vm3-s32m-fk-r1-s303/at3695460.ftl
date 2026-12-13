host_wr_pgs: 3695463
gc_wr_pgs: 122768
gc_rd_pgs: 122768
gc_execs: 214
gc_erases: 856
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1033
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 214
vic_pu_vpc_sum: 122768
vic_pu_hist: 138 12 20 33 11 0 0 0 0 0 0 0 0 0 0 0
pool_snaps: 1
pool_lines_sum: 240
pool_vpc_sum: 1387528
pool_cnt_mismatch: 0
pool_hist: 44 5 1 0 3 0 1 0 2 4 6 27 4 9 3 131
vic_pu_zero_n: 45
pool_zero_n: 19
runnerup_n: 214
runnerup_zero_n: 31
runnerup_vpc_hist: 101 3 15 74 21 0 0 0 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 84505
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
dbg_die_spread: ahead 4/4 max_ms 84506 p2_ms 84505 mean_ms 84505 hot p0/c2/l0
dbg_resgate: calls 453 iters 31 iters_max 3 ms_total 0 ms_max 0
pu: p_open=4 p_active=4 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~127 pool generations at p_open=4) barrier_seals=0
pu_opens: 453
pu_route: calls 3695463 bound_hits 3695010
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
pu_seals_natural: 463
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=21 pgs total 3695463 meta 2318331 data 1377132
tag_hist: 1:275845 2:1039034 3:1003452 4:1377132
seal_ntags_hist: 423 22 4 0 0 0 0 0 0
gcseal_ntags_hist: 0 2 12 0 0 0 0 0 0
seal_idle_hist: 449 0 0 0 0 0 0 0
gc_copy_src: host 122768 gc 0
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 14 demotions 10 handover_inherit_pgs 30112
open_pus: 256:374:0 2:3274:56 4:1963:682 3:4460:20
tag_tiers: 1:5460:1:1 2:35115:1:57 3:17165:1:21 4:7795:1:683
pool_now: 0 0 0 0 25 10 8 7 3 5 12 10 2 65 80 11
part 0 pu: open 4 parked 0 active 4 sealed 238 free 2 | tags_touched 5 pu_per_tag_x100 9060 max 156
part 0: free_lines 2 (min 0) victim 238 full 11 write_credits 5441
busy_ns ch0: 92549367064
busy_ns ch1: 92549232064
busy_ns ch2: 92549963064
busy_ns ch3: 92547047064
