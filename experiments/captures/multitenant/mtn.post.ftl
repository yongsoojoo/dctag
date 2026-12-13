host_wr_pgs: 121476518
gc_wr_pgs: 103006262
gc_rd_pgs: 103006262
gc_execs: 3174
gc_erases: 12696
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1847
pgs_per_line: 65568
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 3174
vic_pu_vpc_sum: 103006262
vic_pu_hist: 851 44 40 45 25 29 44 65 89 173 322 479 674 294 0 0
pool_snaps: 4
pool_lines_sum: 916
pool_vpc_sum: 44171572
pool_cnt_mismatch: 0
pool_hist: 137 11 9 10 10 8 13 17 21 17 17 16 18 38 119 455
vic_pu_zero_n: 547
pool_zero_n: 82
runnerup_n: 3174
runnerup_zero_n: 374
runnerup_vpc_hist: 836 45 41 46 27 20 25 32 54 116 237 496 750 449 0 0
dbg_gate_breaks: 22206617705
dbg_gate_stall_max_ms: 1953
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 2060894
dbg_disp_dbs_max_ms: 41
dbg_disp_gap_max_ms: 4
dbg_admin_cmds: 40
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 17252
dbg_chmodel_walk_max: 1858
dbg_rawgate_breaks: 5563299280
dbg_rawgate_stall_max_ms: 15254
dbg_wqgate_breaks: 0
dbg_wq_inflight_max: 1461
dbg_enq_drops: 0
dbg_sojourn_max_ms: 17257
dbg_sojourn_ge10s: 212
dbg_sojourn_ge20s: 0
dbg_firstvio_latched: 0
dbg_die_spread: ahead 0/4 max_ms 0 p2_ms 0 mean_ms 0 hot p0/c0/l0
dbg_resgate: calls 1857 iters 629 iters_max 12 ms_total 1749 ms_max 41
pu: p_open=8 p_active=8 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~7 pool generations at p_open=8) barrier_seals=0
pu_opens: 1857
pu_route: calls 121476518 bound_hits 121474661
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
pu_seals_natural: 3419
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 121476518 meta 80179 data 121396339
tag_hist: 0:32877 1:65274 2:14904 3:1 31:6103412 55:6103421 60:6103436 88:12772838 89:6029 121:12859828 163:7 166:31837759 173:6103405 175:6103404 185:1036 199:7541719 217:6103425 230:7516888 232:6103414 249:6103409 255:32
seal_ntags_hist: 1640 34 21 129 25 0 0 0 0
gcseal_ntags_hist: 6 99 250 741 474 0 0 0 0
seal_idle_hist: 1849 0 0 0 0 0 0 0
gc_copy_src: host 34549202 gc 68457060
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 125 lambda_shift 2 evict_margin 2 promotions 64 demotions 56 handover_inherit_pgs 1502980
open_pus: 232:10022:3934 31:26111:17404 175:50276:9952 249:2434:7735 173:59818:132 256:33925:0 55:39663:23003 217:19037:13663
tag_tiers: 0:3:0:121447036 1:131:0:1 2:22:0:8654 3:0:0:120301810 31:6482:1:17405 55:7885:1:23004 60:1792:0:79742 88:3:0:6268050 89:4:0:2 121:3:1:20362182 163:1:0:121446495 166:18:0:983073 173:10391:1:133 175:9488:1:9953 185:4:0:21 199:3:0:20760124 217:8811:1:13664 230:3:0:3318752 232:10058:1:3935 249:10449:1:7736 255:3:0:121479913
pool_now: 0 0 0 0 0 0 0 0 0 0 0 1 3 14 66 145
part 0 pu: open 8 parked 0 active 8 sealed 229 free 2 | tags_touched 14 pu_per_tag_x100 13264 max 476
part 0: free_lines 2 (min 0) victim 229 full 16 write_credits 17781
busy_ns ch0: 5729971330048
busy_ns ch1: 5729969907440
busy_ns ch2: 5729983851544
busy_ns ch3: 5729988750744
