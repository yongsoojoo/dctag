host_wr_pgs: 3630548
gc_wr_pgs: 1177
gc_rd_pgs: 1177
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
vic_pu_vpc_sum: 1177
vic_pu_hist: 191 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
pool_snaps: 1
pool_lines_sum: 249
pool_vpc_sum: 699923
pool_cnt_mismatch: 0
pool_hist: 114 6 4 13 15 10 6 1 2 4 2 3 5 6 33 25
vic_pu_zero_n: 6
pool_zero_n: 3
runnerup_n: 191
runnerup_zero_n: 2
runnerup_vpc_hist: 191 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 78996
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
dbg_die_spread: ahead 4/4 max_ms 78997 p2_ms 78996 mean_ms 78995 hot p0/c0/l0
dbg_resgate: calls 444 iters 52 iters_max 2 ms_total 0 ms_max 0
pu: p_open=4 p_active=4 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~127 pool generations at p_open=4) barrier_seals=0
pu_opens: 444
pu_route: calls 3630548 bound_hits 3630104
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
dctag: w=21 pgs total 3630548 meta 2716579 data 913969
tag_hist: 1:944239 2:954709 3:817631 4:913969
seal_ntags_hist: 404 31 5 0 0 0 0 0 0
gcseal_ntags_hist: 0 0 0 0 0 0 0 0 0
seal_idle_hist: 440 0 0 0 0 0 0 0
gc_copy_src: host 1177 gc 0
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 4 demotions 0 handover_inherit_pgs 0
open_pus: 256:7049:0 4:4598:90 3:6988:9 1:393:11
tag_tiers: 1:16945:1:12 2:17739:1:1 3:14747:1:10 4:16103:1:91
pool_now: 42 17 11 20 12 9 8 3 4 5 4 10 18 30 29 27
part 0 pu: open 4 parked 0 active 4 sealed 249 free 2 | tags_touched 5 pu_per_tag_x100 8880 max 111
part 0: free_lines 2 (min 1) victim 249 full 0 write_credits 4377
busy_ns ch0: 87705591480
busy_ns ch1: 87705489480
busy_ns ch2: 87703567480
busy_ns ch3: 87701510480
