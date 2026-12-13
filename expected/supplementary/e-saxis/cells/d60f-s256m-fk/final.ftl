host_wr_pgs: 259222601
gc_wr_pgs: 323448743
gc_rd_pgs: 323448743
gc_execs: 8623
gc_erases: 34492
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 2247
pgs_per_line: 65664
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 8623
vic_pu_vpc_sum: 323448743
vic_pu_hist: 1485 134 135 151 103 78 87 127 239 376 716 1383 2420 1189 0 0
pool_snaps: 9
pool_lines_sum: 2097
pool_vpc_sum: 111974683
pool_cnt_mismatch: 0
pool_hist: 191 14 20 18 14 12 12 39 22 20 23 28 40 217 298 1129
vic_pu_zero_n: 550
pool_zero_n: 83
runnerup_n: 8623
runnerup_zero_n: 294
runnerup_vpc_hist: 1320 159 152 190 96 90 80 77 123 189 319 820 2730 2278 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 14120127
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
dbg_die_spread: ahead 4/4 max_ms 14120128 p2_ms 14120123 mean_ms 14120111 hot p0/c1/l0
dbg_resgate: calls 3951 iters 1474 iters_max 10 ms_total 0 ms_max 0
pu: p_open=6 p_active=6 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~10 pool generations at p_open=6) barrier_seals=0
pu_opens: 3951
pu_route: calls 259222601 bound_hits 259218650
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
pu_seals_natural: 8870
pu_seals_early: 2
pu_seals_safety: 0
pu_seals_stale: 2
pad_pgs: 10
forfeit_pgs: 14712
dctag: w=24 pgs total 259222601 meta 129590473 data 129632128
tag_hist: 1:43193174 2:43194430 3:43202869 4:43205527 5:43208234 6:43218367
seal_ntags_hist: 3054 738 154 1 0 0 0 0 0
gcseal_ntags_hist: 73 632 2534 1686 0 0 0 0 0
seal_idle_hist: 3945 0 0 0 0 0 0 2
gc_copy_src: host 90028637 gc 233420106
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 564 demotions 559 handover_inherit_pgs 18833057
open_pus: 3:12536:2228162 1:40021:5085 6:7428:0 2:1530:1155101
tag_tiers: 1:6311:1:5086 2:40:1:1155102 3:3:1:2228163 4:3:1:4327454 5:3:0:13421789 6:59185:1:1
pool_now: 0 0 0 0 0 0 0 0 0 0 1 1 0 32 37 170
part 0 pu: open 4 parked 0 active 4 sealed 241 free 2 | tags_touched 7 pu_per_tag_x100 56442 max 608
part 0: free_lines 2 (min 0) victim 241 full 8 write_credits 21605
busy_ns ch0: 14537795777064
busy_ns ch1: 14537844820064
busy_ns ch2: 14537831637064
busy_ns ch3: 14537840505064
