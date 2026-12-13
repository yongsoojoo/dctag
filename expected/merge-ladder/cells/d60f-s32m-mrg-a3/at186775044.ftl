host_wr_pgs: 186775102
gc_wr_pgs: 47506906
gc_rd_pgs: 47506906
gc_execs: 26499
gc_erases: 105996
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1254
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 26499
vic_pu_vpc_sum: 47506906
vic_pu_hist: 14632 456 499 504 597 786 1006 1468 1794 1959 1906 892 0 0 0 0
pool_snaps: 26
pool_lines_sum: 37776
pool_vpc_sum: 180308644
pool_cnt_mismatch: 0
pool_hist: 7895 622 745 926 927 1161 1081 1274 1286 1329 1455 1978 2347 2064 1959 10727
vic_pu_zero_n: 13549
pool_zero_n: 5376
runnerup_n: 26499
runnerup_zero_n: 11979
runnerup_vpc_hist: 13578 443 533 492 465 471 551 826 1252 1737 3241 2910 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 5485865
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
dbg_die_spread: ahead 4/4 max_ms 5485866 p2_ms 5485838 mean_ms 5485807 hot p0/c3/l0
dbg_resgate: calls 22757 iters 111 iters_max 5 ms_total 0 ms_max 0
pu: p_open=6 p_active=6 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~85 pool generations at p_open=6) barrier_seals=0
pu_opens: 22757
pu_route: calls 186775102 bound_hits 186752345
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
pu_seals_natural: 28541
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 186775102 meta 86770 data 186688332
tag_hist: 0:32877 1:75433 2:11336 3:1 26:7 88:56513917 166:130141499 255:32
seal_ntags_hist: 22741 10 3 0 0 0 0 0 0
gcseal_ntags_hist: 995 4677 115 0 0 0 0 0 0
seal_idle_hist: 22754 0 0 0 0 0 0 0
gc_copy_src: host 24231136 gc 23275770
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 2 demotions 0 handover_inherit_pgs 0
open_pus: 256:2327:11147 88:3645:2368 166:4298:0
tag_tiers: 0:3:0:186770733 1:32:0:11148 2:3:0:200649 3:1:0:185646639 26:3:0:186770193 88:40:1:2369 166:65465:1:1 255:3:0:186803614
pool_now: 0 0 0 0 0 0 0 0 1 0 0 36 259 220 230 590
part 0 pu: open 3 parked 0 active 3 sealed 1336 free 2 | tags_touched 3 pu_per_tag_x100 758566 max 15855
part 0: free_lines 2 (min 0) victim 1336 full 706 write_credits 834
busy_ns ch0: 5786697700064
busy_ns ch1: 5786751918064
busy_ns ch2: 5786799713064
busy_ns ch3: 5786827417064
