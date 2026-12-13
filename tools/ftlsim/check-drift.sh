#!/bin/bash
# shim/nvmev.h carries verbatim copies of the three interface structs the FTL
# takes from the real nvmev.h (which cannot be included here: it pulls in
# linux/pci.h, linux/msi.h and asm/apic.h for the virtual-PCI plumbing).
# A silent change in kernel/nvmevirt-dctag/ would leave the harness
# compiling against a stale
# layout, so compare them field by field on every build.
set -u
SRC=${SRC:-../../kernel/nvmevirt-dctag}
REAL="$SRC/nvmev.h"
SHIM=shim/nvmev.h
rc=0

extract() { # $1=file $2=struct name -- body only, comments and blank lines dropped
	awk -v n="$2" '
		$0 ~ "^struct " n " \\{" { inb = 1 }
		inb { print }
		inb && /^};/ { exit }
	' "$1" | sed -E 's://.*::; s:/\*.*\*/::; s/[[:space:]]+/ /g; s/^ //; s/ $//' | grep -v '^$'
}

for s in nvmev_ns nvmev_request nvmev_result nvmev_dbg_die_spread; do
	a=$(extract "$REAL" "$s"); b=$(extract "$SHIM" "$s")
	if [ -z "$a" ]; then echo "DRIFT: struct $s not found in $REAL"; rc=1; continue; fi
	if [ -z "$b" ]; then echo "DRIFT: struct $s not found in $SHIM"; rc=1; continue; fi
	if [ "$a" != "$b" ]; then
		echo "DRIFT: struct $s differs"; diff <(echo "$a") <(echo "$b") | sed 's/^/    /'; rc=1
	fi
done

# The dctag tag block (externs + three inline key/tag helpers + DCTAG defines)
# is a verbatim copy as well; a strip-formula change there must not pass.
for fn in nvmev_dctag_key_lba nvmev_dctag_key_pg nvmev_dctag_tag; do
	a=$(awk -v n="$fn" '$0 ~ "uint(32|64)_t "n"\\(" {inb=1} inb {print} inb && /^}/ {exit}' "$REAL" | sed -E 's:[[:space:]]+: :g')
	b=$(awk -v n="$fn" '$0 ~ "uint(32|64)_t "n"\\(" {inb=1} inb {print} inb && /^}/ {exit}' "$SHIM" | sed -E 's:[[:space:]]+: :g')
	[ -n "$a" ] && [ "$a" = "$b" ] || { echo "DRIFT: inline $fn differs or missing"; rc=1; }
done
for m in 'DCTAG_TAG_BITS' 'DCTAG_HASH_BASE'; do
	k=$(grep -F "#define $m " "$REAL" | head -1 | sed -E 's/[[:space:]]+/ /g')
	h=$(grep -F "#define $m " "$SHIM" | head -1 | sed -E 's/[[:space:]]+/ /g')
	[ "$k" = "$h" ] || { echo "DRIFT: '#define $m' differs"; rc=1; }
done

# The size helpers are copied too and are easy to get wrong (KB(k) is a shift,
# not a multiply, and NS_PER_SEC is function-like).
for m in 'KB(k)' 'MB(m)' 'GB(g)' 'PAGE_OFFSET_MASK'; do
	k=$(grep -F "#define $m" "$REAL" | head -1 | sed -E 's/[[:space:]]+/ /g')
	h=$(grep -F "#define $m" "$SHIM" | head -1 | sed -E 's/[[:space:]]+/ /g')
	[ "$k" = "$h" ] || { echo "DRIFT: '#define $m' differs"; echo "    kernel: $k"; echo "    shim  : $h"; rc=1; }
done

[ $rc -eq 0 ] && echo "check-drift: OK (4 structs + 4 macros + dctag tag block match $REAL)"
exit $rc
