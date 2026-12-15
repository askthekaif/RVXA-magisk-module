#!/system/bin/sh
MODDIR="$(dirname "$(readlink -f "$0")")"
export MODDIR
. "$MODDIR/utils.sh"

# The system-app recovery hook is one-shot. Remove it before post-fs-data runs
# again during KernelSU's emulated soft reboot.
rm -f "/data/adb/post-fs-data.d/$PKG_NAME-uninstall.sh"

umount_all
