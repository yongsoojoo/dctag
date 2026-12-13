host_wr_pgs: 260314936
gc_wr_pgs: 613646
gc_rd_pgs: 613646
gc_execs: 29747
gc_erases: 118988
gc_stall_ns: 0
dsm_trim_pgs: 246700856
waf_x1000: 1002
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 29747
vic_pu_vpc_sum: 613646
vic_pu_hist: 29456 47 49 54 63 77 1 0 0 0 0 0 0 0 0 0
pool_snaps: 30
pool_lines_sum: 49236
pool_vpc_sum: 164106600
pool_cnt_mismatch: 0
pool_hist: 23922 487 593 517 654 870 1095 1119 1078 1119 890 746 610 544 455 14537
vic_pu_zero_n: 25261
pool_zero_n: 7479
runnerup_n: 29747
runnerup_zero_n: 24630
runnerup_vpc_hist: 29442 53 50 58 63 79 2 0 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 5937126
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
dbg_die_spread: ahead 4/4 max_ms 5937127 p2_ms 5937123 mean_ms 5937122 hot p0/c0/l0
dbg_resgate: calls 31718 iters 1062 iters_max 2 ms_total 0 ms_max 0
pu: p_open=6 p_active=6 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~85 pool generations at p_open=6) barrier_seals=0
pu_opens: 31718
pu_route: calls 260314936 bound_hits 260283218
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
pu_seals_natural: 31786
pu_seals_early: 1
pu_seals_safety: 0
pu_seals_stale: 1
pad_pgs: 6
forfeit_pgs: 2628
dctag: w=24 pgs total 260314936 meta 130138269 data 130176667
tag_hist: 1:43374287 2:43385717 3:43378265 4:43387937 5:43388573 6:43400157
seal_ntags_hist: 30251 1201 261 0 0 0 0 0 0
gcseal_ntags_hist: 34 22 9 9 0 0 0 0 0
seal_idle_hist: 31712 0 0 0 0 0 0 1
gc_copy_src: host 612947 gc 699
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 887 demotions 882 handover_inherit_pgs 3669689
open_pus: 6:3010:0 3:795:1043088 4:3017:2079689 1:6570:5511 2:3874:576518
tag_tiers: 1:8801:1:5512 2:3:1:576519 3:3:1:1043089 4:3:1:2079690 5:3:0:5155968 6:56736:1:1
pool_now: 163 3 7 2 6 3 80 80 83 80 68 59 42 40 32 806
part 0 pu: open 5 parked 0 active 5 sealed 1554 free 2 | tags_touched 7 pu_per_tag_x100 453114 max 5239
part 0: free_lines 2 (min 0) victim 1554 full 486 write_credits 844
busy_ns ch0: 6356637780064
busy_ns ch1: 6356634415064
busy_ns ch2: 6356628394064
busy_ns ch3: 6356630705064
