# Ritual — Packaging and Update Design

## Goals

Ritual is the planned system package and update layer for SukunaOS. It must be secure, transactional, inspectable, and recoverable. It is not implemented yet; this document is its contract.

## Package format

A package archive should contain:
- Name, version, architecture, release channel.
- Required and optional dependencies.
- File manifest with permissions and ownership.
- License and source/project URL.
- Source archive checksums and build recipe reference.
- Package payload and optional install/remove hooks.

Hooks must be declarative where possible. Arbitrary shell hooks are restricted, reviewed, logged, and never executed from untrusted metadata.

## Repository security

- Repository metadata is signed using Ed25519.
- The signing key is kept offline; build workers never receive the private release key.
- Clients verify signatures and payload hashes before installation.
- Key rotation and revocation are designed before first public release.
- HTTPS is required for transport but is not a replacement for signatures.

## Transactions

The intended transaction flow:
1. Resolve package graph and disk-space needs.
2. Download and verify all required artifacts.
3. Create a Btrfs pre-transaction snapshot when available.
4. Stage file changes and database updates.
5. Commit only after all validation passes.
6. Record a transaction receipt.
7. On failure, restore the previous state and keep logs.

Do not overwrite user configuration without preserving the previous version and explaining merge conflicts.

## Desktop applications

Flatpak is the preferred path for desktop applications that benefit from sandboxing or independent release cadence. Integrate with KDE Discover or Ritual Store through a supported backend. Use XDG portals for filesystem, notification, and screen-sharing permissions.

## Channels

- stable: signed releases after full test matrix.
- testing: candidate builds for volunteers and hardware coverage.
- development: fast-moving builds, clearly marked unsafe for production.

## Update UX

Show what changes, size, required reboot, security relevance, and rollback availability. Let the user schedule reboot. Security updates may be highlighted, but never silently reboot an active session.

## Acceptance criteria

- Interrupted downloads never alter the installed system.
- Invalid signatures are rejected.
- Dependency conflicts are explained before changes begin.
- Failed transactions leave the prior bootable system intact.
- Upgrade from the previous supported release is tested.
- Removal does not delete user data.
