host_wr_pgs: 29574510
gc_wr_pgs: 1358
gc_rd_pgs: 1358
gc_execs: 1563
gc_erases: 6252
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1000
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 1563
vic_pu_vpc_sum: 1358
vic_pu_hist: 1563 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
pool_snaps: 2
pool_lines_sum: 1125
pool_vpc_sum: 4430569
pool_cnt_mismatch: 0
pool_hist: 468 5 3 9 8 7 21 77 59 19 5 7 4 1 0 432
vic_pu_zero_n: 1509
pool_zero_n: 376
runnerup_n: 1563
runnerup_zero_n: 1438
runnerup_vpc_hist: 1563 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 666260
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
dbg_die_spread: ahead 4/4 max_ms 666261 p2_ms 666259 mean_ms 666257 hot p0/c0/l0
dbg_resgate: calls 3607 iters 347 iters_max 2 ms_total 0 ms_max 0
pu: p_open=9 p_active=9 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~56 pool generations at p_open=9) barrier_seals=0
pu_opens: 3607
pu_route: calls 29574510 bound_hits 29570903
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
pu_seals_natural: 3599
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 29574510 meta 22613 data 29551897
tag_hist: 0:33397 1:19335 2:3277 3:1 11:3693885 32:3695474 45:2730 70:3692966 163:3693883 172:7387203 185:316 206:3657313 208:3694698 255:32
seal_ntags_hist: 3592 1 2 3 1 0 0 0 0
gcseal_ntags_hist: 0 0 0 0 0 0 0 0 0
seal_idle_hist: 3599 0 0 0 0 0 0 0
gc_copy_src: host 1358 gc 0
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 7 demotions 0 handover_inherit_pgs 0
open_pus: 11:3898:64 70:4464:384 206:1130:2001 208:5785:128 172:5095:256 32:6557:0 163:5046:192 256:1943:13956
tag_tiers: 0:3:0:29544684 1:32:0:13957 2:3:0:337944 3:1:0:29544346 11:8895:1:65 32:9861:1:1 45:3:0:18639 70:8270:1:385 163:7897:1:193 172:18125:1:257 185:3:0:33756 206:3712:1:2002 208:8734:1:129 255:3:0:29578085
pool_now: 47 6 8 7 18 23 15 63 46 12 14 6 6 1 2 266
part 0 pu: open 8 parked 0 active 8 sealed 540 free 3 | tags_touched 8 pu_per_tag_x100 45087 max 900
part 0: free_lines 3 (min 1) victim 540 full 1496 write_credits 5456
busy_ns ch0: 714084622064
busy_ns ch1: 714082202064
busy_ns ch2: 714078392064
busy_ns ch3: 714078134064
