host_wr_pgs: 186775102
gc_wr_pgs: 46134779
gc_rd_pgs: 46134779
gc_execs: 26332
gc_erases: 105328
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1247
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 26332
vic_pu_vpc_sum: 46134779
vic_pu_hist: 14674 434 516 530 624 819 1019 1441 1825 1869 1807 774 0 0 0 0
pool_snaps: 26
pool_lines_sum: 37803
pool_vpc_sum: 180639509
pool_cnt_mismatch: 0
pool_hist: 7894 622 749 928 927 1160 1080 1264 1287 1318 1439 1997 2321 2030 1957 10830
vic_pu_zero_n: 13563
pool_zero_n: 5376
runnerup_n: 26332
runnerup_zero_n: 11964
runnerup_vpc_hist: 13611 406 520 522 458 543 574 839 1306 1705 3266 2582 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 5450080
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
dbg_die_spread: ahead 4/4 max_ms 5450081 p2_ms 5450048 mean_ms 5450020 hot p0/c3/l0
dbg_resgate: calls 22757 iters 119 iters_max 5 ms_total 0 ms_max 0
pu: p_open=6 p_active=6 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~85 pool generations at p_open=6) barrier_seals=0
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
pu_seals_natural: 28374
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 186775102 meta 86770 data 186688332
tag_hist: 0:32877 1:75433 2:11336 3:1 26:7 88:56513917 166:130141499 255:32
seal_ntags_hist: 22741 10 3 0 0 0 0 0 0
gcseal_ntags_hist: 921 4610 89 0 0 0 0 0 0
seal_idle_hist: 22754 0 0 0 0 0 0 0
gc_copy_src: host 23828219 gc 22306560
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 2 demotions 0 handover_inherit_pgs 0
open_pus: 88:3645:2368 166:4298:0 256:2327:11147
tag_tiers: 0:3:0:186770566 1:32:0:11148 2:3:0:200648 3:1:0:185646472 26:3:0:186770026 88:40:1:2369 166:65465:1:1 255:3:0:186803447
pool_now: 0 0 0 0 0 0 0 0 0 0 0 60 250 212 203 590
part 0 pu: open 3 parked 0 active 3 sealed 1315 free 2 | tags_touched 3 pu_per_tag_x100 758566 max 15855
part 0: free_lines 2 (min 0) victim 1315 full 727 write_credits 2260
busy_ns ch0: 5750894800064
busy_ns ch1: 5750979687064
busy_ns ch2: 5751010229064
busy_ns ch3: 5751042628064
