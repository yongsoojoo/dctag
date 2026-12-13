host_wr_pgs: 3630548
gc_wr_pgs: 2225
gc_rd_pgs: 2225
gc_execs: 191
gc_erases: 764
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1000
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 191
vic_pu_vpc_sum: 2225
vic_pu_hist: 191 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
pool_snaps: 1
pool_lines_sum: 251
pool_vpc_sum: 710461
pool_cnt_mismatch: 0
pool_hist: 125 8 6 2 5 1 2 3 3 1 6 21 18 23 17 10
vic_pu_zero_n: 92
pool_zero_n: 52
runnerup_n: 191
runnerup_zero_n: 91
runnerup_vpc_hist: 191 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 79024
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
dbg_die_spread: ahead 4/4 max_ms 79025 p2_ms 79023 mean_ms 79022 hot p0/c0/l0
dbg_resgate: calls 443 iters 2 iters_max 2 ms_total 0 ms_max 0
pu: p_open=3 p_active=3 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~170 pool generations at p_open=3) barrier_seals=0
pu_opens: 443
pu_route: calls 3630548 bound_hits 3630105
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
pu_seals_natural: 440
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=21 pgs total 3630548 meta 2246201 data 1384347
tag_hist: 0:15681 1:1355018 2:891183 4:1368666
seal_ntags_hist: 305 113 22 0 0 0 0 0 0
gcseal_ntags_hist: 0 0 0 0 0 0 0 0 0
seal_idle_hist: 440 0 0 0 0 0 0 0
gc_copy_src: host 2225 gc 0
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 3 demotions 0 handover_inherit_pgs 0
open_pus: 256:7391:0 4:4597:9 2:7040:11
tag_tiers: 0:142:0:23 1:24682:1:1 2:16338:1:12 4:24372:1:10
pool_now: 50 6 3 5 7 5 5 6 27 21 28 24 19 18 16 9
part 0 pu: open 3 parked 0 active 3 sealed 249 free 3 | tags_touched 4 pu_per_tag_x100 11075 max 154
part 0: free_lines 3 (min 1) victim 249 full 0 write_credits 3363
busy_ns ch0: 87733564480
busy_ns ch1: 87732024480
busy_ns ch2: 87730571480
busy_ns ch3: 87728883480
