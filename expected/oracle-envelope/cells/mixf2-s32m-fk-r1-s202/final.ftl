host_wr_pgs: 198659693
gc_wr_pgs: 49196
gc_rd_pgs: 49196
gc_execs: 22165
gc_erases: 88660
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1000
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 22165
vic_pu_vpc_sum: 49196
vic_pu_hist: 22165 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
pool_snaps: 22
pool_lines_sum: 35333
pool_vpc_sum: 138262058
pool_cnt_mismatch: 0
pool_hist: 13157 780 776 721 777 878 802 869 887 739 661 555 591 551 537 12052
vic_pu_zero_n: 17559
pool_zero_n: 4762
runnerup_n: 22165
runnerup_zero_n: 12216
runnerup_vpc_hist: 22165 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 4518307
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
dbg_die_spread: ahead 4/4 max_ms 4518308 p2_ms 4518305 mean_ms 4518304 hot p0/c0/l0
dbg_resgate: calls 24205 iters 1019 iters_max 2 ms_total 0 ms_max 0
pu: p_open=6 p_active=6 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~85 pool generations at p_open=6) barrier_seals=0
pu_opens: 24205
pu_route: calls 198659693 bound_hits 198635488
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
pu_seals_natural: 24204
pu_seals_early: 1
pu_seals_safety: 0
pu_seals_stale: 1
pad_pgs: 10
forfeit_pgs: 1476
dctag: w=24 pgs total 198659693 meta 99313169 data 99346524
tag_hist: 1:33099777 2:33108259 3:33105133 4:33108198 5:33113467 6:33124859
seal_ntags_hist: 22259 1600 340 1 0 0 0 0 0
gcseal_ntags_hist: 0 0 0 5 0 0 0 0 0
seal_idle_hist: 24199 0 0 0 0 0 0 1
gc_copy_src: host 49196 gc 0
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 1188 demotions 1183 handover_inherit_pgs 4971534
open_pus: 1:6543:18050 3:6338:1310037 6:2297:0 4:7328:2607090 2:5073:671612
tag_tiers: 1:8:1:18051 2:3:1:671613 3:3:1:1310038 4:3:1:2607091 5:3:0:6520992 6:65530:1:1
pool_now: 103 44 60 46 44 67 62 61 64 52 44 34 42 32 35 792
part 0 pu: open 5 parked 0 active 5 sealed 1582 free 2 | tags_touched 7 pu_per_tag_x100 345785 max 3944
part 0: free_lines 2 (min 0) victim 1582 full 458 write_credits 7300
busy_ns ch0: 4838450283064
busy_ns ch1: 4838447089064
busy_ns ch2: 4838445731064
busy_ns ch3: 4838442660064
