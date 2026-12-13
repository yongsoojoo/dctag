host_wr_pgs: 32839985
gc_wr_pgs: 0
gc_rd_pgs: 0
gc_execs: 2728
gc_erases: 10912
gc_stall_ns: 0
dsm_trim_pgs: 23425940
waf_x1000: 1000
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 2728
vic_pu_vpc_sum: 0
vic_pu_hist: 2728 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
pool_snaps: 3
pool_lines_sum: 1685
pool_vpc_sum: 6998888
pool_cnt_mismatch: 0
pool_hist: 815 0 0 2 1 0 7 3 4 9 4 3 1 2 1 833
vic_pu_zero_n: 2728
pool_zero_n: 785
runnerup_n: 2728
runnerup_zero_n: 2728
runnerup_vpc_hist: 2728 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 743146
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
dbg_die_spread: ahead 4/4 max_ms 743147 p2_ms 743144 mean_ms 743143 hot p0/c0/l0
dbg_resgate: calls 4006 iters 254 iters_max 2 ms_total 0 ms_max 0
pu: p_open=9 p_active=9 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~56 pool generations at p_open=9) barrier_seals=0
pu_opens: 4006
pu_route: calls 32839985 bound_hits 32835979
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
pu_seals_natural: 3997
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 32839985 meta 42889 data 32797096
tag_hist: 0:32877 1:32568 2:10320 3:1 11:4102077 26:4094851 45:9308 70:4096703 76:4094867 163:4068646 172:4105721 185:1057 208:4094468 217:4096489 255:32
seal_ntags_hist: 3986 1 5 1 4 0 0 0 0
gcseal_ntags_hist: 0 0 0 0 0 0 0 0 0
seal_idle_hist: 3997 0 0 0 0 0 0 0
gc_copy_src: host 0 gc 0
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 8 demotions 0 handover_inherit_pgs 0
open_pus: 11:2131:135913 217:4751:3198 172:5775:132551 26:3113:0 76:516:26761 256:7096:2868 70:4965:11392 208:2730:19585 163:1532:167868
tag_tiers: 0:3:0:32811078 1:39:0:2869 2:3:0:167872 3:1:0:32801962 11:349:1:135914 26:8535:1:1 45:3:0:5668 70:19370:1:11393 76:10668:1:26762 163:46:1:167869 172:420:1:132552 185:3:0:44282 208:13584:1:19586 217:12526:1:3199 255:3:0:32843959
pool_now: 126 0 0 1 0 1 5 0 0 0 3 1 3 0 0 340
part 0 pu: open 9 parked 0 active 9 sealed 480 free 1 | tags_touched 9 pu_per_tag_x100 44511 max 500
part 0: free_lines 1 (min 1) victim 480 full 789 write_credits 223
busy_ns ch0: 796362662064
busy_ns ch1: 796359212064
busy_ns ch2: 796359212064
busy_ns ch3: 796352312064
