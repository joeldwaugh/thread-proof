#!/usr/bin/env bash
# Copy the installed Wardthread package into a local directory for bootstrap mounts.
set -euo pipefail
root="$(cd "$(dirname "$0")/.." && pwd)"
dest="${1:-$root/.cache-ward}"
PY="${PYTHON:-python3}"
pkg="$("$PY" -c 'import thread_ward, pathlib; print(pathlib.Path(thread_ward.__file__).resolve().parent)')"
rm -rf "$dest"
mkdir -p "$dest/src" "$dest/policies"
cp -a "$pkg" "$dest/src/thread_ward"
if [[ -d "$pkg/_data/policies" ]]; then
  cp -a "$pkg/_data/policies/." "$dest/policies/"
else
  echo "installed thread_ward package has no packaged policies" >&2
  exit 1
fi
echo "staged Wardthread at $dest"
