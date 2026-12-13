host_wr_pgs: 38331759
gc_wr_pgs: 612919
gc_rd_pgs: 612919
gc_execs: 2707
gc_erases: 10828
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1015
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 2707
vic_pu_vpc_sum: 612919
vic_pu_hist: 2441 266 0 0 0 0 0 0 0 0 0 0 0 0 0 0
pool_snaps: 3
pool_lines_sum: 2311
pool_vpc_sum: 12891134
pool_cnt_mismatch: 0
pool_hist: 445 103 48 27 25 27 24 36 31 28 24 27 10 28 250 1178
vic_pu_zero_n: 565
pool_zero_n: 210
runnerup_n: 2707
runnerup_zero_n: 297
runnerup_vpc_hist: 2186 521 0 0 0 0 0 0 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 881606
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
dbg_die_spread: ahead 4/4 max_ms 881607 p2_ms 881606 mean_ms 881604 hot p0/c1/l0
dbg_resgate: calls 4677 iters 567 iters_max 3 ms_total 0 ms_max 0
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
pu_seals_natural: 4742
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 38331759 meta 29628 data 38302131
tag_hist: 0:33397 1:25243 2:4384 3:1 11:4774019 26:4785343 32:4790152 45:3712 70:4776576 163:4773293 172:4800243 185:434 206:4781604 208:4783326 255:32
seal_ntags_hist: 4659 1 3 4 1 0 0 0 0
gcseal_ntags_hist: 0 0 0 69 5 0 0 0 0
seal_idle_hist: 4668 0 0 0 0 0 0 0
gc_copy_src: host 600270 gc 12649
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 8 demotions 0 handover_inherit_pgs 0
open_pus: 172:3106:7698 163:977:879 26:3390:1619 11:270:4 256:555:0 206:1071:515 208:2596:4241 32:1755:2883 70:3095:2403
tag_tiers: 0:3:0:38303077 1:17:0:1 2:3:0:490644 3:1:0:38302739 11:18952:1:5 26:2285:1:1620 32:12988:1:2884 45:5:0:10600 70:2442:1:2404 163:3054:1:880 172:9050:1:7699 185:3:0:87602 206:11785:1:516 208:4953:1:4242 255:3:0:38336478
pool_now: 0 25 33 23 12 16 11 14 14 14 10 16 7 17 62 493
part 0 pu: open 9 parked 0 active 9 sealed 767 free 3 | tags_touched 9 pu_per_tag_x100 51966 max 585
part 0: free_lines 3 (min 0) victim 767 full 1268 write_credits 7268
busy_ns ch0: 943619945064
busy_ns ch1: 943621127064
busy_ns ch2: 943613859064
busy_ns ch3: 943614132064
