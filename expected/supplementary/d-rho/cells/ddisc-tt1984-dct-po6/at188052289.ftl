host_wr_pgs: 188052289
gc_wr_pgs: 1616
gc_rd_pgs: 1616
gc_execs: 20934
gc_erases: 83736
gc_stall_ns: 0
dsm_trim_pgs: 176869734
waf_x1000: 1000
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 20934
vic_pu_vpc_sum: 1616
vic_pu_hist: 20934 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
pool_snaps: 21
pool_lines_sum: 32629
pool_vpc_sum: 78105423
pool_cnt_mismatch: 0
pool_hist: 18961 337 367 453 587 703 827 881 853 723 886 607 467 311 327 5339
vic_pu_zero_n: 20687
pool_zero_n: 14240
runnerup_n: 20934
runnerup_zero_n: 20648
runnerup_vpc_hist: 20934 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 4275704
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
dbg_die_spread: ahead 4/4 max_ms 4275705 p2_ms 4275704 mean_ms 4275701 hot p0/c0/l0
dbg_resgate: calls 22915 iters 384 iters_max 2 ms_total 0 ms_max 0
pu: p_open=6 p_active=6 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~85 pool generations at p_open=6) barrier_seals=0
pu_opens: 22915
pu_route: calls 188052289 bound_hits 188029374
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
pu_seals_natural: 22909
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 188052289 meta 88171 data 187964118
tag_hist: 0:32877 1:77261 2:10909 3:1 26:7 88:57420609 121:28218669 163:15816822 166:70688922 199:15786180 255:32
seal_ntags_hist: 22894 10 3 2 0 0 0 0 0
gcseal_ntags_hist: 0 0 0 0 0 0 0 0 0
seal_idle_hist: 22909 0 0 0 0 0 0 0
gc_copy_src: host 1616 gc 0
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 5 demotions 0 handover_inherit_pgs 0
open_pus: 199:2842:19799 163:274:10 121:2099:686962 166:3721:74635 88:1553:15933 256:4728:0
tag_tiers: 0:3:0:188042291 1:47:0:1 2:3:0:1097266 3:1:0:186932846 26:3:0:188041751 88:31771:1:15934 121:3:1:686963 163:19401:1:11 166:3:1:74636 199:14318:1:19800 255:3:0:188075172
pool_now: 165 38 54 47 58 73 101 104 92 70 98 59 50 28 34 353
part 0 pu: open 6 parked 0 active 6 sealed 1424 free 2 | tags_touched 6 pu_per_tag_x100 381916 max 8612
part 0: free_lines 2 (min 1) victim 1424 full 551 write_credits 7795
busy_ns ch0: 4578754129064
busy_ns ch1: 4578753192064
busy_ns ch2: 4578747022064
busy_ns ch3: 4578746830064
