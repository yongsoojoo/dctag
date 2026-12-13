host_wr_pgs: 29574510
gc_wr_pgs: 1938617
gc_rd_pgs: 1938617
gc_execs: 1800
gc_erases: 7200
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1065
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 1800
vic_pu_vpc_sum: 1938617
vic_pu_hist: 414 522 429 198 164 72 1 0 0 0 0 0 0 0 0 0
pool_snaps: 2
pool_lines_sum: 1999
pool_vpc_sum: 11511910
pool_cnt_mismatch: 0
pool_hist: 246 37 72 92 49 29 21 25 27 40 66 96 64 54 45 1036
vic_pu_zero_n: 248
pool_zero_n: 196
runnerup_n: 1800
runnerup_zero_n: 220
runnerup_vpc_hist: 322 430 545 177 212 112 2 0 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 716874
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
dbg_die_spread: ahead 4/4 max_ms 716875 p2_ms 716872 mean_ms 716869 hot p0/c3/l0
dbg_resgate: calls 3609 iters 458 iters_max 3 ms_total 0 ms_max 0
pu: p_open=9 p_active=9 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~56 pool generations at p_open=9) barrier_seals=0
pu_opens: 3609
pu_route: calls 29574510 bound_hits 29570901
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
pu_seals_natural: 3836
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 29574510 meta 22613 data 29551897
tag_hist: 0:33397 1:19335 2:3277 3:1 11:3681755 26:3698979 32:3692740 45:3006 70:3680701 163:3683085 172:3695771 185:437 206:3675312 208:3706682 255:32
seal_ntags_hist: 3592 1 2 3 2 0 0 0 0
gcseal_ntags_hist: 0 3 72 160 1 0 0 0 0
seal_idle_hist: 3600 0 0 0 0 0 0 0
gc_copy_src: host 1769237 gc 169380
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 8 demotions 0 handover_inherit_pgs 0
open_pus: 70:7789:471 206:1777:1361 32:2141:769 208:903:833 256:4733:13963 163:1444:0 26:1351:256 11:607:384 172:4965:64
tag_tiers: 0:3:0:29544922 1:32:0:13964 2:3:0:337964 3:1:0:29544584 11:8073:1:385 26:9414:1:257 32:9375:1:770 45:3:0:18647 70:8326:1:472 163:8115:1:1 172:8524:1:65 185:3:0:338739 206:5913:1:1362 208:7756:1:834 255:3:0:29578323
pool_now: 0 0 0 0 0 0 41 39 36 68 76 85 84 52 18 497
part 0 pu: open 9 parked 0 active 9 sealed 996 free 2 | tags_touched 9 pu_per_tag_x100 40100 max 452
part 0: free_lines 2 (min 0) victim 996 full 1040 write_credits 1877
busy_ns ch0: 764695652064
busy_ns ch1: 764683755064
busy_ns ch2: 764690673064
busy_ns ch3: 764698888064
