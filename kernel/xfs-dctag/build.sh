#!/bin/bash
# Build the dctag xfs.ko from the work tree against the running kernel.
# The running kernel's BTF rejects vendored-tree modules (validate -22),
# so a stripped twin xfs-nobtf.ko is produced for insmod.
set -euo pipefail

# Under sudo, $HOME is /root; resolve the invoking user's home instead.
_invoking_home() {
	local u h
	u=${SUDO_USER:-$(id -un)}
	h=$(getent passwd "$u" | cut -d: -f6)
	echo "${h:-$HOME}"
}
TREE=${TREE:-$(_invoking_home)/linux-src/linux-6.14-dctag/fs/xfs}

make -C /lib/modules/"$(uname -r)"/build M="$TREE" modules -j"$(nproc)"
objcopy --remove-section .BTF --remove-section .BTF.ext \
	"$TREE/xfs.ko" "$TREE/xfs-nobtf.ko"
echo "built: $TREE/xfs-nobtf.ko (insmod this one)"
modinfo "$TREE/xfs-nobtf.ko" | grep -E "vermagic|srcversion"
