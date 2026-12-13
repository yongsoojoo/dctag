host_wr_pgs: 3652874
gc_wr_pgs: 114094
gc_rd_pgs: 114094
gc_execs: 207
gc_erases: 828
gc_stall_ns: 0
dsm_trim_pgs: 397801
waf_x1000: 1031
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 207
vic_pu_vpc_sum: 114094
vic_pu_hist: 139 9 17 42 0 0 0 0 0 0 0 0 0 0 0 0
pool_snaps: 1
pool_lines_sum: 243
pool_vpc_sum: 1401878
pool_cnt_mismatch: 0
pool_hist: 45 3 0 1 2 1 2 1 3 3 16 21 3 5 5 132
vic_pu_zero_n: 42
pool_zero_n: 17
runnerup_n: 207
runnerup_zero_n: 30
runnerup_vpc_hist: 99 7 12 88 1 0 0 0 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 83338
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
dbg_die_spread: ahead 4/4 max_ms 83340 p2_ms 83336 mean_ms 83336 hot p0/c0/l0
dbg_resgate: calls 447 iters 34 iters_max 3 ms_total 0 ms_max 0
pu: p_open=4 p_active=4 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~127 pool generations at p_open=4) barrier_seals=0
pu_opens: 447
pu_route: calls 3652874 bound_hits 3652427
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
pu_seals_natural: 456
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=21 pgs total 3652874 meta 2323736 data 1329138
tag_hist: 1:265195 2:1029178 3:1029363 4:1329138
seal_ntags_hist: 420 18 5 0 0 0 0 0 0
gcseal_ntags_hist: 0 3 10 0 0 0 0 0 0
seal_idle_hist: 443 0 0 0 0 0 0 0
gc_copy_src: host 114094 gc 0
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 14 demotions 10 handover_inherit_pgs 29813
open_pus: 3:4264:4 2:904:44 256:5438:97 1:6124:0
tag_tiers: 1:7628:1:1 2:32832:1:45 3:18764:1:5 4:6307:1:98
pool_now: 1 0 0 17 19 1 8 3 13 8 6 6 4 55 87 10
part 0 pu: open 4 parked 0 active 4 sealed 238 free 2 | tags_touched 5 pu_per_tag_x100 8940 max 153
part 0: free_lines 2 (min 0) victim 238 full 11 write_credits 2898
busy_ns ch0: 91277189064
busy_ns ch1: 91273951064
busy_ns ch2: 91273599064
busy_ns ch3: 91269426064
