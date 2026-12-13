host_wr_pgs: 186775102
gc_wr_pgs: 275099151
gc_rd_pgs: 275099151
gc_execs: 3392
gc_erases: 13568
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 2472
pgs_per_line: 131328
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 3392
vic_pu_vpc_sum: 275099151
vic_pu_hist: 228 83 117 110 140 138 104 150 113 169 148 221 274 805 592 0
pool_snaps: 4
pool_lines_sum: 467
pool_vpc_sum: 43281890
pool_cnt_mismatch: 0
pool_hist: 55 8 10 8 8 6 4 2 18 16 22 15 27 16 101 151
vic_pu_zero_n: 15
pool_zero_n: 8
runnerup_n: 3392
runnerup_zero_n: 9
runnerup_vpc_hist: 188 97 100 106 118 161 79 167 97 191 142 156 280 395 1115 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 11245645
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
dbg_die_spread: ahead 4/4 max_ms 11245646 p2_ms 11245606 mean_ms 11245610 hot p0/c2/l0
dbg_resgate: calls 1423 iters 0 iters_max 0 ms_total 0 ms_max 0
pu: p_open=2 p_active=2 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~15 pool generations at p_open=2) barrier_seals=0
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
pu_seals_natural: 3515
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 186775102 meta 86770 data 186688332
tag_hist: 0:32877 1:75433 2:11336 3:1 26:7 88:56513917 121:28070779 163:15795000 166:70511406 199:15764314 255:32
seal_ntags_hist: 460 15 528 418 0 0 0 0 0
gcseal_ntags_hist: 19 23 828 1224 0 0 0 0 0
seal_idle_hist: 1421 0 0 0 0 0 0 0
gc_copy_src: host 75448253 gc 199650898
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 1000000 promotions 5 demotions 0 handover_inherit_pgs 0
open_pus: 256:108567:2368 166:49447:0
tag_tiers: 0:3:0:186745710 1:32:0:11146 2:12:0:200603 3:0:0:185621744 26:0:0:186745170 88:18551:1:2369 121:17188:1:94820 163:5150:1:3336 166:20093:1:1 199:4513:1:300134 255:3:0:186778587
pool_now: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 42 67
part 0 pu: open 2 parked 0 active 2 sealed 109 free 2 | tags_touched 3 pu_per_tag_x100 47433 max 962
part 0: free_lines 2 (min 0) victim 109 full 14 write_credits 6289
busy_ns ch0: 11546567887064
busy_ns ch1: 11546555175064
busy_ns ch2: 11546607588064
busy_ns ch3: 11546557370064
