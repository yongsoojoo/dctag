host_wr_pgs: 260314936
gc_wr_pgs: 627783
gc_rd_pgs: 627783
gc_execs: 29748
gc_erases: 118992
gc_stall_ns: 0
dsm_trim_pgs: 246700856
waf_x1000: 1002
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 29748
vic_pu_vpc_sum: 627783
vic_pu_hist: 29455 48 45 53 63 71 13 0 0 0 0 0 0 0 0 0
pool_snaps: 30
pool_lines_sum: 49208
pool_vpc_sum: 164167080
pool_cnt_mismatch: 0
pool_hist: 23914 501 536 544 617 756 1051 1244 1203 1174 817 754 572 526 426 14573
vic_pu_zero_n: 25230
pool_zero_n: 7471
runnerup_n: 29748
runnerup_zero_n: 24600
runnerup_vpc_hist: 29440 56 46 56 63 72 15 0 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 5937492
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
dbg_die_spread: ahead 4/4 max_ms 5937494 p2_ms 5937493 mean_ms 5937491 hot p0/c1/l0
dbg_resgate: calls 31717 iters 1061 iters_max 2 ms_total 0 ms_max 0
pu: p_open=6 p_active=6 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~85 pool generations at p_open=6) barrier_seals=0
pu_opens: 31717
pu_route: calls 260314936 bound_hits 260283219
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
pu_seals_natural: 31787
pu_seals_early: 1
pu_seals_safety: 0
pu_seals_stale: 1
pad_pgs: 2
forfeit_pgs: 2856
dctag: w=24 pgs total 260314936 meta 130138320 data 130176616
tag_hist: 1:43374338 2:43385717 3:43378265 4:43387873 5:43388573 6:43400170
seal_ntags_hist: 30245 1211 256 0 0 0 0 0 0
gcseal_ntags_hist: 36 23 8 9 0 0 0 0 0
seal_idle_hist: 31711 0 0 0 0 0 0 1
gc_copy_src: host 627083 gc 700
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 887 demotions 882 handover_inherit_pgs 3752278
open_pus: 2:3886:576518 1:6445:5511 3:7070:1043088 4:7108:2079688 6:1189:0
tag_tiers: 1:8801:1:5512 2:3:1:576519 3:3:1:1043089 4:3:1:2079689 5:3:0:5155968 6:56736:1:1
pool_now: 167 7 2 2 4 1 63 95 93 84 61 53 37 37 35 806
part 0 pu: open 5 parked 0 active 5 sealed 1547 free 2 | tags_touched 7 pu_per_tag_x100 453100 max 5234
part 0: free_lines 2 (min 0) victim 1547 full 493 write_credits 2119
busy_ns ch0: 6357004430064
busy_ns ch1: 6357004569064
busy_ns ch2: 6356999639064
busy_ns ch3: 6356997236064
