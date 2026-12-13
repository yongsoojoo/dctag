host_wr_pgs: 235076598
gc_wr_pgs: 98176661
gc_rd_pgs: 98176661
gc_execs: 38560
gc_erases: 154240
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1417
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 38560
vic_pu_vpc_sum: 98176661
vic_pu_hist: 9477 1022 1363 1836 2418 3158 4191 6122 6823 2150 0 0 0 0 0 0
pool_snaps: 38
pool_lines_sum: 53068
pool_vpc_sum: 326142654
pool_cnt_mismatch: 0
pool_hist: 7203 296 273 383 347 390 409 522 643 2394 3290 2923 2382 2094 1830 27689
vic_pu_zero_n: 8349
pool_zero_n: 5876
runnerup_n: 38560
runnerup_zero_n: 7150
runnerup_vpc_hist: 7516 184 209 311 622 1173 2459 5927 13475 6684 0 0 0 0 0 0
dbg_gate_breaks: 28529105860
dbg_gate_stall_max_ms: 1896
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 5051862
dbg_disp_dbs_max_ms: 5
dbg_disp_gap_max_ms: 4
dbg_admin_cmds: 52
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 2484
dbg_chmodel_walk_max: 2565
dbg_rawgate_breaks: 36067574
dbg_rawgate_stall_max_ms: 484
dbg_wqgate_breaks: 0
dbg_wq_inflight_max: 3254
dbg_enq_drops: 0
dbg_sojourn_max_ms: 1947
dbg_sojourn_ge10s: 0
dbg_sojourn_ge20s: 0
dbg_firstvio_latched: 0
dbg_die_spread: ahead 0/4 max_ms 0 p2_ms 0 mean_ms 0 hot p0/c0/l0
dbg_resgate: calls 28644 iters 2788 iters_max 5 ms_total 800 ms_max 2
pu: p_open=8 p_active=8 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~63 pool generations at p_open=8) barrier_seals=0
pu_opens: 28644
pu_route: calls 235076598 bound_hits 235047954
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
pu_seals_natural: 40597
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 235076598 meta 193949 data 234882649
tag_hist: 0:32877 1:161524 2:32424 3:1 55:6119795 88:47961768 89:18142 121:29490166 133:6119873 140:6119714 151:6119818 163:7 166:75600867 173:6119786 184:6119749 185:2085 199:16417953 217:6119709 230:16400448 249:6119860 255:32
seal_ntags_hist: 22331 2776 1401 1881 247 0 0 0 0
gcseal_ntags_hist: 250 1010 2713 5492 2495 1 0 0 0
seal_idle_hist: 28636 0 0 0 0 0 0 0
gc_copy_src: host 53839283 gc 44337378
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 4228 demotions 4220 handover_inherit_pgs 17396432
open_pus: 256:156:0 249:1655:30 184:5993:2366 173:1119:8964 55:935:11187 217:7348:1199 151:7374:6737 140:7730:4560
tag_tiers: 0:3:0:235084290 1:36:0:1 2:3:0:190342 3:1:0:234009384 55:5779:1:11188 88:3154:0:15415 89:4:0:2 121:216:0:17208 133:5265:1:13409 140:4462:1:4561 151:5463:1:6738 163:3:0:235083749 166:1032:0:16695 173:6419:1:8965 184:6438:1:2367 185:3:0:30166 199:6:0:245489 217:10852:1:1200 230:25:0:17217 249:16395:1:31 255:3:0:235117171
pool_now: 0 0 0 0 0 0 0 0 1 90 94 88 61 57 60 873
part 0 pu: open 8 parked 0 active 8 sealed 1324 free 2 | tags_touched 14 pu_per_tag_x100 204600 max 9103
part 0: free_lines 2 (min 0) victim 1324 full 713 write_credits 17
busy_ns ch0: 8705886360136
busy_ns ch1: 8706020565328
busy_ns ch2: 8706117603144
busy_ns ch3: 8706280360616
