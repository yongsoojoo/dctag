host_wr_pgs: 200265444
gc_wr_pgs: 0
gc_rd_pgs: 0
gc_execs: 22358
gc_erases: 89432
gc_stall_ns: 0
dsm_trim_pgs: 191946415
waf_x1000: 1000
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 22358
vic_pu_vpc_sum: 0
vic_pu_hist: 22358 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
pool_snaps: 22
pool_lines_sum: 36502
pool_vpc_sum: 72268422
pool_cnt_mismatch: 0
pool_hist: 24460 359 376 355 340 643 608 625 736 501 421 408 360 343 310 5657
vic_pu_zero_n: 22358
pool_zero_n: 17958
runnerup_n: 22358
runnerup_zero_n: 22358
runnerup_vpc_hist: 22358 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 4553526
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
dbg_die_spread: ahead 4/4 max_ms 4553527 p2_ms 4553526 mean_ms 4553525 hot p0/c0/l0
dbg_resgate: calls 24402 iters 406 iters_max 2 ms_total 0 ms_max 0
pu: p_open=6 p_active=6 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~85 pool generations at p_open=6) barrier_seals=0
pu_opens: 24402
pu_route: calls 200265444 bound_hits 200241042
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
pu_seals_natural: 24396
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 200265444 meta 106343 data 200159101
tag_hist: 0:32877 1:85144 2:21198 3:1 26:7 88:48100202 121:36210044 163:22540421 166:74562347 199:18713171 255:32
seal_ntags_hist: 24378 14 2 2 0 0 0 0 0
gcseal_ntags_hist: 0 0 0 0 0 0 0 0 0
seal_idle_hist: 24396 0 0 0 0 0 0 0
gc_copy_src: host 0 gc 0
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 5 demotions 0 handover_inherit_pgs 0
open_pus: 166:1021:32337 256:513:0 121:137:32336 88:6287:226664 199:7785:5563 163:7333:3
tag_tiers: 0:3:0:200256933 1:21:0:1 2:34:0:4329 3:1:0:199351113 26:3:0:200256393 88:6:1:226665 121:3186:1:32337 163:29426:1:4 166:7293:1:32338 199:25576:1:5564 255:3:0:200289814
pool_now: 784 27 34 26 24 50 54 47 66 39 31 31 23 29 25 325
part 0 pu: open 6 parked 0 active 6 sealed 1615 free 3 | tags_touched 6 pu_per_tag_x100 406700 max 9084
part 0: free_lines 3 (min 1) victim 1615 full 423 write_credits 1548
busy_ns ch0: 4876301012064
busy_ns ch1: 4876299862064
busy_ns ch2: 4876298712064
busy_ns ch3: 4876295262064
