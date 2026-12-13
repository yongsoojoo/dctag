host_wr_pgs: 29574510
gc_wr_pgs: 1990177
gc_rd_pgs: 1990177
gc_execs: 1806
gc_erases: 7224
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1067
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 1806
vic_pu_vpc_sum: 1990177
vic_pu_hist: 407 555 378 198 168 88 12 0 0 0 0 0 0 0 0 0
pool_snaps: 2
pool_lines_sum: 1967
pool_vpc_sum: 11246350
pool_cnt_mismatch: 0
pool_hist: 249 34 61 112 41 36 20 15 26 38 71 92 64 57 46 1005
vic_pu_zero_n: 253
pool_zero_n: 193
runnerup_n: 1806
runnerup_zero_n: 220
runnerup_vpc_hist: 325 460 486 182 210 126 17 0 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 718218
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
dbg_die_spread: ahead 4/4 max_ms 718219 p2_ms 718217 mean_ms 718212 hot p0/c3/l0
dbg_resgate: calls 3610 iters 498 iters_max 4 ms_total 0 ms_max 0
pu: p_open=9 p_active=9 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~56 pool generations at p_open=9) barrier_seals=0
pu_opens: 3610
pu_route: calls 29574510 bound_hits 29570900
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
pu_seals_natural: 3843
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 29574510 meta 22613 data 29551897
tag_hist: 0:33397 1:19335 2:3277 3:1 11:3682869 26:3698257 32:3691946 45:3028 70:3681063 163:3682216 172:3696648 185:438 206:3674568 208:3707435 255:32
seal_ntags_hist: 3593 1 2 3 2 0 0 0 0
gcseal_ntags_hist: 0 2 76 163 1 0 0 0 0
seal_idle_hist: 3601 0 0 0 0 0 0 0
gc_copy_src: host 1809911 gc 180266
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 8 demotions 0 handover_inherit_pgs 0
open_pus: 11:1684:384 206:1097:833 32:1347:1105 26:629:256 172:5842:64 256:4768:13965 163:514:0 208:1516:977 70:105:471
tag_tiers: 0:3:0:29544929 1:32:0:13966 2:3:0:337965 3:1:0:29544591 11:8182:1:385 26:9600:1:257 32:9535:1:1106 45:3:0:18648 70:8147:1:472 163:7989:1:1 172:8313:1:65 185:3:0:338740 206:5974:1:834 208:7760:1:978 255:3:0:29578330
pool_now: 0 0 0 0 0 0 27 52 47 68 72 87 72 46 19 496
part 0 pu: open 9 parked 0 active 9 sealed 986 free 1 | tags_touched 9 pu_per_tag_x100 40111 max 452
part 0: free_lines 1 (min 0) victim 986 full 1051 write_credits 496
busy_ns ch0: 766031734064
busy_ns ch1: 766028706064
busy_ns ch2: 766040700064
busy_ns ch3: 766042418064
