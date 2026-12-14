# Boot chain investigation

Target chain under investigation:

MediaTek Android bootloader stages
  -> temporary/non-persistent test entry
  -> device UEFI implementation (not yet ported)
  -> HackiOS EFI loader adapted for MT6769
  -> XNU ARM64 kernel
  -> RAM-backed root filesystem
  -> Darwin launchd

This is a target architecture, not a claim that X6728 already supports UEFI.

## Safety
- Prefer fastboot boot only after confirming support and validating the image.
- Never flash a guessed vendor_boot, boot, vbmeta or recovery image.
- Preserve stock images and verify hashes before future experiments.
- First EFI tests must not modify persistent storage.
