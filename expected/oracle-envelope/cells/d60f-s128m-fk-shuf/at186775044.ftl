host_wr_pgs: 186775080
gc_wr_pgs: 812607473
gc_rd_pgs: 812607473
gc_execs: 29933
gc_erases: 119732
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 5350
pgs_per_line: 32832
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 29933
vic_pu_vpc_sum: 812607473
vic_pu_hist: 7 257 224 61 47 74 58 246 279 331 522 907 1956 15088 9876 0
pool_snaps: 30
pool_lines_sum: 15058
pool_vpc_sum: 452215674
pool_cnt_mismatch: 0
pool_hist: 6 103 62 11 10 11 7 8 35 49 46 102 185 1210 6410 6803
vic_pu_zero_n: 0
pool_zero_n: 0
runnerup_n: 29933
runnerup_zero_n: 0
runnerup_vpc_hist: 5 254 221 67 47 74 56 247 262 334 519 882 1918 14277 10770 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 25215307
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
dbg_die_spread: ahead 4/4 max_ms 25215308 p2_ms 25215299 mean_ms 25215263 hot p0/c2/l0
dbg_resgate: calls 5692 iters 7148 iters_max 17 ms_total 0 ms_max 0
pu: p_open=6 p_active=6 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~21 pool generations at p_open=6) barrier_seals=0
pu_opens: 5692
pu_route: calls 186775080 bound_hits 186769388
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
pu_seals_natural: 30436
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 186775080 meta 98529422 data 88245658
tag_hist: 1:32021297 2:32959087 3:33549038 4:33742435 5:33375990 6:21127233
seal_ntags_hist: 5647 36 1 2 0 0 0 0 0
gcseal_ntags_hist: 203 1318 2882 20347 0 0 0 0 0
seal_idle_hist: 5686 0 0 0 0 0 0 0
gc_copy_src: host 130984487 gc 681622986
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 7 demotions 1 handover_inherit_pgs 32580
open_pus: 6:23097:64 1:30537:0 4:18198:448 256:3200:192 5:9104:128 2:8192:960
tag_tiers: 1:10535:1:1 2:12010:1:961 3:11954:1:193 4:11031:1:449 5:12471:1:129 6:7533:1:65
pool_now: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 217 286
part 0 pu: open 6 parked 0 active 6 sealed 503 free 2 | tags_touched 7 pu_per_tag_x100 81314 max 960
part 0: free_lines 2 (min 0) victim 503 full 0 write_credits 2041
busy_ns ch0: 25516193235032
busy_ns ch1: 25516199549792
busy_ns ch2: 25516282505720
busy_ns ch3: 25516273901384
