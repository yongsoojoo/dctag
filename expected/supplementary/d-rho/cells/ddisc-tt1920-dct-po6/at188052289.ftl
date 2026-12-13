host_wr_pgs: 188052289
gc_wr_pgs: 46910
gc_rd_pgs: 46910
gc_execs: 21001
gc_erases: 84004
gc_stall_ns: 0
dsm_trim_pgs: 176869734
waf_x1000: 1000
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 21001
vic_pu_vpc_sum: 46910
vic_pu_hist: 21001 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
pool_snaps: 21
pool_lines_sum: 31880
pool_vpc_sum: 81715058
pool_cnt_mismatch: 0
pool_hist: 17074 483 525 598 721 721 900 993 949 880 845 642 596 398 386 5169
vic_pu_zero_n: 18648
pool_zero_n: 4580
runnerup_n: 21001
runnerup_zero_n: 18340
runnerup_vpc_hist: 21001 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 4277127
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
dbg_die_spread: ahead 4/4 max_ms 4277128 p2_ms 4277126 mean_ms 4277127 hot p0/c2/l0
dbg_resgate: calls 22912 iters 236 iters_max 2 ms_total 0 ms_max 0
pu: p_open=3 p_active=6 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~170 pool generations at p_open=3) barrier_seals=0
pu_opens: 22912
pu_route: calls 188052289 bound_hits 188029377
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
pu_seals_natural: 22914
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 188052289 meta 88171 data 187964118
tag_hist: 0:32877 1:77261 2:10909 3:1 26:7 88:57420609 121:28218669 163:15816822 166:70688922 199:15786180 255:32
seal_ntags_hist: 18641 2048 2003 217 0 0 0 0 0
gcseal_ntags_hist: 0 0 0 5 0 0 0 0 0
seal_idle_hist: 22909 0 0 0 0 0 0 0
gc_copy_src: host 46910 gc 0
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 2276 demotions 2272 handover_inherit_pgs 9359313
open_pus: 256:5015:0 88:5064:15933 199:5138:19798
tag_tiers: 0:3:0:188042293 1:47:0:1 2:3:0:1097263 3:1:0:186932850 26:3:0:188041753 88:31771:1:15934 121:3:0:686961 163:19401:1:11 166:3:1:74635 199:14318:1:19799 255:3:0:188075174
pool_now: 67 53 57 51 80 64 95 101 100 83 84 71 56 46 35 341
part 0 pu: open 3 parked 0 active 3 sealed 1384 free 3 | tags_touched 6 pu_per_tag_x100 381866 max 8333
part 0: free_lines 3 (min 0) victim 1384 full 529 write_credits 3681
busy_ns ch0: 4580175334064
busy_ns ch1: 4580175395064
busy_ns ch2: 4580176597064
busy_ns ch3: 4580175067064
