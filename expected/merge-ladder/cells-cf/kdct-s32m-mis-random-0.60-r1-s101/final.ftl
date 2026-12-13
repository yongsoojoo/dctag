host_wr_pgs: 38331759
gc_wr_pgs: 9419958
gc_rd_pgs: 9419958
gc_execs: 3777
gc_erases: 15108
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1245
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 3777
vic_pu_vpc_sum: 9419958
vic_pu_hist: 307 146 390 475 400 528 817 608 106 0 0 0 0 0 0 0
pool_snaps: 4
pool_lines_sum: 4410
pool_vpc_sum: 28605090
pool_cnt_mismatch: 0
pool_hist: 228 37 11 30 72 82 86 93 258 269 234 198 137 124 72 2479
vic_pu_zero_n: 229
pool_zero_n: 194
runnerup_n: 3777
runnerup_zero_n: 211
runnerup_vpc_hist: 273 86 279 465 393 485 850 778 168 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 1111605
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
dbg_die_spread: ahead 4/4 max_ms 1111606 p2_ms 1111593 mean_ms 1111593 hot p0/c3/l0
dbg_resgate: calls 4675 iters 877 iters_max 4 ms_total 0 ms_max 0
pu: p_open=9 p_active=9 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~56 pool generations at p_open=9) barrier_seals=0
pu_opens: 4675
pu_route: calls 38331759 bound_hits 38327084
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
pu_seals_natural: 5813
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 38331759 meta 29628 data 38302131
tag_hist: 0:33397 1:25243 2:4384 3:1 11:4799876 26:4783426 32:4770936 45:3706 70:4760094 163:4796284 172:4794351 185:653 206:4773992 208:4785384 255:32
seal_ntags_hist: 4657 1 3 4 1 0 0 0 0
gcseal_ntags_hist: 1 72 512 559 3 0 0 0 0
seal_idle_hist: 4666 0 0 0 0 0 0 0
gc_copy_src: host 6397005 gc 3022953
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 8 demotions 0 handover_inherit_pgs 0
open_pus: 172:5232:1490 11:1506:4 32:6441:255 163:6735:3114 206:1208:514 26:2451:386 70:3176:319 256:2473:0 208:4009:1426
tag_tiers: 0:3:0:38304148 1:17:0:1 2:3:0:490668 3:1:0:38303810 11:11772:1:5 26:6513:1:387 32:10010:1:256 45:33:0:27778 70:6184:1:320 163:7155:1:3115 172:6982:1:1491 185:3:0:87605 206:9228:1:515 208:7636:1:1427 255:3:0:38337549
pool_now: 0 0 0 0 0 0 11 58 51 63 59 34 25 28 109 713
part 0 pu: open 9 parked 0 active 9 sealed 1151 free 2 | tags_touched 9 pu_per_tag_x100 51944 max 585
part 0: free_lines 2 (min 0) victim 1151 full 885 write_credits 3618
busy_ns ch0: 1173598501064
busy_ns ch1: 1173600926064
busy_ns ch2: 1173606867064
busy_ns ch3: 1173620061064
