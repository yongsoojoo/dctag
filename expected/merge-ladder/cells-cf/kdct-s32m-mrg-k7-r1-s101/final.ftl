host_wr_pgs: 38331759
gc_wr_pgs: 7268457
gc_rd_pgs: 7268457
gc_execs: 3512
gc_erases: 14048
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1189
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 3512
vic_pu_vpc_sum: 7268457
vic_pu_hist: 442 107 553 322 838 498 696 56 0 0 0 0 0 0 0 0
pool_snaps: 4
pool_lines_sum: 2356
pool_vpc_sum: 11669869
pool_cnt_mismatch: 0
pool_hist: 262 5 38 6 82 95 134 212 218 230 136 102 65 173 62 536
vic_pu_zero_n: 357
pool_zero_n: 239
runnerup_n: 3512
runnerup_zero_n: 287
runnerup_vpc_hist: 327 30 472 249 887 532 886 129 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 1055418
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
dbg_die_spread: ahead 4/4 max_ms 1055419 p2_ms 1055417 mean_ms 1055411 hot p0/c1/l0
dbg_resgate: calls 4672 iters 86 iters_max 3 ms_total 0 ms_max 0
pu: p_open=9 p_active=9 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~56 pool generations at p_open=9) barrier_seals=0
pu_opens: 4672
pu_route: calls 38331759 bound_hits 38327087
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
pu_seals_natural: 5554
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 38331759 meta 29628 data 38302131
tag_hist: 0:33397 1:25243 2:4384 3:1 45:3430 172:33481785 185:411 206:4783076 255:32
seal_ntags_hist: 4663 1 4 1 0 0 0 0 0
gcseal_ntags_hist: 603 278 1 3 0 0 0 0 0
seal_idle_hist: 4669 0 0 0 0 0 0 0
gc_copy_src: host 5429529 gc 1838928
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 2 demotions 0 handover_inherit_pgs 0
open_pus: 256:186:0 172:6024:4 206:2397:5276
tag_tiers: 0:3:0:38303883 1:17:0:1 2:3:0:490661 3:1:0:38303545 45:5:0:10599 172:54235:1:5 185:3:0:87603 206:11278:1:5277 255:3:0:38337284
pool_now: 0 0 0 0 0 0 39 71 47 47 27 19 17 116 40 132
part 0 pu: open 3 parked 0 active 3 sealed 555 free 2 | tags_touched 3 pu_per_tag_x100 155733 max 4079
part 0: free_lines 2 (min 0) victim 555 full 1487 write_credits 4236
busy_ns ch0: 1117410385064
busy_ns ch1: 1117432618064
busy_ns ch2: 1117430325064
busy_ns ch3: 1117426945064
