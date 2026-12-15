# Storage, Snapshots, and Recovery

## Default layout

The installer should offer a clear default UEFI/GPT layout:
- EFI System Partition (FAT32).
- Optional LUKS2 encrypted container.
- Btrfs system filesystem with separate subvolumes for root, home, snapshots, and variable state.

Proposed subvolumes:
- `@` — system root.
- `@home` — user home directories.
- `@snapshots` — system snapshots.
- `@var_log` — logs.
- `@var_cache` — caches.

The installer must explain that snapshots are not backups. A drive failure or theft can destroy both the current system and its snapshots.

## Snapshot policy

- Create a pre-update snapshot before any system transaction.
- Create a post-update snapshot after a successful transaction.
- Keep a configurable number of daily/weekly snapshots.
- Exclude large caches and temporary data.
- Show snapshot age, size, and reason in Shrine Rescue.
- Never delete the only known-good bootable state automatically.

## Rollback

A rollback is complete only when both the filesystem state and the boot entry are consistent. Test:
1. Boot previous snapshot.
2. Restore previous system as default.
3. Confirm home data remains intact.
4. Confirm encrypted systems can unlock and boot.
5. Recover from interrupted update and power loss.

## Filesystem choices

- Btrfs: default for snapshot-aware installations.
- ext4: supported simple installation without integrated snapshot rollback.
- XFS: later/advanced option after installer and resize limitations are documented.

## Backups

Provide a backup wizard for external disks and supported network locations. Backups should be versioned, optionally encrypted, and verifiable by restore tests. Never imply a backup succeeded before verification completes.
