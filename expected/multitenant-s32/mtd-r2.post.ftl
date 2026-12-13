host_wr_pgs: 333543851
gc_wr_pgs: 301533
gc_rd_pgs: 301533
gc_execs: 38632
gc_erases: 154528
gc_stall_ns: 0
dsm_trim_pgs: 318954422
waf_x1000: 1000
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 38632
vic_pu_vpc_sum: 301533
vic_pu_hist: 38447 119 59 7 0 0 0 0 0 0 0 0 0 0 0 0
pool_snaps: 38
pool_lines_sum: 52287
pool_vpc_sum: 237528255
pool_cnt_mismatch: 0
pool_hist: 16318 795 752 905 1030 1069 1182 1439 1269 992 1035 1019 915 878 937 21752
vic_pu_zero_n: 35748
pool_zero_n: 12374
runnerup_n: 38632
runnerup_zero_n: 35530
runnerup_vpc_hist: 38430 130 64 8 0 0 0 0 0 0 0 0 0 0 0 0
dbg_gate_breaks: 36763893744
dbg_gate_stall_max_ms: 1180
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 7417942
dbg_disp_dbs_max_ms: 20
dbg_disp_gap_max_ms: 4
dbg_admin_cmds: 52
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 1246
dbg_chmodel_walk_max: 2756
dbg_rawgate_breaks: 0
dbg_rawgate_stall_max_ms: 0
dbg_wqgate_breaks: 0
dbg_wq_inflight_max: 4217
dbg_enq_drops: 0
dbg_sojourn_max_ms: 1242
dbg_sojourn_ge10s: 0
dbg_sojourn_ge20s: 0
dbg_firstvio_latched: 0
dbg_die_spread: ahead 0/4 max_ms 0 p2_ms 0 mean_ms 0 hot p0/c0/l0
dbg_resgate: calls 40641 iters 1299 iters_max 2 ms_total 44 ms_max 0
pu: p_open=8 p_active=8 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~63 pool generations at p_open=8) barrier_seals=0
pu_opens: 40641
pu_route: calls 333543851 bound_hits 333503210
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
pu_seals_natural: 40669
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 333543851 meta 280344 data 333263507
tag_hist: 0:32877 1:245298 2:35045 3:1 49:6119722 55:6119789 88:82019289 89:18503 121:43973658 133:6119760 163:7 166:111012607 173:12239562 178:6119790 185:2092 199:23578567 217:6119712 230:23667755 249:6119785 255:32
seal_ntags_hist: 36011 2594 558 1263 207 0 0 0 0
gcseal_ntags_hist: 0 0 0 10 26 0 0 0 0
seal_idle_hist: 40633 0 0 0 0 0 0 0
gc_copy_src: host 288154 gc 13379
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 2785 demotions 2778 handover_inherit_pgs 11607506
open_pus: 173:984:57725 249:1703:30744 217:7975:3787 55:7612:84443 133:410:17266 49:4426:44034 178:176:57705 256:4901:0
tag_tiers: 0:3:0:333551615 1:18:0:1 2:3:0:690096 3:1:0:332485506 49:5862:1:44035 55:1435:1:84444 88:509:0:1973 89:4:0:2 121:1194:0:24 133:15420:1:17267 163:3:0:333551074 166:6:0:3786 173:4674:1:57726 178:2335:1:57706 185:3:0:16 199:70:0:177833 217:24117:1:3788 230:203:0:25 249:9704:1:30745 255:3:0:333584496
pool_now: 104 9 19 26 32 31 27 47 46 39 30 33 33 27 30 777
part 0 pu: open 8 parked 0 active 8 sealed 1310 free 2 | tags_touched 13 pu_per_tag_x100 312623 max 13402
part 0: free_lines 2 (min 0) victim 1310 full 727 write_credits 3438
busy_ns ch0: 8632783448904
busy_ns ch1: 8632784249656
busy_ns ch2: 8632741849800
busy_ns ch3: 8632745677224
