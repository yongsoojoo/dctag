host_wr_pgs: 186775102
gc_wr_pgs: 170611168
gc_rd_pgs: 170611168
gc_execs: 5194
gc_erases: 20776
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1913
pgs_per_line: 65664
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 5194
vic_pu_vpc_sum: 170611168
vic_pu_hist: 982 208 199 235 182 166 161 154 143 152 225 402 714 1067 204 0
pool_snaps: 6
pool_lines_sum: 1343
pool_vpc_sum: 63722570
pool_cnt_mismatch: 0
pool_hist: 138 17 20 39 37 18 26 40 45 28 29 37 45 68 201 555
vic_pu_zero_n: 532
pool_zero_n: 86
runnerup_n: 5194
runnerup_zero_n: 315
runnerup_vpc_hist: 811 222 199 241 192 172 146 185 131 138 183 293 454 1407 420 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 8569716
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
dbg_die_spread: ahead 4/4 max_ms 8569717 p2_ms 8569703 mean_ms 8569692 hot p0/c2/l0
dbg_resgate: calls 2849 iters 424 iters_max 17 ms_total 0 ms_max 0
pu: p_open=8 p_active=8 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~7 pool generations at p_open=8) barrier_seals=0
pu_opens: 2849
pu_route: calls 186775102 bound_hits 186772253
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
pu_seals_natural: 5438
pu_seals_early: 2
pu_seals_safety: 0
pu_seals_stale: 2
pad_pgs: 12
forfeit_pgs: 65652
dctag: w=24 pgs total 186775102 meta 86770 data 186688332
tag_hist: 0:32877 1:75433 2:11336 3:1 26:7 88:56513917 121:28070779 163:15795000 166:70511406 199:15764314 255:32
seal_ntags_hist: 2841 0 0 1 0 0 0 0 0
gcseal_ntags_hist: 153 761 1485 199 0 0 0 0 0
seal_idle_hist: 2840 0 0 0 0 0 0 2
gc_copy_src: host 52498851 gc 118112317
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 0 lambda_shift 2 evict_margin 2 promotions 256 demotions 1 handover_inherit_pgs 1
open_pus: 2:11336:200606 121:32251:94820 166:53934:0 199:54578:300135 163:19492:3335 88:42877:2368 1:9210:11145
tag_tiers: 0:3:0:186747640 1:33:1:11146 2:17:1:200607 3:0:1:185623663 26:1:1:186747100 88:14514:1:2369 121:21672:1:94821 163:4863:1:3336 166:21401:1:1 199:3040:1:300136 255:3:1:186780517
pool_now: 1 0 0 0 0 0 0 0 0 0 0 0 0 2 75 136
part 0 pu: open 7 parked 0 active 7 sealed 214 free 2 | tags_touched 9 pu_per_tag_x100 31655 max 1074
part 0: free_lines 2 (min 0) victim 214 full 32 write_credits 4487
busy_ns ch0: 8870664568064
busy_ns ch1: 8870628115064
busy_ns ch2: 8870678439064
busy_ns ch3: 8870643694064
