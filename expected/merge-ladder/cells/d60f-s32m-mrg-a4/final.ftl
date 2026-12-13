host_wr_pgs: 259222601
gc_wr_pgs: 228924944
gc_rd_pgs: 228924944
gc_execs: 57428
gc_erases: 229712
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1883
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 57428
vic_pu_vpc_sum: 228924944
vic_pu_hist: 12430 627 684 832 1007 1182 1674 2320 3563 5447 7968 10827 8822 45 0 0
pool_snaps: 57
pool_lines_sum: 89229
pool_vpc_sum: 566472773
pool_cnt_mismatch: 0
pool_hist: 5633 692 847 1023 1237 1392 1517 1797 1884 2001 2246 2322 4927 16453 15587 29671
vic_pu_zero_n: 11246
pool_zero_n: 4037
runnerup_n: 57428
runnerup_zero_n: 9444
runnerup_vpc_hist: 10941 582 593 758 962 1122 1035 949 1159 1607 2683 8965 25807 265 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 11869520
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
dbg_die_spread: ahead 4/4 max_ms 11869521 p2_ms 11869310 mean_ms 11869238 hot p0/c3/l0
dbg_resgate: calls 31583 iters 31 iters_max 5 ms_total 0 ms_max 0
pu: p_open=6 p_active=6 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~85 pool generations at p_open=6) barrier_seals=0
pu_opens: 31583
pu_route: calls 259222601 bound_hits 259191018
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
pu_seals_natural: 59471
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 259222601 meta 133232 data 259089369
tag_hist: 0:32877 1:114555 2:18676 3:1 26:7 166:259056453 255:32
seal_ntags_hist: 31563 16 2 0 0 0 0 0 0
gcseal_ntags_hist: 27506 324 60 0 0 0 0 0 0
seal_idle_hist: 31581 0 0 0 0 0 0 0
gc_copy_src: host 82598235 gc 146326709
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 1 demotions 0 handover_inherit_pgs 0
open_pus: 166:4404:4 256:1349:0
tag_tiers: 0:3:0:259249161 1:21:0:1 2:3:0:471008 3:1:0:258125067 26:3:0:259248621 166:65516:1:5 255:3:0:259282042
pool_now: 0 0 0 0 0 0 0 0 0 0 0 0 12 458 430 671
part 0 pu: open 2 parked 0 active 2 sealed 1571 free 2 | tags_touched 2 pu_per_tag_x100 1579150 max 31561
part 0: free_lines 2 (min 0) victim 1571 full 472 write_credits 17
busy_ns ch0: 12286680368064
busy_ns ch1: 12286876106064
busy_ns ch2: 12287026942064
busy_ns ch3: 12287237886064
