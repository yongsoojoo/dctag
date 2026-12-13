host_wr_pgs: 3695463
gc_wr_pgs: 125480
gc_rd_pgs: 125480
gc_execs: 215
gc_erases: 860
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1033
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 215
vic_pu_vpc_sum: 125480
vic_pu_hist: 140 10 17 37 11 0 0 0 0 0 0 0 0 0 0 0
pool_snaps: 1
pool_lines_sum: 241
pool_vpc_sum: 1394976
pool_cnt_mismatch: 0
pool_hist: 44 5 1 0 3 0 1 0 2 4 6 27 4 8 5 131
vic_pu_zero_n: 44
pool_zero_n: 19
runnerup_n: 215
runnerup_zero_n: 31
runnerup_vpc_hist: 103 5 15 70 22 0 0 0 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 84582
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
dbg_die_spread: ahead 4/4 max_ms 84584 p2_ms 84580 mean_ms 84581 hot p0/c2/l0
dbg_resgate: calls 453 iters 34 iters_max 3 ms_total 0 ms_max 0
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
pu_seals_natural: 464
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=21 pgs total 3695463 meta 2318331 data 1377132
tag_hist: 1:275833 2:1039046 3:1003452 4:1377132
seal_ntags_hist: 426 18 5 0 0 0 0 0 0
gcseal_ntags_hist: 0 4 11 0 0 0 0 0 0
seal_idle_hist: 449 0 0 0 0 0 0 0
gc_copy_src: host 123677 gc 1803
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 12 demotions 8 handover_inherit_pgs 34660
open_pus: 1:102:0 3:8100:20 256:1289:684 2:580:56
tag_tiers: 1:5460:1:1 2:35114:1:57 3:17165:1:21 4:7795:1:685
pool_now: 0 0 0 0 22 10 5 12 4 7 12 5 3 67 81 11
part 0 pu: open 4 parked 0 active 4 sealed 239 free 2 | tags_touched 5 pu_per_tag_x100 9060 max 158
part 0: free_lines 2 (min 0) victim 239 full 10 write_credits 506
busy_ns ch0: 92623546064
busy_ns ch1: 92624260064
busy_ns ch2: 92627755064
busy_ns ch3: 92623397064
