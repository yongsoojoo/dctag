host_wr_pgs: 186775102
gc_wr_pgs: 148843858
gc_rd_pgs: 148843858
gc_execs: 38846
gc_erases: 155384
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1796
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 38846
vic_pu_vpc_sum: 148843858
vic_pu_hist: 6869 1529 1408 1755 1542 1692 1756 1810 1704 1903 2608 4333 7296 2641 0 0
pool_snaps: 38
pool_lines_sum: 66373
pool_vpc_sum: 387599602
pool_cnt_mismatch: 0
pool_hist: 3102 898 1152 1267 1550 1931 2054 2227 2675 3219 3225 3870 4487 9393 10833 14490
vic_pu_zero_n: 5271
pool_zero_n: 1861
runnerup_n: 38846
runnerup_zero_n: 4487
runnerup_vpc_hist: 6037 1482 1332 1844 1511 1634 1786 1884 1703 1644 2106 3607 7895 4381 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 8129791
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
dbg_die_spread: ahead 4/4 max_ms 8129792 p2_ms 8129732 mean_ms 8129693 hot p0/c3/l0
dbg_resgate: calls 22757 iters 7832 iters_max 12 ms_total 0 ms_max 0
pu: p_open=6 p_active=6 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~85 pool generations at p_open=6) barrier_seals=0
pu_opens: 22757
pu_route: calls 186775102 bound_hits 186752345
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
pu_seals_natural: 40884
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 186775102 meta 86770 data 186688332
tag_hist: 0:32877 1:75433 2:11336 3:1 26:3 88:57459476 121:32425125 163:19047839 166:58682318 199:19040662 255:32
seal_ntags_hist: 22738 10 0 3 0 0 0 0 0
gcseal_ntags_hist: 266 3105 10494 4268 0 0 0 0 0
seal_idle_hist: 22751 0 0 0 0 0 0 0
gc_copy_src: host 56867941 gc 91975917
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 5 demotions 0 handover_inherit_pgs 0
open_pus: 88:6946:0 199:2914:384 166:7243:64 163:2270:128 256:7437:11148 121:8084:320
tag_tiers: 0:3:0:186783079 1:32:0:11149 2:3:0:200699 3:1:0:185658983 26:3:0:186782539 88:27908:1:1 121:12784:1:321 163:6083:1:129 166:13074:1:65 199:5652:1:385 255:3:0:186815960
pool_now: 0 0 0 0 0 0 0 0 0 0 0 0 1 370 600 685
part 0 pu: open 6 parked 0 active 6 sealed 1656 free 3 | tags_touched 6 pu_per_tag_x100 379283 max 7149
part 0: free_lines 3 (min 0) victim 1656 full 382 write_credits 1348
busy_ns ch0: 8430559308064
busy_ns ch1: 8430613615064
busy_ns ch2: 8430694276064
busy_ns ch3: 8430753674064
