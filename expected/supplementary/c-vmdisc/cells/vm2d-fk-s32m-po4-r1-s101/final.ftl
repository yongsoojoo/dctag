host_wr_pgs: 7898254
gc_wr_pgs: 3252464
gc_rd_pgs: 3252464
gc_execs: 1107
gc_erases: 4428
gc_stall_ns: 0
dsm_trim_pgs: 1168454
waf_x1000: 1411
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 1107
vic_pu_vpc_sum: 3252464
vic_pu_hist: 136 34 41 61 57 118 174 244 219 23 0 0 0 0 0 0
pool_snaps: 2
pool_lines_sum: 427
pool_vpc_sum: 2358853
pool_cnt_mismatch: 0
pool_hist: 47 1 1 3 0 2 15 29 42 20 16 22 18 46 149 16
vic_pu_zero_n: 41
pool_zero_n: 13
runnerup_n: 1107
runnerup_zero_n: 21
runnerup_vpc_hist: 100 2 3 19 19 53 204 307 351 49 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 258699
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
dbg_die_spread: ahead 4/4 max_ms 258700 p2_ms 258699 mean_ms 258696 hot p0/c0/l0
dbg_resgate: calls 965 iters 167 iters_max 4 ms_total 0 ms_max 0
pu: p_open=4 p_active=4 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~127 pool generations at p_open=4) barrier_seals=0
pu_opens: 965
pu_route: calls 7898254 bound_hits 7897289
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
pu_seals_natural: 1357
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=21 pgs total 7898254 meta 5763098 data 2135156
tag_hist: 1:1832460 2:2152484 3:1778154 4:2135156
seal_ntags_hist: 885 68 8 0 0 0 0 0 0
gcseal_ntags_hist: 18 116 262 0 0 0 0 0 0
seal_idle_hist: 961 0 0 0 0 0 0 0
gc_copy_src: host 2166403 gc 1086061
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 37 demotions 33 handover_inherit_pgs 60471
open_pus: 256:7897:140681 1:263:25 4:2130:0 2:76:85811
tag_tiers: 1:3170:1:26 2:216:1:85812 3:24:1:140682 4:62126:1:1
pool_now: 1 0 0 1 0 0 18 22 41 17 18 9 6 5 33 18
part 0 pu: open 4 parked 0 active 4 sealed 189 free 1 | tags_touched 5 pu_per_tag_x100 19300 max 244
part 0: free_lines 1 (min 0) victim 189 full 61 write_credits 439
busy_ns ch0: 277654014064
busy_ns ch1: 277643548064
busy_ns ch2: 277652206064
busy_ns ch3: 277649614064
