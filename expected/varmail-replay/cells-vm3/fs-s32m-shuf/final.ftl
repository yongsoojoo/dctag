host_wr_pgs: 7912378
gc_wr_pgs: 2636888
gc_rd_pgs: 2636888
gc_execs: 1033
gc_erases: 4132
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1333
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 1033
vic_pu_vpc_sum: 2636888
vic_pu_hist: 305 19 21 19 14 46 182 185 209 33 0 0 0 0 0 0
pool_snaps: 2
pool_lines_sum: 502
pool_vpc_sum: 2255688
pool_cnt_mismatch: 0
pool_hist: 123 9 6 2 4 3 3 2 4 41 62 64 49 51 45 34
vic_pu_zero_n: 105
pool_zero_n: 62
runnerup_n: 1033
runnerup_zero_n: 101
runnerup_vpc_hist: 302 21 20 19 13 35 176 182 215 50 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 243630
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
dbg_die_spread: ahead 4/4 max_ms 243632 p2_ms 243631 mean_ms 243628 hot p0/c2/l0
dbg_resgate: calls 965 iters 106 iters_max 4 ms_total 0 ms_max 0
pu: p_open=3 p_active=3 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~170 pool generations at p_open=3) barrier_seals=0
pu_opens: 965
pu_route: calls 7912378 bound_hits 7911413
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
pu_seals_natural: 1283
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=21 pgs total 7912378 meta 4899954 data 3012424
tag_hist: 0:32877 1:3194170 2:1705784 4:2979515 255:32
seal_ntags_hist: 688 209 65 0 0 0 0 0 0
gcseal_ntags_hist: 24 84 213 0 0 0 0 0 0
seal_idle_hist: 962 0 0 0 0 0 0 0
gc_copy_src: host 1873805 gc 763083
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 6 demotions 3 handover_inherit_pgs 17364
open_pus: 256:5076:0 4:7027:8 1:4179:12
tag_tiers: 0:301:0:14962 1:25599:1:13 2:14233:1:1 4:25401:1:9 255:3:0:4248167
pool_now: 0 0 0 0 0 0 0 0 0 39 37 42 39 37 34 22
part 0 pu: open 3 parked 0 active 3 sealed 250 free 2 | tags_touched 4 pu_per_tag_x100 24125 max 318
part 0: free_lines 2 (min 0) victim 250 full 0 write_credits 2985
busy_ns ch0: 262354543112
busy_ns ch1: 262355673112
busy_ns ch2: 262361541112
busy_ns ch3: 262361186112
