# Release Engineering and Quality Gates

## Reproducible source build

Every build should record:
- LFS/BLFS book version and errata date.
- Source URL, exact version, cryptographic checksum, and signature status.
- Patch list with rationale.
- Compiler/toolchain versions and build flags.
- Build host/container image identifier.
- Full build logs and package manifest.
- Resulting ISO checksum and signing metadata.

## CI pipeline

1. Validate manifests and configuration syntax.
2. Build base system in a disposable builder.
3. Run package and filesystem audits.
4. Build desktop and installer layers.
5. Generate an ISO and verify its checksum.
6. Boot in QEMU using UEFI.
7. Run installation, first boot, network, audio, display, package, update, and rollback smoke tests.
8. Publish artifacts only after all required gates pass.

## Test categories

- Build reproducibility and dependency resolution.
- Boot and shutdown reliability.
- Installer safety, partitioning, encryption, and recovery.
- Login, Wayland, XWayland, multi-monitor, and accessibility.
- Networking, audio, Bluetooth, printing, and removable storage.
- Updates, interrupted transactions, rollback, and upgrade.
- Gaming graphics and Vulkan tests.
- Security checks: package signatures, privilege boundaries, firewall defaults, and sandbox permissions.

## Release status labels

- experimental: internal engineering only.
- alpha: feature incomplete, data-loss risk possible, use VMs or spare devices.
- beta: feature complete for target, hardware testing ongoing.
- release candidate: frozen feature set and full regression testing.
- stable: support policy, signed artifacts, installer, rollback, and security process all in place.

Never use “stable” as a synonym for “it booted once.”
