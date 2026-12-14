#!/usr/bin/env python3
import pathlib
import tomllib

path = pathlib.Path("device/x6728/device.toml")
data = tomllib.loads(path.read_text(encoding="utf-8"))
assert data["device"]["model"] == "X6728"
assert data["device"]["architecture"] == "arm64"
assert data["device"]["boot_target"] == "native"
assert data["boot"]["persistent_flash_allowed"] is False
print("X6728 metadata valid; this does not validate hardware support or produce a boot image.")
