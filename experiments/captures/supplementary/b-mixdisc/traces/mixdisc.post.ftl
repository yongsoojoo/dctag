host_wr_pgs: 200265444
gc_wr_pgs: 2098
gc_rd_pgs: 2098
gc_execs: 1278
gc_erases: 5112
gc_stall_ns: 0
dsm_trim_pgs: 191946415
waf_x1000: 1000
pgs_per_line: 131088
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 1278
vic_pu_vpc_sum: 2098
vic_pu_hist: 1278 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
pool_snaps: 2
pool_lines_sum: 492
pool_vpc_sum: 10863766
pool_cnt_mismatch: 0
pool_hist: 341 4 23 7 18 5 11 5 8 6 9 3 7 8 4 33
vic_pu_zero_n: 1202
pool_zero_n: 177
runnerup_n: 1278
runnerup_zero_n: 1093
runnerup_vpc_hist: 1278 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 3200001
dbg_disp_dbs_max_ms: 8
dbg_disp_gap_max_ms: 4
dbg_admin_cmds: 66
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 518
dbg_chmodel_walk_max: 2944
dbg_rawgate_breaks: 0
dbg_rawgate_stall_max_ms: 0
dbg_wqgate_breaks: 0
dbg_wq_inflight_max: 1922
dbg_enq_drops: 0
dbg_sojourn_max_ms: 319
dbg_sojourn_ge10s: 0
dbg_sojourn_ge20s: 0
dbg_firstvio_latched: 0
dbg_die_spread: ahead 0/4 max_ms 0 p2_ms 0 mean_ms 0 hot p0/c0/l0
dbg_resgate: calls 1532 iters 134 iters_max 2 ms_total 52 ms_max 1
pu: p_open=8 p_active=8 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~3 pool generations at p_open=8) barrier_seals=0
pu_opens: 1532
pu_route: calls 200265444 bound_hits 200263912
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
pu_seals_natural: 1526
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 200265444 meta 106343 data 200159101
tag_hist: 0:32877 1:85144 2:21198 3:1 26:7 88:48100202 121:36210044 163:22540421 166:74562347 199:18713171 255:32
seal_ntags_hist: 1521 0 3 2 0 0 0 0 0
gcseal_ntags_hist: 0 0 0 0 0 0 0 0 0
seal_idle_hist: 1526 0 0 0 0 0 0 0
gc_copy_src: host 2098 gc 0
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 125 lambda_shift 2 evict_margin 2 promotions 5 demotions 0 handover_inherit_pgs 0
open_pus: 199:16805:5563 88:18259:226640 166:70096:32334 163:31917:3 121:66719:32333 256:21360:0
tag_tiers: 0:3:0:200234067 1:26:0:1 2:15:0:4329 3:0:0:199328349 26:0:0:200233527 88:10052:1:226641 121:18082:1:32334 163:10844:1:4 166:18419:1:32335 199:8100:1:5564 255:3:0:200266944
pool_now: 121 7 21 5 17 4 11 6 7 6 10 6 4 4 2 17
part 0 pu: open 6 parked 0 active 6 sealed 248 free 1 | tags_touched 6 pu_per_tag_x100 25533 max 568
part 0: free_lines 1 (min 1) victim 248 full 0 write_credits 34750
busy_ns ch0: 5023039228680
busy_ns ch1: 5023029578312
busy_ns ch2: 5023033651312
busy_ns ch3: 5023013118592
