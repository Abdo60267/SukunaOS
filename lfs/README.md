# SukunaOS Shrine LFS

A minimal, usable Linux system built with Linux From Scratch (LFS) and Beyond Linux From Scratch (BLFS). This is a separate experimental build profile; it does not replace the existing Ubuntu-based live-build.

## Goals
- x86_64 first; BIOS/UEFI boot.
- LFS toolchain and glibc base for broad Linux compatibility.
- Minimal boot: Linux kernel + systemd (service selection kept small).
- Real graphical desktop on Wayland: greetd + tuigreet, seatd, Sway, Waybar, foot, wofi, Thunar.
- Audio via PipeWire; networking via NetworkManager.
- Developer mode can grant temporary root through polkit/sudo, with explicit authentication.

## Important
This repository contains build scaffolding and configuration, not a finished ISO. LFS is a manual, version-sensitive book. Follow the current LFS book in order, then BLFS for the graphical stack. Never run the scripts against your host root filesystem.

## Build outline
1. Use a clean x86_64 Linux build host or disposable VM.
2. Read the current LFS book: https://www.linuxfromscratch.org/lfs/
3. Create the LFS partition and user exactly as the book specifies.
4. Build the LFS toolchain and base system in book order.
5. Apply `config/kernel.shrine.fragment` to a kernel configuration.
6. Follow `docs/desktop-stack.md` to build/install the BLFS desktop stack.
7. Install files from `rootfs/` into the target LFS root, review every unit, then build an initramfs/bootloader as documented by LFS.
8. Test in QEMU before touching physical disks.

## Resource targets (aspirational, measure before claiming)
- Idle RAM: target < 250 MiB with graphical session, hardware-dependent.
- Boot time: target < 10 seconds in a VM, not guaranteed.
- ISO size: measured only after a reproducible image pipeline exists.

## Safety
The root toggle is a developer convenience, not a security boundary. It uses polkit authorization and does not enable passwordless root. Do not expose debug shells or SSH root login in release images.
