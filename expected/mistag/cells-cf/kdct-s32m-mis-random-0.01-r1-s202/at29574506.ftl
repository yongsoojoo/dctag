host_wr_pgs: 29574510
gc_wr_pgs: 17118
gc_rd_pgs: 17118
gc_execs: 1566
gc_erases: 6264
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1000
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 1566
vic_pu_vpc_sum: 17118
vic_pu_hist: 1566 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
pool_snaps: 2
pool_lines_sum: 1261
pool_vpc_sum: 5546349
pool_cnt_mismatch: 0
pool_hist: 518 6 5 7 12 11 16 15 12 13 11 11 5 3 3 613
vic_pu_zero_n: 1235
pool_zero_n: 280
runnerup_n: 1566
runnerup_zero_n: 1018
runnerup_vpc_hist: 1566 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 666675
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
dbg_die_spread: ahead 4/4 max_ms 666676 p2_ms 666674 mean_ms 666673 hot p0/c0/l0
dbg_resgate: calls 3608 iters 355 iters_max 3 ms_total 0 ms_max 0
pu: p_open=9 p_active=9 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~56 pool generations at p_open=9) barrier_seals=0
pu_opens: 3608
pu_route: calls 29574510 bound_hits 29570902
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
pu_seals_natural: 3601
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 29574510 meta 22613 data 29551897
tag_hist: 0:33397 1:19335 2:3277 3:1 11:3693696 26:3698604 32:3694295 45:2773 70:3693312 163:3692050 172:3693994 185:314 206:3655950 208:3693480 255:32
seal_ntags_hist: 3591 1 3 3 1 0 0 0 0
gcseal_ntags_hist: 0 0 0 1 1 0 0 0 0
seal_idle_hist: 3599 0 0 0 0 0 0 0
gc_copy_src: host 17118 gc 0
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 8 demotions 0 handover_inherit_pgs 0
open_pus: 11:3640:64 172:3164:320 32:5376:0 163:3149:192 206:7975:2001 26:779:256 208:4631:128 70:4798:384 256:406:13957
tag_tiers: 0:3:0:29544687 1:32:0:13958 2:3:0:337947 3:1:0:29544349 11:8958:1:65 26:9547:1:257 32:9728:1:1 45:3:0:18639 70:8362:1:385 163:7828:1:193 172:8601:1:321 185:3:0:33757 206:3814:1:2002 208:8657:1:129 255:3:0:29578088
pool_now: 91 13 5 10 18 15 14 8 7 10 16 8 8 3 3 414
part 0 pu: open 9 parked 0 active 9 sealed 643 free 3 | tags_touched 9 pu_per_tag_x100 40088 max 451
part 0: free_lines 3 (min 0) victim 643 full 1392 write_credits 5367
busy_ns ch0: 714499253064
busy_ns ch1: 714497424064
busy_ns ch2: 714495835064
busy_ns ch3: 714492127064
