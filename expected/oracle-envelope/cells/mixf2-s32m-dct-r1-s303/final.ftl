host_wr_pgs: 198659693
gc_wr_pgs: 2175913
gc_rd_pgs: 2175913
gc_execs: 22426
gc_erases: 89704
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1010
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 22426
vic_pu_vpc_sum: 2175913
vic_pu_hist: 20872 567 525 382 80 0 0 0 0 0 0 0 0 0 0 0
pool_snaps: 22
pool_lines_sum: 33776
pool_vpc_sum: 125547965
pool_cnt_mismatch: 0
pool_hist: 10269 713 838 1048 1382 1635 1408 1698 1611 1238 1063 887 796 818 653 7719
vic_pu_zero_n: 18768
pool_zero_n: 6358
runnerup_n: 22426
runnerup_zero_n: 15118
runnerup_vpc_hist: 18415 1122 1317 1290 282 0 0 0 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 4573780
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
dbg_die_spread: ahead 4/4 max_ms 4573781 p2_ms 4573771 mean_ms 4573768 hot p0/c3/l0
dbg_resgate: calls 24206 iters 445 iters_max 3 ms_total 0 ms_max 0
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
pu_seals_natural: 24465
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 198659693 meta 103592 data 198556101
tag_hist: 0:32877 1:81855 2:21736 3:1 26:7 88:47754062 121:36266245 163:22540276 166:73356462 199:18606140 255:32
seal_ntags_hist: 24182 13 3 2 0 0 0 0 0
gcseal_ntags_hist: 0 12 114 139 0 0 0 0 0
seal_idle_hist: 24200 0 0 0 0 0 0 0
gc_copy_src: host 1985813 gc 190100
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 5 demotions 0 handover_inherit_pgs 0
open_pus: 88:1033:6 121:7090:14 166:1710:10 163:7188:3 199:7458:18061 256:1614:0
tag_tiers: 0:3:0:198651251 1:36:0:1 2:46:0:29757 3:1:0:197745424 26:3:0:198650711 88:20153:1:7 121:16:1:15 163:28872:1:4 166:4317:1:11 199:12103:1:18062 255:3:0:198684132
pool_now: 1 0 3 6 82 139 114 142 116 99 73 62 63 65 54 459
part 0 pu: open 6 parked 0 active 6 sealed 1478 free 2 | tags_touched 6 pu_per_tag_x100 403433 max 8937
part 0: free_lines 2 (min 0) victim 1478 full 561 write_credits 2623
busy_ns ch0: 4893894972064
busy_ns ch1: 4893910310064
busy_ns ch2: 4893913281064
busy_ns ch3: 4893922781064
