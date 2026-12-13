#!/bin/bash
# 1 Hz sampler of the device's cumulative counters.  It records counters only;
# every judgement cuts this trajectory at a declared host-write point.
out=$1
echo -e "t_ms\thost_wr_pgs\tgc_wr_pgs\tgc_rd_pgs\tgc_execs\tgc_erases\tdsm_trim_pgs\twaf_x1000\tused_pages\ttag_hist" > "$out"
g() { sed -n "s/^$1: //p" <<<"$2"; }
while :; do
	f=$(cat /proc/nvmev/ftl 2>/dev/null) || break
	c=$(cat /proc/nvmev/capadv 2>/dev/null) || c=""
	printf "%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\t%s\n" \
		"$(date +%s%3N)" \
		"$(g host_wr_pgs "$f")" "$(g gc_wr_pgs "$f")" "$(g gc_rd_pgs "$f")" \
		"$(g gc_execs "$f")" "$(g gc_erases "$f")" "$(g dsm_trim_pgs "$f")" \
		"$(g waf_x1000 "$f")" \
		"$(sed -n 's/^used_pages //p' <<<"$c")" \
		"$(g tag_hist "$f")" >> "$out"
	sleep 1
done
