host_wr_pgs: 29592661
gc_wr_pgs: 0
gc_rd_pgs: 0
gc_execs: 1564
gc_erases: 6256
gc_stall_ns: 0
dsm_trim_pgs: 16792214
waf_x1000: 1000
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 1564
vic_pu_vpc_sum: 0
vic_pu_hist: 1564 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
pool_snaps: 2
pool_lines_sum: 1276
pool_vpc_sum: 1526178
pool_cnt_mismatch: 0
pool_hist: 1082 2 1 0 0 0 2 0 1 5 0 3 0 2 0 178
vic_pu_zero_n: 1564
pool_zero_n: 1036
runnerup_n: 1564
runnerup_zero_n: 1564
runnerup_vpc_hist: 1564 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 666645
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
dbg_die_spread: ahead 4/4 max_ms 666646 p2_ms 666643 mean_ms 666641 hot p0/c0/l0
dbg_resgate: calls 3609 iters 6 iters_max 2 ms_total 0 ms_max 0
pu: p_open=9 p_active=9 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~56 pool generations at p_open=9) barrier_seals=0
pu_opens: 3609
pu_route: calls 29592661 bound_hits 29589052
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
pu_seals_natural: 3598
pu_seals_early: 7
pu_seals_safety: 0
pu_seals_stale: 7
pad_pgs: 29
forfeit_pgs: 13680
dctag: w=24 pgs total 29592661 meta 12771697 data 16820964
tag_hist: 1:4253526 2:4259097 3:4259074 4:4259086 5:4258994 6:4259257 7:192855 9:3850772
seal_ntags_hist: 3599 5 0 1 0 0 0 0 0
gcseal_ntags_hist: 0 0 0 0 0 0 0 0 0
seal_idle_hist: 3598 0 0 0 0 0 0 7
gc_copy_src: host 0 gc 0
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 8 demotions 0 handover_inherit_pgs 0
open_pus: 9:4550:0 1:5605:3734 6:519:3930879 5:5856:3825153
tag_tiers: 1:13:1:3735 2:3:1:4423065 3:3:1:4535249 4:3:1:4630876 5:3:1:3825154 6:3:1:3930880 7:3:1:4313100 9:65523:1:1
pool_now: 479 2 2 0 1 0 1 1 0 1 0 2 2 2 1 335
part 0 pu: open 4 parked 0 active 4 sealed 829 free 2 | tags_touched 9 pu_per_tag_x100 40100 max 519
part 0: free_lines 2 (min 1) victim 829 full 1212 write_credits 5387
busy_ns ch0: 714491162064
busy_ns ch1: 714487712064
busy_ns ch2: 714484262064
busy_ns ch3: 714479662064
