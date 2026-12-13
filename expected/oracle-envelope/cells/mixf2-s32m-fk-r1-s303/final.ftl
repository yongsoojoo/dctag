host_wr_pgs: 198659693
gc_wr_pgs: 49868
gc_rd_pgs: 49868
gc_execs: 22167
gc_erases: 88668
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1000
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 22167
vic_pu_vpc_sum: 49868
vic_pu_hist: 22167 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
pool_snaps: 22
pool_lines_sum: 35378
pool_vpc_sum: 138662548
pool_cnt_mismatch: 0
pool_hist: 13157 755 684 761 828 842 780 935 931 787 663 544 575 532 507 12097
vic_pu_zero_n: 17555
pool_zero_n: 4766
runnerup_n: 22167
runnerup_zero_n: 12195
runnerup_vpc_hist: 22167 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 4518329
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
dbg_die_spread: ahead 4/4 max_ms 4518330 p2_ms 4518330 mean_ms 4518328 hot p0/c0/l0
dbg_resgate: calls 24206 iters 1020 iters_max 3 ms_total 0 ms_max 0
pu: p_open=6 p_active=6 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~85 pool generations at p_open=6) barrier_seals=0
pu_opens: 24206
pu_route: calls 198659693 bound_hits 198635487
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
pu_seals_natural: 24206
pu_seals_early: 1
pu_seals_safety: 0
pu_seals_stale: 1
pad_pgs: 4
forfeit_pgs: 1740
dctag: w=24 pgs total 198659693 meta 99313169 data 99346524
tag_hist: 1:33099777 2:33108195 3:33105197 4:33108198 5:33113467 6:33124859
seal_ntags_hist: 22263 1590 347 1 0 0 0 0 0
gcseal_ntags_hist: 0 0 0 6 0 0 0 0 0
seal_idle_hist: 24200 0 0 0 0 0 0 1
gc_copy_src: host 49868 gc 0
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 1188 demotions 1183 handover_inherit_pgs 5036888
open_pus: 1:6407:18051 4:3883:2607090 3:8006:1310037 2:257:671612 6:1076:0
tag_tiers: 1:8:1:18052 2:3:1:671613 3:3:1:1310038 4:3:1:2607091 5:3:0:6520994 6:65530:1:1
pool_now: 97 42 41 58 58 61 59 74 73 50 40 39 41 27 36 794
part 0 pu: open 5 parked 0 active 5 sealed 1590 free 2 | tags_touched 7 pu_per_tag_x100 345800 max 3942
part 0: free_lines 2 (min 0) victim 1590 full 450 write_credits 7380
busy_ns ch0: 4838472774064
busy_ns ch1: 4838468340064
busy_ns ch2: 4838472561064
busy_ns ch3: 4838468663064
