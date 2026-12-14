# MediaTek porting notes for X6728

## Baseline

The closest public Darwin/XNU reference found is HakiOS's experimental Infinix Hot 20 port (X6826B / MT6768). Its own porting guide is explicit that all physical addresses, memory reservations, framebuffer locations, UARTs, storage controllers, CPU ordering and peripheral wiring belong to that one phone and must be rediscovered for another phone.

X6728 is a separate board and is marketed as Helio G81 Ultimate / MT6769. The exact silicon stepping and kernel-family relationship remain to be verified from the official X6728 kernel source and its live DTB.

## Reuse boundary

Potentially reusable after license review:
- General XNU ARM64 boot architecture and generic GICv3/PSCI/timer code.
- The loader protocol and log/diagnostic design, after auditing assumptions.
- Generic APFS/rootfs and userland packaging logic.
- Driver design patterns, not device-specific register sequences.

Must be rewritten or revalidated for X6728:
- Early boot and exception-level assumptions.
- Physical memory map, reserved-memory, ramoops, framebuffer.
- GIC distributor/redistributor and interrupt routing.
- CPU MPIDR order, PSCI conduit and SMP bring-up.
- Clock, reset, power-domain, regulator and PMIC sequencing.
- eMMC controller instance, pinmux and DMA/PIO behavior.
- Display pipeline, panel timing, backlight and touch controller.
- Mali-G52 power/clock/MMU/job-slot setup.
- Wi-Fi/BT combo chip, firmware paths and transport.
- Watchdog and recovery/log persistence.

Never transplant constants or binaries from X6826B, the Qualcomm POCO target, a recovery image or a different X6728 board revision.

## Ordered bring-up gates

### Gate A — source truth
- Download Infinix's official `android15_kernel_MT6769` archive.
- Record archive checksum, kernel commit/version and toolchain.
- Extract the X6728 DTS/DTSI/DTBO sources, defconfig and driver sources.
- Compare them with the recovery trees and the live handset DTB.
- Resolve why the recovery BoardConfig uses `TARGET_BOARD_PLATFORM := mt6768` while the official catalog names the source package MT6769.

### Gate B — boot chain, read-only
- Inventory boot ROM, preloader, LK, ATF/TEE and Android boot image format.
- Verify whether the unlocked bootloader accepts a temporary boot image without writing a partition.
- Identify the actual boot header version, kernel compression/format, DTB placement and DTBO handling.
- Record AVB/vbmeta state and a tested return-to-Android path.
- Do not flash a loader yet.

### Gate C — hardware handoff
- Read the live FDT/DTB and overlays from the handset.
- Identify current EL, MMU/cache state, CPU topology/MPIDRs, CNTFRQ, GIC, PSCI and memory reservations.
- Find a reliable log channel (UART, ramoops/pstore, USB or retained RAM).
- Prove a harmless diagnostic payload can run and return to Android before XNU.

### Gate D — minimal XNU
- Build a minimal ARM64 XNU configuration with a platform layer specific to X6728.
- Implement memory map, interrupt controller, timer, CPU bring-up and panic/log output.
- Boot without mounting or writing internal storage.
- Require repeatable logs and a verified return path.

### Gate E — drivers and system
- Bring up read-only eMMC access, then a RAM root.
- Add display and touch independently.
- Add power, battery, thermal and connectivity only after stable early boot.
- Assemble the Darwin userland only after kernel milestones pass.

## Flashing policy

The first milestone is a **RAM-only test image**, if and only if the bootloader supports a non-persistent boot path. A recovery-flashable ZIP or raw partition image is a later deliverable and must not be generated from placeholders. Any eventual package must state its exact target partition, slot behavior, AVB requirements, rollback path and verified firmware build.

No partition-write commands belong in the research workflow.
