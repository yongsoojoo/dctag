host_wr_pgs: 140444997
gc_wr_pgs: 2438948
gc_rd_pgs: 2438948
gc_execs: 15751
gc_erases: 63004
gc_stall_ns: 0
dsm_trim_pgs: 127610867
waf_x1000: 1017
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 15751
vic_pu_vpc_sum: 2438948
vic_pu_hist: 14856 103 81 93 144 128 102 136 89 19 0 0 0 0 0 0
pool_snaps: 16
pool_lines_sum: 17772
pool_vpc_sum: 57881469
pool_cnt_mismatch: 0
pool_hist: 8911 111 90 149 182 288 273 479 563 366 452 383 230 220 210 4865
vic_pu_zero_n: 13316
pool_zero_n: 7686
runnerup_n: 15751
runnerup_zero_n: 13228
runnerup_vpc_hist: 14824 105 82 96 152 133 106 140 92 21 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 3256029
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
dbg_die_spread: ahead 4/4 max_ms 3256030 p2_ms 3256019 mean_ms 3256020 hot p0/c2/l0
dbg_resgate: calls 17115 iters 1793 iters_max 5 ms_total 0 ms_max 0
pu: p_open=8 p_active=8 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~63 pool generations at p_open=8) barrier_seals=0
pu_opens: 17115
pu_route: calls 140444997 bound_hits 140427882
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
pu_seals_natural: 17404
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 140444997 meta 84975 data 140360022
tag_hist: 0:32877 1:74382 2:10592 3:1 14:6111727 55:6111723 72:6111731 76:6111725 88:18044769 89:4525 117:6111731 121:15876248 163:7 166:39279443 173:6111724 185:513 199:9124030 216:6111730 217:6111725 230:9103762 255:32
seal_ntags_hist: 14896 574 530 1054 53 0 0 0 0
gcseal_ntags_hist: 18 59 122 67 31 0 0 0 0
seal_idle_hist: 17107 0 0 0 0 0 0 0
gc_copy_src: host 2010282 gc 428666
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 632 demotions 625 handover_inherit_pgs 2479844
open_pus: 217:5434:19 173:3855:67632 72:4183:22935 216:775:57296 256:6514:0 55:3296:33940 76:1782:45850 117:4902:11471
tag_tiers: 0:3:0:140429496 1:26:0:1 2:3:0:705582 3:1:0:139277176 14:2311:0:79040 55:8444:1:33941 72:12074:1:22936 76:5439:1:45851 88:637:0:91662 89:18:0:2 117:18602:1:11472 121:3:0:367606 163:3:0:140428955 166:3:0:92174 173:2736:1:67633 185:3:0:30977 199:3:0:1656462 216:3776:1:57297 217:10878:1:20 230:603:0:92175 255:3:0:140462377
pool_now: 20 0 1 1 1 4 4 29 19 29 43 52 30 20 21 569
part 0 pu: open 8 parked 0 active 8 sealed 843 free 2 | tags_touched 14 pu_per_tag_x100 122250 max 4682
part 0: free_lines 2 (min 0) victim 843 full 810 write_credits 431
busy_ns ch0: 3482635948064
busy_ns ch1: 3482637596064
busy_ns ch2: 3482648646064
busy_ns ch3: 3482631912064
