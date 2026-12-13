host_wr_pgs: 3630548
gc_wr_pgs: 1993
gc_rd_pgs: 1993
gc_execs: 192
gc_erases: 768
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1000
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 192
vic_pu_vpc_sum: 1993
vic_pu_hist: 192 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
pool_snaps: 1
pool_lines_sum: 250
pool_vpc_sum: 710186
pool_cnt_mismatch: 0
pool_hist: 129 7 4 2 3 2 2 1 1 0 7 24 19 21 17 11
vic_pu_zero_n: 96
pool_zero_n: 55
runnerup_n: 192
runnerup_zero_n: 94
runnerup_vpc_hist: 192 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 79021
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
dbg_die_spread: ahead 4/4 max_ms 79022 p2_ms 79021 mean_ms 79020 hot p0/c1/l0
dbg_resgate: calls 445 iters 6 iters_max 2 ms_total 0 ms_max 0
pu: p_open=4 p_active=4 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~127 pool generations at p_open=4) barrier_seals=0
pu_opens: 445
pu_route: calls 3630548 bound_hits 3630103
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
pu_seals_natural: 441
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=21 pgs total 3630548 meta 2246201 data 1384347
tag_hist: 0:15681 1:1355018 2:891182 3:1 251:1368666
seal_ntags_hist: 439 0 2 0 0 0 0 0 0
gcseal_ntags_hist: 0 0 0 0 0 0 0 0 0
seal_idle_hist: 441 0 0 0 0 0 0 0
gc_copy_src: host 1993 gc 0
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 3 demotions 0 handover_inherit_pgs 0
open_pus: 256:1234:22 2:662:11 1:6241:0 251:2683:9
tag_tiers: 0:142:0:23 1:24682:1:1 2:16338:1:12 3:1:0:3614689 251:24372:1:10
pool_now: 56 7 4 3 3 2 1 5 27 23 25 25 22 18 16 12
part 0 pu: open 4 parked 0 active 4 sealed 249 free 2 | tags_touched 4 pu_per_tag_x100 11125 max 167
part 0: free_lines 2 (min 1) victim 249 full 0 write_credits 3630
busy_ns ch0: 87730003480
busy_ns ch1: 87731236480
busy_ns ch2: 87728030480
busy_ns ch3: 87725310480
