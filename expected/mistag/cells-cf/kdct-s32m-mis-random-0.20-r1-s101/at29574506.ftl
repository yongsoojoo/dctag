host_wr_pgs: 29574510
gc_wr_pgs: 652517
gc_rd_pgs: 652517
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
vic_pu_vpc_sum: 652517
vic_pu_hist: 1116 509 17 0 0 0 0 0 0 0 0 0 0 0 0 0
pool_snaps: 2
pool_lines_sum: 1698
pool_vpc_sum: 9143814
pool_cnt_mismatch: 0
pool_hist: 275 168 50 23 19 15 13 15 13 8 16 11 45 121 110 796
vic_pu_zero_n: 297
pool_zero_n: 199
runnerup_n: 1642
runnerup_zero_n: 231
runnerup_vpc_hist: 911 685 46 0 0 0 0 0 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 683277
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
dbg_die_spread: ahead 4/4 max_ms 683278 p2_ms 683276 mean_ms 683275 hot p0/c2/l0
dbg_resgate: calls 3608 iters 334 iters_max 3 ms_total 0 ms_max 0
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
pu_seals_natural: 3678
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 29574510 meta 22613 data 29551897
tag_hist: 0:33397 1:19335 2:3277 3:1 11:3684888 26:3696802 32:3701702 45:3026 70:3680320 163:3690011 172:3701044 185:440 206:3660590 208:3699645 255:32
seal_ntags_hist: 3591 1 3 2 2 0 0 0 0
gcseal_ntags_hist: 0 0 0 75 4 0 0 0 0
seal_idle_hist: 3599 0 0 0 0 0 0 0
gc_copy_src: host 644304 gc 8213
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 8 demotions 0 handover_inherit_pgs 0
open_pus: 32:4984:594 208:1788:0 172:4010:320 163:924:192 11:3484:64 26:7047:256 256:129:13958 206:5271:833 70:6281:384
tag_tiers: 0:3:0:29544764 1:32:0:13959 2:3:0:337951 3:1:0:29544426 11:8917:1:65 26:9826:1:257 32:9102:1:595 45:3:0:18640 70:8344:1:385 163:7943:1:193 172:8105:1:321 185:3:0:188559 206:4208:1:834 208:9056:1:1 255:3:0:29578165
pool_now: 0 0 35 25 28 30 12 11 11 21 23 21 60 113 83 402
part 0 pu: open 9 parked 0 active 9 sealed 875 free 2 | tags_touched 9 pu_per_tag_x100 40088 max 451
part 0: free_lines 2 (min 0) victim 875 full 1161 write_credits 1933
busy_ns ch0: 731096785064
busy_ns ch1: 731100071064
busy_ns ch2: 731101589064
busy_ns ch3: 731095807064
