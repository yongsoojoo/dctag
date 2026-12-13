host_wr_pgs: 159654041
gc_wr_pgs: 5155
gc_rd_pgs: 5155
gc_execs: 17409
gc_erases: 69636
gc_stall_ns: 0
dsm_trim_pgs: 151362407
waf_x1000: 1000
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 17409
vic_pu_vpc_sum: 5155
vic_pu_hist: 17409 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
pool_snaps: 18
pool_lines_sum: 31876
pool_vpc_sum: 68180920
pool_cnt_mismatch: 0
pool_hist: 21609 262 262 235 273 329 313 375 371 296 288 226 255 218 162 6402
vic_pu_zero_n: 15503
pool_zero_n: 6854
runnerup_n: 17409
runnerup_zero_n: 15149
runnerup_vpc_hist: 17409 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 3628857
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
dbg_die_spread: ahead 4/4 max_ms 3628858 p2_ms 3628855 mean_ms 3628855 hot p0/c0/l0
dbg_resgate: calls 19454 iters 642 iters_max 2 ms_total 0 ms_max 0
pu: p_open=6 p_active=6 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~85 pool generations at p_open=6) barrier_seals=0
pu_opens: 19454
pu_route: calls 159654041 bound_hits 159634587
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
pu_seals_natural: 19448
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 159654041 meta 71587327 data 88066714
tag_hist: 1:19767139 2:23338501 3:28481687 4:26572348 5:29901429 6:31592937
seal_ntags_hist: 18071 1152 224 1 0 0 0 0 0
gcseal_ntags_hist: 0 0 0 0 0 0 0 0 0
seal_idle_hist: 19448 0 0 0 0 0 0 0
gc_copy_src: host 5155 gc 0
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 821 demotions 816 handover_inherit_pgs 3269003
open_pus: 4:4048:134078 1:1354:55571 3:4919:107566 2:4427:0 256:7004:21502 5:3105:107579
tag_tiers: 1:9257:1:55572 2:56046:1:1 3:201:1:107567 4:29:1:134079 5:3:1:107580 6:10:0:21503
pool_now: 871 18 24 24 27 30 23 30 27 27 29 26 27 20 11 514
part 0 pu: open 6 parked 0 active 6 sealed 1728 free 2 | tags_touched 7 pu_per_tag_x100 277914 max 3708
part 0: free_lines 2 (min 1) victim 1728 full 311 write_credits 2781
busy_ns ch0: 3886140680064
busy_ns ch1: 3886137527064
busy_ns ch2: 3886137619064
busy_ns ch3: 3886135722064
