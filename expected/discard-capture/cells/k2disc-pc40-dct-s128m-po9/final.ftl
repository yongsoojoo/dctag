host_wr_pgs: 50207568
gc_wr_pgs: 0
gc_rd_pgs: 0
gc_execs: 1219
gc_erases: 4876
gc_stall_ns: 0
dsm_trim_pgs: 40682980
waf_x1000: 1000
pgs_per_line: 32832
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 1219
vic_pu_vpc_sum: 0
vic_pu_hist: 1219 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
pool_snaps: 2
pool_lines_sum: 598
pool_vpc_sum: 14585413
pool_cnt_mismatch: 0
pool_hist: 144 1 0 0 0 0 3 2 8 2 3 0 0 1 0 434
vic_pu_zero_n: 1219
pool_zero_n: 128
runnerup_n: 1219
runnerup_zero_n: 1219
runnerup_vpc_hist: 1219 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 1125788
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
dbg_die_spread: ahead 4/4 max_ms 1125789 p2_ms 1125784 mean_ms 1125784 hot p0/c0/l0
dbg_resgate: calls 1535 iters 158 iters_max 2 ms_total 0 ms_max 0
pu: p_open=9 p_active=9 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~14 pool generations at p_open=9) barrier_seals=0
pu_opens: 1535
pu_route: calls 50207568 bound_hits 50206033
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
pu_seals_natural: 1526
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 50207568 meta 66895 data 50140673
tag_hist: 0:32877 1:50178 2:16716 3:1 11:6262939 26:6261478 45:14180 70:6257697 76:6265891 163:6249579 172:6271374 185:1610 208:6259133 217:6263883 255:32
seal_ntags_hist: 1519 1 1 3 2 0 0 0 0
gcseal_ntags_hist: 0 0 0 0 0 0 0 0 0
seal_idle_hist: 1526 0 0 0 0 0 0 0
gc_copy_src: host 0 gc 0
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 8 demotions 0 handover_inherit_pgs 0
open_pus: 76:12307:17878 208:2109:33739 11:5542:4018 217:6818:9935 256:17419:0 163:31148:72622 172:17148:133807 70:4866:27121 26:8579:7
tag_tiers: 0:3:0:50176193 1:27:0:1 2:6:0:309960 3:0:0:50167078 11:8187:1:4019 26:7247:1:8 45:7:0:9871 70:9043:1:27122 76:10594:1:17879 163:6465:1:72623 172:4696:1:133808 185:3:0:4071 208:8908:1:33740 217:10359:1:9936 255:3:0:50209071
pool_now: 18 0 0 0 0 1 1 0 4 1 2 1 0 0 0 272
part 0 pu: open 9 parked 0 active 9 sealed 300 free 3 | tags_touched 9 pu_per_tag_x100 17055 max 191
part 0: free_lines 3 (min 1) victim 300 full 7 write_credits 25392
busy_ns ch0: 1207179912064
busy_ns ch1: 1207175312064
busy_ns ch2: 1207174162064
busy_ns ch3: 1207170712064
