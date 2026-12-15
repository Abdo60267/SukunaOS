# Shrine Desktop — full-featured graphical environment

## Default desktop

The supported desktop is **KDE Plasma 6 on Wayland**, with KWin, Plasma Shell, KDE Frameworks, Qt 6, and SDDM. This gives SukunaOS a complete, mature graphical environment instead of a window-manager demo.

The desktop is branded and extended as Shrine Desktop:
- SukunaOS crimson / sacred-gold color system and artwork.
- A curated Plasma panel, dock-like task manager, global menu option, and workspace behavior.
- Shrine Control Center for system identity, developer mode, updates, recovery, and device status.
- A first-run welcome flow with hardware checks, network setup, privacy choices, and recommended apps.
- Dolphin, Konsole, Kate, Spectacle, Ark, and KDE Connect as the core desktop tools.

## Display and session stack

Build against the **stable BLFS 13.1 book** and its errata:
- Wayland and wayland-protocols.
- KWin and Plasma 6.
- Qt 6 and KDE Frameworks 6.
- SDDM as the graphical login manager.
- XWayland for applications that still require X11.
- Mesa with OpenGL and Vulkan support.
- Intel ANV, AMD RADV, and the appropriate hardware-specific drivers.
- NVIDIA proprietary driver as a separate, version-matched optional driver track.

The initial Sway configuration remains a lightweight recovery/developer session, not the flagship desktop.

## Core desktop services

- PipeWire + WirePlumber for audio and screen/audio routing.
- NetworkManager for Wi-Fi, Ethernet, VPN, and connection profiles.
- BlueZ for Bluetooth.
- UDisks2 for removable drives.
- power-profiles-daemon and upower for power/battery integration.
- xdg-desktop-portal and KDE portal backend for sandboxed app integration.
- polkit for authenticated privileged actions.
- CUPS as an optional print service.

## First-party applications

| App | Purpose |
|---|---|
| Shrine Welcome | First-run setup and release notes |
| Shrine Control Center | System, hardware, security, developer, and recovery settings |
| Ritual Store | Discover and manage signed system packages and Flatpak apps |
| Shrine Update | Staged updates, reboot planning, and rollback |
| Shrine Rescue | Recovery entry point and snapshot restoration |
| Shrine Terminal | Branded Konsole profile and shell defaults |

The first milestone should use mature KDE applications for basic system operations while first-party apps are developed and audited. Do not replace functional system tools with empty visual mockups.

## Visual language

- Primary crimson: `#C41020`
- Sacred gold: `#D4A84A`
- Void background: `#0C0406`
- Text: `#E8E8E8`
- High contrast and readable typography.
- Motion is subtle and can be disabled.
- Respect system accessibility settings, keyboard navigation, screen readers, and high-contrast modes.

## Smoke-test checklist

1. SDDM login works on a clean UEFI install.
2. Wayland session starts as a normal user, never root.
3. Multi-monitor, fractional scaling, suspend/resume, and hot-plug are tested.
4. Wi-Fi, Ethernet, Bluetooth, audio, microphone, webcam, and screen sharing work.
5. Flatpak portals support file chooser, notifications, screenshots, and screen capture.
6. XWayland apps launch and render correctly.
7. Plasma session can recover after a crashed application without restarting the whole system.
