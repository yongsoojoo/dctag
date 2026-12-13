host_wr_pgs: 92537109
gc_wr_pgs: 23548
gc_rd_pgs: 23548
gc_execs: 9232
gc_erases: 36928
gc_stall_ns: 0
dsm_trim_pgs: 80127249
waf_x1000: 1000
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 9232
vic_pu_vpc_sum: 23548
vic_pu_hist: 9232 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
pool_snaps: 10
pool_lines_sum: 18986
pool_vpc_sum: 51217660
pool_cnt_mismatch: 0
pool_hist: 9869 239 372 372 457 537 433 563 503 446 395 419 322 267 306 3486
vic_pu_zero_n: 4784
pool_zero_n: 1288
runnerup_n: 9232
runnerup_zero_n: 4509
runnerup_vpc_hist: 9232 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
dbg_gate_breaks: 2232200008
dbg_gate_stall_max_ms: 264
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 1623641
dbg_disp_dbs_max_ms: 16
dbg_disp_gap_max_ms: 4
dbg_admin_cmds: 30
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 314
dbg_chmodel_walk_max: 1482
dbg_rawgate_breaks: 0
dbg_rawgate_stall_max_ms: 0
dbg_wqgate_breaks: 0
dbg_wq_inflight_max: 1025
dbg_enq_drops: 0
dbg_sojourn_max_ms: 318
dbg_sojourn_ge10s: 0
dbg_sojourn_ge20s: 0
dbg_firstvio_latched: 0
dbg_die_spread: ahead 4/4 max_ms 278 p2_ms 278 mean_ms 278 hot p0/c1/l0
dbg_resgate: calls 11275 iters 0 iters_max 0 ms_total 0 ms_max 0
pu: p_open=8 p_active=8 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~63 pool generations at p_open=8) barrier_seals=0
pu_opens: 11275
pu_route: calls 92537109 bound_hits 92525834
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
pu_seals_natural: 11276
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 92537109 meta 0 data 92537109
tag_hist: 0:92537077 255:32
seal_ntags_hist: 11273 1 0 0 0 0 0 0 0
gcseal_ntags_hist: 2 0 0 0 0 0 0 0 0
seal_idle_hist: 11274 0 0 0 0 0 0 0
gc_copy_src: host 23548 gc 0
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 0 demotions 0 handover_inherit_pgs 0
open_pus: 256:117:0
tag_tiers: 0:65536:0:1 255:3:0:92548354
pool_now: 148 28 47 59 56 84 33 116 99 49 36 43 28 30 31 768
part 0 pu: open 1 parked 0 active 1 sealed 1655 free 2 | tags_touched 1 pu_per_tag_x100 1127500 max 11275
part 0: free_lines 2 (min 1) victim 1655 full 389 write_credits 958
busy_ns ch0: 2372293071264
busy_ns ch1: 2372296296448
busy_ns ch2: 2372318859408
busy_ns ch3: 2372303422048
