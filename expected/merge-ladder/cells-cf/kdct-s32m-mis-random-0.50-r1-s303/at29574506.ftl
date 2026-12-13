host_wr_pgs: 29574510
gc_wr_pgs: 3018570
gc_rd_pgs: 3018570
gc_execs: 1930
gc_erases: 7720
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1102
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 1930
vic_pu_vpc_sum: 3018570
vic_pu_hist: 336 217 521 259 173 229 172 23 0 0 0 0 0 0 0 0
pool_snaps: 2
pool_lines_sum: 2114
pool_vpc_sum: 12422869
pool_cnt_mismatch: 0
pool_hist: 240 29 25 62 95 51 31 52 49 50 85 80 46 55 30 1134
vic_pu_zero_n: 235
pool_zero_n: 195
runnerup_n: 1930
runnerup_zero_n: 220
runnerup_vpc_hist: 297 143 537 311 161 211 218 52 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 745060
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
dbg_die_spread: ahead 4/4 max_ms 745061 p2_ms 745060 mean_ms 745059 hot p0/c1/l0
dbg_resgate: calls 3607 iters 446 iters_max 4 ms_total 0 ms_max 0
pu: p_open=9 p_active=9 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~56 pool generations at p_open=9) barrier_seals=0
pu_opens: 3607
pu_route: calls 29574510 bound_hits 29570903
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
pu_seals_natural: 3965
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 29574510 meta 22613 data 29551897
tag_hist: 0:33397 1:19335 2:3277 3:1 11:3704790 26:3691065 32:3688035 45:3122 70:3666728 163:3686041 172:3697344 185:466 206:3685692 208:3695185 255:32
seal_ntags_hist: 3590 1 2 4 1 0 0 0 0
gcseal_ntags_hist: 0 13 139 213 2 0 0 0 0
seal_idle_hist: 3598 0 0 0 0 0 0 0
gc_copy_src: host 2568739 gc 449831
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 8 demotions 0 handover_inherit_pgs 0
open_pus: 208:5855:0 206:4329:64 32:6151:557 11:6561:384 26:873:256 256:4294:13958 163:4878:192 70:1677:471 172:7508:320
tag_tiers: 0:3:0:29545051 1:32:0:13959 2:3:0:337967 3:1:0:29544713 11:8851:1:385 26:9186:1:257 32:9362:1:558 45:3:0:18641 70:7801:1:472 163:8016:1:193 172:9026:1:321 185:3:0:413275 206:5601:1:65 208:7654:1:1 255:3:0:29578452
pool_now: 0 0 0 0 0 0 2 60 76 72 90 78 56 28 19 567
part 0 pu: open 9 parked 0 active 9 sealed 1048 free 3 | tags_touched 9 pu_per_tag_x100 40077 max 451
part 0: free_lines 3 (min 0) victim 1048 full 987 write_credits 3015
busy_ns ch0: 792881732064
busy_ns ch1: 792884271064
busy_ns ch2: 792878842064
busy_ns ch3: 792883939064
