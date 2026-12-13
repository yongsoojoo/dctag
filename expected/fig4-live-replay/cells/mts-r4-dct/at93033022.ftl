host_wr_pgs: 93033078
gc_wr_pgs: 5822402
gc_rd_pgs: 5822402
gc_execs: 10002
gc_erases: 40008
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1062
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 10002
vic_pu_vpc_sum: 5822402
vic_pu_hist: 7941 166 180 196 248 323 344 380 224 0 0 0 0 0 0 0
pool_snaps: 10
pool_lines_sum: 15862
pool_vpc_sum: 49015076
pool_cnt_mismatch: 0
pool_hist: 7283 281 351 341 352 396 436 465 544 397 428 335 284 207 215 3547
vic_pu_zero_n: 7532
pool_zero_n: 5920
runnerup_n: 10002
runnerup_zero_n: 7171
runnerup_vpc_hist: 7508 143 178 145 179 351 387 568 543 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 2263375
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
dbg_die_spread: ahead 4/4 max_ms 2263376 p2_ms 2263365 mean_ms 2263361 hot p0/c3/l0
dbg_resgate: calls 11338 iters 480 iters_max 4 ms_total 0 ms_max 0
pu: p_open=8 p_active=8 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~63 pool generations at p_open=8) barrier_seals=0
pu_opens: 11338
pu_route: calls 93033078 bound_hits 93021740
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
pu_seals_natural: 12039
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 93033078 meta 52614 data 92980464
tag_hist: 0:32877 1:45562 2:7051 3:1 14:1247530 55:1247550 60:1247538 88:15702804 89:3875 121:14603934 151:1247566 163:7 166:35893423 185:441 187:1247539 189:1247584 199:8395099 230:8367590 232:1247533 249:1247542 255:32
seal_ntags_hist: 10336 389 297 291 17 0 0 0 0
gcseal_ntags_hist: 16 111 285 280 17 0 0 0 0
seal_idle_hist: 11330 0 0 0 0 0 0 0
gc_copy_src: host 4322266 gc 1500136
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 695 demotions 687 handover_inherit_pgs 2891280
open_pus: 199:3871:35738 88:3931:0 256:2529:3265 249:6076:158618 166:3079:168240 232:7261:157494 189:3676:159236 230:6015:19757
tag_tiers: 0:3:0:93012212 1:37:0:3266 2:3:0:157358 3:1:0:91996291 14:3:0:158026 55:3:1:158554 60:3:0:157560 88:30482:1:1 89:5:0:3278 121:3:0:64131 151:3:0:159032 163:3:0:93011671 166:171:1:168241 185:3:0:3277 187:3:0:157889 189:3:1:159237 199:12679:1:35739 230:22162:1:19758 232:3:1:157495 249:3:1:158619 255:3:0:93045093
pool_now: 0 0 0 0 1 1 0 0 20 101 98 79 74 64 51 842
part 0 pu: open 8 parked 0 active 8 sealed 1331 free 2 | tags_touched 14 pu_per_tag_x100 80985 max 4363
part 0: free_lines 2 (min 0) victim 1331 full 706 write_credits 973
busy_ns ch0: 2413369242064
busy_ns ch1: 2413364839064
busy_ns ch2: 2413380822064
busy_ns ch3: 2413391999064
