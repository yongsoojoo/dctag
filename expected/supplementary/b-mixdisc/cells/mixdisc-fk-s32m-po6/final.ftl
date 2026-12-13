host_wr_pgs: 200265444
gc_wr_pgs: 5162
gc_rd_pgs: 5162
gc_execs: 22356
gc_erases: 89424
gc_stall_ns: 0
dsm_trim_pgs: 191946415
waf_x1000: 1000
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 22356
vic_pu_vpc_sum: 5162
vic_pu_hist: 22356 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
pool_snaps: 22
pool_lines_sum: 38738
pool_vpc_sum: 90241772
pool_cnt_mismatch: 0
pool_hist: 25077 351 367 314 395 460 419 471 500 389 404 312 359 292 191 8437
vic_pu_zero_n: 20430
pool_zero_n: 7015
runnerup_n: 22356
runnerup_zero_n: 20065
runnerup_vpc_hist: 22356 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 4553662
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
dbg_die_spread: ahead 4/4 max_ms 4553663 p2_ms 4553661 mean_ms 4553661 hot p0/c0/l0
dbg_resgate: calls 24401 iters 705 iters_max 2 ms_total 0 ms_max 0
pu: p_open=6 p_active=6 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~85 pool generations at p_open=6) barrier_seals=0
pu_opens: 24401
pu_route: calls 200265444 bound_hits 200241043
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
pu_seals_natural: 24395
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 200265444 meta 100120485 data 100144959
tag_hist: 1:33366071 2:33377631 3:33376783 4:33375151 5:33379554 6:33390254
seal_ntags_hist: 22896 1261 237 1 0 0 0 0 0
gcseal_ntags_hist: 0 0 0 0 0 0 0 0 0
seal_idle_hist: 24395 0 0 0 0 0 0 0
gc_copy_src: host 5162 gc 0
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 892 demotions 887 handover_inherit_pgs 3581067
open_pus: 6:5715:0 2:4887:279119 3:6593:666549 4:2449:1425889 256:8133:2892096 1:3507:4325
tag_tiers: 1:30392:1:4326 2:3:1:279120 3:3:1:666550 4:3:1:1425890 5:3:0:2892097 6:35145:1:1
pool_now: 867 26 23 21 30 34 25 25 29 21 25 19 28 18 6 519
part 0 pu: open 6 parked 0 active 6 sealed 1716 free 2 | tags_touched 7 pu_per_tag_x100 348585 max 3997
part 0: free_lines 2 (min 1) victim 1716 full 323 write_credits 4553
busy_ns ch0: 4876437049064
busy_ns ch1: 4876434824064
busy_ns ch2: 4876434775064
busy_ns ch3: 4876433247064
