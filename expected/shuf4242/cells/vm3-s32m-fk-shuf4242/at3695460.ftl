host_wr_pgs: 3695462
gc_wr_pgs: 2609
gc_rd_pgs: 2609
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
vic_pu_vpc_sum: 2609
vic_pu_hist: 199 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
pool_snaps: 1
pool_lines_sum: 250
pool_vpc_sum: 685539
pool_cnt_mismatch: 0
pool_hist: 117 8 10 12 10 6 4 6 3 2 3 5 2 1 24 37
vic_pu_zero_n: 1
pool_zero_n: 1
runnerup_n: 199
runnerup_zero_n: 0
runnerup_vpc_hist: 199 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 80579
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
dbg_die_spread: ahead 4/4 max_ms 80580 p2_ms 80579 mean_ms 80578 hot p0/c0/l0
dbg_resgate: calls 453 iters 52 iters_max 2 ms_total 0 ms_max 0
pu: p_open=4 p_active=4 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~127 pool generations at p_open=4) barrier_seals=0
pu_opens: 453
pu_route: calls 3695462 bound_hits 3695009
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
dctag: w=21 pgs total 3695462 meta 2830670 data 864792
tag_hist: 1:966977 2:957293 3:906400 4:864792
seal_ntags_hist: 409 34 6 0 0 0 0 0 0
gcseal_ntags_hist: 0 0 0 0 0 0 0 0 0
seal_idle_hist: 449 0 0 0 0 0 0 0
gc_copy_src: host 2609 gc 0
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 4 demotions 0 handover_inherit_pgs 0
open_pus: 2:681:15 1:6380:7 3:1625:0 256:1384:45
tag_tiers: 1:17057:1:8 2:17918:1:16 3:15182:1:1 4:15378:1:46
pool_now: 54 16 14 12 15 8 4 6 5 2 4 5 19 12 33 41
part 0 pu: open 4 parked 0 active 4 sealed 250 free 1 | tags_touched 5 pu_per_tag_x100 9060 max 115
part 0: free_lines 1 (min 1) victim 250 full 0 write_credits 3701
busy_ns ch0: 89328881112
busy_ns ch1: 89328286112
busy_ns ch2: 89328079112
busy_ns ch3: 89324941112
