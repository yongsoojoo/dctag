host_wr_pgs: 29592661
gc_wr_pgs: 0
gc_rd_pgs: 0
gc_execs: 1565
gc_erases: 6260
gc_stall_ns: 0
dsm_trim_pgs: 16792214
waf_x1000: 1000
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 1565
vic_pu_vpc_sum: 0
vic_pu_hist: 1565 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
pool_snaps: 2
pool_lines_sum: 1549
pool_vpc_sum: 3768252
pool_cnt_mismatch: 0
pool_hist: 1081 0 4 0 1 0 0 0 1 4 3 1 4 2 1 447
vic_pu_zero_n: 1565
pool_zero_n: 1056
runnerup_n: 1565
runnerup_zero_n: 1565
runnerup_vpc_hist: 1565 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 666645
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
dbg_die_spread: ahead 4/4 max_ms 666646 p2_ms 666644 mean_ms 666642 hot p0/c0/l0
dbg_resgate: calls 3609 iters 360 iters_max 2 ms_total 0 ms_max 0
pu: p_open=9 p_active=9 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~56 pool generations at p_open=9) barrier_seals=0
pu_opens: 3609
pu_route: calls 29592661 bound_hits 29589052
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
dctag: w=24 pgs total 29592661 meta 22544 data 29570117
tag_hist: 0:32877 1:19203 2:3340 3:1 11:3690096 26:3686618 45:2786 70:3686247 76:3727470 163:3685824 172:3686122 185:315 206:3685729 208:3686001 255:32
seal_ntags_hist: 3591 1 2 3 3 0 0 0 0
gcseal_ntags_hist: 0 0 0 0 0 0 0 0 0
seal_idle_hist: 3600 0 0 0 0 0 0 0
gc_copy_src: host 0 gc 0
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 8 demotions 0 handover_inherit_pgs 0
open_pus: 256:6091:3734 76:3515:256 70:4573:990 172:2409:64 206:2141:192 208:4312:0 163:7790:1207 26:5019:2291 11:8011:128
tag_tiers: 0:3:0:29563357 1:65:0:4248 2:3:0:147668 3:1:0:29554183 11:8420:1:129 26:7971:1:2292 45:4:0:3735 70:8495:1:991 76:9100:1:257 163:7911:1:1208 172:7912:1:65 185:3:0:147642 206:7653:1:193 208:7996:1:1 255:3:0:29596238
pool_now: 479 1 2 0 0 1 0 0 0 1 1 0 1 3 0 250
part 0 pu: open 9 parked 0 active 9 sealed 739 free 3 | tags_touched 9 pu_per_tag_x100 40100 max 454
part 0: free_lines 3 (min 1) victim 739 full 1296 write_credits 5387
busy_ns ch0: 714491212064
busy_ns ch1: 714488912064
busy_ns ch2: 714486612064
busy_ns ch3: 714483162064
