# Shrine LFS Build Order

This is an integration checklist around the official LFS/BLFS books. It is not a replacement for their package-by-package instructions.

## Stage 0 — Build environment
- Disposable x86_64 Linux host or VM.
- Meet the current LFS host requirements.
- Reserve substantial free disk space for source archives, temporary build trees, package staging, and ISO output.
- Capture host metadata and build logs.

## Stage 1 — LFS 13.1 systemd base
- Prepare the LFS partition and user exactly as the book specifies.
- Build temporary toolchain in the prescribed order.
- Build final toolchain and core userspace.
- Install systemd, glibc, core utilities, networking foundations, and required base packages.
- Run required tests; record known failures rather than silently suppressing them.
- Install kernel headers and runtime kernel according to the selected validated track.
- Install GRUB and produce a bootable text-mode base.

## Stage 2 — Hardware and service foundation
- linux-firmware, udev/systemd device handling, NetworkManager.
- Mesa and Vulkan loader.
- PipeWire/WirePlumber, BlueZ.
- Btrfs tools, cryptsetup, Snapper.
- polkit, firewalld/nftables, XDG portals.

## Stage 3 — Graphical platform (BLFS 13.1)
- Wayland, XWayland, Qt 6, KDE Frameworks 6.
- KWin, Plasma Shell, Plasma desktop components.
- SDDM.
- Dolphin, Konsole, Kate, Ark, Spectacle.
- KDE portal backend and session integration.

Follow the stable BLFS book and errata. Do not build from the development book for a release image.

## Stage 4 — SukunaOS integration
- Apply system defaults and theme.
- Add first-party Shrine Welcome and Control Center.
- Integrate Ritual Store only when package signature verification and transaction handling are implemented.
- Add edition profiles and optional packages.

## Stage 5 — Installer and image
- Build installer and rescue environment.
- Generate UEFI bootable ISO.
- Test install, disk encryption, update, snapshot, rollback, and rescue in QEMU.
- Test physical hardware before publishing.

## Stage 6 — Release candidate
- Freeze source lock data.
- Rebuild from a clean environment.
- Compare manifests and artifact hashes.
- Sign release artifacts offline.
- Publish known issues, supported hardware, update policy, and recovery instructions.
