host_wr_pgs: 186775102
gc_wr_pgs: 236510494
gc_rd_pgs: 236510494
gc_execs: 3100
gc_erases: 12400
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 2266
pgs_per_line: 131328
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 3100
vic_pu_vpc_sum: 236510494
vic_pu_hist: 351 160 135 114 76 102 87 105 100 78 84 181 262 652 613 0
pool_snaps: 4
pool_lines_sum: 448
pool_vpc_sum: 41997586
pool_cnt_mismatch: 0
pool_hist: 56 11 8 7 4 7 7 8 18 9 11 13 15 13 76 185
vic_pu_zero_n: 103
pool_zero_n: 21
runnerup_n: 3100
runnerup_zero_n: 51
runnerup_vpc_hist: 295 171 125 148 42 109 86 91 116 92 51 131 222 458 963 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 10253167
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
dbg_die_spread: ahead 4/4 max_ms 10253168 p2_ms 10253158 mean_ms 10253154 hot p0/c3/l0
dbg_resgate: calls 1424 iters 278 iters_max 18 ms_total 0 ms_max 0
pu: p_open=4 p_active=4 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~7 pool generations at p_open=4) barrier_seals=0
pu_opens: 1424
pu_route: calls 186775102 bound_hits 186773678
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
pu_seals_natural: 3220
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 186775102 meta 86770 data 186688332
tag_hist: 0:32877 1:75433 2:11336 3:1 26:7 88:56513917 121:28070779 163:15795000 166:70511406 199:15764314 255:32
seal_ntags_hist: 1134 32 219 35 0 0 0 0 0
gcseal_ntags_hist: 52 271 463 1014 0 0 0 0 0
seal_idle_hist: 1420 0 0 0 0 0 0 0
gc_copy_src: host 60912530 gc 175597964
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 0 lambda_shift 2 evict_margin 2 promotions 329 demotions 74 handover_inherit_pgs 4417754
open_pus: 166:117406:0 121:113410:94814 88:469:2368 256:58057:3335
tag_tiers: 0:3:0:186745417 1:32:1:11145 2:12:1:200609 3:0:1:185621450 26:0:1:186744877 88:18551:1:2369 121:17188:1:94815 163:5150:1:3336 166:20093:1:1 199:4513:1:300139 255:3:1:186778294
pool_now: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 19 77
part 0 pu: open 4 parked 0 active 4 sealed 96 free 3 | tags_touched 7 pu_per_tag_x100 20342 max 533
part 0: free_lines 3 (min 0) victim 96 full 24 write_credits 2848
busy_ns ch0: 10554107274064
busy_ns ch1: 10554120024064
busy_ns ch2: 10554106495064
busy_ns ch3: 10554129793064
