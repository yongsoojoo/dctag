host_wr_pgs: 3630550
gc_wr_pgs: 31954
gc_rd_pgs: 31954
gc_execs: 195
gc_erases: 780
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1008
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 195
vic_pu_vpc_sum: 31954
vic_pu_hist: 174 10 8 1 1 1 0 0 0 0 0 0 0 0 0 0
pool_snaps: 1
pool_lines_sum: 248
pool_vpc_sum: 1415979
pool_cnt_mismatch: 0
pool_hist: 51 2 1 4 0 1 0 2 1 0 1 0 1 3 166 15
vic_pu_zero_n: 103
pool_zero_n: 32
runnerup_n: 195
runnerup_zero_n: 54
runnerup_vpc_hist: 164 8 17 3 1 2 0 0 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 80586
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
dbg_die_spread: ahead 4/4 max_ms 80587 p2_ms 80586 mean_ms 80585 hot p0/c1/l0
dbg_resgate: calls 445 iters 8 iters_max 2 ms_total 0 ms_max 0
pu: p_open=3 p_active=3 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~170 pool generations at p_open=3) barrier_seals=0
pu_opens: 445
pu_route: calls 3630550 bound_hits 3630105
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
pu_seals_natural: 445
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=21 pgs total 3630550 meta 1653446 data 1977104
tag_hist: 0:32877 1:940651 2:712795 4:1944195 255:32
seal_ntags_hist: 426 14 2 0 0 0 0 0 0
gcseal_ntags_hist: 0 0 3 0 0 0 0 0 0
seal_idle_hist: 442 0 0 0 0 0 0 0
gc_copy_src: host 31954 gc 0
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 11 demotions 9 handover_inherit_pgs 30502
open_pus: 4:689:35 1:1333:206 256:592:0
tag_tiers: 0:3:0:3598085 1:36395:1:207 2:9537:0:1 4:19603:1:36 255:3:0:3630966
pool_now: 0 0 0 0 1 2 2 1 0 2 145 19 0 9 27 40
part 0 pu: open 3 parked 0 active 3 sealed 248 free 2 | tags_touched 4 pu_per_tag_x100 11125 max 231
part 0: free_lines 2 (min 1) victim 248 full 2 write_credits 3043
busy_ns ch0: 88529671064
busy_ns ch1: 88530404064
busy_ns ch2: 88527571064
busy_ns ch3: 88524504064
