host_wr_pgs: 186775080
gc_wr_pgs: 911874066
gc_rd_pgs: 911874066
gc_execs: 32957
gc_erases: 131828
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 5882
pgs_per_line: 32832
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 32957
vic_pu_vpc_sum: 911874066
vic_pu_hist: 0 0 10 9 17 188 176 155 218 402 585 1032 2376 12242 15547 0
pool_snaps: 33
pool_lines_sum: 16504
pool_vpc_sum: 494372946
pool_cnt_mismatch: 0
pool_hist: 0 0 10 6 10 46 70 65 50 78 135 193 417 1372 7035 7017
vic_pu_zero_n: 0
pool_zero_n: 0
runnerup_n: 32957
runnerup_zero_n: 0
runnerup_vpc_hist: 0 0 9 9 17 185 178 155 214 403 565 1044 2363 11988 15827 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 27783817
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
dbg_die_spread: ahead 4/4 max_ms 27783818 p2_ms 27783781 mean_ms 27783784 hot p0/c3/l0
dbg_resgate: calls 5692 iters 6125 iters_max 18 ms_total 0 ms_max 0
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
pu_seals_natural: 33459
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 186775080 meta 95752 data 186679328
tag_hist: 0:24793 1:82672 2:13079 3:1 26:7 88:60188390 121:27309155 163:15169179 166:68855624 199:15132148 255:32
seal_ntags_hist: 5680 0 2 4 0 0 0 0 0
gcseal_ntags_hist: 396 2279 9779 15319 0 0 0 0 0
seal_idle_hist: 5686 0 0 0 0 0 0 0
gc_copy_src: host 143882055 gc 767992011
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 5 demotions 0 handover_inherit_pgs 0
open_pus: 163:10387:2496 88:29525:64 166:26357:128 199:9850:0 121:10889:192 256:5320:2733
tag_tiers: 0:3:0:452939 1:40:0:2734 2:4:0:76351 3:0:0:31318174 26:0:0:4321156 88:20623:1:65 121:10016:1:193 163:5487:1:2497 166:23948:1:129 199:5415:1:1 255:3:0:13284738
pool_now: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 218 284
part 0 pu: open 6 parked 0 active 6 sealed 502 free 3 | tags_touched 6 pu_per_tag_x100 94866 max 2097
part 0: free_lines 3 (min 0) victim 502 full 0 write_credits 1090
busy_ns ch0: 28084752460144
busy_ns ch1: 28084734829464
busy_ns ch2: 28084755581952
busy_ns ch3: 28084792882832
