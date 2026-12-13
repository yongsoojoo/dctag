host_wr_pgs: 259222601
gc_wr_pgs: 227397615
gc_rd_pgs: 227397615
gc_execs: 57242
gc_erases: 228968
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1877
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 57242
vic_pu_vpc_sum: 227397615
vic_pu_hist: 12416 620 736 839 968 1190 1697 2290 3518 5546 8182 10841 8334 65 0 0
pool_snaps: 56
pool_lines_sum: 87459
pool_vpc_sum: 553020301
pool_cnt_mismatch: 0
pool_hist: 5635 696 844 1023 1234 1390 1529 1805 1854 1996 2221 2317 5431 15452 15109 28923
vic_pu_zero_n: 11228
pool_zero_n: 4038
runnerup_n: 57242
runnerup_zero_n: 9452
runnerup_vpc_hist: 10939 571 587 770 979 1007 1039 942 1251 1561 2844 9506 24889 357 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 11829660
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
dbg_die_spread: ahead 4/4 max_ms 11829661 p2_ms 11829474 mean_ms 11829381 hot p0/c3/l0
dbg_resgate: calls 31583 iters 37 iters_max 6 ms_total 0 ms_max 0
pu: p_open=6 p_active=6 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~85 pool generations at p_open=6) barrier_seals=0
pu_opens: 31583
pu_route: calls 259222601 bound_hits 259191018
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
pu_seals_natural: 59285
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 259222601 meta 133232 data 259089369
tag_hist: 0:32877 1:114555 2:18676 3:1 26:7 166:259056453 255:32
seal_ntags_hist: 31563 16 2 0 0 0 0 0 0
gcseal_ntags_hist: 27342 311 51 0 0 0 0 0 0
seal_idle_hist: 31581 0 0 0 0 0 0 0
gc_copy_src: host 82431252 gc 144966363
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 1 demotions 0 handover_inherit_pgs 0
open_pus: 166:4404:4 256:1349:0
tag_tiers: 0:3:0:259248975 1:21:0:1 2:3:0:470963 3:1:0:258124881 26:3:0:259248435 166:65516:1:5 255:3:0:259281856
pool_now: 0 0 0 0 0 0 0 0 0 0 0 2 31 449 399 678
part 0 pu: open 2 parked 0 active 2 sealed 1559 free 2 | tags_touched 2 pu_per_tag_x100 1579150 max 31561
part 0: free_lines 2 (min 0) victim 1559 full 484 write_credits 3107
busy_ns ch0: 12246797611064
busy_ns ch1: 12247024731064
busy_ns ch2: 12247190640064
busy_ns ch3: 12247377899064
