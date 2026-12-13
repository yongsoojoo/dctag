host_wr_pgs: 260314936
gc_wr_pgs: 1175631
gc_rd_pgs: 1175631
gc_execs: 29879
gc_erases: 119516
gc_stall_ns: 0
dsm_trim_pgs: 246700856
waf_x1000: 1004
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 29879
vic_pu_vpc_sum: 1175631
vic_pu_hist: 29411 60 60 55 70 74 85 64 0 0 0 0 0 0 0 0
pool_snaps: 30
pool_lines_sum: 47274
pool_vpc_sum: 163383840
pool_cnt_mismatch: 0
pool_hist: 22254 443 534 561 654 690 943 1118 1220 1167 799 752 576 567 434 14562
vic_pu_zero_n: 25060
pool_zero_n: 7052
runnerup_n: 29879
runnerup_zero_n: 24421
runnerup_vpc_hist: 29377 70 66 61 71 81 87 66 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 5952021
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
dbg_die_spread: ahead 4/4 max_ms 5952022 p2_ms 5952020 mean_ms 5952019 hot p0/c1/l0
dbg_resgate: calls 31717 iters 1087 iters_max 2 ms_total 0 ms_max 0
pu: p_open=6 p_active=6 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~85 pool generations at p_open=6) barrier_seals=0
pu_opens: 31717
pu_route: calls 260314936 bound_hits 260283219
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
pu_seals_natural: 31854
pu_seals_early: 1
pu_seals_safety: 0
pu_seals_stale: 1
pad_pgs: 3
forfeit_pgs: 2928
dctag: w=24 pgs total 260314936 meta 130138233 data 130176703
tag_hist: 1:43374251 2:43385717 3:43378265 4:43387937 5:43388573 6:43400193
seal_ntags_hist: 30244 1211 257 0 0 0 0 0 0
gcseal_ntags_hist: 72 38 17 16 0 0 0 0 0
seal_idle_hist: 31711 0 0 0 0 0 0 1
gc_copy_src: host 1150347 gc 25284
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 887 demotions 882 handover_inherit_pgs 3695523
open_pus: 6:6373:0 3:7004:1043088 1:1467:5510 2:3878:576518 4:7049:2079688
tag_tiers: 1:8801:1:5511 2:3:1:576519 3:3:1:1043089 4:3:1:2079689 5:3:0:5155984 6:56736:1:1
pool_now: 151 7 2 5 4 3 9 41 99 92 65 55 40 44 36 814
part 0 pu: open 5 parked 0 active 5 sealed 1467 free 2 | tags_touched 7 pu_per_tag_x100 453100 max 5231
part 0: free_lines 2 (min 0) victim 1467 full 509 write_credits 7587
busy_ns ch0: 6371530759064
busy_ns ch1: 6371533293064
busy_ns ch2: 6371529020064
busy_ns ch3: 6371527474064
