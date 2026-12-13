host_wr_pgs: 186775102
gc_wr_pgs: 146015423
gc_rd_pgs: 146015423
gc_execs: 4816
gc_erases: 19264
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1781
pgs_per_line: 65664
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 4816
vic_pu_vpc_sum: 146015423
vic_pu_hist: 888 243 232 242 229 175 158 134 171 192 268 504 880 500 0 0
pool_snaps: 5
pool_lines_sum: 1163
pool_vpc_sum: 51888360
pool_cnt_mismatch: 0
pool_hist: 132 15 19 55 29 30 24 37 31 34 38 41 51 98 130 399
vic_pu_zero_n: 302
pool_zero_n: 61
runnerup_n: 4816
runnerup_zero_n: 134
runnerup_vpc_hist: 692 284 245 253 204 218 168 137 150 183 158 356 797 971 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 7937523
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
dbg_die_spread: ahead 4/4 max_ms 7937524 p2_ms 7937477 mean_ms 7937483 hot p0/c2/l0
dbg_resgate: calls 2846 iters 340 iters_max 11 ms_total 0 ms_max 0
pu: p_open=4 p_active=4 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~15 pool generations at p_open=4) barrier_seals=0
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
pu_seals_natural: 5065
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 186775102 meta 86770 data 186688332
tag_hist: 0:32877 1:75433 2:11336 3:1 26:7 88:56513917 121:28070779 163:15795000 166:70511406 199:15764314 255:32
seal_ntags_hist: 1701 377 630 134 0 0 0 0 0
gcseal_ntags_hist: 92 219 836 1076 0 0 0 0 0
seal_idle_hist: 2842 0 0 0 0 0 0 0
gc_copy_src: host 52488102 gc 93527321
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 0 lambda_shift 2 evict_margin 2 promotions 860 demotions 606 handover_inherit_pgs 20399461
open_pus: 121:45779:94820 88:46640:2368 166:7723:0 256:57872:3336
tag_tiers: 0:3:0:186747262 1:33:1:11147 2:17:1:200603 3:0:1:185623287 26:1:1:186746722 88:14514:1:2369 121:21672:1:94821 163:4863:0:3337 166:21401:1:1 199:3040:1:300134 255:3:1:186780139
pool_now: 0 0 0 0 0 0 0 0 0 0 0 0 1 36 55 128
part 0 pu: open 4 parked 0 active 4 sealed 220 free 2 | tags_touched 7 pu_per_tag_x100 40657 max 957
part 0: free_lines 2 (min 0) victim 220 full 29 write_credits 14078
busy_ns ch0: 8238439164064
busy_ns ch1: 8238429489064
busy_ns ch2: 8238485793064
busy_ns ch3: 8238423121064
