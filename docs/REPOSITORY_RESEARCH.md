# Public repository and source research — X6728

Research date: 2026-12-14

This is a source inventory for a native Darwin/XNU experiment. It is not evidence that any referenced tree is a working XNU port for X6728.

## Findings

### 1. Exact-model Android device trees exist

- OrangeFox tree: https://github.com/Andrikurn/fox_device_infinix_X6728 (branch `fox_14.1`).
  - Its README identifies the device as Infinix HOT 60i (X6728), Helio G81 Ultimate / MT6769 family, Mali-G52 MC2, and documents a recovery build.
  - This is a recovery tree, not an XNU or UEFI port.
- TWRP/PBRP tree: https://github.com/XTENSEI/twrp_device_infinix_X6728 (branch `pbrp-12.1`).
  - Includes `BoardConfig.mk`, product makefiles, recovery init and prebuilt DTB.
  - The BoardConfig identifies ARM64, uses `TARGET_BOARD_PLATFORM := mt6768`, boot header v4, page size 4096, a prebuilt DTB and separate DTBO.
  - These are Android recovery packaging values. They must not be treated as XNU physical addresses or as proof that a UEFI implementation exists.
- The separate LineageOS workflow in this account references these candidate repositories and branches, but a fresh public GitHub repository search and direct content fetch did not verify those repositories as currently accessible. Treat them as unverified until their clone URLs and refs succeed:
  - `Andrikurn/android_device_infinix_X6728` — `lineage-23.2`
  - `Andrikurn/android_vendor_infinix_X6728` — `lineage-23.2`
  - `Andrikurn/android_device_infinix_X6728-kernel` — `sixteen`
  - It also references LineageOS MediaTek hardware/sepolicy and a MediaTek IMS vendor tree.
  - Workflow references are leads to verify against the live repository heads; pin exact commit SHAs before importing anything.

### 2. Official Infinix kernel source

Infinix's official open-source portal lists `android15_kernel_MT6769` for the HOT 60i:
https://opensource.dev.infinixmobility.com/

This is the highest-priority kernel source for extracting the real SoC DTS, board DTS, defconfig, clocks, interrupts, regulators, storage, display, touch, GPU and peripheral descriptions. The downloaded source archive and its commit/version must be recorded before using it.

### 3. Related HakiOS / MediaTek work

- Common XNU port: https://github.com/oosexgang/hakios-xnu-kernel
- Experimental Infinix Hot 20 / MT6768 device port: https://github.com/Scion-Project/hakios-mt6768
- The MT6768 port documents a MediaTek-specific loader and XNU drivers for eMMC, Mali-G52, touchscreen, keys and connectivity.
- It targets **Infinix Hot 20 (X6826B, MT6768 / Helio G85)**, not HOT 60i X6728. It is a design/code reference only. Its documented run procedure writes a boot image to `boot_a` and creates a separate system partition; neither operation will be copied into this project. Do not reuse its DTB, memory map, interrupt numbers, GPIOs, panel/touch configuration, firmware, boot image, partition operations or flashing scripts on X6728.
- HakiOS's primary phone port is Qualcomm-based; its own documentation says another device needs its own device tree, UEFI/loader platform, drivers and firmware.

## Important platform ambiguity to resolve

Public product naming calls the X6728 SoC Helio G81 Ultimate / MT6769. The available recovery BoardConfig labels the Android board platform `mt6768`, while Infinix's official source catalog names the kernel package `MT6769`. These labels may describe vendor kernel-family compatibility rather than the exact silicon stepping. Resolve this using the official kernel archive, the live X6728 FDT/DTB and SoC ID registers. Do not choose an XNU SoC layer from the marketing name alone.

## What this means for the port

The Android device/recovery trees are valuable sources for hardware descriptions and partition/build conventions. They are not bootable Darwin device trees. The XNU port still needs:
1. Exact live DTB/FDT and overlay set from this handset.
2. Verified boot-chain stages and a safe temporary boot path (if supported).
3. MediaTek early platform support: exception level, MMU/cache state, CPU topology, GIC, architectural timer, PSCI/SMP and UART/USB logging.
4. XNU platform adaptation and loader/UEFI or a verified direct handoff.
5. Storage and RAM-root support before any writable filesystem.
6. Display, touch, power and other drivers, each validated separately.

## Safety gates

- No flashable image is produced until the loader, XNU handoff, memory map and boot recovery path are validated.
- First device tests must be RAM-only/non-persistent where the bootloader supports it.
- Do not write `boot`, `vendor_boot`, `vbmeta`, `super`, `system`, `vendor`, `userdata` or GPT during research.
- Never transplant a prebuilt DTB or partition offsets from another model or from a recovery tree.
- Keep proprietary firmware, keys, identifiers and full partition dumps out of the public repository.
- Preserve upstream licenses and pin every imported source to a reviewed commit SHA.

## Current status

- [x] Confirmed user-provided model X6728, 6 GB RAM, 128 GB storage, Android 15 and unlocked bootloader.
- [x] Found exact-model Android recovery/device-tree repositories.
- [x] Found official HOT 60i Android 15 kernel-source listing.
- [x] Found a related but non-identical MediaTek HakiOS port.
- [ ] Download and inspect the official MT6769 kernel archive.
- [ ] Resolve the LineageOS workflow's currently unverified Andrikurn repository URLs.
- [ ] Verify LineageOS device/vendor/kernel repositories and pin revisions.
- [ ] Obtain and inspect X6728's live DTB/DTBO and boot-chain evidence.
- [ ] Build a non-destructive loader/EFI proof.
- [ ] Port and boot XNU on X6728.
- [ ] Produce a flashable package only after all safety gates pass.
