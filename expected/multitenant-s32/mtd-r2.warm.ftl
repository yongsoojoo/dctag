host_wr_pgs: 92708347
gc_wr_pgs: 0
gc_rd_pgs: 0
gc_execs: 9254
gc_erases: 37016
gc_stall_ns: 0
dsm_trim_pgs: 80288954
waf_x1000: 1000
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 9254
vic_pu_vpc_sum: 0
vic_pu_hist: 9254 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
pool_snaps: 10
pool_lines_sum: 16192
pool_vpc_sum: 28076494
pool_cnt_mismatch: 0
pool_hist: 11818 92 100 116 122 186 168 216 186 147 137 133 95 84 76 2516
vic_pu_zero_n: 9254
pool_zero_n: 10595
runnerup_n: 9254
runnerup_zero_n: 9254
runnerup_vpc_hist: 9254 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
dbg_gate_breaks: 2069094452
dbg_gate_stall_max_ms: 266
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 1624454
dbg_disp_dbs_max_ms: 17
dbg_disp_gap_max_ms: 4
dbg_admin_cmds: 32
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 316
dbg_chmodel_walk_max: 2261
dbg_rawgate_breaks: 0
dbg_rawgate_stall_max_ms: 0
dbg_wqgate_breaks: 0
dbg_wq_inflight_max: 1162
dbg_enq_drops: 0
dbg_sojourn_max_ms: 458
dbg_sojourn_ge10s: 0
dbg_sojourn_ge20s: 0
dbg_firstvio_latched: 0
dbg_die_spread: ahead 4/4 max_ms 70 p2_ms 67 mean_ms 67 hot p0/c1/l0
dbg_resgate: calls 11299 iters 295 iters_max 2 ms_total 9 ms_max 0
pu: p_open=8 p_active=8 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~63 pool generations at p_open=8) barrier_seals=0
pu_opens: 11299
pu_route: calls 92708347 bound_hits 92697048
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
pu_seals_natural: 11291
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 92708347 meta 51614 data 92656733
tag_hist: 0:32877 1:45140 2:6473 3:1 49:1135721 55:1135720 88:15903109 89:3520 121:14791702 133:1127127 163:7 166:36051668 173:2271440 178:1135736 185:397 199:8363962 217:1135706 230:8432287 249:1135722 255:32
seal_ntags_hist: 10963 175 39 101 13 0 0 0 0
gcseal_ntags_hist: 0 0 0 0 0 0 0 0 0
seal_idle_hist: 11291 0 0 0 0 0 0 0
gc_copy_src: host 0 gc 0
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 195 demotions 188 handover_inherit_pgs 766563
open_pus: 256:6028:6056 49:3932:152160 133:7002:0 166:2997:6123 173:953:82028 217:868:16088 55:4252:49693 249:5787:116953
tag_tiers: 0:3:0:92686733 1:24:0:6057 2:3:0:731881 3:1:0:91620624 49:165:1:152161 55:5586:1:49694 88:3:0:410709 89:7:0:12170 121:5:0:286821 133:8383:1:1 163:3:0:92686192 166:30698:1:6124 173:1808:1:82029 178:16:0:222285 185:3:0:109915 199:3:0:472002 217:18333:1:16089 230:3:0:42665 249:517:1:116954 255:3:0:92719614
pool_now: 360 17 14 32 22 29 22 48 35 21 30 24 20 16 15 560
part 0 pu: open 8 parked 0 active 8 sealed 1265 free 2 | tags_touched 13 pu_per_tag_x100 86915 max 4386
part 0: free_lines 2 (min 1) victim 1265 full 772 write_credits 1013
busy_ns ch0: 2375684713920
busy_ns ch1: 2375674125432
busy_ns ch2: 2375665221232
busy_ns ch3: 2375655246440
