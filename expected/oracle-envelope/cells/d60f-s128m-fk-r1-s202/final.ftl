host_wr_pgs: 259222601
gc_wr_pgs: 206338612
gc_rd_pgs: 206338612
gc_execs: 13674
gc_erases: 54696
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1795
pgs_per_line: 32832
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 13674
vic_pu_vpc_sum: 206338612
vic_pu_hist: 3547 164 147 139 140 213 327 559 909 1302 2065 2558 1604 0 0 0
pool_snaps: 14
pool_lines_sum: 6528
pool_vpc_sum: 171462741
pool_cnt_mismatch: 0
pool_hist: 625 55 67 48 48 52 56 96 84 77 59 121 338 729 620 3453
vic_pu_zero_n: 1679
pool_zero_n: 208
runnerup_n: 13674
runnerup_zero_n: 914
runnerup_vpc_hist: 3287 174 200 174 97 137 165 329 376 530 1284 3400 3521 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 11133799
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
dbg_die_spread: ahead 4/4 max_ms 11133800 p2_ms 11133773 mean_ms 11133773 hot p0/c3/l0
dbg_resgate: calls 7900 iters 1892 iters_max 9 ms_total 0 ms_max 0
pu: p_open=6 p_active=6 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~21 pool generations at p_open=6) barrier_seals=0
pu_opens: 7900
pu_route: calls 259222601 bound_hits 259214701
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
pu_seals_natural: 14178
pu_seals_early: 2
pu_seals_safety: 0
pu_seals_stale: 2
pad_pgs: 11
forfeit_pgs: 38244
dctag: w=24 pgs total 259222601 meta 129590486 data 129632115
tag_hist: 1:43193059 2:43194558 3:43202869 4:43205527 5:43208234 6:43218354
seal_ntags_hist: 6454 1134 306 2 0 0 0 0 0
gcseal_ntags_hist: 155 933 3593 1603 0 0 0 0 0
seal_idle_hist: 7894 0 0 0 0 0 0 2
gc_copy_src: host 73329376 gc 133009236
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 934 demotions 929 handover_inherit_pgs 15679872
open_pus: 2:12052:1155127 6:2584:0 3:1937:2228213 1:2811:5086
tag_tiers: 1:6216:1:5087 2:3:1:1155128 3:3:1:2228214 4:3:1:4327557 5:3:0:13422164 6:59320:1:1
pool_now: 1 0 0 0 0 0 0 1 0 0 0 1 36 69 65 328
part 0 pu: open 4 parked 0 active 4 sealed 501 free 1 | tags_touched 7 pu_per_tag_x100 112857 max 1251
part 0: free_lines 1 (min 0) victim 501 full 5 write_credits 1204
busy_ns ch0: 11551487689064
busy_ns ch1: 11551464819064
busy_ns ch2: 11551489849064
busy_ns ch3: 11551516886064
