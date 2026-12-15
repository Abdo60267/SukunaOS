# Installer and Hardware Support

## Installer principles

The installer is a first-class product, not a shell script with a wallpaper. It should provide:
- Language, keyboard, time zone, and accessibility selection.
- Live hardware inventory and a network check.
- Guided and manual partitioning.
- Clear disk model, capacity, partitions, and irreversible action summary.
- Optional LUKS2 encryption with recovery-key guidance.
- Btrfs or ext4 filesystem selection.
- Bootloader and Secure Boot status explanation.
- User creation and password-strength feedback.
- Edition selection: Workstation, Gaming, Developer.
- Installation progress with readable logs.
- Post-install validation and a rescue option.

Every destructive disk operation requires a final explicit confirmation. The installer must never choose a disk based only on device enumeration order.

## Hardware matrix

First release targets:
- x86_64 UEFI desktops and laptops.
- AMD and Intel integrated graphics.
- AMD discrete graphics with Mesa RADV.
- Intel discrete/integrated graphics with Mesa ANV.
- NVIDIA as a separately tested driver path.
- NVMe and SATA storage.
- Common Intel/Realtek Wi-Fi adapters, tested by exact chipset.
- USB audio, HDA, Bluetooth, webcams, and common controllers.

Hardware compatibility is published as tested, partially tested, or unsupported. Do not imply that all Wi-Fi or NVIDIA devices work merely because a driver package exists.

## Virtual machine validation

Use QEMU/KVM first:
- UEFI and legacy boot where supported.
- VirtIO disk, network, and GPU.
- 2-core/4-GiB low profile, 4-core/8-GiB normal profile, and 8-core/16-GiB developer profile.
- Install, reboot, update, rollback, suspend/resume where supported, and uninstall tests.

## Physical validation

Before declaring a release, test at least one AMD and one Intel machine, plus an NVIDIA machine if the NVIDIA path is advertised. Record exact CPU, GPU, firmware, storage, network chipset, kernel, and driver versions.
