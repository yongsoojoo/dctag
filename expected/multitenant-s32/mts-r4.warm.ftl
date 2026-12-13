host_wr_pgs: 93042678
gc_wr_pgs: 5826722
gc_rd_pgs: 5826722
gc_execs: 10004
gc_erases: 40016
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1062
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 10004
vic_pu_vpc_sum: 5826722
vic_pu_hist: 7941 166 180 197 249 323 344 380 224 0 0 0 0 0 0 0
pool_snaps: 10
pool_lines_sum: 15862
pool_vpc_sum: 49015076
pool_cnt_mismatch: 0
pool_hist: 7283 281 351 341 352 396 436 465 544 397 428 335 284 207 215 3547
vic_pu_zero_n: 7532
pool_zero_n: 5920
runnerup_n: 10004
runnerup_zero_n: 7171
runnerup_vpc_hist: 7508 143 178 145 180 351 387 569 543 0 0 0 0 0 0 0
dbg_gate_breaks: 2127915851
dbg_gate_stall_max_ms: 1148
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 1621735
dbg_disp_dbs_max_ms: 1
dbg_disp_gap_max_ms: 4
dbg_admin_cmds: 30
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 1199
dbg_chmodel_walk_max: 2186
dbg_rawgate_breaks: 0
dbg_rawgate_stall_max_ms: 0
dbg_wqgate_breaks: 0
dbg_wq_inflight_max: 1041
dbg_enq_drops: 0
dbg_sojourn_max_ms: 1199
dbg_sojourn_ge10s: 0
dbg_sojourn_ge20s: 0
dbg_firstvio_latched: 0
dbg_die_spread: ahead 4/4 max_ms 70 p2_ms 70 mean_ms 69 hot p0/c1/l0
dbg_resgate: calls 11339 iters 480 iters_max 4 ms_total 64 ms_max 1
pu: p_open=8 p_active=8 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~63 pool generations at p_open=8) barrier_seals=0
pu_opens: 11339
pu_route: calls 93042678 bound_hits 93031339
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
pu_seals_natural: 12040
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 93042678 meta 52614 data 92990064
tag_hist: 0:32877 1:45562 2:7051 3:1 14:1247530 55:1247550 60:1247538 88:15712404 89:3875 121:14603934 151:1247566 163:7 166:35893423 185:441 187:1247539 189:1247584 199:8395099 230:8367590 232:1247533 249:1247542 255:32
seal_ntags_hist: 10337 389 297 291 17 0 0 0 0
gcseal_ntags_hist: 16 111 285 280 17 0 0 0 0
seal_idle_hist: 11331 0 0 0 0 0 0 0
gc_copy_src: host 4324093 gc 1502629
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 695 demotions 687 handover_inherit_pgs 2891280
open_pus: 199:3871:45339 256:2529:12866 249:6076:168219 166:3079:177841 232:7261:167095 88:5323:0 189:3676:168837 230:6015:29358
tag_tiers: 0:3:0:93021813 1:55:0:12867 2:3:0:166959 3:1:0:92005892 14:3:0:167627 55:3:1:168155 60:3:0:167161 88:39210:1:1 89:5:0:12879 121:3:0:73732 151:3:0:168633 163:3:0:93021272 166:129:1:177842 185:8:0:12878 187:3:0:167490 189:3:1:168838 199:9510:1:45340 230:16622:1:29359 232:3:1:167096 249:3:1:168220 255:3:0:93054694
pool_now: 0 0 0 1 0 0 0 1 19 101 98 79 74 63 52 842
part 0 pu: open 8 parked 0 active 8 sealed 1330 free 3 | tags_touched 14 pu_per_tag_x100 80992 max 4363
part 0: free_lines 3 (min 0) victim 1330 full 706 write_credits 3469
busy_ns ch0: 2543287791856
busy_ns ch1: 2543267512024
busy_ns ch2: 2543313202984
busy_ns ch3: 2543314877776
