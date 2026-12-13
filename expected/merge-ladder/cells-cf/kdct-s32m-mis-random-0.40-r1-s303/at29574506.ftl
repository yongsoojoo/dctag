host_wr_pgs: 29574510
gc_wr_pgs: 1997353
gc_rd_pgs: 1997353
gc_execs: 1805
gc_erases: 7220
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1067
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 1805
vic_pu_vpc_sum: 1997353
vic_pu_hist: 392 529 412 212 174 86 0 0 0 0 0 0 0 0 0 0
pool_snaps: 2
pool_lines_sum: 1985
pool_vpc_sum: 11395297
pool_cnt_mismatch: 0
pool_hist: 250 30 60 111 42 38 17 20 27 49 60 89 68 46 61 1017
vic_pu_zero_n: 251
pool_zero_n: 195
runnerup_n: 1805
runnerup_zero_n: 219
runnerup_vpc_hist: 319 421 503 217 217 127 1 0 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 718400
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
dbg_die_spread: ahead 4/4 max_ms 718401 p2_ms 718395 mean_ms 718393 hot p0/c1/l0
dbg_resgate: calls 3608 iters 440 iters_max 3 ms_total 0 ms_max 0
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
pu_seals_natural: 3842
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 29574510 meta 22613 data 29551897
tag_hist: 0:33397 1:19335 2:3277 3:1 11:3682647 26:3693501 32:3693573 45:3028 70:3681627 163:3682337 172:3694992 185:439 206:3676404 208:3709920 255:32
seal_ntags_hist: 3591 1 2 3 2 0 0 0 0
gcseal_ntags_hist: 0 3 68 171 1 0 0 0 0
seal_idle_hist: 3599 0 0 0 0 0 0 0
gc_copy_src: host 1817055 gc 180298
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 8 demotions 0 handover_inherit_pgs 0
open_pus: 26:4081:256 11:1437:384 172:5758:64 32:2974:833 256:4175:13959 70:7897:471 163:635:0 206:2933:1361 208:4028:977
tag_tiers: 0:3:0:29544928 1:32:0:13960 2:3:0:337964 3:1:0:29544590 11:8239:1:385 26:9391:1:257 32:9400:1:834 45:3:0:18641 70:8012:1:472 163:8043:1:1 172:8386:1:65 185:3:0:338739 206:6173:1:1362 208:7856:1:978 255:3:0:29578329
pool_now: 0 0 0 0 0 1 40 44 43 67 72 83 79 51 16 503
part 0 pu: open 9 parked 0 active 9 sealed 999 free 1 | tags_touched 9 pu_per_tag_x100 40088 max 452
part 0: free_lines 1 (min 0) victim 999 full 1038 write_credits 755
busy_ns ch0: 766218799064
busy_ns ch1: 766224502064
busy_ns ch2: 766212107064
busy_ns ch3: 766210362064
