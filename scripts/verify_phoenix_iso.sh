#!/usr/bin/env bash
# Verify local Phoenix ISO readability, size, and SHA-256.
# This script does NOT generate, upload, boot, or validate recovery media.
set -euo pipefail

usage() {
  echo "Usage: $0 /path/to/phoenix.iso" >&2
}

if [[ $# -ne 1 ]]; then
  usage
  exit 2
fi

iso_path=$1

if [[ ! -f "$iso_path" ]]; then
  echo "ERROR: File does not exist or is not a regular file: $iso_path" >&2
  exit 1
fi

if [[ ! -r "$iso_path" ]]; then
  echo "ERROR: File is not readable: $iso_path" >&2
  exit 1
fi

if ! command -v sha256sum >/dev/null 2>&1; then
  echo "ERROR: sha256sum is required but was not found." >&2
  exit 1
fi

echo "Phoenix ISO file validation"
echo "Path: $iso_path"
if command -v file >/dev/null 2>&1; then
  file "$iso_path"
fi
if command -v stat >/dev/null 2>&1; then
  stat --printf='Size: %s bytes\n' "$iso_path"
else
  ls -lh "$iso_path"
fi

checksum_output=$(sha256sum "$iso_path")
checksum=${checksum_output%% *}
checksum_file="${iso_path}.sha256"

printf '%s  %s\n' "$checksum" "$(basename "$iso_path")" > "$checksum_file"

echo "SHA-256: $checksum"
echo "Checksum sidecar: $checksum_file"
echo
echo "NOTE: These checks confirm local file readability and checksum only."
echo "They do not prove that the ISO boots or that a recovery will succeed."
