# X6728 porting plan

## Phase 0 — establish facts
- [ ] Confirm exact SoC ID/revision from live device tree and properties.
- [ ] Capture /sys/firmware/fdt from the running Android kernel.
- [ ] Decode DTB and preserve the original privately.
- [ ] Record RAM banks and reserved-memory regions.
- [ ] Identify GIC version and distributor/redistributor addresses.
- [ ] Identify architectural timer interrupt and frequency.
- [ ] Record CPU MPIDRs and enabled cores.
- [ ] Identify bootloader stages and available safe temporary boot path.

## Phase 1 — boot-chain feasibility
X6728 needs a MediaTek-specific UEFI platform implementation. Investigate the existing MediaTek LK/preloader/TEE chain and firmware interfaces. Do not reuse Qualcomm XBL assumptions or memory addresses.

Deliverable: a documented chain that can start a harmless EFI application without changing persistent partitions.

## Phase 2 — XNU early platform bring-up
- Establish an ARM64 XNU build baseline.
- Add platform description and exception/vector setup.
- Implement/adapt interrupt controller, timer, SMP and memory-map support.
- Add serial/USB logging before graphical output.
- First success criterion: stable early XNU boot with logs and no memory-map overlap.

## Phase 3 — storage and display
- Determine eMMC controller and safe read-only access strategy.
- Initially load a small test ramdisk entirely into RAM.
- Identify panel, DSI controller, framebuffer format and backlight.
- Identify touch controller and input protocol.

## Phase 4 — Darwin userland
Only after stable kernel, memory, storage and display:
- Select a compatible arm64 Darwin/iOS userland target.
- Validate ABI, kernel interfaces, launchd and required driver replacements.
- Build a reproducible RAM-backed image pipeline.

## Phase 5 — drivers
Prioritize serial/USB logging, display, touch, storage, power/battery, Wi-Fi, audio and GPU.
Mali is not Adreno: the existing HackiOS Adreno/Mesa path cannot be assumed to work.

## Acceptance gates
1. Hardware inventory reviewed.
2. EFI test works without flashing.
3. XNU prints early boot logs.
4. Timer and interrupts work reliably.
5. RAM-backed root filesystem mounts.
6. Display and touch work.
7. Darwin userland reaches launchd, then SpringBoard.

A successful CI job does not prove hardware support or bootability.
