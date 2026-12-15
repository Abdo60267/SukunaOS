# System Architecture

## Supported base

The first source-built release tracks the stable **LFS 13.1 systemd** book and **BLFS 13.1**. The system is based on glibc, systemd, GCC/binutils, and the normal Linux userspace ABI. This prioritizes compatibility with mainstream Linux software over the smaller-but-less-compatible musl route.

The exact source versions and build instructions must be pinned to book releases, errata, security advisories, and a repository lockfile. Do not blindly upgrade random packages outside the tested dependency set.

## Layer model

| Layer | Selected technology | Responsibility |
|---|---|---|
| Firmware / boot | UEFI, GRUB2 initially | Boot selection and recovery entries |
| Kernel | Linux LTS track | Drivers, scheduling, memory, security primitives |
| Init and services | systemd | Boot, service supervision, logs, timers, device integration |
| C library | glibc | Linux userspace ABI and compatibility |
| Graphics | Mesa, Vulkan, Wayland | Rendering and display stack |
| Desktop | KDE Plasma 6, KWin | Full interactive desktop and compositor |
| Login | SDDM | Graphical user/session selection |
| Audio | PipeWire, WirePlumber | Audio, Bluetooth audio, screen capture routing |
| Network | NetworkManager, nftables/firewalld | Connectivity and host firewall |
| Apps | Native packages + Flatpak | System integration and isolated desktop applications |
| Recovery | Btrfs, Snapper, rescue image | Rollback and repair |

## Kernel channels

- **Default candidate:** maintained long-term-support kernel, certified against the release hardware matrix.
- **Current-stable channel:** newer stable kernel for recent hardware, promoted only after boot, suspend, GPU, networking, and storage tests.
- **Fallback:** known-good kernel retained in the boot menu for recovery.

The LFS book's kernel headers and the runtime kernel are separate concerns. Preserve the exact LFS build instructions for the toolchain, then test the selected runtime kernel against the finished userspace.

## CPU architectures

- x86_64: first supported architecture.
- ARM64: later port after bootloader, firmware, GPU, installer, and package availability are tested.
- 32-bit support: compatibility libraries only where there is a concrete use case, not a separate system target.

## Configuration boundaries

- `/usr`: distribution-managed files.
- `/etc`: administrator/user configuration, preserved across upgrades.
- `/var`: mutable state, logs, package database, caches.
- `/home`: user data, separately mountable.
- Secrets: never stored in source control or baked into ISO images.

## Compatibility principles

- Keep standard Linux filesystem hierarchy and common command-line conventions.
- Support XWayland for older X11 applications.
- Use standard XDG portals and desktop entry metadata.
- Do not patch upstream software unless the patch is documented, reviewable, and maintained.
- Prefer upstream projects over custom forks for low-level system components.
