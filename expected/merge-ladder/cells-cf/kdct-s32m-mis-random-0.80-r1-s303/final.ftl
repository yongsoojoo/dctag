host_wr_pgs: 38331759
gc_wr_pgs: 9879095
gc_rd_pgs: 9879095
gc_execs: 3833
gc_erases: 15332
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1257
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 3833
vic_pu_vpc_sum: 9879095
vic_pu_hist: 259 75 152 584 578 746 799 640 0 0 0 0 0 0 0 0
pool_snaps: 4
pool_lines_sum: 4903
pool_vpc_sum: 32626420
pool_cnt_mismatch: 0
pool_hist: 216 38 21 15 23 87 150 188 272 215 187 170 144 94 111 2972
vic_pu_zero_n: 204
pool_zero_n: 187
runnerup_n: 3833
runnerup_zero_n: 200
runnerup_vpc_hist: 251 58 99 479 632 722 789 803 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 1123620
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
dbg_die_spread: ahead 4/4 max_ms 1123621 p2_ms 1123614 mean_ms 1123609 hot p0/c3/l0
dbg_resgate: calls 4674 iters 974 iters_max 4 ms_total 0 ms_max 0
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
pu_seals_natural: 5868
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 38331759 meta 29628 data 38302131
tag_hist: 0:33397 1:25243 2:4384 3:1 11:4810104 26:4789267 32:4777975 45:3367 70:4763917 163:4793652 172:4783586 185:606 206:4770318 208:4775910 255:32
seal_ntags_hist: 4656 1 3 3 2 0 0 0 0
gcseal_ntags_hist: 3 55 600 542 3 0 0 0 0
seal_idle_hist: 4665 0 0 0 0 0 0 0
gc_copy_src: host 6911254 gc 2967841
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 8 demotions 0 handover_inherit_pgs 0
open_pus: 172:3206:255 208:2501:383 256:772:0 32:5672:1426 11:3511:63 70:7764:4 26:7905:127 163:4009:191 206:6099:878
tag_tiers: 0:3:0:38304203 1:17:0:1 2:3:0:490666 3:1:0:38303865 11:8288:1:64 26:7152:1:128 32:8660:1:1427 45:3:0:228024 70:6518:1:5 163:8803:1:192 172:8188:1:256 185:3:0:87604 206:8692:1:879 208:9213:1:384 255:3:0:38337604
pool_now: 0 0 0 0 0 1 30 51 66 34 38 31 27 63 92 825
part 0 pu: open 9 parked 0 active 9 sealed 1258 free 3 | tags_touched 9 pu_per_tag_x100 51933 max 586
part 0: free_lines 3 (min 0) victim 1258 full 777 write_credits 1503
busy_ns ch0: 1185620916064
busy_ns ch1: 1185606719064
busy_ns ch2: 1185628002064
busy_ns ch3: 1185634870064
