#!/usr/bin/env bash
set -Eeuo pipefail

# Safe, read-only checks for a Linux From Scratch build host.
# This script does not partition disks, install packages, or modify the host.

STRICT=0
if [[ "${1:-}" == "--strict" ]]; then
  STRICT=1
fi

required=(
  awk bash bc bison bzip2 cc diff find g++ gawk gcc grep gzip m4 make
  patch perl python3 sed tar texi2any xz
)
missing=()
for cmd in "${required[@]}"; do
  command -v "$cmd" >/dev/null 2>&1 || missing+=("$cmd")
done

if (("${#missing[@]}" > 0)); then
  printf 'ERROR: missing build-host tools: %s\n' "${missing[*]}" >&2
  exit 1
fi

arch="$(uname -m)"
if [[ "$arch" != "x86_64" ]]; then
  printf 'ERROR: Shrine LFS currently targets x86_64; host reports %s.\n' "$arch" >&2
  exit 1
fi

cpu_count="$(getconf _NPROCESSORS_ONLN 2>/dev/null || printf '0')"
mem_kib="$(awk '/^MemTotal:/ {print $2}' /proc/meminfo 2>/dev/null || printf '0')"
free_kib="$(df -Pk . | awk 'NR==2 {print $4}')"
mem_gib=$((mem_kib / 1024 / 1024))
free_gib=$((free_kib / 1024 / 1024))

printf 'SukunaOS Shrine LFS build-host report\n'
printf '  Architecture: %s\n' "$arch"
printf '  CPU threads:  %s\n' "$cpu_count"
printf '  RAM:          %s GiB\n' "$mem_gib"
printf '  Free disk:    %s GiB (current filesystem)\n' "$free_gib"
printf '  GCC:          %s\n' "$(gcc -dumpfullversion -dumpversion)"
printf '  Make:         %s\n' "$(make --version | sed -n '1p')"
printf '\n'

warnings=()
if ((cpu_count < 4)); then
  warnings+=("LFS recommends at least 4 CPU cores; builds may be much slower.")
fi
if ((mem_gib < 8)); then
  warnings+=("LFS recommends at least 8 GiB RAM; builds may be much slower or fail.")
fi
if ((free_gib < 100)); then
  warnings+=("Less than 100 GiB is free here; a full desktop build needs substantial workspace.")
fi

if (("${#warnings[@]}" > 0)); then
  for warning in "${warnings[@]}"; do
    printf 'WARNING: %s\n' "$warning"
  done
  if ((STRICT == 1)); then
    printf '\nStrict mode: resource warnings are treated as a failure.\n' >&2
    exit 2
  fi
else
  printf 'Resource recommendations look good.\n'
fi

printf '\nThis is a preliminary check, not full LFS host validation. Compare all versions and requirements with the exact LFS 13.1 book and errata before building.\n'
