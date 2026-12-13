host_wr_pgs: 32839985
gc_wr_pgs: 2733048
gc_rd_pgs: 2733048
gc_execs: 3057
gc_erases: 12228
gc_stall_ns: 0
dsm_trim_pgs: 23425940
waf_x1000: 1083
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 3057
vic_pu_vpc_sum: 2733048
vic_pu_hist: 2000 90 112 128 162 198 184 173 10 0 0 0 0 0 0 0
pool_snaps: 3
pool_lines_sum: 2793
pool_vpc_sum: 15999379
pool_cnt_mismatch: 0
pool_hist: 246 23 24 37 41 56 52 147 317 140 146 162 100 96 98 1108
vic_pu_zero_n: 1710
pool_zero_n: 205
runnerup_n: 3057
runnerup_zero_n: 1625
runnerup_vpc_hist: 1935 95 118 132 170 215 200 180 12 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 814414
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
dbg_die_spread: ahead 4/4 max_ms 814415 p2_ms 814414 mean_ms 814413 hot p0/c1/l0
dbg_resgate: calls 4002 iters 0 iters_max 0 ms_total 0 ms_max 0
pu: p_open=3 p_active=3 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~170 pool generations at p_open=3) barrier_seals=0
pu_opens: 4002
pu_route: calls 32839985 bound_hits 32835983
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
pu_seals_natural: 4332
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 32839985 meta 42889 data 32797096
tag_hist: 0:32877 1:32568 2:10321 4:32764187 255:32
seal_ntags_hist: 3993 6 1 0 0 0 0 0 0
gcseal_ntags_hist: 324 4 4 0 0 0 0 0 0
seal_idle_hist: 4000 0 0 0 0 0 0 0
gc_copy_src: host 2394716 gc 338332
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 1 demotions 0 handover_inherit_pgs 0
open_pus: 256:1146:2868 4:6839:0
tag_tiers: 0:3:0:32811406 1:39:0:2869 2:3:0:167875 4:65498:1:1 255:3:0:32844287
pool_now: 0 0 0 0 0 0 0 55 79 46 48 53 45 41 24 427
part 0 pu: open 2 parked 0 active 2 sealed 818 free 2 | tags_touched 2 pu_per_tag_x100 200100 max 3991
part 0: free_lines 2 (min 0) victim 818 full 457 write_credits 160
busy_ns ch0: 867630198064
busy_ns ch1: 867630542064
busy_ns ch2: 867626815064
busy_ns ch3: 867626271064
