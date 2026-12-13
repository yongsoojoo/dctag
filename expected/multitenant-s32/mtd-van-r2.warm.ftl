host_wr_pgs: 92250925
gc_wr_pgs: 23989
gc_rd_pgs: 23989
gc_execs: 9198
gc_erases: 36792
gc_stall_ns: 0
dsm_trim_pgs: 79647676
waf_x1000: 1000
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 9198
vic_pu_vpc_sum: 23989
vic_pu_hist: 9198 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
pool_snaps: 9
pool_lines_sum: 17378
pool_vpc_sum: 42097333
pool_cnt_mismatch: 0
pool_hist: 9715 290 281 351 371 462 412 456 414 335 413 292 335 247 293 2711
vic_pu_zero_n: 4805
pool_zero_n: 1341
runnerup_n: 9198
runnerup_zero_n: 4551
runnerup_vpc_hist: 9198 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
dbg_gate_breaks: 1557578828
dbg_gate_stall_max_ms: 265
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 1616932
dbg_disp_dbs_max_ms: 16
dbg_disp_gap_max_ms: 4
dbg_admin_cmds: 30
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 317
dbg_chmodel_walk_max: 1451
dbg_rawgate_breaks: 0
dbg_rawgate_stall_max_ms: 0
dbg_wqgate_breaks: 0
dbg_wq_inflight_max: 1085
dbg_enq_drops: 0
dbg_sojourn_max_ms: 377
dbg_sojourn_ge10s: 0
dbg_sojourn_ge20s: 0
dbg_firstvio_latched: 0
dbg_die_spread: ahead 4/4 max_ms 73 p2_ms 73 mean_ms 73 hot p0/c0/l0
dbg_resgate: calls 11240 iters 0 iters_max 0 ms_total 0 ms_max 0
pu: p_open=8 p_active=8 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~63 pool generations at p_open=8) barrier_seals=0
pu_opens: 11240
pu_route: calls 92250925 bound_hits 92239685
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
pu_seals_natural: 11241
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 92250925 meta 0 data 92250925
tag_hist: 0:92250893 255:32
seal_ntags_hist: 11238 1 0 0 0 0 0 0 0
gcseal_ntags_hist: 2 0 0 0 0 0 0 0 0
seal_idle_hist: 11239 0 0 0 0 0 0 0
gc_copy_src: host 23989 gc 0
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 0 demotions 0 handover_inherit_pgs 0
open_pus: 256:1213:0
tag_tiers: 0:65536:0:1 255:3:0:92262135
pool_now: 83 40 33 46 56 80 48 151 123 61 51 44 50 34 36 749
part 0 pu: open 1 parked 0 active 1 sealed 1685 free 3 | tags_touched 1 pu_per_tag_x100 1124000 max 11240
part 0: free_lines 3 (min 1) victim 1685 full 358 write_credits 7629
busy_ns ch0: 2364919454688
busy_ns ch1: 2364944753944
busy_ns ch2: 2364934467104
busy_ns ch3: 2364918946072
