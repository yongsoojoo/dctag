host_wr_pgs: 93784885
gc_wr_pgs: 0
gc_rd_pgs: 0
gc_execs: 9386
gc_erases: 37544
gc_stall_ns: 0
dsm_trim_pgs: 81499467
waf_x1000: 1000
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 9386
vic_pu_vpc_sum: 0
vic_pu_hist: 9386 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
pool_snaps: 10
pool_lines_sum: 16852
pool_vpc_sum: 32558883
pool_cnt_mismatch: 0
pool_hist: 11847 108 94 122 156 186 188 190 240 174 156 135 109 82 87 2978
vic_pu_zero_n: 9386
pool_zero_n: 10449
runnerup_n: 9386
runnerup_zero_n: 9386
runnerup_vpc_hist: 9386 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
dbg_gate_breaks: 2137954617
dbg_gate_stall_max_ms: 267
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 1639633
dbg_disp_dbs_max_ms: 17
dbg_disp_gap_max_ms: 4
dbg_admin_cmds: 30
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 317
dbg_chmodel_walk_max: 2253
dbg_rawgate_breaks: 0
dbg_rawgate_stall_max_ms: 0
dbg_wqgate_breaks: 0
dbg_wq_inflight_max: 1164
dbg_enq_drops: 0
dbg_sojourn_max_ms: 414
dbg_sojourn_ge10s: 0
dbg_sojourn_ge20s: 0
dbg_firstvio_latched: 0
dbg_die_spread: ahead 4/4 max_ms 221 p2_ms 221 mean_ms 220 hot p0/c3/l0
dbg_resgate: calls 11430 iters 320 iters_max 2 ms_total 10 ms_max 0
pu: p_open=8 p_active=8 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~63 pool generations at p_open=8) barrier_seals=0
pu_opens: 11430
pu_route: calls 93784885 bound_hits 93773455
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
pu_seals_natural: 11422
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 93784885 meta 51547 data 93733338
tag_hist: 0:32877 1:45130 2:6416 3:1 9:1148365 55:1146701 60:1146967 88:16215010 89:3524 121:14784384 163:7 166:36567982 173:1147868 185:399 199:8488186 217:1148145 230:8460680 232:1147179 237:1147391 249:1147641 255:32
seal_ntags_hist: 10506 403 264 232 17 0 0 0 0
gcseal_ntags_hist: 0 0 0 0 0 0 0 0 0
seal_idle_hist: 11422 0 0 0 0 0 0 0
gc_copy_src: host 0 gc 0
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 624 demotions 617 handover_inherit_pgs 2453224
open_pus: 173:3365:72307 249:2328:84454 256:6491:14338 217:6338:59914 237:6241:96367 232:2034:108040 88:5529:0 9:783:47294
tag_tiers: 0:3:0:93763402 1:16:0:14339 2:3:0:787578 3:1:0:92741082 9:4783:1:47295 55:220:0:130706 60:339:0:119484 88:52801:1:1 89:3:0:14341 121:3:0:897351 163:3:0:93762861 166:3:0:141736 173:1893:1:72308 185:3:0:186106 199:3:0:358272 217:2996:1:59915 230:3:0:141683 232:501:1:108041 237:789:1:96368 249:1207:1:84455 255:3:0:93796283
pool_now: 362 24 16 29 25 21 34 39 44 39 19 22 21 18 18 706
part 0 pu: open 8 parked 0 active 8 sealed 1437 free 3 | tags_touched 14 pu_per_tag_x100 81642 max 4448
part 0: free_lines 3 (min 1) victim 1437 full 599 write_credits 7931
busy_ns ch0: 2403381286352
busy_ns ch1: 2403374823464
busy_ns ch2: 2403371475392
busy_ns ch3: 2403364902712
