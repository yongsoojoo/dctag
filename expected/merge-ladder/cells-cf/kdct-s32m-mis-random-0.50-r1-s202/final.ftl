host_wr_pgs: 38331759
gc_wr_pgs: 7917528
gc_rd_pgs: 7917528
gc_execs: 3594
gc_erases: 14376
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1206
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 3594
vic_pu_vpc_sum: 7917528
vic_pu_hist: 397 289 628 311 301 539 591 440 98 0 0 0 0 0 0 0
pool_snaps: 4
pool_lines_sum: 4184
pool_vpc_sum: 26753840
pool_cnt_mismatch: 0
pool_hist: 240 32 26 59 94 54 55 112 227 244 235 180 148 109 63 2306
vic_pu_zero_n: 260
pool_zero_n: 189
runnerup_n: 3594
runnerup_zero_n: 212
runnerup_vpc_hist: 303 162 604 329 230 568 692 511 195 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 1072360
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
dbg_die_spread: ahead 4/4 max_ms 1072361 p2_ms 1072351 mean_ms 1072348 hot p0/c2/l0
dbg_resgate: calls 4676 iters 824 iters_max 5 ms_total 0 ms_max 0
pu: p_open=9 p_active=9 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~56 pool generations at p_open=9) barrier_seals=0
pu_opens: 4676
pu_route: calls 38331759 bound_hits 38327083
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
pu_seals_natural: 5631
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 38331759 meta 29628 data 38302131
tag_hist: 0:33397 1:25243 2:4384 3:1 11:4807645 26:4785185 32:4767668 45:3722 70:4757721 163:4781135 172:4783970 185:620 206:4793595 208:4787441 255:32
seal_ntags_hist: 4658 1 3 4 1 0 0 0 0
gcseal_ntags_hist: 3 54 369 532 6 0 0 0 0
seal_idle_hist: 4667 0 0 0 0 0 0 0
gc_copy_src: host 5393725 gc 2523803
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 8 demotions 0 handover_inherit_pgs 0
open_pus: 70:964:319 11:652:4 208:4980:878 26:3436:1236 206:4152:1724 163:100:514 256:6005:0 172:2470:386 32:2264:642
tag_tiers: 0:3:0:38303966 1:17:0:1 2:3:0:490663 3:1:0:38303628 11:13618:1:5 26:5751:1:1237 32:10903:1:643 45:9:0:10600 70:5914:1:320 163:5792:1:515 172:7229:1:387 185:3:0:87609 206:10058:1:1725 208:6243:1:879 255:3:0:38337367
pool_now: 0 0 0 0 0 1 22 43 70 49 47 38 43 16 85 661
part 0 pu: open 9 parked 0 active 9 sealed 1075 free 1 | tags_touched 9 pu_per_tag_x100 51955 max 586
part 0: free_lines 1 (min 0) victim 1075 full 962 write_credits 3928
busy_ns ch0: 1134347406064
busy_ns ch1: 1134358337064
busy_ns ch2: 1134374992064
busy_ns ch3: 1134364494064
