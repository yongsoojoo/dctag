host_wr_pgs: 29574510
gc_wr_pgs: 124226
gc_rd_pgs: 124226
gc_execs: 1579
gc_erases: 6316
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1004
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 1579
vic_pu_vpc_sum: 124226
vic_pu_hist: 1579 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
pool_snaps: 2
pool_lines_sum: 1443
pool_vpc_sum: 7034376
pool_cnt_mismatch: 0
pool_hist: 504 18 4 8 10 12 13 16 15 17 11 7 7 3 25 773
vic_pu_zero_n: 530
pool_zero_n: 228
runnerup_n: 1579
runnerup_zero_n: 333
runnerup_vpc_hist: 1579 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 669476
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
dbg_die_spread: ahead 4/4 max_ms 669477 p2_ms 669474 mean_ms 669473 hot p0/c0/l0
dbg_resgate: calls 3609 iters 396 iters_max 3 ms_total 0 ms_max 0
pu: p_open=9 p_active=9 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~56 pool generations at p_open=9) barrier_seals=0
pu_opens: 3609
pu_route: calls 29574510 bound_hits 29570901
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
pu_seals_natural: 3615
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 29574510 meta 22613 data 29551897
tag_hist: 0:33397 1:19335 2:3277 3:1 11:3693549 26:3689555 32:3699494 45:2711 70:3690087 163:3692237 172:3699401 185:365 206:3659918 208:3691151 255:32
seal_ntags_hist: 3592 1 2 4 1 0 0 0 0
gcseal_ntags_hist: 0 0 0 12 3 0 0 0 0
seal_idle_hist: 3600 0 0 0 0 0 0 0
gc_copy_src: host 124226 gc 0
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 8 demotions 0 handover_inherit_pgs 0
open_pus: 163:3144:192 32:2621:0 256:619:13958 11:3299:64 172:1776:320 70:253:384 26:8007:256 208:2238:128 206:3753:2002
tag_tiers: 0:3:0:29544701 1:32:0:13959 2:3:0:337949 3:1:0:29544363 11:9239:1:65 26:9585:1:257 32:9550:1:1 45:3:0:18643 70:8147:1:385 163:8394:1:193 172:8685:1:321 185:3:0:33760 206:3838:1:2003 208:8056:1:129 255:3:0:29578102
pool_now: 66 23 8 10 16 21 14 16 12 6 9 10 9 11 29 504
part 0 pu: open 9 parked 0 active 9 sealed 764 free 2 | tags_touched 9 pu_per_tag_x100 40100 max 451
part 0: free_lines 2 (min 0) victim 764 full 1272 write_credits 2967
busy_ns ch0: 717300553064
busy_ns ch1: 717297555064
busy_ns ch2: 717294470064
busy_ns ch3: 717295791064
