# X6728 hardware inventory

All TBD values must be measured on the target phone. Do not copy addresses from another device.

| Subsystem | Current lead | Required evidence | Status |
|---|---|---|---|
| SoC | MT6769 family | live compatible strings / official kernel source | verify |
| CPU | ARM64 | /proc/cpuinfo, CPU DT nodes, MPIDR | TBD |
| RAM | device-specific | /memory and /reserved-memory in live FDT | TBD |
| Interrupt controller | unconfirmed | DT compatible and reg properties | TBD |
| Timer | ARM architectural timer expected | DT interrupts and counter frequency | TBD |
| Storage | eMMC reference | live DT and kernel logs | verify |
| Display | panel-specific | panel compatible, DSI nodes, framebuffer | TBD |
| Touch | unknown controller | input devices and DT bus nodes | TBD |
| GPU | Mali family reference | GPU compatible, clocks, power domains | verify |
| Wi-Fi | unknown module | driver, firmware name and bus | TBD |
| Audio | MediaTek audio stack | ASoC/AFE nodes and codec | TBD |
| Boot chain | MediaTek-specific | boot logs, firmware stages, fastboot behavior | TBD |

## Capture files
- x6728-live.dtb — keep private until reviewed.
- getprop.txt — redact serials, IMEI, MAC addresses and account identifiers.
- cpuinfo.txt
- meminfo.txt
- cmdline.txt
- mounts.txt
- input-devices.txt
- dmesg.txt — review/redact before sharing.

Do not publish full dumps or firmware images without checking for identifiers and proprietary data.
