# SukunaOS — Shrine LFS Edition

The flagship, source-built SukunaOS profile. This branch is a new implementation track and does **not** replace the existing Ubuntu-based live-build or its default branch.

The goal is a complete workstation and gaming operating system with a distinctive Sukuna identity, broad Linux compatibility, a polished graphical desktop, strong recovery, and a maintainable update process.

## Product direction

- **Base:** Linux From Scratch 13.1, systemd edition, with Beyond Linux From Scratch 13.1.
- **C library:** glibc for broad compatibility with mainstream Linux software.
- **Init/service manager:** systemd.
- **Kernel:** Linux 6.18 LTS candidate for the first supported release; keep the LFS 13.1 book kernel available as the known-good bootstrap option. A current stable kernel can be offered in the testing channel after validation.
- **Desktop:** KDE Plasma 6 on Wayland, KWin compositor, SDDM login, XWayland for legacy apps.
- **Identity:** custom SukunaOS theme, color scheme, wallpapers, sound scheme, boot artwork, Shrine Control Center, and first-run experience.
- **Storage:** Btrfs by default, optional LUKS2 encryption, snapshots and rollback.
- **Apps:** Flatpak for desktop apps; a signed system-package and update workflow called Ritual is specified in `docs/update-and-packaging.md`.
- **Target:** x86_64 UEFI first; legacy BIOS and ARM64 are later validation targets.

## Repository map

- `docs/`: product, architecture, security, recovery, install, gaming, and release plans.
- `lfs/`: pinned source-build profile and build order.
- `config/`: kernel configuration fragment and system profiles.
- `rootfs/`: configuration files to install into the target root.
- `scripts/`: safe host checks and validation helpers.
- `apps/`: original Shrine user-interface applications.

## Current status

This branch contains architecture, build configuration, and initial system integration files. It is **not yet a finished distribution or bootable ISO**. The next engineering milestones are the reproducible LFS base build, Plasma integration, installer, package/update tooling, hardware testing, and release-image pipeline.

## Build safety

1. Use a disposable x86_64 Linux VM or dedicated build machine.
2. Follow the exact LFS 13.1 systemd book and its current errata/security advisories.
3. Follow BLFS 13.1 for the graphical, networking, audio, and application stack.
4. Keep source archives, checksums, patches, package manifests, and build logs.
5. Never run install steps against the host root filesystem.
6. Boot and test the image in QEMU before using physical hardware.

Official references:
- LFS: https://www.linuxfromscratch.org/lfs/
- BLFS: https://www.linuxfromscratch.org/blfs/
- LFS stable book: https://www.linuxfromscratch.org/lfs/downloads/stable-systemd/
- BLFS stable book: https://www.linuxfromscratch.org/blfs/view/stable-systemd/

## Non-negotiable quality rules

- No claims about boot time, RAM use, ISO size, or hardware compatibility without measurements.
- No unsigned system updates.
- No passwordless root or root desktop session.
- No destructive installer action without an explicit confirmation and a clear disk summary.
- No release without a tested recovery path and upgrade/rollback tests.
