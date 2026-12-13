host_wr_pgs: 198659693
gc_wr_pgs: 1268890
gc_rd_pgs: 1268890
gc_execs: 1275
gc_erases: 5100
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1006
pgs_per_line: 131088
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 1275
vic_pu_vpc_sum: 1268890
vic_pu_hist: 1260 15 0 0 0 0 0 0 0 0 0 0 0 0 0 0
pool_snaps: 2
pool_lines_sum: 493
pool_vpc_sum: 17340242
pool_cnt_mismatch: 0
pool_hist: 174 73 40 36 23 21 8 10 9 14 10 7 7 10 9 42
vic_pu_zero_n: 641
pool_zero_n: 81
runnerup_n: 1275
runnerup_zero_n: 429
runnerup_vpc_hist: 1239 36 0 0 0 0 0 0 0 0 0 0 0 0 0 0
dbg_gate_breaks: 2883423802
dbg_gate_stall_max_ms: 675
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 7721678
dbg_disp_dbs_max_ms: 3
dbg_disp_gap_max_ms: 4
dbg_admin_cmds: 68
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 1281
dbg_chmodel_walk_max: 2927
dbg_rawgate_breaks: 0
dbg_rawgate_stall_max_ms: 0
dbg_wqgate_breaks: 0
dbg_wq_inflight_max: 1875
dbg_enq_drops: 0
dbg_sojourn_max_ms: 1395
dbg_sojourn_ge10s: 0
dbg_sojourn_ge20s: 0
dbg_firstvio_latched: 0
dbg_die_spread: ahead 0/4 max_ms 0 p2_ms 0 mean_ms 0 hot p0/c0/l0
dbg_resgate: calls 1519 iters 150 iters_max 3 ms_total 77 ms_max 2
pu: p_open=8 p_active=8 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~3 pool generations at p_open=8) barrier_seals=0
pu_opens: 1519
pu_route: calls 198659693 bound_hits 198658174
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
pu_seals_natural: 1522
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 198659693 meta 103592 data 198556101
tag_hist: 0:32877 1:81855 2:21736 3:1 26:7 88:47754062 121:36266245 163:22540276 166:73356462 199:18606140 255:32
seal_ntags_hist: 1508 0 3 2 0 0 0 0 0
gcseal_ntags_hist: 0 0 0 9 0 0 0 0 0
seal_idle_hist: 1513 0 0 0 0 0 0 0
gc_copy_src: host 1268890 gc 0
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 125 lambda_shift 2 evict_margin 2 promotions 5 demotions 0 handover_inherit_pgs 0
open_pus: 199:40862:18059 88:14107:6 256:97167:0 163:31773:3 121:107056:14 166:32584:10
tag_tiers: 0:3:0:198628312 1:24:0:1 2:12:0:29754 3:0:0:197722587 26:0:0:198627772 88:7039:1:7 121:16377:1:15 163:8602:1:4 166:27063:1:11 199:6420:1:18060 255:3:0:198661189
pool_now: 2 40 38 26 27 18 9 12 11 10 7 8 9 5 3 22
part 0 pu: open 6 parked 0 active 6 sealed 247 free 2 | tags_touched 6 pu_per_tag_x100 25316 max 559
part 0: free_lines 2 (min 0) victim 247 full 0 write_credits 64258
busy_ns ch0: 5069575123048
busy_ns ch1: 5069555584248
busy_ns ch2: 5069555143568
busy_ns ch3: 5069571405912
