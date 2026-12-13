host_wr_pgs: 38331701
gc_wr_pgs: 213
gc_rd_pgs: 213
gc_execs: 337
gc_erases: 1348
gc_stall_ns: 0
dsm_trim_pgs: 25713068
waf_x1000: 1000
pgs_per_line: 65568
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 337
vic_pu_vpc_sum: 213
vic_pu_hist: 337 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
pool_snaps: 1
pool_lines_sum: 207
pool_vpc_sum: 9361548
pool_cnt_mismatch: 0
pool_hist: 62 0 0 0 0 0 2 0 0 1 0 0 1 0 4 137
vic_pu_zero_n: 244
pool_zero_n: 36
runnerup_n: 337
runnerup_zero_n: 233
runnerup_vpc_hist: 337 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 661680
dbg_disp_dbs_max_ms: 15
dbg_disp_gap_max_ms: 4
dbg_admin_cmds: 26
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 166
dbg_chmodel_walk_max: 1055
dbg_rawgate_breaks: 0
dbg_rawgate_stall_max_ms: 0
dbg_wqgate_breaks: 0
dbg_wq_inflight_max: 626
dbg_enq_drops: 0
dbg_sojourn_max_ms: 308
dbg_sojourn_ge10s: 0
dbg_sojourn_ge20s: 0
dbg_firstvio_latched: 0
dbg_die_spread: ahead 4/4 max_ms 155 p2_ms 152 mean_ms 153 hot p0/c2/l0
dbg_resgate: calls 591 iters 112 iters_max 2 ms_total 27 ms_max 0
pu: p_open=8 p_active=8 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~7 pool generations at p_open=8) barrier_seals=0
pu_opens: 591
pu_route: calls 38331701 bound_hits 38331110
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
pu_seals_natural: 583
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 38331701 meta 29585 data 38302116
tag_hist: 0:32877 1:25169 2:4415 3:1 11:4783159 26:4783154 45:3558 70:4783154 76:4783155 163:4783157 172:4783153 185:403 206:4783157 208:4783157 255:32
seal_ntags_hist: 484 10 20 55 14 0 0 0 0
gcseal_ntags_hist: 0 0 0 0 0 0 0 0 0
seal_idle_hist: 583 0 0 0 0 0 0 0
gc_copy_src: host 213 gc 0
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 125 lambda_shift 2 evict_margin 2 promotions 23 demotions 15 handover_inherit_pgs 288577
open_pus: 208:1895:48300 70:24887:1870 206:31920:22003 11:1076:80722 26:1864:63486 256:36421:0 163:6111:35165 172:1383:11930
tag_tiers: 0:3:0:38299383 1:25:0:1 2:9:0:341816 3:0:0:38290210 11:9452:1:80723 26:9516:1:63487 45:3:0:3 70:7403:1:1871 76:7583:1:4 163:8226:1:35166 172:7438:1:11931 185:3:0:155306 206:6786:1:22004 208:9092:1:48301 255:3:0:38332260
pool_now: 53 0 0 1 0 1 1 0 0 0 0 0 1 1 4 177
part 0 pu: open 8 parked 0 active 8 sealed 239 free 1 | tags_touched 9 pu_per_tag_x100 6566 max 90
part 0: free_lines 1 (min 1) victim 239 full 7 write_credits 25365
busy_ns ch0: 966166407456
busy_ns ch1: 966160227888
busy_ns ch2: 966160807984
busy_ns ch3: 966155793768
