host_wr_pgs: 186775102
gc_wr_pgs: 75919667
gc_rd_pgs: 75919667
gc_execs: 29960
gc_erases: 119840
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1406
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 29960
vic_pu_vpc_sum: 75919667
vic_pu_hist: 12429 624 668 797 944 1030 1212 1356 1818 2141 2608 2892 1441 0 0 0
pool_snaps: 30
pool_lines_sum: 48218
pool_vpc_sum: 258504920
pool_cnt_mismatch: 0
pool_hist: 5633 692 847 1023 1236 1392 1517 1795 1884 1998 2241 2304 3469 4695 5206 12286
vic_pu_zero_n: 11246
pool_zero_n: 4037
runnerup_n: 29960
runnerup_zero_n: 9444
runnerup_vpc_hist: 10941 582 593 758 962 1122 1035 945 1142 1466 1888 3705 4821 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 6227406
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
dbg_die_spread: ahead 4/4 max_ms 6227407 p2_ms 6227310 mean_ms 6227285 hot p0/c3/l0
dbg_resgate: calls 22756 iters 10 iters_max 3 ms_total 0 ms_max 0
pu: p_open=6 p_active=6 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~85 pool generations at p_open=6) barrier_seals=0
pu_opens: 22756
pu_route: calls 186775102 bound_hits 186752346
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
pu_seals_natural: 32003
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 186775102 meta 86770 data 186688332
tag_hist: 0:32877 1:75433 2:11336 3:1 26:7 166:186655416 255:32
seal_ntags_hist: 22742 10 2 0 0 0 0 0 0
gcseal_ntags_hist: 9158 79 12 0 0 0 0 0 0
seal_idle_hist: 22754 0 0 0 0 0 0 0
gc_copy_src: host 34709996 gc 41209671
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 1 demotions 0 handover_inherit_pgs 0
open_pus: 256:4135:11149 166:6135:0
tag_tiers: 0:3:0:186774194 1:32:0:11150 2:3:0:200662 3:1:0:185650100 26:3:0:186773654 166:65505:1:1 255:3:0:186807075
pool_now: 0 0 0 0 0 0 0 0 0 0 0 0 95 383 396 633
part 0 pu: open 2 parked 0 active 2 sealed 1507 free 2 | tags_touched 2 pu_per_tag_x100 1137800 max 22740
part 0: free_lines 2 (min 0) victim 1507 full 536 write_credits 2505
busy_ns ch0: 6528129445064
busy_ns ch1: 6528217357064
busy_ns ch2: 6528271848064
busy_ns ch3: 6528369170064
