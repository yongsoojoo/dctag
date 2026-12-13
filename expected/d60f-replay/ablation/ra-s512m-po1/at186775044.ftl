host_wr_pgs: 186775102
gc_wr_pgs: 276148969
gc_rd_pgs: 276148969
gc_execs: 3400
gc_erases: 13600
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 2478
pgs_per_line: 131328
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 3400
vic_pu_vpc_sum: 276148969
vic_pu_hist: 220 88 117 135 139 100 122 135 143 157 152 184 275 847 586 0
pool_snaps: 4
pool_lines_sum: 472
pool_vpc_sum: 43935174
pool_cnt_mismatch: 0
pool_hist: 49 8 13 12 10 2 5 5 15 24 20 10 22 14 104 159
vic_pu_zero_n: 0
pool_zero_n: 0
runnerup_n: 3400
runnerup_zero_n: 0
runnerup_vpc_hist: 188 85 81 149 141 109 86 148 144 148 140 176 257 440 1108 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 11272761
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
dbg_die_spread: ahead 4/4 max_ms 11272762 p2_ms 11272701 mean_ms 11272691 hot p0/c2/l0
dbg_resgate: calls 1423 iters 0 iters_max 0 ms_total 0 ms_max 0
pu: p_open=1 p_active=1 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~31 pool generations at p_open=1) barrier_seals=0
pu_opens: 1423
pu_route: calls 186775102 bound_hits 186773679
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
pu_seals_natural: 3524
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 186775102 meta 86770 data 186688332
tag_hist: 0:32877 1:75433 2:11336 3:1 26:7 88:56513917 121:28070779 163:15795000 166:70511406 199:15764314 255:32
seal_ntags_hist: 0 29 576 817 0 0 0 0 0
gcseal_ntags_hist: 0 12 769 1321 0 0 0 0 0
seal_idle_hist: 1422 0 0 0 0 0 0 0
gc_copy_src: host 75188616 gc 200960353
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 1000000 promotions 5 demotions 0 handover_inherit_pgs 0
open_pus: 256:26686:0
tag_tiers: 0:3:0:186745718 1:32:0:11146 2:12:0:200601 3:0:0:185621753 26:0:0:186745178 88:18551:1:2369 121:17188:1:94819 163:5150:1:3336 166:20093:1:1 199:4513:1:300130 255:3:0:186778595
pool_now: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 43 70
part 0 pu: open 1 parked 0 active 1 sealed 113 free 2 | tags_touched 1 pu_per_tag_x100 142300 max 1423
part 0: free_lines 2 (min 1) victim 113 full 11 write_credits 7121
busy_ns ch0: 11573662560064
busy_ns ch1: 11573602941064
busy_ns ch2: 11573723816064
busy_ns ch3: 11573623510064
