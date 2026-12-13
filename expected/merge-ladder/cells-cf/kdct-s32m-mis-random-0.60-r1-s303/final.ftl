host_wr_pgs: 38331759
gc_wr_pgs: 9380453
gc_rd_pgs: 9380453
gc_execs: 3772
gc_erases: 15088
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1244
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 3772
vic_pu_vpc_sum: 9380453
vic_pu_hist: 305 153 375 457 449 542 788 580 123 0 0 0 0 0 0 0
pool_snaps: 4
pool_lines_sum: 4406
pool_vpc_sum: 28580822
pool_cnt_mismatch: 0
pool_hist: 226 39 11 29 81 78 71 80 273 270 233 208 150 120 85 2452
vic_pu_zero_n: 234
pool_zero_n: 193
runnerup_n: 3772
runnerup_zero_n: 213
runnerup_vpc_hist: 277 94 300 400 413 498 852 736 202 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 1110579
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
dbg_die_spread: ahead 4/4 max_ms 1110580 p2_ms 1110555 mean_ms 1110560 hot p0/c3/l0
dbg_resgate: calls 4675 iters 886 iters_max 4 ms_total 0 ms_max 0
pu: p_open=9 p_active=9 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~56 pool generations at p_open=9) barrier_seals=0
pu_opens: 4675
pu_route: calls 38331759 bound_hits 38327084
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
pu_seals_natural: 5808
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 38331759 meta 29628 data 38302131
tag_hist: 0:33397 1:25243 2:4384 3:1 11:4796160 26:4783660 32:4776184 45:3703 70:4762121 163:4798862 172:4789275 185:686 206:4772111 208:4785940 255:32
seal_ntags_hist: 4657 1 3 4 1 0 0 0 0
gcseal_ntags_hist: 3 54 517 562 6 0 0 0 0
seal_idle_hist: 4666 0 0 0 0 0 0 0
gc_copy_src: host 6404391 gc 2976062
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 8 demotions 0 handover_inherit_pgs 0
open_pus: 206:7535:514 70:5267:319 256:2510:0 26:2734:386 11:5947:4 172:220:1490 32:3481:255 208:4373:1426 163:1164:3114
tag_tiers: 0:3:0:38304143 1:17:0:1 2:3:0:490667 3:1:0:38303805 11:11929:1:5 26:6874:1:387 32:9913:1:256 45:33:0:27779 70:6335:1:320 163:7016:1:3115 172:7030:1:1491 185:3:0:87604 206:8965:1:515 208:7420:1:1427 255:3:0:38337544
pool_now: 0 0 0 0 0 1 21 51 49 57 60 37 30 20 110 710
part 0 pu: open 9 parked 0 active 9 sealed 1146 free 2 | tags_touched 9 pu_per_tag_x100 51944 max 585
part 0: free_lines 2 (min 0) victim 1146 full 890 write_credits 464
busy_ns ch0: 1172567583064
busy_ns ch1: 1172569159064
busy_ns ch2: 1172563420064
busy_ns ch3: 1172593489064
