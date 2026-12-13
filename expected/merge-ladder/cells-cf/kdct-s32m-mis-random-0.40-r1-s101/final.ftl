host_wr_pgs: 38331759
gc_wr_pgs: 5806373
gc_rd_pgs: 5806373
gc_execs: 3338
gc_erases: 13352
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1151
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 3338
vic_pu_vpc_sum: 5806373
vic_pu_hist: 504 606 517 340 392 467 346 166 0 0 0 0 0 0 0 0
pool_snaps: 4
pool_lines_sum: 3985
pool_vpc_sum: 25280111
pool_cnt_mismatch: 0
pool_hist: 246 37 72 93 49 32 69 101 128 160 217 239 189 139 109 2105
vic_pu_zero_n: 294
pool_zero_n: 196
runnerup_n: 3338
runnerup_zero_n: 228
runnerup_vpc_hist: 336 457 594 273 358 588 458 274 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 1017234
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
dbg_die_spread: ahead 4/4 max_ms 1017235 p2_ms 1017228 mean_ms 1017222 hot p0/c3/l0
dbg_resgate: calls 4675 iters 839 iters_max 4 ms_total 0 ms_max 0
pu: p_open=9 p_active=9 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~56 pool generations at p_open=9) barrier_seals=0
pu_opens: 4675
pu_route: calls 38331759 bound_hits 38327084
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
pu_seals_natural: 5373
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 38331759 meta 29628 data 38302131
tag_hist: 0:33397 1:25243 2:4384 3:1 11:4785164 26:4796188 32:4769375 45:3659 70:4767549 163:4776392 172:4792443 185:624 206:4778820 208:4798488 255:32
seal_ntags_hist: 4657 1 3 3 2 0 0 0 0
gcseal_ntags_hist: 2 23 231 448 3 0 0 0 0
seal_idle_hist: 4666 0 0 0 0 0 0 0
gc_copy_src: host 4158090 gc 1648283
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 8 demotions 0 handover_inherit_pgs 0
open_pus: 32:3528:642 256:4380:0 163:3087:942 70:2973:319 26:6896:2082 208:1045:878 11:4144:4 206:5413:1234 172:1765:1658
tag_tiers: 0:3:0:38303708 1:17:0:1 2:3:0:490659 3:1:0:38303370 11:13342:1:5 26:5090:1:2083 32:11886:1:643 45:5:0:10599 70:4182:1:320 163:5646:1:943 172:8263:1:1659 185:3:0:87608 206:10742:1:1235 208:6358:1:879 255:3:0:38337109
pool_now: 0 0 0 0 1 9 53 26 39 41 41 40 43 43 39 631
part 0 pu: open 9 parked 0 active 9 sealed 1006 free 3 | tags_touched 9 pu_per_tag_x100 51944 max 585
part 0: free_lines 3 (min 0) victim 1006 full 1029 write_credits 1792
busy_ns ch0: 1079225889064
busy_ns ch1: 1079225361064
busy_ns ch2: 1079242048064
busy_ns ch3: 1079249136064
