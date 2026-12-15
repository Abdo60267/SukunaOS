# 🔴 SukunaOS — Malevolent Domain Edition

**A Linux distribution with a crimson-and-gold identity, a full graphical workstation, and a source-built system track.**

SukunaOS has two build tracks in this repository:

- **Ubuntu Live Edition:** the existing Ubuntu 24.04-based implementation and live-build workflow.
- **Shrine LFS Edition:** the experimental source-built profile on the `lfs-shrine-minimal` branch, based on LFS 13.1 + BLFS 13.1.

The two tracks are kept separate so the source-built system can evolve without breaking the existing Ubuntu edition.

## Product direction

- **Shrine Desktop:** KDE Plasma 6, KWin, Wayland, SDDM, and a custom SukunaOS visual identity.
- **System base:** glibc, systemd, Linux kernel, standard Linux userspace.
- **Security:** least privilege, polkit, firewall, sandboxed desktop apps, optional LUKS2 encryption.
- **Recovery:** Btrfs snapshots, rollback, and a rescue environment.
- **Gaming:** Vulkan, Mesa, Steam/Proton installation path, controller support, and optional NVIDIA driver track.
- **Developer tools:** compilers, SDKs, containers, virtualization, and a future signed package manager named Ritual.

## Visual identity

- Crimson: `#C41020`
- Sacred gold: `#D4A84A`
- Void: `#0C0406`
- Text: `#E8E8E8`

The visual system includes the Malevolent Shrine, Cleave/Dismantle motifs, geometric icons, subtle depth, and accessible high-contrast states.

## Repository

```
SukunaOS/
├── apps/              # First-party UI prototypes
├── assets/            # Logos, wallpapers, icons
├── config/            # Kernel and system configuration
├── docs/              # Product, security, architecture, release plans
├── lfs/               # LFS source-build profile and build order
├── live/              # Existing Ubuntu live-build
├── mde/               # Existing MDE prototypes
├── rootfs/            # Target system configuration
├── scripts/           # Build and validation helpers
├── src/               # Existing components and POCs
└── tools/              # Developer utilities
```

## Shrine LFS Edition

See [the source-build profile](lfs/README.md), [architecture](docs/system-architecture.md), [product vision](docs/product-vision.md), and [release quality gates](docs/release-quality.md).

Current branch status: architecture and initial desktop/theme prototypes exist. This is **not yet a bootable ISO**. The reproducible LFS base, full Plasma integration, installer, Ritual package manager, and hardware validation remain engineering work.

## Ubuntu Live Edition

The existing Ubuntu build scripts and MDE/store prototypes remain available on the default branch. Use the build instructions for that edition only when working on the Ubuntu profile.

## Quality promise

No unmeasured performance claims, no silent disk formatting, no passwordless root, no unsigned system updates, and no stable-release label until install, recovery, update, rollback, and supported hardware tests pass.
