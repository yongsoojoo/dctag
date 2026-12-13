host_wr_pgs: 186775102
gc_wr_pgs: 58240616
gc_rd_pgs: 58240616
gc_execs: 6956
gc_erases: 27824
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1311
pgs_per_line: 32832
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 6956
vic_pu_vpc_sum: 58240616
vic_pu_hist: 3557 127 145 136 143 191 223 290 421 485 578 577 83 0 0 0
pool_snaps: 7
pool_lines_sum: 3280
pool_vpc_sum: 71109458
pool_cnt_mismatch: 0
pool_hist: 626 50 68 60 43 50 59 84 92 82 52 105 161 134 139 1475
vic_pu_zero_n: 1696
pool_zero_n: 208
runnerup_n: 6956
runnerup_zero_n: 919
runnerup_vpc_hist: 3314 168 172 133 115 154 176 230 291 348 595 1078 182 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 5692256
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
dbg_die_spread: ahead 4/4 max_ms 5692257 p2_ms 5692239 mean_ms 5692241 hot p0/c3/l0
dbg_resgate: calls 5691 iters 913 iters_max 8 ms_total 0 ms_max 0
pu: p_open=6 p_active=6 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~21 pool generations at p_open=6) barrier_seals=0
pu_opens: 5691
pu_route: calls 186775102 bound_hits 186769411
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
pu_seals_natural: 7458
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 186775102 meta 91767675 data 95007427
tag_hist: 1:30517493 2:29813174 3:31437008 4:32650762 5:35745330 6:26611335
seal_ntags_hist: 4604 846 233 2 0 0 0 0 0
gcseal_ntags_hist: 51 270 981 471 0 0 0 0 0
seal_idle_hist: 5685 0 0 0 0 0 0 0
gc_copy_src: host 27073207 gc 31167409
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 710 demotions 704 handover_inherit_pgs 11768997
open_pus: 1:8445:3335 6:29219:64 256:20827:2433 3:23191:26771 4:24040:0 2:19460:36100
tag_tiers: 1:7696:1:3336 2:14443:1:36101 3:32252:1:26772 4:3708:1:1 5:2975:1:2434 6:4461:1:65
pool_now: 0 0 0 0 0 0 0 0 0 0 0 3 50 58 60 289
part 0 pu: open 6 parked 0 active 6 sealed 460 free 3 | tags_touched 7 pu_per_tag_x100 81300 max 1043
part 0: free_lines 3 (min 0) victim 460 full 42 write_credits 6894
busy_ns ch0: 5993201014064
busy_ns ch1: 5993196729064
busy_ns ch2: 5993195162064
busy_ns ch3: 5993218595064
