host_wr_pgs: 38331759
gc_wr_pgs: 608793
gc_rd_pgs: 608793
gc_execs: 2705
gc_erases: 10820
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1015
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 2705
vic_pu_vpc_sum: 608793
vic_pu_hist: 2457 248 0 0 0 0 0 0 0 0 0 0 0 0 0 0
pool_snaps: 3
pool_lines_sum: 2302
pool_vpc_sum: 12819479
pool_cnt_mismatch: 0
pool_hist: 442 110 44 19 30 27 31 37 28 21 23 27 17 32 241 1173
vic_pu_zero_n: 583
pool_zero_n: 211
runnerup_n: 2705
runnerup_zero_n: 295
runnerup_vpc_hist: 2214 491 0 0 0 0 0 0 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 881494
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
dbg_die_spread: ahead 4/4 max_ms 881495 p2_ms 881493 mean_ms 881492 hot p0/c3/l0
dbg_resgate: calls 4676 iters 571 iters_max 3 ms_total 0 ms_max 0
pu: p_open=9 p_active=9 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~56 pool generations at p_open=9) barrier_seals=0
pu_opens: 4676
pu_route: calls 38331759 bound_hits 38327083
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
pu_seals_natural: 4741
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 38331759 meta 29628 data 38302131
tag_hist: 0:33397 1:25243 2:4384 3:1 11:4775461 26:4784454 32:4788605 45:3714 70:4776746 163:4773338 172:4801750 185:434 206:4780646 208:4783554 255:32
seal_ntags_hist: 4659 1 3 2 2 0 0 0 0
gcseal_ntags_hist: 0 0 1 69 4 0 0 0 0
seal_idle_hist: 4667 0 0 0 0 0 0 0
gc_copy_src: host 596983 gc 11810
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 8 demotions 0 handover_inherit_pgs 0
open_pus: 172:4549:7699 163:1022:878 70:4520:2404 206:113:514 11:1776:4 26:2565:1618 32:208:2884 208:2824:4244 256:7446:0
tag_tiers: 0:3:0:38303076 1:17:0:1 2:3:0:490643 3:1:0:38302738 11:19046:1:5 26:2290:1:1619 32:12914:1:2885 45:5:0:10601 70:2512:1:2405 163:2981:1:879 172:8992:1:7700 185:3:0:87602 206:11774:1:515 208:5000:1:4245 255:3:0:38336477
pool_now: 0 26 28 21 22 14 18 11 9 9 18 16 7 13 64 481
part 0 pu: open 9 parked 0 active 9 sealed 757 free 2 | tags_touched 9 pu_per_tag_x100 51955 max 585
part 0: free_lines 2 (min 0) victim 757 full 1279 write_credits 4170
busy_ns ch0: 943504651064
busy_ns ch1: 943503114064
busy_ns ch2: 943506540064
busy_ns ch3: 943508455064
