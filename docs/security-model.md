# Security Model

Security is a system property, not a marketing badge. This document defines the baseline for the first public alpha.

## Identity and privilege

- Create a normal user during installation.
- No root desktop session, root autologin, or passwordless sudo.
- Privileged GUI actions go through polkit and require authentication.
- Developer Mode exposes developer tools and a visible status indicator; it does not weaken authentication or silently grant permanent root.
- SSH server is not enabled by default. Root SSH login is prohibited in release configuration.

## Boot and storage

- Offer LUKS2 full-disk encryption during installation.
- Keep Secure Boot as a supported target with signed boot artifacts and documented key enrollment.
- Never claim Secure Boot support until a clean-machine validation proves the complete chain.
- Store recovery keys outside the encrypted device and explain the consequences to the user.

## Application isolation

- Flatpak apps use portals and sandbox permissions.
- Use seccomp, namespaces, Landlock, and systemd service sandboxing where supported.
- Keep device, filesystem, network, and session-bus permissions explicit.
- Native packages remain trusted system code; do not describe them as sandboxed.

## Network

- Use nftables through a supported firewall front end.
- Default to inbound-deny for unsolicited traffic.
- Do not enable remote administration without an explicit user action.
- Keep Wi-Fi, VPN, and Bluetooth services least-privileged.

## Updates and supply chain

- Every release artifact is checksummed and signed.
- Package metadata is signed with an offline-controlled repository key.
- Build logs, source versions, patches, and checksums are retained.
- Build and test in isolated environments.
- Never execute package install scripts from an unsigned repository.
- Publish security advisories and a clear supported-update window.

## Threat model boundaries

This baseline reduces common desktop risks; it does not protect against a compromised firmware, malicious kernel, physical DMA attack, an already-compromised administrator account, or every hardware side channel. Document these limits rather than promising “unhackable” security.
