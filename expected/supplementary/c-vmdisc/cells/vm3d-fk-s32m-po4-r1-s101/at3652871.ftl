host_wr_pgs: 3652874
gc_wr_pgs: 104880
gc_rd_pgs: 104880
gc_execs: 207
gc_erases: 828
gc_stall_ns: 0
dsm_trim_pgs: 397801
waf_x1000: 1028
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 207
vic_pu_vpc_sum: 104880
vic_pu_hist: 144 11 17 34 1 0 0 0 0 0 0 0 0 0 0 0
pool_snaps: 1
pool_lines_sum: 241
pool_vpc_sum: 1387048
pool_cnt_mismatch: 0
pool_hist: 45 3 0 1 2 1 2 1 3 3 17 20 2 5 5 131
vic_pu_zero_n: 46
pool_zero_n: 17
runnerup_n: 207
runnerup_zero_n: 32
runnerup_vpc_hist: 100 10 9 84 4 0 0 0 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 83098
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
dbg_die_spread: ahead 4/4 max_ms 83099 p2_ms 83098 mean_ms 83097 hot p0/c0/l0
dbg_resgate: calls 447 iters 30 iters_max 3 ms_total 0 ms_max 0
pu: p_open=4 p_active=4 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~127 pool generations at p_open=4) barrier_seals=0
pu_opens: 447
pu_route: calls 3652874 bound_hits 3652427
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
pu_seals_natural: 455
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=21 pgs total 3652874 meta 2323736 data 1329138
tag_hist: 1:265188 2:1029185 3:1029363 4:1329138
seal_ntags_hist: 424 14 5 0 0 0 0 0 0
gcseal_ntags_hist: 0 1 11 0 0 0 0 0 0
seal_idle_hist: 443 0 0 0 0 0 0 0
gc_copy_src: host 104880 gc 0
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 13 demotions 9 handover_inherit_pgs 24584
open_pus: 2:3101:44 256:6656:97 1:2541:0 3:4432:4
tag_tiers: 1:7628:1:1 2:32832:1:45 3:18764:1:5 4:6307:1:98
pool_now: 0 0 0 15 24 3 1 6 12 8 7 5 2 56 86 13
part 0 pu: open 4 parked 0 active 4 sealed 238 free 3 | tags_touched 5 pu_per_tag_x100 8940 max 156
part 0: free_lines 3 (min 0) victim 238 full 10 write_credits 5058
busy_ns ch0: 91037000064
busy_ns ch1: 91036078064
busy_ns ch2: 91031888064
busy_ns ch3: 91032922064
