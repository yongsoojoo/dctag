host_wr_pgs: 38331759
gc_wr_pgs: 5748800
gc_rd_pgs: 5748800
gc_execs: 3330
gc_erases: 13320
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1149
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 3330
vic_pu_vpc_sum: 5748800
vic_pu_hist: 513 597 503 295 502 454 325 141 0 0 0 0 0 0 0 0
pool_snaps: 4
pool_lines_sum: 3962
pool_vpc_sum: 25080070
pool_cnt_mismatch: 0
pool_hist: 251 33 63 104 42 45 72 104 116 169 201 233 189 139 119 2082
vic_pu_zero_n: 297
pool_zero_n: 199
runnerup_n: 3330
runnerup_zero_n: 228
runnerup_vpc_hist: 340 450 570 253 500 553 416 248 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 1015732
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
dbg_die_spread: ahead 4/4 max_ms 1015733 p2_ms 1015712 mean_ms 1015714 hot p0/c3/l0
dbg_resgate: calls 4674 iters 783 iters_max 4 ms_total 0 ms_max 0
pu: p_open=9 p_active=9 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~56 pool generations at p_open=9) barrier_seals=0
pu_opens: 4674
pu_route: calls 38331759 bound_hits 38327085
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
pu_seals_natural: 5365
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 38331759 meta 29628 data 38302131
tag_hist: 0:33397 1:25243 2:4384 3:1 11:4786233 26:4794700 32:4769319 45:3679 70:4774391 163:4770662 172:4793319 185:626 206:4778649 208:4797124 255:32
seal_ntags_hist: 4656 1 3 3 2 0 0 0 0
gcseal_ntags_hist: 4 28 205 458 5 0 0 0 0
seal_idle_hist: 4665 0 0 0 0 0 0 0
gc_copy_src: host 4165405 gc 1583395
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 8 demotions 0 handover_inherit_pgs 0
open_pus: 172:2662:1658 11:4442:4 208:7825:878 70:1705:319 256:4228:0 26:5227:2082 206:5242:1234 32:3472:642 163:6636:942
tag_tiers: 0:3:0:38303700 1:17:0:1 2:3:0:490654 3:1:0:38303362 11:13456:1:5 26:5077:1:2083 32:11595:1:643 45:5:0:10597 70:4306:1:320 163:5988:1:943 172:8113:1:1659 185:3:0:87605 206:10448:1:1235 208:6526:1:879 255:3:0:38337101
pool_now: 0 0 0 1 0 20 39 37 33 43 37 47 43 33 50 619
part 0 pu: open 9 parked 0 active 9 sealed 1002 free 3 | tags_touched 9 pu_per_tag_x100 51933 max 584
part 0: free_lines 3 (min 0) victim 1002 full 1033 write_credits 1260
busy_ns ch0: 1077725498064
busy_ns ch1: 1077715385064
busy_ns ch2: 1077725084064
busy_ns ch3: 1077746725064
