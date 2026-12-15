#!/usr/bin/env bash
set -Eeuo pipefail

# Stage Shrine Welcome into a package/image root without modifying the host.
ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
DESTDIR="${DESTDIR:-}"

if [[ -z "$DESTDIR" ]]; then
  printf 'Set DESTDIR to a staging root, for example DESTDIR=/tmp/sukuna-root.\n' >&2
  exit 2
fi

install -Dm0644 "$ROOT/Main.qml" \
  "$DESTDIR/usr/share/sukunaos/shrine-welcome/Main.qml"
install -Dm0644 "$ROOT/org.sukunaos.ShrineWelcome.desktop" \
  "$DESTDIR/usr/share/applications/org.sukunaos.ShrineWelcome.desktop"

printf 'Shrine Welcome staged under %s\n' "$DESTDIR"
