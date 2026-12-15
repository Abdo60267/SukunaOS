# Shrine Desktop: real GUI stack

The LFS base does not include a desktop. Build the following packages using the current BLFS book and their dependency instructions:

- Wayland + wayland-protocols
- seatd (or elogind if the chosen login/session stack requires it)
- Sway (Wayland compositor/window manager)
- greetd + tuigreet (graphical login flow)
- Waybar (panel), wofi (application launcher), foot (terminal)
- Thunar + tumbler (file manager and thumbnails)
- GTK3/GTK4 and XDG desktop portals where required
- PipeWire + WirePlumber (audio)
- NetworkManager (network)
- Mesa (OpenGL) and the appropriate GPU drivers

This is a genuine interactive desktop: windows, keyboard shortcuts, panel, launcher, terminal, file manager, login manager, audio and networking. It is intentionally assembled from small interoperable components rather than a monolithic desktop environment.

## Session
Install `rootfs/usr/share/wayland-sessions/shrine.desktop` and configure greetd to launch Sway as the unprivileged desktop user. Do not launch the compositor as root.

## Suggested Sway keys
- Super+Enter: terminal
- Super+D: application launcher
- Super+E: file manager
- Super+Shift+Q: close focused window
- Super+Escape: exit session

The initial configuration uses standard applications so the system is usable while the custom Shrine shell is developed.
