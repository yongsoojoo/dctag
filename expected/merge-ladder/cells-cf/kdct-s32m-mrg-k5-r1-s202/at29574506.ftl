host_wr_pgs: 29574510
gc_wr_pgs: 1747261
gc_rd_pgs: 1747261
gc_execs: 1773
gc_erases: 7092
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1059
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 1773
vic_pu_vpc_sum: 1747261
vic_pu_hist: 828 73 258 355 82 120 57 0 0 0 0 0 0 0 0 0
pool_snaps: 2
pool_lines_sum: 1182
pool_vpc_sum: 4871576
pool_cnt_mismatch: 0
pool_hist: 309 4 2 77 25 38 123 26 27 117 20 13 47 20 5 329
vic_pu_zero_n: 722
pool_zero_n: 295
runnerup_n: 1773
runnerup_zero_n: 633
runnerup_vpc_hist: 698 37 220 474 94 126 124 0 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 711845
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
dbg_die_spread: ahead 4/4 max_ms 711846 p2_ms 711839 mean_ms 711838 hot p0/c1/l0
dbg_resgate: calls 3606 iters 236 iters_max 3 ms_total 0 ms_max 0
pu: p_open=9 p_active=9 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~56 pool generations at p_open=9) barrier_seals=0
pu_opens: 3606
pu_route: calls 29574510 bound_hits 29570904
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
pu_seals_natural: 3813
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 29574510 meta 22613 data 29551897
tag_hist: 0:33397 1:19335 2:3277 3:1 32:3695474 45:2730 172:18467937 185:316 206:3657313 208:3694698 255:32
seal_ntags_hist: 3595 1 3 1 1 0 0 0 0
gcseal_ntags_hist: 42 80 87 3 0 0 0 0 0
seal_idle_hist: 3601 0 0 0 0 0 0 0
gc_copy_src: host 1623347 gc 123914
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 4 demotions 0 handover_inherit_pgs 0
open_pus: 32:6557:0 256:2937:13957 172:1093:64 208:5785:128 206:1130:2002
tag_tiers: 0:3:0:29544895 1:32:0:13958 2:3:0:337960 3:1:0:29544557 32:9861:1:1 45:3:0:18641 172:43191:1:65 185:3:0:33759 206:3712:1:2003 208:8734:1:129 255:3:0:29578296
pool_now: 0 0 0 0 1 0 124 36 31 88 38 23 21 18 13 197
part 0 pu: open 5 parked 0 active 5 sealed 590 free 2 | tags_touched 5 pu_per_tag_x100 72120 max 2250
part 0: free_lines 2 (min 0) victim 590 full 1450 write_credits 1219
busy_ns ch0: 759655265064
busy_ns ch1: 759669313064
busy_ns ch2: 759662443064
busy_ns ch3: 759657582064
