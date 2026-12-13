host_wr_pgs: 3680599
gc_wr_pgs: 31110
gc_rd_pgs: 31110
gc_execs: 201
gc_erases: 804
gc_stall_ns: 0
dsm_trim_pgs: 390187
waf_x1000: 1008
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 201
vic_pu_vpc_sum: 31110
vic_pu_hist: 185 5 5 3 0 3 0 0 0 0 0 0 0 0 0 0
pool_snaps: 1
pool_lines_sum: 248
pool_vpc_sum: 1414388
pool_cnt_mismatch: 0
pool_hist: 53 1 2 1 1 1 1 0 1 0 0 2 0 2 168 15
vic_pu_zero_n: 111
pool_zero_n: 33
runnerup_n: 201
runnerup_zero_n: 58
runnerup_vpc_hist: 176 9 4 4 3 2 3 0 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 81655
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
dbg_die_spread: ahead 4/4 max_ms 81656 p2_ms 81654 mean_ms 81653 hot p0/c0/l0
dbg_resgate: calls 451 iters 6 iters_max 2 ms_total 0 ms_max 0
pu: p_open=4 p_active=4 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~127 pool generations at p_open=4) barrier_seals=0
pu_opens: 451
pu_route: calls 3680599 bound_hits 3680148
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
pu_seals_natural: 450
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=21 pgs total 3680599 meta 1690858 data 1989741
tag_hist: 0:32877 1:959992 2:730865 3:1 251:1956832 255:32
seal_ntags_hist: 444 1 2 0 0 0 0 0 0
gcseal_ntags_hist: 0 1 2 0 0 0 0 0 0
seal_idle_hist: 447 0 0 0 0 0 0 0
gc_copy_src: host 28061 gc 3049
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 3 demotions 0 handover_inherit_pgs 0
open_pus: 256:655:2728817 251:1757:0 2:1269:7399 1:7942:15
tag_tiers: 0:3:0:3648140 1:27788:1:16 2:22441:1:7400 3:1:0:3594938 251:15306:1:1 255:3:0:3681021
pool_now: 0 0 0 0 0 0 1 2 2 0 162 2 8 3 24 43
part 0 pu: open 4 parked 0 active 4 sealed 247 free 2 | tags_touched 4 pu_per_tag_x100 11275 max 238
part 0: free_lines 2 (min 1) victim 247 full 2 write_credits 4362
busy_ns ch0: 89729175064
busy_ns ch1: 89727400064
busy_ns ch2: 89723750064
busy_ns ch3: 89725982064
