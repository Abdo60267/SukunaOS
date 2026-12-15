# Gaming and Creative Workstation

## Graphics foundation

- Mesa with OpenGL and Vulkan.
- AMD: RADV through Mesa.
- Intel: ANV through Mesa.
- NVIDIA: separately versioned proprietary driver package and a tested fallback path.
- Vulkan loader, 32-bit Vulkan libraries where required, and shader compiler tools.
- Game controllers through kernel input drivers and SDL.

## Gaming experience

The Gaming profile should provide:
- Steam installation path, preferably Flatpak where the sandbox permissions and GPU integration are validated.
- Proton and Proton-GE guidance without bundling unlicensed third-party components.
- GameMode and MangoHud as optional user-facing tools.
- Gamescope as an optional session/launcher component.
- Lutris and Bottles for non-Steam launchers and Windows applications.
- Clear storage management for shader caches and game libraries.

Do not promise anti-cheat compatibility. Compatibility varies by game, anti-cheat provider, and game update.

## Creative applications

The Workstation profile should offer tested paths for:
- Blender and creative 3D workloads.
- Krita, GIMP, Inkscape, and video editing.
- FFmpeg and hardware video acceleration.
- Color management and tablet support.
- Audio production through PipeWire/JACK compatibility.

## Performance controls

Offer profiles such as Balanced, Performance, and Power Saver, but use supported kernel and system services rather than unsafe magic tweaks. Make thermal, power, and fan behavior visible where hardware exposes reliable sensors.
