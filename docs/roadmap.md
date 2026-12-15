# SukunaOS Shrine LFS Roadmap

The LFS edition is developed as a separate implementation track. Milestones are gated by working software and tests, not calendar promises.

## Milestone 0 — Architecture and contracts
- [x] Select LFS 13.1 systemd + BLFS 13.1 as the first source-build baseline.
- [x] Define full desktop direction: KDE Plasma 6 on Wayland.
- [x] Specify storage, security, package/update, installer, gaming, and quality requirements.
- [x] Add the first Shrine Welcome visual prototype and Sukuna color scheme.
- [ ] Pin exact source archives, checksums, patches, and package metadata.

## Milestone 1 — Bootable base
- [ ] Build the LFS base in a clean disposable builder.
- [ ] Produce a bootable text-mode image.
- [ ] Validate UEFI, storage, networking, firmware, logs, and normal-user accounts.
- [ ] Add a reproducible build manifest and source cache.

## Milestone 2 — Full desktop
- [ ] Build the stable BLFS desktop stack.
- [ ] Integrate Plasma, KWin, SDDM, Wayland, and XWayland.
- [ ] Integrate Mesa/Vulkan, PipeWire, NetworkManager, BlueZ, portals, and polkit.
- [ ] Apply the SukunaOS theme and first-run flow.
- [ ] Test multi-monitor, suspend/resume, accessibility, and common peripherals.

## Milestone 3 — System experience
- [ ] Implement Shrine Control Center.
- [ ] Implement Developer Mode with explicit polkit authentication.
- [ ] Implement Ritual package verification and transactions.
- [ ] Integrate Flatpak and a curated desktop app catalog.
- [ ] Add workstation, gaming, developer, and rescue profiles.

## Milestone 4 — Installation and recovery
- [ ] Build guided/manual installer.
- [ ] Add optional LUKS2 and Btrfs subvolume layout.
- [ ] Integrate snapshots and bootable rollback.
- [ ] Build rescue environment and backup/restore workflow.
- [ ] Test interrupted install/update and rollback.

## Milestone 5 — Alpha, beta, and stable
- [ ] Publish signed alpha images with known limitations.
- [ ] Build a physical hardware compatibility matrix.
- [ ] Complete update, security, upgrade, and recovery regression tests.
- [ ] Freeze and reproduce a release build.
- [ ] Publish stable only when all release quality gates pass.

## Long-term
- ARM64 port, Secure Boot key enrollment UX, more creative workstation integrations, and an upstream-friendly Shrine shell.
