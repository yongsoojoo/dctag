host_wr_pgs: 198659693
gc_wr_pgs: 49297
gc_rd_pgs: 49297
gc_execs: 22166
gc_erases: 88664
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1000
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 22166
vic_pu_vpc_sum: 49297
vic_pu_hist: 22166 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
pool_snaps: 22
pool_lines_sum: 35344
pool_vpc_sum: 138352408
pool_cnt_mismatch: 0
pool_hist: 13149 791 771 722 769 891 802 860 886 746 663 549 594 554 522 12075
vic_pu_zero_n: 17570
pool_zero_n: 4761
runnerup_n: 22166
runnerup_zero_n: 12242
runnerup_vpc_hist: 22166 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 4518312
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
dbg_die_spread: ahead 4/4 max_ms 4518313 p2_ms 4518310 mean_ms 4518310 hot p0/c0/l0
dbg_resgate: calls 24205 iters 1023 iters_max 2 ms_total 0 ms_max 0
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
pu_seals_natural: 24205
pu_seals_early: 1
pu_seals_safety: 0
pu_seals_stale: 1
pad_pgs: 5
forfeit_pgs: 1476
dctag: w=24 pgs total 198659693 meta 99313138 data 99346555
tag_hist: 1:33099746 2:33108259 3:33105133 4:33108198 5:33113467 6:33124890
seal_ntags_hist: 22260 1598 341 1 0 0 0 0 0
gcseal_ntags_hist: 0 0 0 6 0 0 0 0 0
seal_idle_hist: 24199 0 0 0 0 0 0 1
gc_copy_src: host 49297 gc 0
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 1188 demotions 1183 handover_inherit_pgs 4969978
open_pus: 1:6541:18050 3:6334:1310038 6:2435:0 2:4941:671613 4:7323:2607091
tag_tiers: 1:8:1:18051 2:3:1:671614 3:3:1:1310039 4:3:1:2607092 5:3:0:6520993 6:65530:1:1
pool_now: 101 45 60 46 45 68 61 61 64 52 44 35 41 32 33 796
part 0 pu: open 5 parked 0 active 5 sealed 1584 free 2 | tags_touched 7 pu_per_tag_x100 345785 max 3945
part 0: free_lines 2 (min 0) victim 1584 full 456 write_credits 7080
busy_ns ch0: 4838455513064
busy_ns ch1: 4838452748064
busy_ns ch2: 4838452074064
busy_ns ch3: 4838449045064
