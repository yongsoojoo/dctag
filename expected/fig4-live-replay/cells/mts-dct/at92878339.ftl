host_wr_pgs: 92878343
gc_wr_pgs: 5435658
gc_rd_pgs: 5435658
gc_execs: 9936
gc_erases: 39744
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1058
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 9936
vic_pu_vpc_sum: 5435658
vic_pu_hist: 7890 173 233 250 274 323 300 353 140 0 0 0 0 0 0 0
pool_snaps: 10
pool_lines_sum: 15866
pool_vpc_sum: 49936954
pool_cnt_mismatch: 0
pool_hist: 7231 310 305 341 344 374 439 424 527 442 411 324 253 235 230 3676
vic_pu_zero_n: 7435
pool_zero_n: 5893
runnerup_n: 9936
runnerup_zero_n: 7076
runnerup_vpc_hist: 7457 101 244 223 210 388 427 508 378 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 2249758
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
dbg_die_spread: ahead 4/4 max_ms 2249759 p2_ms 2249747 mean_ms 2249745 hot p0/c3/l0
dbg_resgate: calls 11320 iters 392 iters_max 4 ms_total 0 ms_max 0
pu: p_open=8 p_active=8 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~63 pool generations at p_open=8) barrier_seals=0
pu_opens: 11320
pu_route: calls 92878343 bound_hits 92867023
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
pu_seals_natural: 11974
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 92878343 meta 52360 data 92825983
tag_hist: 0:32877 1:45514 2:6845 3:1 25:1247581 55:1247592 60:1247569 88:15678199 89:3853 121:14474666 163:7 166:35822913 173:1247600 185:436 189:1247632 199:8477707 217:1247559 230:8354564 232:1247594 249:1247602 255:32
seal_ntags_hist: 10294 453 275 267 23 0 0 0 0
gcseal_ntags_hist: 13 113 297 224 15 0 0 0 0
seal_idle_hist: 11312 0 0 0 0 0 0 0
gc_copy_src: host 4041379 gc 1394279
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 704 demotions 696 handover_inherit_pgs 3054204
open_pus: 217:25:457203 60:6227:419332 232:4754:425556 249:4797:431294 173:2225:426096 256:3959:2497 88:484:0 166:6976:114226
tag_tiers: 0:3:0:92857412 1:50:0:2498 2:3:0:544177 3:1:0:91814776 25:3:0:421725 55:3:1:421232 60:3:1:419333 88:64045:1:1 89:9:0:5719 121:3:0:522955 163:3:0:92856871 166:1431:1:114227 173:3:1:426097 185:3:0:90996 189:3:0:431295 199:3:0:814655 217:3:1:457204 230:3:0:51959 232:3:1:425557 249:3:1:419885 255:3:0:92890293
pool_now: 0 0 0 0 0 0 0 14 55 82 81 69 65 52 63 844
part 0 pu: open 8 parked 0 active 8 sealed 1325 free 1 | tags_touched 14 pu_per_tag_x100 80857 max 4356
part 0: free_lines 1 (min 0) victim 1325 full 713 write_credits 1436
busy_ns ch0: 2399504330064
busy_ns ch1: 2399504735064
busy_ns ch2: 2399515473064
busy_ns ch3: 2399527594064
