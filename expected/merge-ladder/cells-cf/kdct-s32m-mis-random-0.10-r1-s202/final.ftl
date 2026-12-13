host_wr_pgs: 38331759
gc_wr_pgs: 606127
gc_rd_pgs: 606127
gc_execs: 2704
gc_erases: 10816
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1015
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 2704
vic_pu_vpc_sum: 606127
vic_pu_hist: 2461 243 0 0 0 0 0 0 0 0 0 0 0 0 0 0
pool_snaps: 3
pool_lines_sum: 2314
pool_vpc_sum: 12925357
pool_cnt_mismatch: 0
pool_hist: 446 102 36 31 35 24 26 36 27 31 20 15 23 43 239 1180
vic_pu_zero_n: 555
pool_zero_n: 213
runnerup_n: 2704
runnerup_zero_n: 292
runnerup_vpc_hist: 2230 474 0 0 0 0 0 0 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 881425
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
dbg_die_spread: ahead 4/4 max_ms 881426 p2_ms 881423 mean_ms 881419 hot p0/c1/l0
dbg_resgate: calls 4677 iters 508 iters_max 3 ms_total 0 ms_max 0
pu: p_open=9 p_active=9 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~56 pool generations at p_open=9) barrier_seals=0
pu_opens: 4677
pu_route: calls 38331759 bound_hits 38327082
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
pu_seals_natural: 4741
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 38331759 meta 29628 data 38302131
tag_hist: 0:33397 1:25243 2:4384 3:1 11:4773754 26:4784408 32:4789094 45:3713 70:4778002 163:4775546 172:4802337 185:434 206:4780560 208:4780854 255:32
seal_ntags_hist: 4659 1 3 4 1 0 0 0 0
gcseal_ntags_hist: 0 0 0 70 3 0 0 0 0
seal_idle_hist: 4668 0 0 0 0 0 0 0
gc_copy_src: host 594391 gc 11736
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 8 demotions 0 handover_inherit_pgs 0
open_pus: 172:5200:7698 206:27:515 32:697:2884 70:5773:2404 26:2519:1620 11:72:4 256:554:0 163:1904:880 208:69:4243
tag_tiers: 0:3:0:38303076 1:17:0:1 2:3:0:490643 3:1:0:38302738 11:19024:1:5 26:2320:1:1621 32:12944:1:2885 45:5:0:10600 70:2434:1:2405 163:2981:1:881 172:9092:1:7699 185:3:0:87601 206:11735:1:516 208:4978:1:4244 255:3:0:38336477
pool_now: 0 25 35 20 17 16 17 10 13 9 10 8 18 18 60 493
part 0 pu: open 9 parked 0 active 9 sealed 769 free 1 | tags_touched 9 pu_per_tag_x100 51966 max 585
part 0: free_lines 1 (min 0) victim 769 full 1268 write_credits 7055
busy_ns ch0: 943436304064
busy_ns ch1: 943439630064
busy_ns ch2: 943431104064
busy_ns ch3: 943425074064
