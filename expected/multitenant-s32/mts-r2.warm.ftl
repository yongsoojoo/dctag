host_wr_pgs: 93172822
gc_wr_pgs: 5718047
gc_rd_pgs: 5718047
gc_execs: 10007
gc_erases: 40028
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1061
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 10007
vic_pu_vpc_sum: 5718047
vic_pu_hist: 7890 213 195 234 302 310 304 344 215 0 0 0 0 0 0 0
pool_snaps: 10
pool_lines_sum: 15833
pool_vpc_sum: 49737339
pool_cnt_mismatch: 0
pool_hist: 7200 296 273 381 342 382 403 493 520 430 442 332 270 245 216 3608
vic_pu_zero_n: 7471
pool_zero_n: 5875
runnerup_n: 10007
runnerup_zero_n: 7142
runnerup_vpc_hist: 7490 148 130 167 269 334 388 450 631 0 0 0 0 0 0 0
dbg_gate_breaks: 2133566661
dbg_gate_stall_max_ms: 975
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 1624717
dbg_disp_dbs_max_ms: 1
dbg_disp_gap_max_ms: 4
dbg_admin_cmds: 30
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 1034
dbg_chmodel_walk_max: 2216
dbg_rawgate_breaks: 0
dbg_rawgate_stall_max_ms: 0
dbg_wqgate_breaks: 0
dbg_wq_inflight_max: 1040
dbg_enq_drops: 0
dbg_sojourn_max_ms: 1026
dbg_sojourn_ge10s: 0
dbg_sojourn_ge20s: 0
dbg_firstvio_latched: 0
dbg_die_spread: ahead 4/4 max_ms 65 p2_ms 64 mean_ms 64 hot p0/c1/l0
dbg_resgate: calls 11356 iters 418 iters_max 4 ms_total 49 ms_max 1
pu: p_open=8 p_active=8 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~63 pool generations at p_open=8) barrier_seals=0
pu_opens: 11356
pu_route: calls 93172822 bound_hits 93161466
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
pu_seals_natural: 12044
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 93172822 meta 52721 data 93120101
tag_hist: 0:32877 1:45536 2:7184 3:1 55:1247571 88:15717802 89:3881 121:14585251 133:1247570 140:1247548 151:1247570 163:7 166:36004840 173:1247560 184:1247536 185:442 199:8411028 217:1247567 230:8383441 249:1247578 255:32
seal_ntags_hist: 10336 430 289 272 21 0 0 0 0
gcseal_ntags_hist: 20 102 299 246 29 0 0 0 0
seal_idle_hist: 11348 0 0 0 0 0 0 0
gc_copy_src: host 4179597 gc 1538450
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 695 demotions 687 handover_inherit_pgs 2746359
open_pus: 249:3100:227686 121:6992:300455 256:989:0 166:6496:11 55:3631:227621 173:1267:227092 88:1183:13241 140:4780:226619
tag_tiers: 0:3:0:93151961 1:33:0:1 2:3:0:226490 3:1:0:92077055 55:3:1:227622 88:18219:1:13242 89:3:0:1008 121:3:1:300456 133:3:1:228521 140:3:1:226620 151:3:0:228586 163:3:0:93151420 166:47275:1:12 173:3:1:227093 184:3:0:226685 185:5:0:939 199:3:0:693352 217:3:0:227158 230:3:0:3 249:3:1:227687 255:3:0:93184842
pool_now: 0 0 0 0 0 0 0 0 10 103 102 83 77 61 64 844
part 0 pu: open 8 parked 0 active 8 sealed 1344 free 2 | tags_touched 14 pu_per_tag_x100 81114 max 4374
part 0: free_lines 2 (min 0) victim 1344 full 693 write_credits 2087
busy_ns ch0: 2544507782184
busy_ns ch1: 2544532427720
busy_ns ch2: 2544519783928
busy_ns ch3: 2544511155848
