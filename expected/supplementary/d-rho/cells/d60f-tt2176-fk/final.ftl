host_wr_pgs: 259222601
gc_wr_pgs: 24283656
gc_rd_pgs: 24283656
gc_execs: 32369
gc_erases: 129476
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1093
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 32369
vic_pu_vpc_sum: 24283656
vic_pu_hist: 22131 1209 1296 1482 1602 1868 1807 944 30 0 0 0 0 0 0 0
pool_snaps: 32
pool_lines_sum: 51378
pool_vpc_sum: 255883576
pool_cnt_mismatch: 0
pool_hist: 13077 486 525 521 485 651 767 1486 2426 2166 2045 1706 1412 1264 1083 21278
vic_pu_zero_n: 16749
pool_zero_n: 4439
runnerup_n: 32369
runnerup_zero_n: 10718
runnerup_vpc_hist: 18077 684 920 1183 1821 2876 3980 2740 88 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 6529332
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
dbg_die_spread: ahead 4/4 max_ms 6529333 p2_ms 6529265 mean_ms 6529239 hot p0/c3/l0
dbg_resgate: calls 31585 iters 2126 iters_max 4 ms_total 0 ms_max 0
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
pu_seals_natural: 34537
pu_seals_early: 2
pu_seals_safety: 0
pu_seals_stale: 2
pad_pgs: 16
forfeit_pgs: 4644
dctag: w=24 pgs total 259222601 meta 129590473 data 129632128
tag_hist: 1:43193174 2:43194430 3:43202869 4:43205527 5:43208234 6:43218367
seal_ntags_hist: 29276 1843 461 1 0 0 0 0 0
gcseal_ntags_hist: 33 317 1669 939 0 0 0 0 0
seal_idle_hist: 31579 0 0 0 0 0 0 2
gc_copy_src: host 16538117 gc 7745539
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 1464 demotions 1459 handover_inherit_pgs 5984874
open_pus: 1:1103:5086 6:3298:0 2:3813:1155182 3:2199:2228327
tag_tiers: 1:2993:1:5087 2:3:1:1155183 3:3:1:2228328 4:3:1:4327800 5:3:0:13423035 6:62546:1:1
pool_now: 6 0 0 1 6 9 21 39 139 112 103 93 68 62 62 989
part 0 pu: open 4 parked 0 active 4 sealed 1710 free 1 | tags_touched 7 pu_per_tag_x100 451214 max 5130
part 0: free_lines 1 (min 0) victim 1710 full 460 write_credits 610
busy_ns ch0: 6946863094064
busy_ns ch1: 6946928054064
busy_ns ch2: 6946981638064
busy_ns ch3: 6947050468064
