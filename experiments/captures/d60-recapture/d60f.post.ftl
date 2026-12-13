host_wr_pgs: 259222601
gc_wr_pgs: 12058542
gc_rd_pgs: 12058542
gc_execs: 1818
gc_erases: 7272
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1046
pgs_per_line: 131088
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 1818
vic_pu_vpc_sum: 12058542
vic_pu_hist: 1096 463 259 0 0 0 0 0 0 0 0 0 0 0 0 0
pool_snaps: 2
pool_lines_sum: 490
pool_vpc_sum: 20066577
pool_cnt_mismatch: 0
pool_hist: 163 46 42 33 28 15 14 23 12 12 15 6 9 10 9 53
vic_pu_zero_n: 603
pool_zero_n: 91
runnerup_n: 1818
runnerup_zero_n: 439
runnerup_vpc_hist: 941 436 441 0 0 0 0 0 0 0 0 0 0 0 0 0
dbg_gate_breaks: 13764390
dbg_gate_stall_max_ms: 872
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 4118644
dbg_disp_dbs_max_ms: 5
dbg_disp_gap_max_ms: 4
dbg_admin_cmds: 42
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 2069
dbg_chmodel_walk_max: 2896
dbg_rawgate_breaks: 775768
dbg_rawgate_stall_max_ms: 65
dbg_wqgate_breaks: 0
dbg_wq_inflight_max: 2146
dbg_enq_drops: 0
dbg_sojourn_max_ms: 1810
dbg_sojourn_ge10s: 0
dbg_sojourn_ge20s: 0
dbg_firstvio_latched: 0
dbg_die_spread: ahead 0/4 max_ms 0 p2_ms 0 mean_ms 0 hot p0/c0/l0
dbg_resgate: calls 1980 iters 179 iters_max 3 ms_total 154 ms_max 3
pu: p_open=8 p_active=8 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~3 pool generations at p_open=8) barrier_seals=0
pu_opens: 1980
pu_route: calls 259222601 bound_hits 259220621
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
pu_seals_natural: 2065
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 259222601 meta 133232 data 259089369
tag_hist: 0:32877 1:114555 2:18676 3:1 26:7 88:83562794 121:37879251 163:21031851 166:95588835 199:20993722 255:32
seal_ntags_hist: 1970 0 2 2 0 0 0 0 0
gcseal_ntags_hist: 0 1 48 42 0 0 0 0 0
seal_idle_hist: 1974 0 0 0 0 0 0 0
gc_copy_src: host 11162474 gc 896068
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 125 lambda_shift 2 evict_margin 2 promotions 5 demotions 0 handover_inherit_pgs 0
open_pus: 163:108011:6 166:31959:4 199:66951:85678 121:28942:38 88:96218:8 256:122808:0
tag_tiers: 0:3:0:259191763 1:40:0:1 2:9:0:470812 3:0:0:258067797 26:0:0:259191223 88:33314:1:9 121:4903:1:39 163:4734:1:7 166:18109:1:5 199:4430:1:85679 255:3:0:259224640
pool_now: 1 2 13 44 31 24 24 20 12 11 7 5 9 8 8 28
part 0 pu: open 6 parked 0 active 6 sealed 247 free 2 | tags_touched 6 pu_per_tag_x100 33000 max 729
part 0: free_lines 2 (min 0) victim 247 full 0 write_credits 7789
busy_ns ch0: 6736013616600
busy_ns ch1: 6736029866552
busy_ns ch2: 6736030856512
busy_ns ch3: 6736015018768
