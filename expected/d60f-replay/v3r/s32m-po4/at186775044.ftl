host_wr_pgs: 186775102
gc_wr_pgs: 45154488
gc_rd_pgs: 45154488
gc_execs: 26205
gc_erases: 104820
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1241
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 26205
vic_pu_vpc_sum: 45154488
vic_pu_hist: 14663 490 516 530 632 844 1042 1405 1769 1933 1645 736 0 0 0 0
pool_snaps: 26
pool_lines_sum: 37593
pool_vpc_sum: 177325968
pool_cnt_mismatch: 0
pool_hist: 7860 751 700 914 999 1043 1078 1396 1342 1377 1542 2125 2481 2088 1783 10114
vic_pu_zero_n: 13018
pool_zero_n: 4262
runnerup_n: 26205
runnerup_zero_n: 10762
runnerup_vpc_hist: 13505 527 581 526 407 443 669 780 1398 1943 3177 2249 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 5424467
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
dbg_die_spread: ahead 4/4 max_ms 5424468 p2_ms 5424405 mean_ms 5424382 hot p0/c3/l0
dbg_resgate: calls 22757 iters 825 iters_max 7 ms_total 0 ms_max 0
pu: p_open=4 p_active=4 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~127 pool generations at p_open=4) barrier_seals=0
pu_opens: 22757
pu_route: calls 186775102 bound_hits 186752345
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
pu_seals_natural: 28254
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 186775102 meta 86770 data 186688332
tag_hist: 0:32877 1:75433 2:11336 3:1 26:7 88:56513917 121:28070779 163:15795000 166:70511406 199:15764314 255:32
seal_ntags_hist: 20444 1330 812 167 0 0 0 0 0
gcseal_ntags_hist: 530 1871 2473 627 0 0 0 0 0
seal_idle_hist: 22753 0 0 0 0 0 0 0
gc_copy_src: host 23567030 gc 21587458
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 1310 demotions 1307 handover_inherit_pgs 5145268
open_pus: 121:2336:94843 166:5232:0 163:6414:3336 256:4496:2369
tag_tiers: 0:3:0:186770447 1:32:0:11149 2:3:0:200649 3:1:0:185646352 26:3:0:186769907 88:40:0:2370 121:2503:1:94844 163:35:1:3337 166:62929:1:1 199:3:0:300206 255:3:0:186803328
pool_now: 0 0 0 0 0 0 0 0 0 1 0 86 261 213 188 561
part 0 pu: open 4 parked 0 active 4 sealed 1310 free 2 | tags_touched 6 pu_per_tag_x100 379283 max 8419
part 0: free_lines 2 (min 0) victim 1310 full 739 write_credits 1576
busy_ns ch0: 5725260574064
busy_ns ch1: 5725318576064
busy_ns ch2: 5725367337064
busy_ns ch3: 5725430343064
