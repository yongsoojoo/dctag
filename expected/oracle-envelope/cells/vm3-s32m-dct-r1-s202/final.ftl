host_wr_pgs: 7912378
gc_wr_pgs: 3385460
gc_rd_pgs: 3385460
gc_execs: 1126
gc_erases: 4504
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1427
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 1126
vic_pu_vpc_sum: 3385460
vic_pu_hist: 199 21 32 62 78 120 103 104 155 173 79 0 0 0 0 0
pool_snaps: 2
pool_lines_sum: 494
pool_vpc_sum: 2994043
pool_cnt_mismatch: 0
pool_hist: 43 7 2 2 2 2 1 1 1 0 127 35 21 33 47 170
vic_pu_zero_n: 138
pool_zero_n: 33
runnerup_n: 1126
runnerup_zero_n: 62
runnerup_vpc_hist: 157 17 7 42 73 93 113 82 171 210 161 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 263041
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
dbg_die_spread: ahead 4/4 max_ms 263043 p2_ms 263023 mean_ms 263023 hot p0/c3/l0
dbg_resgate: calls 967 iters 174 iters_max 5 ms_total 0 ms_max 0
pu: p_open=4 p_active=4 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~127 pool generations at p_open=4) barrier_seals=0
pu_opens: 967
pu_route: calls 7912378 bound_hits 7911411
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
pu_seals_natural: 1375
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=21 pgs total 7912378 meta 4899954 data 3012424
tag_hist: 0:32877 1:3194170 2:1705783 3:1 221:1448419 251:1531096 255:32
seal_ntags_hist: 932 27 4 0 0 0 0 0 0
gcseal_ntags_hist: 12 89 308 3 0 0 0 0 0
seal_idle_hist: 963 0 0 0 0 0 0 0
gc_copy_src: host 1891329 gc 1494131
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 18 demotions 15 handover_inherit_pgs 8132
open_pus: 1:916:0 256:359:142 2:1888:31182 221:4911:76
tag_tiers: 0:3:0:7880844 1:34976:1:1 2:13521:1:31183 3:1:0:7601875 221:12464:1:77 251:4575:0:143 255:3:0:7913725
pool_now: 0 0 0 0 0 0 0 0 0 1 117 15 12 24 45 34
part 0 pu: open 4 parked 0 active 4 sealed 248 free 2 | tags_touched 5 pu_per_tag_x100 19340 max 388
part 0: free_lines 2 (min 0) victim 248 full 1 write_credits 1861
busy_ns ch0: 281741029064
busy_ns ch1: 281747172064
busy_ns ch2: 281752857064
busy_ns ch3: 281772477064
