host_wr_pgs: 188052289
gc_wr_pgs: 1948
gc_rd_pgs: 1948
gc_execs: 20358
gc_erases: 81432
gc_stall_ns: 0
dsm_trim_pgs: 176869734
waf_x1000: 1000
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 20358
vic_pu_vpc_sum: 1948
vic_pu_hist: 20358 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
pool_snaps: 20
pool_lines_sum: 43955
pool_vpc_sum: 84623875
pool_cnt_mismatch: 0
pool_hist: 31487 235 269 267 280 303 413 447 427 441 302 301 230 225 162 8166
vic_pu_zero_n: 19080
pool_zero_n: 11804
runnerup_n: 20358
runnerup_zero_n: 18813
runnerup_vpc_hist: 20358 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 4273702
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
dbg_die_spread: ahead 4/4 max_ms 4273703 p2_ms 4273700 mean_ms 4273699 hot p0/c0/l0
dbg_resgate: calls 22914 iters 728 iters_max 2 ms_total 0 ms_max 0
pu: p_open=6 p_active=6 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~85 pool generations at p_open=6) barrier_seals=0
pu_opens: 22914
pu_route: calls 188052289 bound_hits 188029375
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
pu_seals_natural: 22908
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 188052289 meta 97002941 data 91049348
tag_hist: 1:31178424 2:33785948 3:32038569 4:32700875 5:30677663 6:27670810
seal_ntags_hist: 21842 878 188 0 0 0 0 0 0
gcseal_ntags_hist: 0 0 0 0 0 0 0 0 0
seal_idle_hist: 22908 0 0 0 0 0 0 0
gc_copy_src: host 1948 gc 0
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 645 demotions 640 handover_inherit_pgs 2711866
open_pus: 6:6221:0 2:327:74633 5:4958:15933 256:2752:277907 3:2811:86258 1:6356:10
tag_tiers: 1:33722:1:11 2:3:1:74634 3:3:1:86259 4:3:0:389845 5:28572:1:15934 6:3238:1:1
pool_now: 965 27 27 30 31 31 47 46 49 44 38 36 23 24 15 659
part 0 pu: open 6 parked 0 active 6 sealed 2092 free 3 | tags_touched 7 pu_per_tag_x100 327342 max 4078
part 0: free_lines 3 (min 1) victim 2092 full 458 write_credits 7455
busy_ns ch0: 4576752270064
busy_ns ch1: 4576748640064
busy_ns ch2: 4576745103064
busy_ns ch3: 4576744772064
