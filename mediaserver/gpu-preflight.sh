#!/usr/bin/env bash
set -Eeuo pipefail

# Verify the NVIDIA userspace in the Docker LXC against the host kernel module.
# Run this in /config/mediaserver before starting GPU-backed services.

readonly NVIDIA_ML_LINK=/usr/lib/x86_64-linux-gnu/libnvidia-ml.so.1
readonly REPAIR_MODE="${1:-}"

fail() {
  printf 'FAIL: %s\n' "$*" >&2
  exit 1
}

version_from_kernel() {
  sed -n 's/^NVRM version: .* \([0-9][0-9.]*\)  Release Build.*/\1/p' \
    /proc/driver/nvidia/version | head -n 1
}

version_from_userspace() {
  local target
  target="$(readlink -f "$NVIDIA_ML_LINK")"
  printf '%s\n' "$target" | sed -n 's/.*\.so\.\([0-9][0-9.]*\)$/\1/p'
}

[[ -r /proc/driver/nvidia/version ]] || fail 'NVIDIA kernel module is not visible.'
[[ -e "$NVIDIA_ML_LINK" ]] || fail "Missing $NVIDIA_ML_LINK."
command -v nvidia-smi >/dev/null || fail 'nvidia-smi is not installed.'
command -v nvidia-container-cli >/dev/null || fail 'nvidia-container-cli is not installed.'

kernel_version="$(version_from_kernel)"
userspace_version="$(version_from_userspace)"
[[ -n "$kernel_version" ]] || fail 'Could not determine the kernel-module version.'
[[ -n "$userspace_version" ]] || fail 'Could not determine the NVML userspace version.'

if [[ "$kernel_version" != "$userspace_version" ]]; then
  printf 'NVIDIA version mismatch: kernel=%s userspace=%s\n' \
    "$kernel_version" "$userspace_version" >&2

  if [[ "$REPAIR_MODE" != '--repair' ]]; then
    printf 'Run with --repair to install the matching apt-managed CUDA/NVML userspace.\n' >&2
    exit 2
  fi

  apt-get update
  package_version="$(apt-cache policy nvidia-driver-cuda \
    | awk -v wanted="${kernel_version}-1" '$1 == wanted { print $1; exit }')"
  [[ -n "$package_version" ]] || \
    fail "No apt package nvidia-driver-cuda=${kernel_version}-1 is available."

  apt-get install -y --no-install-recommends \
    "nvidia-driver-cuda=${package_version}" "libcuda1=${package_version}"
fi

kernel_version="$(version_from_kernel)"
userspace_version="$(version_from_userspace)"
[[ "$kernel_version" == "$userspace_version" ]] || \
  fail "NVIDIA version mismatch remains: kernel=$kernel_version userspace=$userspace_version"

nvidia-smi --query-gpu=driver_version,name --format=csv,noheader >/dev/null || \
  fail 'nvidia-smi cannot initialize NVML.'
nvidia-container-cli info >/dev/null || \
  fail 'nvidia-container-cli cannot initialize the GPU.'

printf 'PASS: NVIDIA kernel/userspace=%s; container runtime can initialize the GPU.\n' \
  "$kernel_version"
