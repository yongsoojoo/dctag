host_wr_pgs: 38331759
gc_wr_pgs: 7930223
gc_rd_pgs: 7930223
gc_execs: 3595
gc_erases: 14380
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1206
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 3595
vic_pu_vpc_sum: 7930223
vic_pu_hist: 377 282 613 361 304 548 606 415 89 0 0 0 0 0 0 0
pool_snaps: 4
pool_lines_sum: 4195
pool_vpc_sum: 26858720
pool_cnt_mismatch: 0
pool_hist: 240 28 32 60 95 53 51 92 250 235 229 203 132 107 64 2324
vic_pu_zero_n: 253
pool_zero_n: 192
runnerup_n: 3595
runnerup_zero_n: 216
runnerup_vpc_hist: 297 166 574 364 254 523 720 546 151 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 1072693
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
dbg_die_spread: ahead 4/4 max_ms 1072694 p2_ms 1072682 mean_ms 1072679 hot p0/c3/l0
dbg_resgate: calls 4674 iters 900 iters_max 4 ms_total 0 ms_max 0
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
pu_seals_natural: 5631
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 38331759 meta 29628 data 38302131
tag_hist: 0:33397 1:25243 2:4384 3:1 11:4807583 26:4788214 32:4768832 45:3643 70:4755425 163:4783186 172:4778666 185:619 206:4793549 208:4788985 255:32
seal_ntags_hist: 4656 1 3 4 1 0 0 0 0
gcseal_ntags_hist: 6 35 349 566 10 0 0 0 0
seal_idle_hist: 4665 0 0 0 0 0 0 0
gc_copy_src: host 5397332 gc 2532891
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 8 demotions 0 handover_inherit_pgs 0
open_pus: 26:6422:1234 11:1210:4 256:4473:0 206:4042:1426 163:2151:514 70:6940:319 208:7399:878 172:5310:386 32:3492:642
tag_tiers: 0:3:0:38303966 1:17:0:1 2:3:0:490664 3:1:0:38303628 11:13734:1:5 26:5984:1:1235 32:10817:1:643 45:9:0:10598 70:5809:1:320 163:5729:1:515 172:7354:1:387 185:3:0:87608 206:9836:1:1427 208:6239:1:879 255:3:0:38337367
pool_now: 1 0 0 0 0 1 21 53 68 40 43 44 38 19 80 671
part 0 pu: open 9 parked 0 active 9 sealed 1079 free 2 | tags_touched 9 pu_per_tag_x100 51933 max 586
part 0: free_lines 2 (min 0) victim 1079 full 957 write_credits 2249
busy_ns ch0: 1134684010064
busy_ns ch1: 1134684265064
busy_ns ch2: 1134695276064
busy_ns ch3: 1134707494064
