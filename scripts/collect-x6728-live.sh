#!/system/bin/sh
# Read-only X6728 hardware inventory. Run as root from Android/Termux:
#   su -c sh collect-x6728-live.sh
# Writes only to /sdcard/Download/x6728-readonly-capture (or $1).
# Does not flash, remount, change boot slots, or write to block devices.
set -eu

OUT="${1:-/sdcard/Download/x6728-readonly-capture}"
mkdir -p "$OUT"

safe_props() {
  getprop | grep -E '^\\[(ro\\.product\\.(model|device|board|manufacturer|brand)|ro\\.board\\.platform|ro\\.hardware|ro\\.boot\\.(hardware|bootloader|slot_suffix|slot)|ro\\.build\\.version\\.(release|sdk)|ro\\.soc\\.(model|manufacturer)|ro\\.mediatek\\.platform|ro\\.vendor\\.mediatek\\.platform)\\]:' || true
}

safe_props > "$OUT/selected-properties.txt" 2>/dev/null || true
uname -a > "$OUT/uname.txt" 2>/dev/null || true
cat /proc/cmdline > "$OUT/cmdline.txt" 2>/dev/null || true
cat /proc/bootconfig > "$OUT/bootconfig.txt" 2>/dev/null || true
cat /proc/cpuinfo > "$OUT/cpuinfo.txt" 2>/dev/null || true
cat /proc/meminfo > "$OUT/meminfo.txt" 2>/dev/null || true
cat /proc/interrupts > "$OUT/interrupts.txt" 2>/dev/null || true
cat /proc/iomem > "$OUT/iomem.txt" 2>/dev/null || true
cat /proc/mounts > "$OUT/mounts.txt" 2>/dev/null || true
cat /proc/bus/input/devices > "$OUT/input-devices.txt" 2>/dev/null || true

{
  echo "=== CPU topology ==="
  for f in /sys/devices/system/cpu/present /sys/devices/system/cpu/possible /sys/devices/system/cpu/online; do
    [ -r "$f" ] && { echo "--- $f"; cat "$f"; }
  done
  for d in /sys/devices/system/cpu/cpu[0-9]*; do
    [ -d "$d" ] || continue
    echo "--- $d"
    for f in topology/cluster_id topology/core_id topology/physical_package_id regs/identification/midr_el1 cpufreq/cpuinfo_max_freq; do
      [ -r "$d/$f" ] && { printf '%s=' "$f"; cat "$d/$f"; }
    done
  done
} > "$OUT/cpu-topology.txt" 2>/dev/null || true

{
  echo "=== Device tree model and compatibility ==="
  for f in /proc/device-tree/model /proc/device-tree/compatible /sys/firmware/devicetree/base/model /sys/firmware/devicetree/base/compatible; do
    [ -r "$f" ] || continue
    echo "--- $f"
    tr '\000' '\n' < "$f"
  done
  echo "=== Device tree node inventory ==="
  find /proc/device-tree /sys/firmware/devicetree/base -maxdepth 5 -type d 2>/dev/null | \
    grep -Ei 'cpu|memory|reserved|gic|timer|psci|uart|serial|mmc|msdc|ufs|gpu|mali|mfg|dsi|display|panel|touch|spi|i2c|pinctrl|pmic|watchdog|pstore|ramoops' | head -1000
} > "$OUT/device-tree-inventory.txt" 2>/dev/null || true

# The flattened live FDT is the most useful input. This is a read-only copy.
if [ -r /sys/firmware/fdt ]; then
  cat /sys/firmware/fdt > "$OUT/x6728-live.dtb"
elif [ -r /sys/firmware/devicetree/base/compatible ]; then
  echo "Flattened FDT unavailable; filesystem DT nodes were inventoried." > "$OUT/DTB-MISSING.txt"
else
  echo "Live device tree is not exposed by this kernel." > "$OUT/DTB-MISSING.txt"
fi

{
  echo "=== Block-device names and sizes (no contents read) ==="
  for d in /dev/block/by-name /dev/block/bootdevice/by-name; do
    [ -d "$d" ] || continue
    ls -l "$d"
  done
  echo "=== Slot metadata ==="
  getprop ro.boot.slot_suffix 2>/dev/null || true
  getprop ro.boot.slot 2>/dev/null || true
} > "$OUT/partition-inventory.txt" 2>/dev/null || true

{
  echo "Read-only X6728 capture"
  date 2>/dev/null || true
  echo "Output: $OUT"
  echo "No block device was opened for writing."
  echo "Review all files before sharing. DTB may contain device-specific identifiers."
} > "$OUT/README.txt"

echo "Capture complete: $OUT"
