host_wr_pgs: 38331759
gc_wr_pgs: 41636
gc_rd_pgs: 41636
gc_execs: 2634
gc_erases: 10536
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1001
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 2634
vic_pu_vpc_sum: 41636
vic_pu_hist: 2634 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
pool_snaps: 3
pool_lines_sum: 1899
pool_vpc_sum: 9498144
pool_cnt_mismatch: 0
pool_hist: 589 16 16 20 31 24 27 27 25 28 25 18 11 10 6 1026
vic_pu_zero_n: 1887
pool_zero_n: 279
runnerup_n: 2634
runnerup_zero_n: 1337
runnerup_vpc_hist: 2634 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 866666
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
dbg_die_spread: ahead 4/4 max_ms 866667 p2_ms 866660 mean_ms 866661 hot p0/c0/l0
dbg_resgate: calls 4674 iters 513 iters_max 2 ms_total 0 ms_max 0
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
pu_seals_natural: 4670
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 38331759 meta 29628 data 38302131
tag_hist: 0:33397 1:25243 2:4384 3:1 11:4781204 26:4788282 32:4782092 45:3463 70:4782532 163:4779886 172:4783410 185:408 206:4783668 208:4783757 255:32
seal_ntags_hist: 4657 1 3 3 1 0 0 0 0
gcseal_ntags_hist: 0 0 0 2 3 0 0 0 0
seal_idle_hist: 4665 0 0 0 0 0 0 0
gc_copy_src: host 41636 gc 0
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 8 demotions 0 handover_inherit_pgs 0
open_pus: 206:2989:5277 172:916:7696 26:7001:12676 11:7692:4 208:3244:10599 70:2354:12327 163:7529:11911 32:1509:2882 256:8205:0
tag_tiers: 0:3:0:38303005 1:17:0:1 2:3:0:490641 3:1:0:38302667 11:20162:1:5 26:1974:1:12677 32:14363:1:2883 45:5:0:10599 70:1685:1:12328 163:2513:1:11912 172:8823:1:7697 185:3:0:87599 206:11287:1:5278 208:4708:1:10600 255:3:0:38336406
pool_now: 59 14 11 14 15 11 8 12 10 15 5 5 6 8 15 361
part 0 pu: open 9 parked 0 active 9 sealed 569 free 2 | tags_touched 9 pu_per_tag_x100 51933 max 583
part 0: free_lines 2 (min 0) victim 569 full 1467 write_credits 4461
busy_ns ch0: 928680851064
busy_ns ch1: 928673773064
busy_ns ch2: 928672176064
busy_ns ch3: 928672560064
