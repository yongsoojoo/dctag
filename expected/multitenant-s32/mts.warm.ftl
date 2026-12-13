host_wr_pgs: 92892177
gc_wr_pgs: 5444413
gc_rd_pgs: 5444413
gc_execs: 9939
gc_erases: 39756
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1058
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 9939
vic_pu_vpc_sum: 5444413
vic_pu_hist: 7890 173 233 250 275 324 300 354 140 0 0 0 0 0 0 0
pool_snaps: 10
pool_lines_sum: 15866
pool_vpc_sum: 49936954
pool_cnt_mismatch: 0
pool_hist: 7231 310 305 341 344 374 439 424 527 442 411 324 253 235 230 3676
vic_pu_zero_n: 7435
pool_zero_n: 5893
runnerup_n: 9939
runnerup_zero_n: 7076
runnerup_vpc_hist: 7457 101 244 223 210 388 427 511 378 0 0 0 0 0 0 0
dbg_gate_breaks: 3119429619
dbg_gate_stall_max_ms: 958
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 1618395
dbg_disp_dbs_max_ms: 1
dbg_disp_gap_max_ms: 4
dbg_admin_cmds: 32
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 1008
dbg_chmodel_walk_max: 2202
dbg_rawgate_breaks: 0
dbg_rawgate_stall_max_ms: 0
dbg_wqgate_breaks: 0
dbg_wq_inflight_max: 1047
dbg_enq_drops: 0
dbg_sojourn_max_ms: 1008
dbg_sojourn_ge10s: 0
dbg_sojourn_ge20s: 0
dbg_firstvio_latched: 0
dbg_die_spread: ahead 4/4 max_ms 481 p2_ms 480 mean_ms 480 hot p0/c0/l0
dbg_resgate: calls 11322 iters 392 iters_max 4 ms_total 51 ms_max 1
pu: p_open=8 p_active=8 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~63 pool generations at p_open=8) barrier_seals=0
pu_opens: 11322
pu_route: calls 92892177 bound_hits 92880855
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
pu_seals_natural: 11977
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 92892177 meta 52369 data 92839808
tag_hist: 0:32877 1:45523 2:6845 3:1 25:1247581 55:1247592 60:1247569 88:15686199 89:3854 121:14474666 163:7 166:35822913 173:1247600 185:436 189:1247632 199:8483531 217:1247559 230:8354564 232:1247594 249:1247602 255:32
seal_ntags_hist: 10295 453 275 268 23 0 0 0 0
gcseal_ntags_hist: 13 113 298 224 15 0 0 0 0
seal_idle_hist: 11314 0 0 0 0 0 0 0
gc_copy_src: host 4046446 gc 1397967
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 705 demotions 697 handover_inherit_pgs 3060431
open_pus: 217:25:471040 199:7317:64 88:276:0 232:4754:439393 249:4797:445131 173:2225:439933 256:495:2243 166:6976:128063
tag_tiers: 0:3:0:92871249 1:45:0:11588 2:3:0:558014 3:1:0:91828613 25:3:0:435562 55:3:1:435069 60:3:0:433170 88:55539:1:1 89:6:0:11661 121:3:0:536792 163:3:0:92870708 166:806:1:128064 173:3:1:439934 185:3:0:104833 189:3:0:445132 199:9142:1:65 217:3:1:471041 230:3:0:65796 232:3:1:439394 249:3:1:433722 255:3:0:92904130
pool_now: 0 0 0 0 0 0 0 13 54 83 81 71 63 53 64 842
part 0 pu: open 8 parked 0 active 8 sealed 1324 free 1 | tags_touched 14 pu_per_tag_x100 80871 max 4356
part 0: free_lines 1 (min 0) victim 1324 full 714 write_credits 3471
busy_ns ch0: 2529395435024
busy_ns ch1: 2529388656536
busy_ns ch2: 2529415651632
busy_ns ch3: 2529415317816
