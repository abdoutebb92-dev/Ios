# Roadmap

## M0 — repository and CI scaffold
- [x] Device-specific repository layout
- [x] CI metadata and shell validation
- [ ] Capture live hardware inventory

## M1 — MediaTek boot feasibility
- [ ] Map the actual X6728 boot chain
- [ ] Determine UEFI feasibility and firmware interfaces
- [ ] Produce a non-persistent EFI test

## M2 — XNU early boot
- [ ] ARM64 platform configuration
- [ ] Memory map and reserved regions
- [ ] GIC, timer and SMP
- [ ] Reliable serial/USB logs

## M3 — minimal RAM root
- [ ] RAM-backed root filesystem
- [ ] Basic console
- [ ] Storage investigation

## M4 — display and input
- [ ] Panel and framebuffer
- [ ] Touchscreen
- [ ] Power and battery

## M5 — Darwin userland
- [ ] ABI and userland compatibility
- [ ] launchd
- [ ] SpringBoard
