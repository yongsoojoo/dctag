host_wr_pgs: 92927472
gc_wr_pgs: 25068
gc_rd_pgs: 25068
gc_execs: 9280
gc_erases: 37120
gc_stall_ns: 0
dsm_trim_pgs: 80445308
waf_x1000: 1000
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 9280
vic_pu_vpc_sum: 25068
vic_pu_hist: 9280 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
pool_snaps: 10
pool_lines_sum: 18933
pool_vpc_sum: 50951867
pool_cnt_mismatch: 0
pool_hist: 9700 281 298 357 576 557 502 651 505 431 436 417 296 244 308 3374
vic_pu_zero_n: 4760
pool_zero_n: 1167
runnerup_n: 9280
runnerup_zero_n: 4503
runnerup_vpc_hist: 9280 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
dbg_gate_breaks: 2104296627
dbg_gate_stall_max_ms: 262
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 1632893
dbg_disp_dbs_max_ms: 18
dbg_disp_gap_max_ms: 4
dbg_admin_cmds: 32
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 312
dbg_chmodel_walk_max: 2241
dbg_rawgate_breaks: 0
dbg_rawgate_stall_max_ms: 0
dbg_wqgate_breaks: 0
dbg_wq_inflight_max: 1023
dbg_enq_drops: 0
dbg_sojourn_max_ms: 326
dbg_sojourn_ge10s: 0
dbg_sojourn_ge20s: 0
dbg_firstvio_latched: 0
dbg_die_spread: ahead 4/4 max_ms 252 p2_ms 251 mean_ms 251 hot p0/c0/l0
dbg_resgate: calls 11322 iters 0 iters_max 0 ms_total 0 ms_max 0
pu: p_open=8 p_active=8 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~63 pool generations at p_open=8) barrier_seals=0
pu_opens: 11322
pu_route: calls 92927472 bound_hits 92916150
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
pu_seals_natural: 11324
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 92927472 meta 0 data 92927472
tag_hist: 0:92927440 255:32
seal_ntags_hist: 11320 1 0 0 0 0 0 0 0
gcseal_ntags_hist: 3 0 0 0 0 0 0 0 0
seal_idle_hist: 11321 0 0 0 0 0 0 0
gc_copy_src: host 25068 gc 0
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 0 demotions 0 handover_inherit_pgs 0
open_pus: 256:4704:0
tag_tiers: 0:65536:0:1 255:3:0:92938765
pool_now: 95 38 48 31 58 92 62 158 101 56 46 51 40 24 21 736
part 0 pu: open 1 parked 0 active 1 sealed 1657 free 2 | tags_touched 1 pu_per_tag_x100 1132200 max 11322
part 0: free_lines 2 (min 1) victim 1657 full 387 write_credits 3059
busy_ns ch0: 2382262185616
busy_ns ch1: 2382263912920
busy_ns ch2: 2382283400048
busy_ns ch3: 2382282407608
