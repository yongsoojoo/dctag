host_wr_pgs: 315753439
gc_wr_pgs: 17616415
gc_rd_pgs: 17616415
gc_execs: 38571
gc_erases: 154284
gc_stall_ns: 0
dsm_trim_pgs: 300905669
waf_x1000: 1055
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 38571
vic_pu_vpc_sum: 17616415
vic_pu_hist: 31695 652 644 844 1126 1543 857 1202 8 0 0 0 0 0 0 0
pool_snaps: 38
pool_lines_sum: 62541
pool_vpc_sum: 321718678
pool_cnt_mismatch: 0
pool_hist: 10958 337 477 572 773 1287 1086 6185 4686 2680 2550 2316 2253 2399 1989 21993
vic_pu_zero_n: 14804
pool_zero_n: 1405
runnerup_n: 38571
runnerup_zero_n: 13939
runnerup_vpc_hist: 31437 665 663 865 1164 1609 906 1253 9 0 0 0 0 0 0 0
dbg_gate_breaks: 38074564737
dbg_gate_stall_max_ms: 1762
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 7000080
dbg_disp_dbs_max_ms: 27
dbg_disp_gap_max_ms: 4
dbg_admin_cmds: 52
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 1812
dbg_chmodel_walk_max: 2843
dbg_rawgate_breaks: 0
dbg_rawgate_stall_max_ms: 0
dbg_wqgate_breaks: 0
dbg_wq_inflight_max: 4020
dbg_enq_drops: 0
dbg_sojourn_max_ms: 1962
dbg_sojourn_ge10s: 0
dbg_sojourn_ge20s: 0
dbg_firstvio_latched: 0
dbg_die_spread: ahead 0/4 max_ms 0 p2_ms 0 mean_ms 0 hot p0/c0/l0
dbg_resgate: calls 38469 iters 0 iters_max 0 ms_total 0 ms_max 0
pu: p_open=8 p_active=8 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~63 pool generations at p_open=8) barrier_seals=0
pu_opens: 38469
pu_route: calls 315753439 bound_hits 315714970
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
pu_seals_natural: 40614
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 315753439 meta 0 data 315753439
tag_hist: 0:315753407 255:32
seal_ntags_hist: 38467 1 0 0 0 0 0 0 0
gcseal_ntags_hist: 2146 0 0 0 0 0 0 0 0
seal_idle_hist: 38468 0 0 0 0 0 0 0
gc_copy_src: host 13809294 gc 3807121
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 0 demotions 0 handover_inherit_pgs 0
open_pus: 256:8095:0
tag_tiers: 0:65536:0:1 255:3:0:315794022
pool_now: 19 4 3 4 4 18 8 47 174 78 86 71 82 83 57 706
part 0 pu: open 1 parked 0 active 1 sealed 1444 free 3 | tags_touched 1 pu_per_tag_x100 3846900 max 38469
part 0: free_lines 3 (min 1) victim 1444 full 599 write_credits 6273
busy_ns ch0: 8642493524048
busy_ns ch1: 8642469281816
busy_ns ch2: 8642394649872
busy_ns ch3: 8642420207688
