# Build status and boundaries

## Current build target

The first automated build is a **reference ARM64 XNU kernel build** using the public
[oosexgang/xnu-kernel-mtk-helio](https://github.com/oosexgang/xnu-kernel-mtk-helio)
project at pinned commit
`fa0e15fe6a991a0ec28157a934103c65b8f86038`.

The workflow first runs that project's host-side checks, assembles its pinned XNU
source, prepares its documented toolchain, and compiles its reference kernel.

## Important: this is not an X6728 image

The upstream MediaTek project currently documents a working device package for
Infinix Hot 20 / MT6768. Its shared SoC table is named `mt6768` and its addresses
come from that reference phone's Device Tree. The upstream project explicitly
says MT6768 is the only SoC layer currently present. Although public device
specifications associate HOT 60i with the MT6769 family, this does not prove that
the MT6768 register map, LK handoff, reserved-memory map, panel, or boot chain
matches X6728.

Therefore the reference kernel artifact is diagnostic/build-baseline output only.
It must **not** be renamed, packed as an X6728 boot image, or flashed to the phone.

## X6728 port gates

An X6728-specific build remains blocked until all of these are measured or
verified from public vendor source plus a fresh read-only capture from the actual
device:

1. Exact SoC compatible strings and complete live DTB/DTBO identity.
2. LK handoff protocol, boot image header/version, load address and entry state.
3. GIC distributor/redistributor, PSCI method, CPU topology and MPIDR layout.
4. RAM banks, reserved-memory, ramoops, framebuffer and safe scratch regions.
5. Storage controller and whether LK leaves eMMC initialized in a usable state.
6. Display/OVL and touch controller identity, buses, reset/power sequence.
7. A verified recovery route independent of the partition under test.

No X6728 register address, memory address, partition size, or device driver is
copied from the MT6768 reference phone by assumption.

## Flashing policy

All current workflows are build/test-only. They do not run ADB, Fastboot, mtkclient,
or any partition-writing command. No installable or flashable image is published
until a device-specific loader and kernel pass static checks and a documented
RAM-only boot test with a verified recovery path.
