host_wr_pgs: 32839985
gc_wr_pgs: 77
gc_rd_pgs: 77
gc_execs: 2727
gc_erases: 10908
gc_stall_ns: 0
dsm_trim_pgs: 23425940
waf_x1000: 1000
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 2727
vic_pu_vpc_sum: 77
vic_pu_hist: 2727 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
pool_snaps: 3
pool_lines_sum: 1595
pool_vpc_sum: 6253441
pool_cnt_mismatch: 0
pool_hist: 776 5 11 10 6 5 10 10 11 12 2 8 8 9 7 705
vic_pu_zero_n: 2668
pool_zero_n: 489
runnerup_n: 2727
runnerup_zero_n: 2645
runnerup_vpc_hist: 2727 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 743144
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
dbg_die_spread: ahead 4/4 max_ms 743145 p2_ms 743144 mean_ms 743142 hot p0/c0/l0
dbg_resgate: calls 4005 iters 59 iters_max 2 ms_total 0 ms_max 0
pu: p_open=9 p_active=9 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~56 pool generations at p_open=9) barrier_seals=0
pu_opens: 4005
pu_route: calls 32839985 bound_hits 32835980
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
pu_seals_natural: 3996
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 32839985 meta 11794631 data 21045354
tag_hist: 1:4186150 2:3447631 3:4160850 4:3597325 5:4870405 6:5415243 7:5467593 8:1675195 9:19593
seal_ntags_hist: 3990 1 2 3 0 0 0 0 0
gcseal_ntags_hist: 0 0 0 0 0 0 0 0 0
seal_idle_hist: 3996 0 0 0 0 0 0 0
gc_copy_src: host 77 gc 0
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 8 demotions 0 handover_inherit_pgs 0
open_pus: 8:2541:288635 256:7017:2869 2:5065:203370 3:1602:0 4:5834:132551 6:1998:261223 7:4992:3198 1:7489:5667 5:4279:198635
tag_tiers: 1:24:1:5668 2:46:1:203371 3:8518:1:1 4:755:1:132552 5:14:1:198636 6:11:1:261224 7:56138:1:3199 8:3:1:288636 9:36:0:2870
pool_now: 116 2 4 1 3 2 3 4 4 2 2 3 4 0 2 234
part 0 pu: open 9 parked 0 active 9 sealed 386 free 1 | tags_touched 9 pu_per_tag_x100 44500 max 666
part 0: free_lines 1 (min 1) victim 386 full 883 write_credits 146
busy_ns ch0: 796360591064
busy_ns ch1: 796359642064
busy_ns ch2: 796354946064
busy_ns ch3: 796353811064
