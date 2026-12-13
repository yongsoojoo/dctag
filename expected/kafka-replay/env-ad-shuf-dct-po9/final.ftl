host_wr_pgs: 38331759
gc_wr_pgs: 64052921
gc_rd_pgs: 64052921
gc_execs: 10435
gc_erases: 41740
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 2671
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 10435
vic_pu_vpc_sum: 64052921
vic_pu_hist: 0 0 0 0 0 16 225 561 462 448 815 1223 2207 4478 0 0
pool_snaps: 11
pool_lines_sum: 22072
pool_vpc_sum: 157365978
pool_cnt_mismatch: 0
pool_hist: 0 0 0 0 0 14 113 207 382 469 649 945 1761 4323 6634 6575
vic_pu_zero_n: 0
pool_zero_n: 0
runnerup_n: 10435
runnerup_zero_n: 0
runnerup_vpc_hist: 0 0 0 0 0 15 218 563 460 452 806 1207 2208 4506 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 2541414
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
dbg_die_spread: ahead 4/4 max_ms 2541415 p2_ms 2541414 mean_ms 2541412 hot p0/c3/l0
dbg_resgate: calls 4677 iters 2468 iters_max 14 ms_total 0 ms_max 0
pu: p_open=9 p_active=9 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~56 pool generations at p_open=9) barrier_seals=0
pu_opens: 4677
pu_route: calls 38331759 bound_hits 38327082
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
pu_seals_natural: 12471
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 38331759 meta 29628 data 38302131
tag_hist: 0:33397 1:25243 2:4384 3:1 11:4783116 26:4783119 32:4783106 45:3430 70:4783113 163:4783115 172:4783120 185:411 206:4783076 208:4783096 255:32
seal_ntags_hist: 4656 0 0 9 3 0 0 0 0
gcseal_ntags_hist: 107 1298 3594 2774 30 0 0 0 0
seal_idle_hist: 4668 0 0 0 0 0 0 0
gc_copy_src: host 23170680 gc 40882241
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 8 demotions 0 handover_inherit_pgs 0
open_pus: 32:1870:190 26:1412:254 163:2311:90 208:1530:0 206:2625:449 11:1709:126 172:882:64 256:2036:383 70:2440:255
tag_tiers: 0:3:0:281595 1:38:0:384 2:4:0:13482 3:1:0:26692834 11:8988:1:127 26:8246:1:255 32:8879:1:191 45:8:0:1480 70:7175:1:256 163:8062:1:91 172:8187:1:65 185:3:0:11008 206:7606:1:450 208:8337:1:1 255:3:0:19262282
pool_now: 0 0 0 0 0 0 0 0 0 0 0 0 0 179 910 898
part 0 pu: open 9 parked 0 active 9 sealed 1987 free 2 | tags_touched 9 pu_per_tag_x100 51966 max 583
part 0: free_lines 2 (min 0) victim 1987 full 49 write_credits 640
busy_ns ch0: 2603427945064
busy_ns ch1: 2603428170064
busy_ns ch2: 2603417923064
busy_ns ch3: 2603428548064
