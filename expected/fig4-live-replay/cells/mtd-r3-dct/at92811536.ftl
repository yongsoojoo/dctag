host_wr_pgs: 92811556
gc_wr_pgs: 0
gc_rd_pgs: 0
gc_execs: 9267
gc_erases: 37068
gc_stall_ns: 0
dsm_trim_pgs: 80596963
waf_x1000: 1000
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 9267
vic_pu_vpc_sum: 0
vic_pu_hist: 9267 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
pool_snaps: 10
pool_lines_sum: 16789
pool_vpc_sum: 33236560
pool_cnt_mismatch: 0
pool_hist: 11738 90 95 125 167 172 149 219 212 161 163 133 109 103 78 3075
vic_pu_zero_n: 9267
pool_zero_n: 10336
runnerup_n: 9267
runnerup_zero_n: 9267
runnerup_vpc_hist: 9267 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 2106406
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
dbg_die_spread: ahead 4/4 max_ms 2106407 p2_ms 2106406 mean_ms 2106404 hot p0/c0/l0
dbg_resgate: calls 11312 iters 275 iters_max 2 ms_total 0 ms_max 0
pu: p_open=8 p_active=8 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~63 pool generations at p_open=8) barrier_seals=0
pu_opens: 11312
pu_route: calls 92811556 bound_hits 92800244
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
pu_seals_natural: 11304
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 92811556 meta 51330 data 92760226
tag_hist: 0:32877 1:45057 2:6272 3:1 55:1135747 60:1147397 74:1142469 88:16111774 89:3516 121:14772528 163:7 166:35725277 173:1135725 185:398 199:8566171 212:1135712 217:1135722 230:8443428 232:1135686 249:1135760 255:32
seal_ntags_hist: 10390 393 265 236 20 0 0 0 0
gcseal_ntags_hist: 0 0 0 0 0 0 0 0 0
seal_idle_hist: 11304 0 0 0 0 0 0 0
gc_copy_src: host 0 gc 0
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 624 demotions 617 handover_inherit_pgs 2532850
open_pus: 217:4413:20496 60:12:7759 256:6504:3702 212:3364:20448 232:1206:59481 249:2386:79002 74:2671:0 230:7768:89693
tag_tiers: 0:3:0:92789955 1:21:0:17107 2:3:0:942191 3:1:0:91751438 55:723:0:105993 60:20969:1:7760 74:8195:1:1 88:15:0:238267 89:10:0:17178 121:3:0:612643 163:3:0:92789414 166:7:0:20444 173:205:0:143188 185:3:0:95662 199:330:0:125787 212:17892:1:20449 217:9246:1:20497 230:1084:1:89694 232:4637:1:59482 249:2222:1:79003 255:3:0:92822836
pool_now: 375 23 26 19 26 28 28 38 34 24 23 30 22 24 15 700
part 0 pu: open 8 parked 0 active 8 sealed 1435 free 2 | tags_touched 14 pu_per_tag_x100 80800 max 4343
part 0: free_lines 2 (min 1) victim 1435 full 602 write_credits 4508
busy_ns ch0: 2256067212064
busy_ns ch1: 2256066062064
busy_ns ch2: 2256062612064
busy_ns ch3: 2256060312064
