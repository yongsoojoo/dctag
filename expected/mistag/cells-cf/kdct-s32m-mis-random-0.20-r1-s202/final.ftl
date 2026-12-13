host_wr_pgs: 38331759
gc_wr_pgs: 1606685
gc_rd_pgs: 1606685
gc_execs: 2826
gc_erases: 11304
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1041
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 2826
vic_pu_vpc_sum: 1606685
vic_pu_hist: 1484 867 401 74 0 0 0 0 0 0 0 0 0 0 0 0
pool_snaps: 3
pool_lines_sum: 2528
pool_vpc_sum: 14658736
pool_cnt_mismatch: 0
pool_hist: 279 170 56 59 41 39 37 37 33 43 16 36 106 205 160 1211
vic_pu_zero_n: 413
pool_zero_n: 200
runnerup_n: 2826
runnerup_zero_n: 257
runnerup_vpc_hist: 1020 1033 624 149 0 0 0 0 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 907563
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
dbg_die_spread: ahead 4/4 max_ms 907564 p2_ms 907554 mean_ms 907556 hot p0/c1/l0
dbg_resgate: calls 4675 iters 561 iters_max 3 ms_total 0 ms_max 0
pu: p_open=9 p_active=9 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~56 pool generations at p_open=9) barrier_seals=0
pu_opens: 4675
pu_route: calls 38331759 bound_hits 38327084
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
pu_seals_natural: 4861
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 38331759 meta 29628 data 38302131
tag_hist: 0:33397 1:25243 2:4384 3:1 11:4776089 26:4792387 32:4784571 45:3639 70:4766680 163:4773866 172:4799948 185:475 206:4785128 208:4785919 255:32
seal_ntags_hist: 4658 1 3 2 2 0 0 0 0
gcseal_ntags_hist: 0 2 18 170 5 0 0 0 0
seal_idle_hist: 4666 0 0 0 0 0 0 0
gc_copy_src: host 1461143 gc 145542
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 8 demotions 0 handover_inherit_pgs 0
open_pus: 208:4657:3306 163:1323:2626 172:2978:1618 70:657:878 11:3021:4 26:2989:514 256:7896:0 32:4397:2882 206:5313:2146
tag_tiers: 0:3:0:38303196 1:17:0:1 2:3:0:490643 3:1:0:38302858 11:16832:1:5 26:2717:1:515 32:12935:1:2883 45:5:0:10597 70:3804:1:879 163:3451:1:2627 172:9414:1:1619 185:3:0:87603 206:10410:1:2147 208:5947:1:3307 255:3:0:38336597
pool_now: 0 0 10 37 31 16 15 16 20 17 12 14 32 52 63 519
part 0 pu: open 9 parked 0 active 9 sealed 854 free 3 | tags_touched 9 pu_per_tag_x100 51944 max 585
part 0: free_lines 3 (min 0) victim 854 full 1181 write_credits 3405
busy_ns ch0: 969567957064
busy_ns ch1: 969577781064
busy_ns ch2: 969565157064
busy_ns ch3: 969566728064
