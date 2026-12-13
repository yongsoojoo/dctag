host_wr_pgs: 7898254
gc_wr_pgs: 3219094
gc_rd_pgs: 3219094
gc_execs: 1103
gc_erases: 4412
gc_stall_ns: 0
dsm_trim_pgs: 1168454
waf_x1000: 1407
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 1103
vic_pu_vpc_sum: 3219094
vic_pu_hist: 135 27 40 57 76 106 190 265 205 2 0 0 0 0 0 0
pool_snaps: 2
pool_lines_sum: 428
pool_vpc_sum: 2361974
pool_cnt_mismatch: 0
pool_hist: 48 1 1 2 0 3 19 27 40 21 17 17 17 46 153 16
vic_pu_zero_n: 34
pool_zero_n: 13
runnerup_n: 1103
runnerup_zero_n: 20
runnerup_vpc_hist: 101 1 5 18 22 54 208 337 354 3 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 257814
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
dbg_die_spread: ahead 4/4 max_ms 257815 p2_ms 257812 mean_ms 257807 hot p0/c2/l0
dbg_resgate: calls 964 iters 163 iters_max 5 ms_total 0 ms_max 0
pu: p_open=4 p_active=4 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~127 pool generations at p_open=4) barrier_seals=0
pu_opens: 964
pu_route: calls 7898254 bound_hits 7897290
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
pu_seals_natural: 1352
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=21 pgs total 7898254 meta 5763098 data 2135156
tag_hist: 1:1832475 2:2152469 3:1778154 4:2135156
seal_ntags_hist: 900 51 9 0 0 0 0 0 0
gcseal_ntags_hist: 24 115 253 0 0 0 0 0 0
seal_idle_hist: 960 0 0 0 0 0 0 0
gc_copy_src: host 2150770 gc 1068324
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 32 demotions 28 handover_inherit_pgs 54269
open_pus: 4:7130:0 1:3694:25 2:7263:85810 256:487:140679
tag_tiers: 1:3170:1:26 2:216:1:85811 3:24:1:140680 4:62126:1:1
pool_now: 0 0 0 0 0 0 23 26 35 16 15 12 2 7 39 15
part 0 pu: open 4 parked 0 active 4 sealed 190 free 2 | tags_touched 5 pu_per_tag_x100 19280 max 237
part 0: free_lines 2 (min 0) victim 190 full 59 write_credits 4292
busy_ns ch0: 276759787064
busy_ns ch1: 276749102064
busy_ns ch2: 276768574064
busy_ns ch3: 276765951064
