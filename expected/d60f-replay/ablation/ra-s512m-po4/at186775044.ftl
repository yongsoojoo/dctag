host_wr_pgs: 186775102
gc_wr_pgs: 280259953
gc_rd_pgs: 280259953
gc_execs: 3432
gc_erases: 13728
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 2500
pgs_per_line: 131328
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 3432
vic_pu_vpc_sum: 280259953
vic_pu_hist: 293 127 131 143 98 83 102 95 113 142 121 139 253 595 997 0
pool_snaps: 4
pool_lines_sum: 434
pool_vpc_sum: 40114664
pool_cnt_mismatch: 0
pool_hist: 56 9 11 9 4 5 4 2 3 22 17 16 23 13 83 157
vic_pu_zero_n: 56
pool_zero_n: 22
runnerup_n: 3432
runnerup_zero_n: 30
runnerup_vpc_hist: 246 121 120 129 118 62 96 88 106 162 120 121 217 362 1361 3
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 11377479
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
dbg_die_spread: ahead 4/4 max_ms 11377480 p2_ms 11377461 mean_ms 11377440 hot p0/c0/l0
dbg_resgate: calls 1424 iters 251 iters_max 15 ms_total 0 ms_max 0
pu: p_open=4 p_active=4 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~7 pool generations at p_open=4) barrier_seals=0
pu_opens: 1424
pu_route: calls 186775102 bound_hits 186773678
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
pu_seals_natural: 3554
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 186775102 meta 86770 data 186688332
tag_hist: 0:32877 1:75433 2:11336 3:1 26:7 88:56513917 121:28070779 163:15795000 166:70511406 199:15764314 255:32
seal_ntags_hist: 792 101 524 3 0 0 0 0 0
gcseal_ntags_hist: 12 85 1297 740 0 0 0 0 0
seal_idle_hist: 1420 0 0 0 0 0 0 0
gc_copy_src: host 68530651 gc 211729302
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 1000000 promotions 5 demotions 0 handover_inherit_pgs 0
open_pus: 163:118458:3335 166:49447:0 256:87563:2368 121:33874:94817
tag_tiers: 0:3:0:186745751 1:32:0:11145 2:12:0:200598 3:0:0:185621784 26:0:0:186745211 88:18551:1:2369 121:17188:1:94818 163:5150:1:3336 166:20093:1:1 199:4513:1:300127 255:3:0:186778628
pool_now: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 18 85
part 0 pu: open 4 parked 0 active 4 sealed 103 free 1 | tags_touched 5 pu_per_tag_x100 28480 max 629
part 0: free_lines 1 (min 0) victim 103 full 19 write_credits 1405
busy_ns ch0: 11678442167064
busy_ns ch1: 11678407214064
busy_ns ch2: 11678336878064
busy_ns ch3: 11678423193064
