# HackiOS-X6728

Native Darwin/XNU porting workspace for the **Infinix HOT 60i (X6728)**.

> Status: early research scaffold. This repository does **not** contain a bootable image.
> The initial GitHub Actions workflow only validates metadata and scripts.

## Target
- Device: Infinix HOT 60i, model X6728
- SoC family: MediaTek MT6769 (verify exact silicon/revision on-device)
- Architecture: ARM64
- Goal: native boot, initially RAM-only and non-destructive
- Build host: GitHub Actions

## Read-only device capture
The on-device collector is at `scripts/collect-x6728-live.sh`. After downloading it to the phone, run it as root with `su -c sh collect-x6728-live.sh`. It writes a local diagnostic folder only; it does not write to partitions. Review the output and redact identifiers before sharing.

## First milestone
Collect accurate hardware data from the running Android installation:
1. Export the live FDT/DTB.
2. Record memory banks and reserved-memory regions.
3. Identify GIC, timer, CPU MPIDRs, display panel and touch controller.
4. Document the bootloader chain and safe temporary boot capability.
5. Keep all Android partitions untouched.

## Architecture warning
HackiOS currently has a Qualcomm-oriented implementation. X6728 is MediaTek, so this is a new SoC/platform port, not a device profile that can simply be copied from a Snapdragon phone. UEFI, loader platform code, XNU platform support and peripheral drivers need separate adaptation and validation.

## Research findings
- [Public X6728 device-tree and kernel-source inventory](docs/REPOSITORY_RESEARCH.md)

## References
- HackiOS porting guide: https://hackiosx.dev/porting
- HackiOS XNU: https://github.com/oosexgang/hakios-xnu-kernel
- HackiOS UEFI: https://github.com/oosexgang/hakios-uefi
- Infinix open-source catalog: https://opensource.dev.infinixmobility.com/

## Safety and licensing
- Never commit proprietary firmware, modem blobs, keys, personal data or full partition dumps.
- Do not write to boot, vendor_boot, vbmeta, super, system, vendor, userdata or other phone partitions during research.
- Do not assume Qualcomm UEFI binaries, memory maps, DTBs or drivers work on MT6769.
- Review upstream licenses and pin source repositories to reviewed commit SHAs before integrating them.
