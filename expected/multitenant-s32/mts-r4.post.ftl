host_wr_pgs: 231309875
gc_wr_pgs: 102136567
gc_rd_pgs: 102136567
gc_execs: 38583
gc_erases: 154332
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1441
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 38583
vic_pu_vpc_sum: 102136567
vic_pu_hist: 9194 913 1180 1629 2258 3062 4111 6047 6962 3227 0 0 0 0 0 0
pool_snaps: 38
pool_lines_sum: 53260
pool_vpc_sum: 326826086
pool_cnt_mismatch: 0
pool_hist: 7284 283 351 342 353 403 441 480 637 1998 3500 2941 2666 2177 1941 27463
vic_pu_zero_n: 8221
pool_zero_n: 5921
runnerup_n: 38583
runnerup_zero_n: 7174
runnerup_vpc_hist: 7519 155 221 250 413 967 1976 5452 12462 9168 0 0 0 0 0 0
dbg_gate_breaks: 29419505262
dbg_gate_stall_max_ms: 1953
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 4962194
dbg_disp_dbs_max_ms: 5
dbg_disp_gap_max_ms: 4
dbg_admin_cmds: 52
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 2126
dbg_chmodel_walk_max: 2749
dbg_rawgate_breaks: 30306554
dbg_rawgate_stall_max_ms: 126
dbg_wqgate_breaks: 0
dbg_wq_inflight_max: 3334
dbg_enq_drops: 0
dbg_sojourn_max_ms: 2409
dbg_sojourn_ge10s: 0
dbg_sojourn_ge20s: 0
dbg_firstvio_latched: 0
dbg_die_spread: ahead 0/4 max_ms 0 p2_ms 0 mean_ms 0 hot p0/c0/l0
dbg_resgate: calls 28185 iters 2744 iters_max 5 ms_total 809 ms_max 1
pu: p_open=8 p_active=8 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~63 pool generations at p_open=8) barrier_seals=0
pu_opens: 28185
pu_route: calls 231309875 bound_hits 231281690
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
pu_seals_natural: 40620
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 231309875 meta 193189 data 231116686
tag_hist: 0:32877 1:161271 2:31917 3:1 14:6119884 55:6119985 60:6119869 88:46564169 89:17772 121:29162182 151:6119944 163:7 166:74063928 185:2076 187:6119870 189:6120021 199:16161074 230:16153338 232:6119797 249:6119861 255:32
seal_ntags_hist: 21809 2596 1638 1910 224 0 0 0 0
gcseal_ntags_hist: 262 982 2821 5801 2573 4 0 0 0
seal_idle_hist: 28177 0 0 0 0 0 0 0
gc_copy_src: host 55074560 gc 47062007
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 4397 demotions 4388 handover_inherit_pgs 18227054
open_pus: 256:5761:0 14:2571:14 249:1904:115 189:5334:122 55:3277:55 88:4790:24991 151:7120:114 60:2302:13
tag_tiers: 0:3:0:231317590 1:31:0:1 2:3:0:16 3:1:0:230301669 14:5209:1:15 55:4428:1:56 60:11832:1:14 88:4752:1:25001 89:3:0:2 121:22:0:24997 151:9501:1:115 163:3:0:231317049 166:942:0:23681 185:3:0:124 187:4101:1:54 189:7142:1:123 199:3:0:890318 230:282:0:117 232:6384:1:53 249:10916:1:116 255:3:0:231350471
pool_now: 0 0 0 0 1 0 0 2 6 98 79 81 66 61 57 869
part 0 pu: open 8 parked 0 active 8 sealed 1320 free 2 | tags_touched 14 pu_per_tag_x100 201321 max 8928
part 0: free_lines 2 (min 0) victim 1320 full 717 write_credits 518
busy_ns ch0: 8706327993096
busy_ns ch1: 8706440982456
busy_ns ch2: 8706595825952
busy_ns ch3: 8706731807504
