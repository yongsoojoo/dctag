host_wr_pgs: 186775102
gc_wr_pgs: 115954354
gc_rd_pgs: 115954354
gc_execs: 2174
gc_erases: 8696
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1620
pgs_per_line: 131328
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 2174
vic_pu_vpc_sum: 115954354
vic_pu_hist: 381 188 176 72 112 91 82 78 66 104 254 380 190 0 0 0
pool_snaps: 3
pool_lines_sum: 369
pool_vpc_sum: 29569270
pool_cnt_mismatch: 0
pool_hist: 56 15 9 11 2 10 8 17 16 14 10 10 26 48 37 80
vic_pu_zero_n: 82
pool_zero_n: 17
runnerup_n: 2174
runnerup_zero_n: 30
runnerup_vpc_hist: 323 193 201 61 116 76 102 74 56 77 159 359 377 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 7156932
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
dbg_die_spread: ahead 4/4 max_ms 7156933 p2_ms 7156923 mean_ms 7156914 hot p0/c2/l0
dbg_resgate: calls 1424 iters 141 iters_max 7 ms_total 0 ms_max 0
pu: p_open=3 p_active=3 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~10 pool generations at p_open=3) barrier_seals=0
pu_opens: 1424
pu_route: calls 186775102 bound_hits 186773678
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
pu_seals_natural: 2303
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 186775102 meta 86770 data 186688332
tag_hist: 0:32877 1:75433 2:11336 3:1 26:7 88:56513917 121:28070779 163:15795000 166:70511406 199:15764314 255:32
seal_ntags_hist: 980 10 279 152 0 0 0 0 0
gcseal_ntags_hist: 37 109 148 588 0 0 0 0 0
seal_idle_hist: 1421 0 0 0 0 0 0 0
gc_copy_src: host 50056718 gc 65897636
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 12 demotions 7 handover_inherit_pgs 419113
open_pus: 88:28709:2368 256:59132:3335 166:70173:0
tag_tiers: 0:3:0:186744499 1:32:0:11145 2:12:0:200596 3:0:0:185620532 26:0:0:186743959 88:18551:1:2369 121:17188:1:94816 163:5150:1:3336 166:20093:1:1 199:4513:1:300122 255:3:0:186777376
pool_now: 0 0 0 0 0 0 0 0 0 0 0 0 18 30 20 49
part 0 pu: open 3 parked 0 active 3 sealed 117 free 2 | tags_touched 6 pu_per_tag_x100 23733 max 532
part 0: free_lines 2 (min 0) victim 117 full 12 write_credits 44134
busy_ns ch0: 7457854479064
busy_ns ch1: 7457885268064
busy_ns ch2: 7457894612064
busy_ns ch3: 7457871177064
