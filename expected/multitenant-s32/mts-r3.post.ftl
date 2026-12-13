host_wr_pgs: 280548884
gc_wr_pgs: 132856528
gc_rd_pgs: 132856528
gc_execs: 48325
gc_erases: 193300
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1473
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 48325
vic_pu_vpc_sum: 132856528
vic_pu_hist: 9859 1195 1654 2370 3110 4091 5285 7743 8626 3861 531 0 0 0 0 0
pool_snaps: 48
pool_lines_sum: 66460
pool_vpc_sum: 425758439
pool_cnt_mismatch: 0
pool_hist: 7212 332 283 365 352 362 402 543 690 2506 4212 4188 3504 2967 2654 35888
vic_pu_zero_n: 8502
pool_zero_n: 5903
runnerup_n: 48325
runnerup_zero_n: 7058
runnerup_vpc_hist: 7428 177 228 440 691 1364 2628 6927 15709 11058 1675 0 0 0 0 0
dbg_gate_breaks: 46424576611
dbg_gate_stall_max_ms: 1954
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 5729805
dbg_disp_dbs_max_ms: 4
dbg_disp_gap_max_ms: 4
dbg_admin_cmds: 60
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 2855
dbg_chmodel_walk_max: 2723
dbg_rawgate_breaks: 4856960777
dbg_rawgate_stall_max_ms: 816
dbg_wqgate_breaks: 0
dbg_wq_inflight_max: 3530
dbg_enq_drops: 0
dbg_sojourn_max_ms: 2268
dbg_sojourn_ge10s: 0
dbg_sojourn_ge20s: 0
dbg_firstvio_latched: 0
dbg_die_spread: ahead 0/4 max_ms 0 p2_ms 0 mean_ms 0 hot p0/c0/l0
dbg_resgate: calls 34185 iters 2813 iters_max 5 ms_total 785 ms_max 1
pu: p_open=8 p_active=8 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~63 pool generations at p_open=8) barrier_seals=0
pu_opens: 34185
pu_route: calls 280548884 bound_hits 280514699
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
pu_seals_natural: 50363
pu_seals_early: 2
pu_seals_safety: 0
pu_seals_stale: 2
pad_pgs: 9
forfeit_pgs: 14364
dctag: w=24 pgs total 280548884 meta 222328 data 280326556
tag_hist: 0:32877 1:184797 2:37524 3:7 47:5319005 55:5319086 79:5318950 88:66040820 89:15822 92:5318899 121:36670708 129:5319086 163:7 166:94447963 173:5318952 185:1811 199:20263212 217:5318989 230:20301449 249:5318888 255:32
seal_ntags_hist: 28708 2371 1300 1579 221 0 0 0 0
gcseal_ntags_hist: 588 2280 4400 6097 2820 1 0 0 0
seal_idle_hist: 34177 0 0 0 0 0 0 2
gc_copy_src: host 71507016 gc 61349512
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 3679 demotions 3672 handover_inherit_pgs 15211724
open_pus: 166:5218:92344 88:3273:228 256:5313:0 121:1626:95202 199:6257:996 230:338:25
tag_tiers: 0:3:0:280566342 1:42:0:2 2:3:0:6 3:1:0:1 47:3:0:67663768 55:3:0:67666015 79:3:0:67662555 88:39410:1:229 89:3:0:68310176 92:3:1:67659209 121:3:1:95203 129:3:0:67667271 163:3:0:280565801 166:4:1:92345 173:3:0:67663696 185:3:0:68310279 199:11012:1:997 217:3:0:67660385 230:15069:1:26 249:3:1:67660249 255:3:0:280599223
pool_now: 0 1 1 0 0 0 0 6 38 58 75 80 71 58 52 849
part 0 pu: open 6 parked 0 active 6 sealed 1289 free 1 | tags_touched 14 pu_per_tag_x100 244178 max 11416
part 0: free_lines 1 (min 0) victim 1289 full 751 write_credits 3021
busy_ns ch0: 10729745426480
busy_ns ch1: 10729902774016
busy_ns ch2: 10730086200072
busy_ns ch3: 10730256407160
