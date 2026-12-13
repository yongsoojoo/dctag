host_wr_pgs: 186775102
gc_wr_pgs: 94815469
gc_rd_pgs: 94815469
gc_execs: 4038
gc_erases: 16152
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1507
pgs_per_line: 65664
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 4038
vic_pu_vpc_sum: 94815469
vic_pu_hist: 1485 133 134 149 98 74 82 107 167 243 309 458 514 85 0 0
pool_snaps: 4
pool_lines_sum: 942
pool_vpc_sum: 39835274
pool_cnt_mismatch: 0
pool_hist: 191 14 20 18 13 12 12 39 22 20 23 25 30 65 52 386
vic_pu_zero_n: 550
pool_zero_n: 83
runnerup_n: 4038
runnerup_zero_n: 294
runnerup_vpc_hist: 1320 159 152 190 96 90 80 77 119 176 229 361 812 177 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 6620211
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
dbg_die_spread: ahead 4/4 max_ms 6620213 p2_ms 6620212 mean_ms 6620202 hot p0/c1/l0
dbg_resgate: calls 2847 iters 675 iters_max 9 ms_total 0 ms_max 0
pu: p_open=6 p_active=6 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~10 pool generations at p_open=6) barrier_seals=0
pu_opens: 2847
pu_route: calls 186775102 bound_hits 186772255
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
pu_seals_natural: 4284
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 186775102 meta 91767675 data 95007427
tag_hist: 1:30517493 2:29813174 3:31437008 4:32650762 5:35745330 6:26611335
seal_ntags_hist: 2190 531 119 1 0 0 0 0 0
gcseal_ntags_hist: 26 196 740 481 0 0 0 0 0
seal_idle_hist: 2841 0 0 0 0 0 0 0
gc_copy_src: host 37044687 gc 57770782
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 417 demotions 411 handover_inherit_pgs 14141392
open_pus: 256:11768:2433 1:55256:3335 6:27989:64 4:52059:0 2:31444:36099 3:45162:26770
tag_tiers: 1:9732:1:3336 2:13312:1:36100 3:23382:1:26771 4:5375:1:1 5:4318:1:2434 6:9415:1:65
pool_now: 0 0 0 0 0 0 0 0 0 0 0 0 1 32 47 150
part 0 pu: open 6 parked 0 active 6 sealed 230 free 3 | tags_touched 7 pu_per_tag_x100 40671 max 518
part 0: free_lines 3 (min 0) victim 230 full 16 write_credits 4003
busy_ns ch0: 6921139677064
busy_ns ch1: 6921174437064
busy_ns ch2: 6921166996064
busy_ns ch3: 6921173502064
