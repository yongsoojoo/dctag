host_wr_pgs: 32839985
gc_wr_pgs: 0
gc_rd_pgs: 0
gc_execs: 689
gc_erases: 2756
gc_stall_ns: 0
dsm_trim_pgs: 23425940
waf_x1000: 1000
pgs_per_line: 32832
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 689
vic_pu_vpc_sum: 0
vic_pu_hist: 689 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
pool_snaps: 1
pool_lines_sum: 295
pool_vpc_sum: 5739186
pool_cnt_mismatch: 0
pool_hist: 116 0 0 0 0 0 1 2 4 1 0 0 0 1 0 170
vic_pu_zero_n: 689
pool_zero_n: 112
runnerup_n: 689
runnerup_zero_n: 689
runnerup_vpc_hist: 689 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 736009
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
dbg_die_spread: ahead 4/4 max_ms 736010 p2_ms 736009 mean_ms 736006 hot p0/c0/l0
dbg_resgate: calls 1006 iters 102 iters_max 2 ms_total 0 ms_max 0
pu: p_open=9 p_active=9 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~14 pool generations at p_open=9) barrier_seals=0
pu_opens: 1006
pu_route: calls 32839985 bound_hits 32838979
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
pu_seals_natural: 997
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 32839985 meta 42889 data 32797096
tag_hist: 0:32877 1:32568 2:10320 3:1 11:4102077 26:4094851 45:9308 70:4096703 76:4094867 163:4068646 172:4105721 185:1057 208:4094468 217:4096489 255:32
seal_ntags_hist: 991 1 0 3 2 0 0 0 0
gcseal_ntags_hist: 0 0 0 0 0 0 0 0 0
seal_idle_hist: 997 0 0 0 0 0 0 0
gc_copy_src: host 0 gc 0
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 8 demotions 0 handover_inherit_pgs 0
open_pus: 217:6336:3197 256:20820:2868 26:8864:0 70:10784:11391 208:4356:19583 163:17127:167855 76:8195:26759 172:18407:132540 11:11592:135902
tag_tiers: 0:3:0:32808081 1:57:0:2869 2:19:0:167859 3:0:0:32798966 11:5448:1:135903 26:10389:1:1 45:11:0:5667 70:11216:1:11392 76:9733:1:26760 163:3074:1:167856 172:5957:1:132541 185:3:0:44280 208:10051:1:19584 217:9582:1:3198 255:3:0:32840959
pool_now: 21 0 0 0 0 1 1 2 2 3 1 0 0 0 0 270
part 0 pu: open 9 parked 0 active 9 sealed 301 free 2 | tags_touched 9 pu_per_tag_x100 11177 max 125
part 0: free_lines 2 (min 1) victim 301 full 7 write_credits 24847
busy_ns ch0: 789226162064
busy_ns ch1: 789225012064
busy_ns ch2: 789220412064
busy_ns ch3: 789216962064
