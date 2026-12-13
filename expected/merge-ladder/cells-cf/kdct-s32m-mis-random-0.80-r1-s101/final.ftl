host_wr_pgs: 38331759
gc_wr_pgs: 10103243
gc_rd_pgs: 10103243
gc_execs: 3860
gc_erases: 15440
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1263
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 3860
vic_pu_vpc_sum: 10103243
vic_pu_hist: 256 53 154 546 620 694 854 678 5 0 0 0 0 0 0 0
pool_snaps: 4
pool_lines_sum: 4889
pool_vpc_sum: 32496773
pool_cnt_mismatch: 0
pool_hist: 218 34 26 10 26 89 126 175 274 222 231 179 158 89 83 2949
vic_pu_zero_n: 202
pool_zero_n: 189
runnerup_n: 3860
runnerup_zero_n: 199
runnerup_vpc_hist: 252 45 100 441 634 692 826 859 11 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 1129473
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
dbg_die_spread: ahead 4/4 max_ms 1129474 p2_ms 1129471 mean_ms 1129461 hot p0/c3/l0
dbg_resgate: calls 4674 iters 953 iters_max 4 ms_total 0 ms_max 0
pu: p_open=9 p_active=9 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~56 pool generations at p_open=9) barrier_seals=0
pu_opens: 4674
pu_route: calls 38331759 bound_hits 38327085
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
pu_seals_natural: 5895
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 38331759 meta 29628 data 38302131
tag_hist: 0:33397 1:25243 2:4384 3:1 11:4811651 26:4788218 32:4773352 45:3395 70:4763662 163:4797077 172:4782351 185:660 206:4775762 208:4772574 255:32
seal_ntags_hist: 4656 1 3 3 2 0 0 0 0
gcseal_ntags_hist: 3 54 611 557 5 0 0 0 0
seal_idle_hist: 4665 0 0 0 0 0 0 0
gc_copy_src: host 7018295 gc 3084948
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 8 demotions 0 handover_inherit_pgs 0
open_pus: 256:2061:0 26:6969:127 32:985:1426 163:7498:191 208:7309:383 11:5073:63 206:3207:878 172:1971:255 70:6366:4
tag_tiers: 0:3:0:38304230 1:17:0:1 2:3:0:490668 3:1:0:38303892 11:8307:1:64 26:7468:1:128 32:8385:1:1427 45:3:0:228025 70:6742:1:5 163:8692:1:192 172:8165:1:256 185:3:0:87606 206:8605:1:879 208:9148:1:384 255:3:0:38337631
pool_now: 0 0 0 0 0 0 21 58 59 48 35 25 40 48 112 804
part 0 pu: open 9 parked 0 active 9 sealed 1250 free 3 | tags_touched 9 pu_per_tag_x100 51933 max 586
part 0: free_lines 3 (min 0) victim 1250 full 785 write_credits 4620
busy_ns ch0: 1191464948064
busy_ns ch1: 1191462358064
busy_ns ch2: 1191484645064
busy_ns ch3: 1191487868064
