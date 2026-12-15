#!/usr/bin/env bash
set -euo pipefail

missing=()
for cmd in bash gcc g++ make bison gawk texinfo perl python3 tar xz bzip2 gzip patch diffutils find sed grep; do
  command -v "$cmd" >/dev/null 2>&1 || missing+=("$cmd")
done

if (("${#missing[@]}" > 0)); then
  printf 'Missing build-host tools: %s\n' "${missing[*]}" >&2
  exit 1
fi

arch="$(uname -m)"
if [[ "$arch" != "x86_64" ]]; then
  printf 'Warning: target profile is x86_64; host reports %s\n' "$arch" >&2
fi

printf 'Build host checks passed. This does not verify the LFS host requirements.\n'
printf 'Compare every requirement against the current LFS book before building.\n'
