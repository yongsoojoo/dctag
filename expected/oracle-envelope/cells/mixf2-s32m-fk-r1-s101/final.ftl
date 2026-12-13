host_wr_pgs: 198659693
gc_wr_pgs: 50324
gc_rd_pgs: 50324
gc_execs: 22168
gc_erases: 88672
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1000
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 22168
vic_pu_vpc_sum: 50324
vic_pu_hist: 22168 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
pool_snaps: 22
pool_lines_sum: 35370
pool_vpc_sum: 138601613
pool_cnt_mismatch: 0
pool_hist: 13192 779 757 758 737 870 769 852 868 795 659 561 552 571 530 12120
vic_pu_zero_n: 17555
pool_zero_n: 4757
runnerup_n: 22168
runnerup_zero_n: 12216
runnerup_vpc_hist: 22168 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 4518346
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
dbg_die_spread: ahead 4/4 max_ms 4518347 p2_ms 4518344 mean_ms 4518344 hot p0/c0/l0
dbg_resgate: calls 24206 iters 1024 iters_max 3 ms_total 0 ms_max 0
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
pu_seals_natural: 24206
pu_seals_early: 1
pu_seals_safety: 0
pu_seals_stale: 1
pad_pgs: 0
forfeit_pgs: 4992
dctag: w=24 pgs total 198659693 meta 99313148 data 99346545
tag_hist: 1:33099756 2:33108259 3:33105133 4:33108390 5:33113275 6:33124880
seal_ntags_hist: 22270 1580 350 1 0 0 0 0 0
gcseal_ntags_hist: 0 0 0 6 0 0 0 0 0
seal_idle_hist: 24200 0 0 0 0 0 0 1
gc_copy_src: host 50324 gc 0
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 1187 demotions 1182 handover_inherit_pgs 5017706
open_pus: 6:5942:0 4:3815:2607091 1:6604:18050 3:2650:1310036 2:3866:671611
tag_tiers: 1:8:1:18051 2:3:1:671612 3:3:1:1310037 4:3:1:2607092 5:3:0:6520995 6:65530:1:1
pool_now: 101 48 54 45 48 67 57 63 63 62 44 29 37 37 34 797
part 0 pu: open 5 parked 0 active 5 sealed 1586 free 3 | tags_touched 7 pu_per_tag_x100 345800 max 3936
part 0: free_lines 3 (min 1) victim 1586 full 453 write_credits 6007
busy_ns ch0: 4838489651064
busy_ns ch1: 4838486490064
busy_ns ch2: 4838484253064
busy_ns ch3: 4838482851064
