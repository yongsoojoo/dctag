host_wr_pgs: 38331759
gc_wr_pgs: 9802064
gc_rd_pgs: 9802064
gc_execs: 3824
gc_erases: 15296
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1255
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 3824
vic_pu_vpc_sum: 9802064
vic_pu_hist: 258 59 151 544 646 771 869 523 3 0 0 0 0 0 0 0
pool_snaps: 4
pool_lines_sum: 4878
pool_vpc_sum: 32428184
pool_cnt_mismatch: 0
pool_hist: 217 38 24 11 21 95 120 185 262 231 217 189 137 98 87 2946
vic_pu_zero_n: 203
pool_zero_n: 186
runnerup_n: 3824
runnerup_zero_n: 200
runnerup_vpc_hist: 251 52 104 421 682 737 911 659 7 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 1121604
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
dbg_die_spread: ahead 4/4 max_ms 1121605 p2_ms 1121604 mean_ms 1121597 hot p0/c0/l0
dbg_resgate: calls 4676 iters 967 iters_max 4 ms_total 0 ms_max 0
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
pu_seals_natural: 5861
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 38331759 meta 29628 data 38302131
tag_hist: 0:33397 1:25243 2:4384 3:1 11:4810874 26:4790756 32:4772620 45:3336 70:4762347 163:4794622 172:4790541 185:601 206:4766840 208:4776165 255:32
seal_ntags_hist: 4658 1 3 3 2 0 0 0 0
gcseal_ntags_hist: 0 60 585 545 4 0 0 0 0
seal_idle_hist: 4667 0 0 0 0 0 0 0
gc_copy_src: host 6871063 gc 2931001
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 8 demotions 0 handover_inherit_pgs 0
open_pus: 256:696:0 208:2732:383 11:4409:63 26:1250:127 172:1825:255 163:4979:191 206:2621:878 32:253:1426 70:6258:4
tag_tiers: 0:3:0:38304196 1:17:0:1 2:3:0:490673 3:1:0:38303858 11:8458:1:64 26:7499:1:128 32:8438:1:1427 45:3:0:228028 70:6743:1:5 163:8416:1:192 172:8125:1:256 185:3:0:87607 206:8850:1:879 208:8987:1:384 255:3:0:38337597
pool_now: 0 0 0 0 0 4 32 54 56 37 44 21 24 62 99 809
part 0 pu: open 9 parked 0 active 9 sealed 1242 free 1 | tags_touched 9 pu_per_tag_x100 51955 max 586
part 0: free_lines 1 (min 0) victim 1242 full 795 write_credits 2108
busy_ns ch0: 1183618490064
busy_ns ch1: 1183605162064
busy_ns ch2: 1183602779064
busy_ns ch3: 1183617990064
