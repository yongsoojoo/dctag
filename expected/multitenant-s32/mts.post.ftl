host_wr_pgs: 234502356
gc_wr_pgs: 98602283
gc_rd_pgs: 98602283
gc_execs: 38542
gc_erases: 154168
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1420
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 38542
vic_pu_vpc_sum: 98602283
vic_pu_hist: 9455 951 1321 1827 2384 3256 4232 6029 6739 2348 0 0 0 0 0 0
pool_snaps: 38
pool_lines_sum: 52924
pool_vpc_sum: 324939026
pool_cnt_mismatch: 0
pool_hist: 7232 311 306 342 347 378 445 444 685 2238 3336 2835 2530 2220 1829 27446
vic_pu_zero_n: 8304
pool_zero_n: 5894
runnerup_n: 38542
runnerup_zero_n: 7085
runnerup_vpc_hist: 7494 140 329 388 516 1278 2464 6075 12981 6877 0 0 0 0 0 0
dbg_gate_breaks: 41368791862
dbg_gate_stall_max_ms: 1950
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 5037475
dbg_disp_dbs_max_ms: 4
dbg_disp_gap_max_ms: 4
dbg_admin_cmds: 52
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 2125
dbg_chmodel_walk_max: 2602
dbg_rawgate_breaks: 37378723
dbg_rawgate_stall_max_ms: 123
dbg_wqgate_breaks: 0
dbg_wq_inflight_max: 3266
dbg_enq_drops: 0
dbg_sojourn_max_ms: 2069
dbg_sojourn_ge10s: 0
dbg_sojourn_ge20s: 0
dbg_firstvio_latched: 0
dbg_die_spread: ahead 0/4 max_ms 0 p2_ms 0 mean_ms 0 hot p0/c0/l0
dbg_resgate: calls 28574 iters 2723 iters_max 5 ms_total 796 ms_max 2
pu: p_open=8 p_active=8 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~63 pool generations at p_open=8) barrier_seals=0
pu_opens: 28574
pu_route: calls 234502356 bound_hits 234473782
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
pu_seals_natural: 40578
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 234502356 meta 197745 data 234304611
tag_hist: 0:32877 1:165497 2:32247 3:1 25:6119873 55:6119840 60:6119835 88:47993981 89:18093 121:29315142 163:7 166:75114155 173:6119858 185:2088 189:6119861 199:16489752 217:6119775 230:16379676 232:6119874 249:6119892 255:32
seal_ntags_hist: 22306 2731 1420 1871 238 0 0 0 0
gcseal_ntags_hist: 248 993 2813 5621 2337 0 0 0 0
seal_idle_hist: 28566 0 0 0 0 0 0 0
gc_copy_src: host 54172440 gc 44429843
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 4242 demotions 4232 handover_inherit_pgs 17523628
open_pus: 217:4017:51 230:4022:118 88:3368:32581 173:6184:52 55:3871:54 25:760:127 189:5651:125 256:4755:0
tag_tiers: 0:3:0:234510029 1:33:0:1 2:3:0:12 3:1:0:233467393 25:5508:1:128 55:5598:1:55 60:7743:1:11 88:6897:1:32582 89:3:0:2 121:3:0:211700 163:3:0:234509488 166:3:0:135722 173:8380:1:53 185:3:0:127 189:4686:1:126 199:330:0:135752 217:3942:1:52 230:11389:1:119 232:6041:1:50 249:4993:1:118 255:3:0:234542910
pool_now: 0 0 0 0 0 0 0 0 5 89 91 94 59 54 48 916
part 0 pu: open 8 parked 0 active 8 sealed 1356 free 3 | tags_touched 14 pu_per_tag_x100 204100 max 9048
part 0: free_lines 3 (min 0) victim 1356 full 680 write_credits 4041
busy_ns ch0: 8701927529808
busy_ns ch1: 8701985270408
busy_ns ch2: 8702078725088
busy_ns ch3: 8702230822240
