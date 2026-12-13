host_wr_pgs: 29574510
gc_wr_pgs: 662100
gc_rd_pgs: 662100
gc_execs: 1642
gc_erases: 6568
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1022
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 1642
vic_pu_vpc_sum: 662100
vic_pu_hist: 1094 521 27 0 0 0 0 0 0 0 0 0 0 0 0 0
pool_snaps: 2
pool_lines_sum: 1693
pool_vpc_sum: 9093642
pool_cnt_mismatch: 0
pool_hist: 277 161 62 25 11 16 13 16 11 9 14 13 41 125 100 799
vic_pu_zero_n: 299
pool_zero_n: 198
runnerup_n: 1642
runnerup_zero_n: 235
runnerup_vpc_hist: 910 677 55 0 0 0 0 0 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 683523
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
dbg_die_spread: ahead 4/4 max_ms 683524 p2_ms 683522 mean_ms 683522 hot p0/c0/l0
dbg_resgate: calls 3608 iters 348 iters_max 3 ms_total 0 ms_max 0
pu: p_open=9 p_active=9 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~56 pool generations at p_open=9) barrier_seals=0
pu_opens: 3608
pu_route: calls 29574510 bound_hits 29570902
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
pu_seals_natural: 3679
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 29574510 meta 22613 data 29551897
tag_hist: 0:33397 1:19335 2:3277 3:1 11:3685189 26:3699006 32:3702226 45:3025 70:3679291 163:3690835 172:3699227 185:440 206:3660405 208:3698824 255:32
seal_ntags_hist: 3592 1 2 2 2 0 0 0 0
gcseal_ntags_hist: 0 0 1 76 3 0 0 0 0
seal_idle_hist: 3599 0 0 0 0 0 0 0
gc_copy_src: host 654209 gc 7891
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 8 demotions 0 handover_inherit_pgs 0
open_pus: 163:1748:192 70:5316:384 208:967:128 26:1056:256 256:8198:13958 206:5086:0 11:3795:64 172:2244:320 32:5508:594
tag_tiers: 0:3:0:29544765 1:32:0:13959 2:3:0:337951 3:1:0:29544427 11:8872:1:65 26:9732:1:257 32:8984:1:595 45:3:0:18641 70:8276:1:385 163:8234:1:193 172:7936:1:321 185:3:0:188558 206:4306:1:1 208:9161:1:129 255:3:0:29578166
pool_now: 0 1 39 31 17 26 19 11 12 19 19 23 66 106 88 394
part 0 pu: open 9 parked 0 active 9 sealed 871 free 1 | tags_touched 9 pu_per_tag_x100 40088 max 451
part 0: free_lines 1 (min 0) victim 871 full 1166 write_credits 97
busy_ns ch0: 731347369064
busy_ns ch1: 731343843064
busy_ns ch2: 731343735064
busy_ns ch3: 731345670064
