host_wr_pgs: 7866110
gc_wr_pgs: 3316941
gc_rd_pgs: 3316941
gc_execs: 1110
gc_erases: 4440
gc_stall_ns: 0
dsm_trim_pgs: 1195321
waf_x1000: 1421
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 1110
vic_pu_vpc_sum: 3316941
vic_pu_hist: 183 31 29 80 54 79 130 168 162 143 51 0 0 0 0 0
pool_snaps: 2
pool_lines_sum: 498
pool_vpc_sum: 2943388
pool_cnt_mismatch: 0
pool_hist: 41 8 2 3 2 3 1 1 1 1 158 51 14 11 18 183
vic_pu_zero_n: 125
pool_zero_n: 33
runnerup_n: 1110
runnerup_zero_n: 60
runnerup_vpc_hist: 145 19 11 69 52 25 148 165 167 194 115 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 260133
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
dbg_die_spread: ahead 4/4 max_ms 260134 p2_ms 260130 mean_ms 260126 hot p0/c3/l0
dbg_resgate: calls 960 iters 79 iters_max 4 ms_total 0 ms_max 0
pu: p_open=3 p_active=3 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~170 pool generations at p_open=3) barrier_seals=0
pu_opens: 960
pu_route: calls 7866110 bound_hits 7865150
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
pu_seals_natural: 1361
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=21 pgs total 7866110 meta 4860796 data 3005314
tag_hist: 0:32877 1:3163550 2:1697246 4:2972405 255:32
seal_ntags_hist: 928 27 2 0 0 0 0 0 0
gcseal_ntags_hist: 19 123 262 0 0 0 0 0 0
seal_idle_hist: 957 0 0 0 0 0 0 0
gc_copy_src: host 2016604 gc 1300337
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 17 demotions 14 handover_inherit_pgs 59855
open_pus: 256:7665:0 4:1346:4 1:2043:3441
tag_tiers: 0:3:0:7834561 1:34137:1:3442 2:15853:1:1 4:15545:1:5 255:3:0:7867442
pool_now: 0 0 0 0 0 0 0 0 0 4 147 15 17 18 11 38
part 0 pu: open 3 parked 0 active 3 sealed 250 free 1 | tags_touched 4 pu_per_tag_x100 24000 max 382
part 0: free_lines 1 (min 0) victim 250 full 1 write_credits 1400
busy_ns ch0: 278741394064
busy_ns ch1: 278748519064
busy_ns ch2: 278754475064
busy_ns ch3: 278758341064
