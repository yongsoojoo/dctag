host_wr_pgs: 186775102
gc_wr_pgs: 697515
gc_rd_pgs: 697515
gc_execs: 20540
gc_erases: 82160
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1003
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 20540
vic_pu_vpc_sum: 697515
vic_pu_hist: 20006 277 171 86 0 0 0 0 0 0 0 0 0 0 0 0
pool_snaps: 21
pool_lines_sum: 36649
pool_vpc_sum: 137839130
pool_cnt_mismatch: 0
pool_hist: 15043 557 638 664 664 825 814 805 799 694 752 687 499 522 459 12227
vic_pu_zero_n: 15779
pool_zero_n: 5041
runnerup_n: 20540
runnerup_zero_n: 11554
runnerup_vpc_hist: 19338 564 436 202 0 0 0 0 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 4263701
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
dbg_die_spread: ahead 4/4 max_ms 4263702 p2_ms 4263702 mean_ms 4263699 hot p0/c2/l0
dbg_resgate: calls 22758 iters 1177 iters_max 3 ms_total 0 ms_max 0
pu: p_open=6 p_active=6 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~85 pool generations at p_open=6) barrier_seals=0
pu_opens: 22758
pu_route: calls 186775102 bound_hits 186752344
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
pu_seals_natural: 22836
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 186775102 meta 91767675 data 95007427
tag_hist: 1:30517493 2:29813174 3:31437008 4:32650762 5:35745330 6:26611335
seal_ntags_hist: 21008 1398 345 1 0 0 0 0 0
gcseal_ntags_hist: 0 3 23 58 0 0 0 0 0
seal_idle_hist: 22752 0 0 0 0 0 0 0
gc_copy_src: host 678756 gc 18759
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 1105 demotions 1100 handover_inherit_pgs 4403459
open_pus: 2:3396:36103 1:7497:3335 256:2337:2433 6:2726:64 4:3309:0 3:7421:26774
tag_tiers: 1:818:1:3336 2:4096:1:36104 3:22187:1:26775 4:19805:1:1 5:211:0:2434 6:18421:1:65
pool_now: 1 2 5 35 67 97 92 79 85 79 72 63 65 54 43 830
part 0 pu: open 6 parked 0 active 6 sealed 1669 free 1 | tags_touched 7 pu_per_tag_x100 325114 max 4266
part 0: free_lines 1 (min 0) victim 1669 full 627 write_credits 2779
busy_ns ch0: 4564658660064
busy_ns ch1: 4564663634064
busy_ns ch2: 4564663886064
busy_ns ch3: 4564659353064
