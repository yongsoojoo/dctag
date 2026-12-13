host_wr_pgs: 259222601
gc_wr_pgs: 206840610
gc_rd_pgs: 206840610
gc_execs: 13689
gc_erases: 54756
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1797
pgs_per_line: 32832
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 13689
vic_pu_vpc_sum: 206840610
vic_pu_hist: 3560 130 151 143 151 219 310 529 947 1347 1988 2686 1526 2 0 0
pool_snaps: 14
pool_lines_sum: 6551
pool_vpc_sum: 172082135
pool_cnt_mismatch: 0
pool_hist: 626 50 68 60 43 50 59 84 92 83 57 111 365 736 584 3483
vic_pu_zero_n: 1697
pool_zero_n: 208
runnerup_n: 13689
runnerup_zero_n: 920
runnerup_vpc_hist: 3315 168 172 133 115 154 177 247 350 605 1335 3379 3534 5 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 11146724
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
dbg_die_spread: ahead 4/4 max_ms 11146725 p2_ms 11146692 mean_ms 11146693 hot p0/c3/l0
dbg_resgate: calls 7899 iters 1801 iters_max 8 ms_total 0 ms_max 0
pu: p_open=6 p_active=6 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~21 pool generations at p_open=6) barrier_seals=0
pu_opens: 7899
pu_route: calls 259222601 bound_hits 259214702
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
pu_seals_natural: 14192
pu_seals_early: 2
pu_seals_safety: 0
pu_seals_stale: 2
pad_pgs: 12
forfeit_pgs: 37320
dctag: w=24 pgs total 259222601 meta 129590471 data 129632130
tag_hist: 1:43193108 2:43194494 3:43202869 4:43205527 5:43208234 6:43218369
seal_ntags_hist: 6454 1131 308 2 0 0 0 0 0
gcseal_ntags_hist: 166 969 3567 1597 0 0 0 0 0
seal_idle_hist: 7893 0 0 0 0 0 0 2
gc_copy_src: host 73759323 gc 133081287
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 933 demotions 928 handover_inherit_pgs 15385140
open_pus: 1:12980:5086 2:9920:1155120 6:2652:0 3:25741:2228211
tag_tiers: 1:6216:1:5087 2:3:1:1155121 3:3:1:2228212 4:3:1:4327579 5:3:0:13422232 6:59320:1:1
pool_now: 0 0 0 0 0 0 0 0 0 0 0 1 29 85 59 325
part 0 pu: open 4 parked 0 active 4 sealed 499 free 2 | tags_touched 7 pu_per_tag_x100 112842 max 1253
part 0: free_lines 2 (min 0) victim 499 full 6 write_credits 4319
busy_ns ch0: 11564409310064
busy_ns ch1: 11564404234064
busy_ns ch2: 11564385213064
busy_ns ch3: 11564442078064
