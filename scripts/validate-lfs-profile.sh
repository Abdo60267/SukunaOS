#!/usr/bin/env bash
set -Eeuo pipefail

ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
PROFILE="$ROOT/lfs/profile.toml"
PACKAGES="$ROOT/lfs/packages.toml"

[[ -f "$PROFILE" ]] || { printf 'Missing profile: %s\n' "$PROFILE" >&2; exit 1; }
[[ -f "$PACKAGES" ]] || { printf 'Missing package manifest: %s\n' "$PACKAGES" >&2; exit 1; }

python3 - "$PROFILE" "$PACKAGES" "$ROOT" <<'PY'
import pathlib
import sys
import tomllib

profile_path, packages_path, root_path = map(pathlib.Path, sys.argv[1:4])
with profile_path.open("rb") as stream:
    data = tomllib.load(stream)
with packages_path.open("rb") as stream:
    packages = tomllib.load(stream)

required = {
    "profile": ["name", "version", "architecture", "base_book", "extension_book", "libc", "init"],
    "desktop": ["environment", "compositor", "display_protocol", "login_manager"],
    "storage": ["default_filesystem", "encryption", "snapshots"],
    "apps": ["desktop_package_format", "system_package_manager", "system_package_manager_status"],
}
errors = []
for section, keys in required.items():
    if section not in data:
        errors.append(f"missing [{section}] section")
        continue
    for key in keys:
        if key not in data[section]:
            errors.append(f"missing {section}.{key}")

if data.get("profile", {}).get("architecture") != "x86_64":
    errors.append("this build profile must remain x86_64 until another architecture is certified")
if data.get("profile", {}).get("base_book") != "LFS-13.1-systemd":
    errors.append("unexpected LFS base book; update build docs and lock data together")
if data.get("apps", {}).get("system_package_manager_status") != "planned":
    errors.append("Ritual must not be marked implemented until signature verification and transactions exist")
if "desktop" not in packages or "base" not in packages:
    errors.append("package manifest must define at least [base] and [desktop] groups")
for group, manifest in packages.items():
    if not isinstance(manifest.get("packages"), list) or not manifest["packages"]:
        errors.append(f"package group [{group}] has no package list")

required_paths = [
    "docs/product-vision.md", "docs/system-architecture.md",
    "docs/security-model.md", "docs/storage-and-recovery.md",
    "docs/update-and-packaging.md", "docs/install-and-hardware.md",
    "docs/release-quality.md", "docs/desktop-stack.md",
    "lfs/build-order.md", "config/kernel.shrine.fragment",
    "rootfs/etc/sddm.conf.d/10-shrine.conf", "rootfs/etc/xdg/kdeglobals",
    "rootfs/usr/share/color-schemes/Sukuna-Malevolent.colors",
    "apps/shrine-welcome/Main.qml", "apps/shrine-welcome/install.sh",
]
for relative in required_paths:
    if not (root_path / relative).is_file():
        errors.append(f"missing required project file: {relative}")

if errors:
    print("Shrine LFS profile validation FAILED:")
    for error in errors:
        print(f"  - {error}")
    raise SystemExit(1)

print("Shrine LFS profile structure: OK")
print(f"Profile: {data['profile']['name']} {data['profile']['version']}")
print(f"Base: {data['profile']['base_book']} + {data['profile']['extension_book']}")
print(f"Desktop: {data['desktop']['environment']} / {data['desktop']['display_protocol']}")
print(f"Package groups: {', '.join(packages)}")
PY

while IFS= read -r -d '' file; do
  bash -n "$file"
done < <(find "$ROOT/scripts" -maxdepth 1 -type f -name '*.sh' -print0)
bash -n "$ROOT/apps/shrine-welcome/install.sh"

python3 - "$ROOT" <<'PY'
import configparser
import json
import pathlib
import sys

root = pathlib.Path(sys.argv[1])
json.loads((root / "rootfs/etc/waybar/config").read_text())
for relative in [
    "rootfs/usr/share/color-schemes/Sukuna-Malevolent.colors",
    "rootfs/etc/xdg/kdeglobals",
    "rootfs/etc/sddm.conf.d/10-shrine.conf",
]:
    parser = configparser.ConfigParser(interpolation=None)
    parser.read(root / relative)
    if not parser.sections():
        raise SystemExit(f"Invalid or empty INI-style config: {relative}")
print("JSON and INI-style configuration syntax: OK")
PY

if command -v qmllint >/dev/null 2>&1; then
  qmllint "$ROOT/apps/shrine-welcome/Main.qml"
else
  printf 'NOTE: qmllint not installed; skipped QML static analysis.\n'
fi

printf 'Shrine LFS validation completed. This checks project structure and syntax, not a full OS build.\n'
