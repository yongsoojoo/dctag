host_wr_pgs: 29574510
gc_wr_pgs: 16145
gc_rd_pgs: 16145
gc_execs: 1564
gc_erases: 6256
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1000
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 1564
vic_pu_vpc_sum: 16145
vic_pu_hist: 1564 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
pool_snaps: 2
pool_lines_sum: 1262
pool_vpc_sum: 5554191
pool_cnt_mismatch: 0
pool_hist: 519 6 5 5 10 12 13 19 15 13 9 8 6 4 5 613
vic_pu_zero_n: 1245
pool_zero_n: 280
runnerup_n: 1564
runnerup_zero_n: 1033
runnerup_vpc_hist: 1564 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 666644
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
dbg_die_spread: ahead 4/4 max_ms 666645 p2_ms 666643 mean_ms 666641 hot p0/c0/l0
dbg_resgate: calls 3608 iters 342 iters_max 2 ms_total 0 ms_max 0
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
pu_seals_natural: 3600
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 29574510 meta 22613 data 29551897
tag_hist: 0:33397 1:19335 2:3277 3:1 11:3693370 26:3697958 32:3693864 45:2773 70:3693095 163:3691925 172:3694461 185:314 206:3655969 208:3694739 255:32
seal_ntags_hist: 3591 1 3 3 1 0 0 0 0
gcseal_ntags_hist: 0 0 0 0 1 0 0 0 0
seal_idle_hist: 3599 0 0 0 0 0 0 0
gc_copy_src: host 16145 gc 0
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 8 demotions 0 handover_inherit_pgs 0
open_pus: 206:7994:2002 163:3024:192 11:3309:64 32:4945:0 208:5890:128 172:3631:320 26:133:256 256:411:13957 70:4581:384
tag_tiers: 0:3:0:29544686 1:32:0:13958 2:3:0:337946 3:1:0:29544348 11:8958:1:65 26:9547:1:257 32:9729:1:1 45:3:0:18639 70:8370:1:385 163:7828:1:193 172:8601:1:321 185:3:0:33757 206:3775:1:2003 208:8687:1:129 255:3:0:29578087
pool_now: 93 13 6 12 16 9 14 15 8 11 9 8 9 4 3 410
part 0 pu: open 9 parked 0 active 9 sealed 640 free 2 | tags_touched 9 pu_per_tag_x100 40088 max 451
part 0: free_lines 2 (min 1) victim 640 full 1396 write_credits 5804
busy_ns ch0: 714469056064
busy_ns ch1: 714467089064
busy_ns ch2: 714462489064
busy_ns ch3: 714459958064
