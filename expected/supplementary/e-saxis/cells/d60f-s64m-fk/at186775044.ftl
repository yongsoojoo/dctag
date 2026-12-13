host_wr_pgs: 186775102
gc_wr_pgs: 33762611
gc_rd_pgs: 33762611
gc_execs: 12416
gc_erases: 49664
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1180
pgs_per_line: 16416
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 12416
vic_pu_vpc_sum: 33762611
vic_pu_hist: 7886 195 203 248 318 411 494 562 707 716 590 86 0 0 0 0
pool_snaps: 13
pool_lines_sum: 11395
pool_vpc_sum: 120180807
pool_cnt_mismatch: 0
pool_hist: 2560 184 185 166 155 188 187 209 206 233 256 502 396 380 368 5220
vic_pu_zero_n: 4984
pool_zero_n: 713
runnerup_n: 12416
runnerup_zero_n: 3132
runnerup_vpc_hist: 7516 155 188 191 196 268 313 369 673 1002 1284 261 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 5083494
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
dbg_die_spread: ahead 4/4 max_ms 5083495 p2_ms 5083474 mean_ms 5083474 hot p0/c3/l0
dbg_resgate: calls 11380 iters 1160 iters_max 6 ms_total 0 ms_max 0
pu: p_open=6 p_active=6 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~42 pool generations at p_open=6) barrier_seals=0
pu_opens: 11380
pu_route: calls 186775102 bound_hits 186763722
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
pu_seals_natural: 13430
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 186775102 meta 91767675 data 95007427
tag_hist: 1:30517493 2:29813174 3:31437008 4:32650762 5:35745330 6:26611335
seal_ntags_hist: 9915 1156 301 2 0 0 0 0 0
gcseal_ntags_hist: 48 357 1229 422 0 0 0 0 0
seal_idle_hist: 11374 0 0 0 0 0 0 0
gc_copy_src: host 18067432 gc 15695179
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 945 demotions 939 handover_inherit_pgs 7608086
open_pus: 6:16109:64 1:1775:3335 4:15246:0 2:10868:36100 256:7391:2433 3:8129:26770
tag_tiers: 1:3621:1:3336 2:9825:1:36101 3:32232:1:26771 4:12379:1:1 5:1033:1:2434 6:6447:1:65
pool_now: 0 0 0 0 0 0 0 1 0 3 1 71 77 84 70 550
part 0 pu: open 6 parked 0 active 6 sealed 857 free 3 | tags_touched 7 pu_per_tag_x100 162571 max 2108
part 0: free_lines 3 (min 0) victim 857 full 157 write_credits 9500
busy_ns ch0: 5384420603064
busy_ns ch1: 5384430246064
busy_ns ch2: 5384436219064
busy_ns ch3: 5384456491064
