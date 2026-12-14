#!/usr/bin/env bash
set -euo pipefail

OUT="${1:-x6728-capture}"
mkdir -p "$OUT"

command -v adb >/dev/null || { echo "adb is required" >&2; exit 1; }
adb get-state >/dev/null

adb shell getprop > "$OUT/getprop.txt"
adb shell uname -a > "$OUT/uname.txt"
adb shell cat /proc/cpuinfo > "$OUT/cpuinfo.txt"
adb shell cat /proc/meminfo > "$OUT/meminfo.txt"
adb shell cat /proc/cmdline > "$OUT/cmdline.txt"
adb shell cat /proc/mounts > "$OUT/mounts.txt"
adb shell cat /proc/interrupts > "$OUT/interrupts.txt"
adb shell cat /proc/iomem > "$OUT/iomem.txt" 2>/dev/null || true
adb shell cat /proc/bus/input/devices > "$OUT/input-devices.txt" 2>/dev/null || true
adb shell dmesg > "$OUT/dmesg.txt" 2>/dev/null || true

# Read-only export of live FDT when exposed by the kernel.
if adb shell su -c 'test -r /sys/firmware/fdt' >/dev/null 2>&1; then
  adb exec-out su -c 'cat /sys/firmware/fdt' > "$OUT/x6728-live.dtb"
elif adb shell 'test -r /sys/firmware/fdt' >/dev/null 2>&1; then
  adb exec-out 'cat /sys/firmware/fdt' > "$OUT/x6728-live.dtb"
else
  echo "Live FDT unavailable at /sys/firmware/fdt; obtain DTB from a trusted stock image." | tee "$OUT/DTB-MISSING.txt"
fi

cat <<'MSG'
Capture complete.
Before sharing, redact serial numbers, IMEI, MAC addresses, Wi-Fi identifiers,
account identifiers and other personal information. Do not publish firmware blobs.
MSG
