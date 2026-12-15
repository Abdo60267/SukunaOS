# SukunaOS — Product Vision

## Mission

SukunaOS is a polished, powerful Linux workstation for people who build, create, play, and administer. It should feel coherent from firmware handoff to desktop, not like a collection of unrelated packages with a wallpaper pasted on top.

## Product pillars

1. **A real desktop, not a demo:** full Wayland desktop, mature window manager/compositor, multi-monitor support, accessibility, display scaling, portals, and reliable session recovery.
2. **Developer-first:** native toolchains, containers, virtual machines, SDK profiles, serial/USB tooling, debuggers, and reproducible build workflows.
3. **Gaming-ready:** Vulkan, Mesa, controller support, GameMode, Steam/Proton distribution path, shader-cache management, and clear NVIDIA driver options.
4. **Recoverable by design:** Btrfs snapshots, bootable rollback entries, rescue media, backup tooling, and an installer that never hides destructive disk operations.
5. **Security with understandable controls:** encrypted install option, secure update signatures, firewall, sandboxed apps, least privilege, and a visible Developer Mode.
6. **Distinct identity:** crimson-and-gold design system, Shrine Desktop, Shrine Control Center, Ritual Store, and consistent first-party apps.

## What “best” means

“Best operating system” is not a measurable universal ranking. For this project it means a strong, testable balance of reliability, compatibility, security, usability, performance, and design. Features are not considered complete because a settings screen exists; they must work on supported hardware and pass release tests.

## Editions

- **Workstation:** full desktop, browser, office, creative apps, developer tools.
- **Gaming:** workstation plus gaming-focused drivers, Steam/Proton path, controller helpers, and performance profiles.
- **Developer:** container/VM tooling, SDKs, debuggers, and source-build tools.
- **Rescue:** recovery shell, disk diagnostics, backup/restore, firmware and boot repair.

Editions should be profiles over one tested base, not four unrelated distributions.

## Non-goals for the first release

- Replacing the Linux kernel or inventing a new graphics stack.
- Writing a compositor before a stable desktop ships.
- Claiming universal hardware support.
- Shipping every developer tool or codec in the base image.
- Automatically running arbitrary commands as root.
