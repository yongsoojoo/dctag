host_wr_pgs: 38331759
gc_wr_pgs: 9479601
gc_rd_pgs: 9479601
gc_execs: 3784
gc_erases: 15136
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1247
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 3784
vic_pu_vpc_sum: 9479601
vic_pu_hist: 303 155 362 487 355 578 850 571 123 0 0 0 0 0 0 0
pool_snaps: 4
pool_lines_sum: 4427
pool_vpc_sum: 28745544
pool_cnt_mismatch: 0
pool_hist: 227 39 8 30 77 89 78 101 268 246 243 177 143 118 90 2493
vic_pu_zero_n: 234
pool_zero_n: 194
runnerup_n: 3784
runnerup_zero_n: 210
runnerup_vpc_hist: 271 105 265 455 331 499 980 692 186 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 1113160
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
dbg_die_spread: ahead 4/4 max_ms 1113161 p2_ms 1113149 mean_ms 1113145 hot p0/c3/l0
dbg_resgate: calls 4676 iters 885 iters_max 5 ms_total 0 ms_max 0
pu: p_open=9 p_active=9 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~56 pool generations at p_open=9) barrier_seals=0
pu_opens: 4676
pu_route: calls 38331759 bound_hits 38327083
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
pu_seals_natural: 5821
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 38331759 meta 29628 data 38302131
tag_hist: 0:33397 1:25243 2:4384 3:1 11:4797750 26:4782421 32:4776064 45:3752 70:4760264 163:4791305 172:4792892 185:687 206:4772582 208:4790985 255:32
seal_ntags_hist: 4658 1 3 4 1 0 0 0 0
gcseal_ntags_hist: 8 59 525 556 6 0 0 0 0
seal_idle_hist: 4667 0 0 0 0 0 0 0
gc_copy_src: host 6411146 gc 3068455
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 8 demotions 0 handover_inherit_pgs 0
open_pus: 11:55:4 208:1274:1428 26:15:387 163:1820:3116 206:8006:516 256:3314:0 32:3361:256 70:3405:320 172:3773:1492
tag_tiers: 0:3:0:38304156 1:17:0:1 2:3:0:490670 3:1:0:38303818 11:11676:1:5 26:6595:1:388 32:9985:1:257 45:33:0:27779 70:6141:1:321 163:7187:1:3117 172:6916:1:1493 185:3:0:87607 206:9259:1:517 208:7723:1:1429 255:3:0:38337557
pool_now: 0 0 0 0 0 0 12 50 68 61 53 32 28 19 104 725
part 0 pu: open 9 parked 0 active 9 sealed 1152 free 1 | tags_touched 9 pu_per_tag_x100 51955 max 585
part 0: free_lines 1 (min 0) victim 1152 full 885 write_credits 893
busy_ns ch0: 1175163094064
busy_ns ch1: 1175151177064
busy_ns ch2: 1175146557064
busy_ns ch3: 1175174667064
