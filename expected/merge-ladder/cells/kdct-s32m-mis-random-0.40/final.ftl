host_wr_pgs: 38331759
gc_wr_pgs: 5669632
gc_rd_pgs: 5669632
gc_execs: 3319
gc_erases: 13276
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1147
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 3319
vic_pu_vpc_sum: 5669632
vic_pu_hist: 495 639 461 346 470 491 320 97 0 0 0 0 0 0 0 0
pool_snaps: 4
pool_lines_sum: 3940
pool_vpc_sum: 24907840
pool_cnt_mismatch: 0
pool_hist: 249 34 61 112 41 45 57 93 133 163 216 236 187 136 116 2061
vic_pu_zero_n: 291
pool_zero_n: 193
runnerup_n: 3319
runnerup_zero_n: 220
runnerup_vpc_hist: 342 484 525 268 443 645 444 168 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 1013664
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
dbg_die_spread: ahead 4/4 max_ms 1013665 p2_ms 1013647 mean_ms 1013642 hot p0/c3/l0
dbg_resgate: calls 4673 iters 823 iters_max 4 ms_total 0 ms_max 0
pu: p_open=9 p_active=9 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~56 pool generations at p_open=9) barrier_seals=0
pu_opens: 4673
pu_route: calls 38331759 bound_hits 38327086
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
pu_seals_natural: 5354
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 38331759 meta 29628 data 38302131
tag_hist: 0:33397 1:25243 2:4384 3:1 11:4785930 26:4796000 32:4769356 45:3677 70:4769228 163:4773019 172:4793820 185:625 206:4779786 208:4797261 255:32
seal_ntags_hist: 4655 1 3 3 2 0 0 0 0
gcseal_ntags_hist: 1 16 227 442 4 0 0 0 0
seal_idle_hist: 4664 0 0 0 0 0 0 0
gc_copy_src: host 4126597 gc 1543035
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 8 demotions 0 handover_inherit_pgs 0
open_pus: 206:6443:1234 208:7886:878 163:7861:942 11:4873:4 70:4814:319 26:6708:2082 256:4411:0 32:3509:642 172:3142:1658
tag_tiers: 0:3:0:38303689 1:17:0:1 2:3:0:490655 3:1:0:38303351 11:13285:1:5 26:5053:1:2083 32:11846:1:643 45:5:0:10597 70:4612:1:320 163:5688:1:943 172:8107:1:1659 185:3:0:87601 206:10658:1:1235 208:6261:1:879 255:3:0:38337090
pool_now: 0 0 0 0 0 12 40 46 36 43 40 35 45 39 53 622
part 0 pu: open 9 parked 0 active 9 sealed 1011 free 3 | tags_touched 9 pu_per_tag_x100 51922 max 584
part 0: free_lines 3 (min 0) victim 1011 full 1024 write_credits 347
busy_ns ch0: 1075644896064
busy_ns ch1: 1075637314064
busy_ns ch2: 1075660605064
busy_ns ch3: 1075678497064
