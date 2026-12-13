host_wr_pgs: 38331759
gc_wr_pgs: 5722414
gc_rd_pgs: 5722414
gc_execs: 3327
gc_erases: 13308
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1149
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 3327
vic_pu_vpc_sum: 5722414
vic_pu_hist: 486 596 509 369 439 498 328 102 0 0 0 0 0 0 0 0
pool_snaps: 4
pool_lines_sum: 3978
pool_vpc_sum: 25216942
pool_cnt_mismatch: 0
pool_hist: 250 30 60 111 44 40 65 110 114 173 205 226 196 135 127 2092
vic_pu_zero_n: 298
pool_zero_n: 195
runnerup_n: 3327
runnerup_zero_n: 222
runnerup_vpc_hist: 329 441 556 311 444 594 481 171 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 1015033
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
dbg_die_spread: ahead 4/4 max_ms 1015034 p2_ms 1015026 mean_ms 1015025 hot p0/c1/l0
dbg_resgate: calls 4675 iters 796 iters_max 4 ms_total 0 ms_max 0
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
pu_seals_natural: 5363
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 38331759 meta 29628 data 38302131
tag_hist: 0:33397 1:25243 2:4384 3:1 11:4784520 26:4791265 32:4772536 45:3678 70:4769713 163:4773863 172:4791681 185:626 206:4781192 208:4799628 255:32
seal_ntags_hist: 4657 1 3 3 2 0 0 0 0
gcseal_ntags_hist: 2 20 215 456 4 0 0 0 0
seal_idle_hist: 4666 0 0 0 0 0 0 0
gc_copy_src: host 4163396 gc 1559018
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 8 demotions 0 handover_inherit_pgs 0
open_pus: 256:3819:0 32:6689:642 206:7849:514 208:2072:878 163:497:942 26:1973:2082 11:3438:4 70:4319:319 172:2575:1658
tag_tiers: 0:3:0:38303698 1:17:0:1 2:3:0:490657 3:1:0:38303360 11:13291:1:5 26:5051:1:2083 32:11750:1:643 45:5:0:10599 70:4410:1:320 163:5863:1:943 172:7994:1:1659 185:3:0:87605 206:10715:1:515 208:6434:1:879 255:3:0:38337099
pool_now: 0 0 0 0 1 6 49 26 42 51 44 43 46 28 44 626
part 0 pu: open 9 parked 0 active 9 sealed 1006 free 2 | tags_touched 9 pu_per_tag_x100 51944 max 585
part 0: free_lines 2 (min 0) victim 1006 full 1030 write_credits 2590
busy_ns ch0: 1077034531064
busy_ns ch1: 1077047645064
busy_ns ch2: 1077032245064
busy_ns ch3: 1077039884064
