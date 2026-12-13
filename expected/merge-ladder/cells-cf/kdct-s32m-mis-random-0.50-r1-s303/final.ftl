host_wr_pgs: 38331759
gc_wr_pgs: 8108648
gc_rd_pgs: 8108648
gc_execs: 3617
gc_erases: 14468
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1211
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 3617
vic_pu_vpc_sum: 8108648
vic_pu_hist: 381 259 581 349 313 540 672 468 54 0 0 0 0 0 0 0
pool_snaps: 4
pool_lines_sum: 4175
pool_vpc_sum: 26660847
pool_cnt_mismatch: 0
pool_hist: 240 29 26 65 97 55 39 118 227 242 238 199 132 112 68 2288
vic_pu_zero_n: 257
pool_zero_n: 195
runnerup_n: 3617
runnerup_zero_n: 221
runnerup_vpc_hist: 303 155 558 362 247 483 770 632 107 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 1077343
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
dbg_die_spread: ahead 4/4 max_ms 1077344 p2_ms 1077343 mean_ms 1077337 hot p0/c3/l0
dbg_resgate: calls 4675 iters 840 iters_max 4 ms_total 0 ms_max 0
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
pu_seals_natural: 5653
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 38331759 meta 29628 data 38302131
tag_hist: 0:33397 1:25243 2:4384 3:1 11:4808996 26:4782244 32:4769512 45:3676 70:4755319 163:4783012 172:4781140 185:620 206:4794339 208:4789844 255:32
seal_ntags_hist: 4657 1 3 4 1 0 0 0 0
gcseal_ntags_hist: 4 59 372 549 3 0 0 0 0
seal_idle_hist: 4666 0 0 0 0 0 0 0
gc_copy_src: host 5523518 gc 2585130
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 8 demotions 0 handover_inherit_pgs 0
open_pus: 256:3809:0 70:6812:319 26:388:1234 208:642:878 172:7848:386 32:4172:642 163:1977:514 11:2687:4 206:4896:1722
tag_tiers: 0:3:0:38303988 1:17:0:1 2:3:0:490664 3:1:0:38303650 11:13601:1:5 26:5829:1:1235 32:10914:1:643 45:9:0:10598 70:6079:1:320 163:5925:1:515 172:7186:1:387 185:3:0:87607 206:9886:1:1723 208:6084:1:879 255:3:0:38337389
pool_now: 0 0 0 0 0 1 15 71 42 56 47 44 27 27 76 672
part 0 pu: open 9 parked 0 active 9 sealed 1078 free 2 | tags_touched 9 pu_per_tag_x100 51944 max 586
part 0: free_lines 2 (min 0) victim 1078 full 958 write_credits 2116
busy_ns ch0: 1139339881064
busy_ns ch1: 1139356883064
busy_ns ch2: 1139347168064
busy_ns ch3: 1139357266064
