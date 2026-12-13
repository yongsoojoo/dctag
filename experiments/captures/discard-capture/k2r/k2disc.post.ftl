host_wr_pgs: 50207568
gc_wr_pgs: 0
gc_rd_pgs: 0
gc_execs: 136
gc_erases: 544
gc_stall_ns: 0
dsm_trim_pgs: 40682980
waf_x1000: 1000
pgs_per_line: 131088
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 136
vic_pu_vpc_sum: 0
vic_pu_hist: 136 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
pool_snaps: 1
pool_lines_sum: 245
pool_vpc_sum: 8632355
pool_cnt_mismatch: 0
pool_hist: 175 1 0 1 0 0 0 2 2 1 0 0 0 0 0 63
vic_pu_zero_n: 136
pool_zero_n: 149
runnerup_n: 136
runnerup_zero_n: 136
runnerup_vpc_hist: 136 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 925320
dbg_disp_dbs_max_ms: 7
dbg_disp_gap_max_ms: 4
dbg_admin_cmds: 40
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 461
dbg_chmodel_walk_max: 1972
dbg_rawgate_breaks: 0
dbg_rawgate_stall_max_ms: 0
dbg_wqgate_breaks: 0
dbg_wq_inflight_max: 1630
dbg_enq_drops: 0
dbg_sojourn_max_ms: 308
dbg_sojourn_ge10s: 0
dbg_sojourn_ge20s: 0
dbg_firstvio_latched: 0
dbg_die_spread: ahead 4/4 max_ms 442 p2_ms 440 mean_ms 441 hot p0/c3/l0
dbg_resgate: calls 388 iters 34 iters_max 2 ms_total 15 ms_max 0
pu: p_open=8 p_active=8 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~3 pool generations at p_open=8) barrier_seals=0
pu_opens: 388
pu_route: calls 50207568 bound_hits 50207180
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
pu_seals_natural: 380
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 50207568 meta 66895 data 50140673
tag_hist: 0:32877 1:50178 2:16716 3:1 11:6262939 26:6261478 45:14180 70:6257697 76:6265891 163:6249579 172:6271374 185:1610 208:6259133 217:6263883 255:32
seal_ntags_hist: 322 0 0 47 11 0 0 0 0
gcseal_ntags_hist: 0 0 0 0 0 0 0 0 0
seal_idle_hist: 380 0 0 0 0 0 0 0
gc_copy_src: host 0 gc 0
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 125 lambda_shift 2 evict_margin 2 promotions 8 demotions 0 handover_inherit_pgs 0
open_pus: 172:32139:133802 217:102612:9934 208:87534:33736 76:38983:17876 163:55482:72616 11:36030:4018 26:34573:7 256:6775:0
tag_tiers: 0:3:0:50175047 1:54:0:1 2:17:0:309952 3:0:0:50165932 11:8388:1:4019 26:8154:1:8 45:14:0:9870 70:8561:1:27120 76:7627:1:17877 163:8787:1:72617 172:7415:1:133803 185:3:0:4071 208:8079:1:33737 217:8431:1:9935 255:3:0:50207924
pool_now: 174 0 0 0 0 0 0 1 0 0 0 1 0 1 0 67
part 0 pu: open 8 parked 0 active 8 sealed 244 free 3 | tags_touched 8 pu_per_tag_x100 4850 max 59
part 0: free_lines 3 (min 1) victim 244 full 0 write_credits 130224
busy_ns ch0: 1258919884760
busy_ns ch1: 1258928457312
busy_ns ch2: 1258928331728
busy_ns ch3: 1258918959344
