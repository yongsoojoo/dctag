host_wr_pgs: 333508678
gc_wr_pgs: 112928
gc_rd_pgs: 112928
gc_execs: 38605
gc_erases: 154420
gc_stall_ns: 0
dsm_trim_pgs: 318448975
waf_x1000: 1000
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 38605
vic_pu_vpc_sum: 112928
vic_pu_hist: 38585 20 0 0 0 0 0 0 0 0 0 0 0 0 0 0
pool_snaps: 38
pool_lines_sum: 54227
pool_vpc_sum: 254079294
pool_cnt_mismatch: 0
pool_hist: 16182 903 793 861 1035 1029 1091 1421 1334 1026 1010 968 1045 902 947 23680
vic_pu_zero_n: 35303
pool_zero_n: 11663
runnerup_n: 38605
runnerup_zero_n: 35063
runnerup_vpc_hist: 38581 24 0 0 0 0 0 0 0 0 0 0 0 0 0 0
dbg_gate_breaks: 26188385795
dbg_gate_stall_max_ms: 1108
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 7477835
dbg_disp_dbs_max_ms: 24
dbg_disp_gap_max_ms: 4
dbg_admin_cmds: 52
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 1235
dbg_chmodel_walk_max: 2790
dbg_rawgate_breaks: 0
dbg_rawgate_stall_max_ms: 0
dbg_wqgate_breaks: 0
dbg_wq_inflight_max: 4179
dbg_enq_drops: 0
dbg_sojourn_max_ms: 1225
dbg_sojourn_ge10s: 0
dbg_sojourn_ge20s: 0
dbg_firstvio_latched: 0
dbg_die_spread: ahead 0/4 max_ms 0 p2_ms 0 mean_ms 0 hot p0/c0/l0
dbg_resgate: calls 40637 iters 1237 iters_max 2 ms_total 41 ms_max 0
pu: p_open=8 p_active=8 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~63 pool generations at p_open=8) barrier_seals=0
pu_opens: 40637
pu_route: calls 333508678 bound_hits 333468041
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
pu_seals_natural: 40642
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 333508678 meta 275052 data 333233626
tag_hist: 0:32877 1:240091 2:34960 3:1 55:6119809 60:6119833 74:6119751 88:81732494 89:18500 121:43764201 163:7 166:111325870 173:6119762 185:2093 199:23749806 212:6119827 217:6119827 230:23649424 232:6119716 249:6119797 255:32
seal_ntags_hist: 34600 3189 1033 1554 253 0 0 0 0
gcseal_ntags_hist: 0 0 0 0 13 0 0 0 0
seal_idle_hist: 40629 0 0 0 0 0 0 0
gc_copy_src: host 111335 gc 1593
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 3786 demotions 3779 handover_inherit_pgs 15478431
open_pus: 256:5451:0 55:816:47 232:4862:43 74:3523:127 217:4306:44 212:3517:125 88:1869:253 173:1502:45
tag_tiers: 0:3:0:333516415 1:17:0:1 2:3:0:4 3:1:0:332477898 55:1294:1:48 60:500:0:3 74:3228:1:128 88:24782:1:254 89:3:0:2 121:3:0:513 163:3:0:333515874 166:817:0:240 173:5344:1:46 185:3:0:127 199:3:0:562497 212:2059:1:126 217:8440:1:45 230:4897:0:119 232:13392:1:44 249:780:0:118 255:3:0:333549296
pool_now: 51 18 21 28 29 37 25 33 37 35 28 31 23 24 23 887
part 0 pu: open 8 parked 0 active 8 sealed 1330 free 2 | tags_touched 14 pu_per_tag_x100 290264 max 13414
part 0: free_lines 2 (min 0) victim 1330 full 707 write_credits 7421
busy_ns ch0: 8635189931200
busy_ns ch1: 8635184573816
busy_ns ch2: 8635162041360
busy_ns ch3: 8635202128936
