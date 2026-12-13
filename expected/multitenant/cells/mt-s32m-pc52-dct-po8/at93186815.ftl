host_wr_pgs: 93186840
gc_wr_pgs: 11222
gc_rd_pgs: 11222
gc_execs: 9699
gc_erases: 38796
gc_stall_ns: 0
dsm_trim_pgs: 81270784
waf_x1000: 1000
pgs_per_line: 8208
gc_hyst_extra: 0
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 9699
vic_pu_vpc_sum: 11222
vic_pu_hist: 9699 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
pool_snaps: 10
pool_lines_sum: 12640
pool_vpc_sum: 24010564
pool_cnt_mismatch: 0
pool_hist: 8724 91 77 123 142 180 166 224 269 140 150 127 92 90 84 1961
vic_pu_zero_n: 9317
pool_zero_n: 7598
runnerup_n: 9699
runnerup_zero_n: 9303
runnerup_vpc_hist: 9699 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 0
dbg_disp_dbs_max_ms: 0
dbg_disp_gap_max_ms: 0
dbg_admin_cmds: 0
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 2116618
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
dbg_die_spread: ahead 4/4 max_ms 2116619 p2_ms 2116614 mean_ms 2116613 hot p0/c0/l0
dbg_resgate: calls 11358 iters 689 iters_max 2 ms_total 0 ms_max 0
pu: p_open=8 p_active=8 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~63 pool generations at p_open=8) barrier_seals=0
pu_opens: 11358
pu_route: calls 93186840 bound_hits 93175482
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
pu_seals_natural: 11351
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 93186840 meta 45460 data 93141380
tag_hist: 0:32877 1:40285 2:5174 3:1 14:2157938 55:2156726 72:2155220 76:2157119 88:13730063 89:1659 117:2154862 121:13579839 163:7 166:32924908 173:2157895 185:190 199:7823628 216:2157865 217:2154728 230:7795824 255:32
seal_ntags_hist: 10695 165 189 281 20 0 0 0 0
gcseal_ntags_hist: 0 0 0 0 1 0 0 0 0
seal_idle_hist: 11350 0 0 0 0 0 0 0
gc_copy_src: host 11222 gc 0
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 75 lambda_shift 2 evict_margin 2 promotions 190 demotions 181 handover_inherit_pgs 709790
open_pus: 173:640:0 76:1693:384 117:843:512 217:7180:128 256:2741:256 55:4054:320 216:5153:192 72:3736:64
tag_tiers: 0:3:0:93165286 1:19:0:15513 2:3:0:304326 3:1:0:92012966 14:8232:1:257 55:8148:1:321 72:8244:1:65 76:8117:1:385 88:18:1:178111 89:3:0:15712 117:8142:1:513 121:3:0:659462 163:3:0:93164745 166:3:0:180538 173:8285:1:1 185:3:0:135905 199:3:0:1259151 216:8222:1:193 217:8100:1:129 230:3:0:181085 255:3:0:93198167
pool_now: 59 17 15 12 18 18 21 39 42 18 34 28 22 15 16 478
part 0 pu: open 8 parked 0 active 8 sealed 852 free 3 | tags_touched 14 pu_per_tag_x100 81128 max 3983
part 0: free_lines 3 (min 0) victim 852 full 800 write_credits 3778
busy_ns ch0: 2266866983064
busy_ns ch1: 2266862128064
busy_ns ch2: 2266858910064
busy_ns ch3: 2266856925064
