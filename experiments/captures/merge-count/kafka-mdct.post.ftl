host_wr_pgs: 38332712
gc_wr_pgs: 7654535
gc_rd_pgs: 7654535
gc_execs: 453
gc_erases: 1812
gc_stall_ns: 0
dsm_trim_pgs: 0
waf_x1000: 1199
pgs_per_line: 65568
vic_n: 0
vic_vpc_sum: 0
vic_hist: 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
vic_pu_n: 453
vic_pu_vpc_sum: 7654535
vic_pu_hist: 80 54 36 38 49 54 56 60 26 0 0 0 0 0 0 0
pool_snaps: 1
pool_lines_sum: 204
pool_vpc_sum: 10436328
pool_cnt_mismatch: 0
pool_hist: 33 2 2 1 1 1 2 4 3 0 1 2 0 1 3 148
vic_pu_zero_n: 4
pool_zero_n: 0
runnerup_n: 453
runnerup_zero_n: 0
runnerup_vpc_hist: 51 41 23 39 43 46 62 86 62 0 0 0 0 0 0 0
dbg_gate_breaks: 0
dbg_gate_stall_max_ms: 0
dbg_gate_stall_ge10s: 0
dbg_sq_consumed: 681577
dbg_disp_dbs_max_ms: 9
dbg_disp_gap_max_ms: 3
dbg_admin_cmds: 24
dbg_admin_aborts: 0
dbg_chmodel_ahead_max_ms: 3475
dbg_chmodel_walk_max: 1100
dbg_rawgate_breaks: 68202427
dbg_rawgate_stall_max_ms: 1476
dbg_wqgate_breaks: 0
dbg_wq_inflight_max: 600
dbg_enq_drops: 0
dbg_sojourn_max_ms: 2973
dbg_sojourn_ge10s: 0
dbg_sojourn_ge20s: 0
dbg_firstvio_latched: 0
dbg_die_spread: ahead 4/4 max_ms 838 p2_ms 836 mean_ms 835 hot p0/c3/l0
dbg_resgate: calls 589 iters 100 iters_max 4 ms_total 151 ms_max 9
pu: p_open=8 p_active=8 gc_affinity=0
pu_gc_budget: nr_temps=1 dest_max=1 reserve=2 free_thres=2 open_dests=1,0
pu_residency: stale_ticks=4194304 (~7 pool generations at p_open=8) barrier_seals=0
pu_opens: 589
pu_route: calls 38332712 bound_hits 38332123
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
pu_seals_natural: 697
pu_seals_early: 0
pu_seals_safety: 0
pu_seals_stale: 0
pad_pgs: 0
forfeit_pgs: 0
dctag: w=24 pgs total 38332712 meta 30818 data 38301894
tag_hist: 0:32877 1:26051 2:4766 3:1 11:4783155 26:4783155 45:3393 70:4783158 76:4783150 163:4783140 172:4783118 185:405 206:4783156 208:4783155 255:32
seal_ntags_hist: 463 19 26 60 13 0 0 0 0
gcseal_ntags_hist: 0 3 27 49 37 0 0 0 0
seal_idle_hist: 581 0 0 0 0 0 0 0
gc_copy_src: host 5321659 gc 2332876
gc_affinity: mode 0 hit 0 fallback 0 parked 0
pu_policy: promote_pm 125 lambda_shift 2 evict_margin 2 promotions 45 demotions 38 handover_inherit_pgs 1334520
open_pus: 163:6145:8162 256:43615:0 70:32812:8228 172:51024:2 206:41204:8622 11:30307:8572 76:6484:8567 26:26113:4976
tag_tiers: 0:3:0:38300508 1:44:0:1 2:3:0:8151 3:0:0:38291324 11:8594:1:8573 26:12709:1:4977 45:3:0:8060 70:6845:1:8229 76:6417:1:8568 163:10818:1:8163 172:7936:1:3 185:5:0:8626 206:6074:1:8623 208:6096:0:8486 255:3:0:38333385
pool_now: 0 0 0 0 0 0 1 1 6 5 3 8 5 7 5 177
part 0 pu: open 8 parked 0 active 8 sealed 218 free 3 | tags_touched 9 pu_per_tag_x100 6544 max 94
part 0: free_lines 3 (min 0) victim 218 full 26 write_credits 38893
busy_ns ch0: 1168240235864
busy_ns ch1: 1168237908816
busy_ns ch2: 1168236656264
busy_ns ch3: 1168241908032
