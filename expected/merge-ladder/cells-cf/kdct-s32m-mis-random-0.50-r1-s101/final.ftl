host_wr_pgs: 38331759
gc_wr_pgs: 8123472
gc_rd_pgs: 8123472
gc_execs: 3618
gc_erases: 14472
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1211
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 3618
vic_pu_vpc_sum: 8123472
vic_pu_hist: 363 269 617 347 314 545 601 457 105 0 0 0 0 0 0 0
pool_snaps: 4
pool_lines_sum: 4195
pool_vpc_sum: 26858631
pool_cnt_mismatch: 0
pool_hist: 237 30 31 58 101 49 63 72 241 237 255 176 161 102 74 2308
vic_pu_zero_n: 248
pool_zero_n: 193
runnerup_n: 3618
runnerup_zero_n: 217
runnerup_vpc_hist: 289 166 573 312 303 518 726 549 182 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 1077751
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
dbg_die_spread: ahead 4/4 max_ms 1077752 p2_ms 1077717 mean_ms 1077720 hot p0/c3/l0
dbg_resgate: calls 4673 iters 880 iters_max 4 ms_total 0 ms_max 0
pu: p_open=9 p_active=9 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~56 pool generations at p_open=9) barrier_seals=0
pu_opens: 4673
pu_route: calls 38331759 bound_hits 38327086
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
tag_hist: 0:33397 1:25243 2:4384 3:1 11:4810979 26:4783722 32:4769050 45:3712 70:4755146 163:4780342 172:4781491 185:618 206:4793404 208:4790238 255:32
seal_ntags_hist: 4655 1 3 4 1 0 0 0 0
gcseal_ntags_hist: 1 50 372 560 6 0 0 0 0
seal_idle_hist: 4664 0 0 0 0 0 0 0
gc_copy_src: host 5537453 gc 2586019
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 8 demotions 0 handover_inherit_pgs 0
open_pus: 256:5166:0 206:3961:1722 163:7515:514 208:7841:878 32:3710:642 172:8071:386 11:4725:4 70:6775:319 26:1883:1234
tag_tiers: 0:3:0:38303988 1:17:0:1 2:3:0:490661 3:1:0:38303650 11:13593:1:5 26:5786:1:1235 32:10952:1:643 45:9:0:10598 70:5909:1:320 163:6051:1:515 172:6998:1:387 185:3:0:87607 206:10078:1:1723 208:6138:1:879 255:3:0:38337389
pool_now: 0 0 0 0 0 2 13 62 57 50 56 36 33 22 80 665
part 0 pu: open 9 parked 0 active 9 sealed 1076 free 3 | tags_touched 9 pu_per_tag_x100 51922 max 586
part 0: free_lines 3 (min 0) victim 1076 full 959 write_credits 2405
busy_ns ch0: 1139723662064
busy_ns ch1: 1139716648064
busy_ns ch2: 1139731087064
busy_ns ch3: 1139765458064
