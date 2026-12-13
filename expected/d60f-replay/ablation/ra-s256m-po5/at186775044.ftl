host_wr_pgs: 186775102
gc_wr_pgs: 141305702
gc_rd_pgs: 141305702
gc_execs: 4745
gc_erases: 18980
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1756
pgs_per_line: 65664
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 4745
vic_pu_vpc_sum: 141305702
vic_pu_hist: 1005 185 235 230 200 160 141 138 159 182 287 503 774 546 0 0
pool_snaps: 5
pool_lines_sum: 1152
pool_vpc_sum: 51695874
pool_cnt_mismatch: 0
pool_hist: 131 13 28 43 28 30 28 39 36 28 35 43 41 87 120 422
vic_pu_zero_n: 487
pool_zero_n: 80
runnerup_n: 4745
runnerup_zero_n: 294
runnerup_vpc_hist: 831 198 239 216 236 161 162 150 113 169 187 389 618 1076 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 7816346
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
dbg_die_spread: ahead 4/4 max_ms 7816347 p2_ms 7816334 mean_ms 7816323 hot p0/c3/l0
dbg_resgate: calls 2846 iters 385 iters_max 9 ms_total 0 ms_max 0
pu: p_open=5 p_active=5 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~12 pool generations at p_open=5) barrier_seals=0
pu_opens: 2846
pu_route: calls 186775102 bound_hits 186772256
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
pu_seals_natural: 4992
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 186775102 meta 86770 data 186688332
tag_hist: 0:32877 1:75433 2:11336 3:1 26:7 88:56513917 121:28070779 163:15795000 166:70511406 199:15764314 255:32
seal_ntags_hist: 2451 238 150 2 0 0 0 0 0
gcseal_ntags_hist: 106 385 913 747 0 0 0 0 0
seal_idle_hist: 2841 0 0 0 0 0 0 0
gc_copy_src: host 50162712 gc 91142990
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 1000000 promotions 5 demotions 0 handover_inherit_pgs 0
open_pus: 166:61549:0 163:52794:3335 88:52959:2368 199:21286:300135 256:35090:11144
tag_tiers: 0:3:0:186747190 1:33:0:11145 2:17:0:200605 3:0:0:185623213 26:1:0:186746650 88:14514:1:2369 121:21672:1:94820 163:4863:1:3336 166:21401:1:1 199:3040:1:300136 255:3:0:186780067
pool_now: 0 0 0 0 0 0 0 0 0 0 0 0 0 18 80 119
part 0 pu: open 5 parked 0 active 5 sealed 217 free 3 | tags_touched 6 pu_per_tag_x100 47433 max 1073
part 0: free_lines 3 (min 0) victim 217 full 30 write_credits 8741
busy_ns ch0: 8117296136064
busy_ns ch1: 8117256731064
busy_ns ch2: 8117277605064
busy_ns ch3: 8117309085064
