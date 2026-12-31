#!/usr/bin/env bash
# Install Proofthread dependencies from the hashed lockfile.
# The Wardthread git pin stays a SHA pin and is installed without deps.
set -euo pipefail

root="$(cd "$(dirname "$0")/../.." && pwd)"
lock="$root/proofing-testbed/requirements.txt"
ward_pin="thread-ward @ git+https://github.com/joeldwaugh/thread-ward.git@eedbd849e79b7b66c2f9121b83ad69d814d4053c#subdirectory=thread-ward"
python -m pip install --require-hashes -r "$lock"
python -m pip install --no-deps "$ward_pin"
python -m pip install --no-deps -e "$root/proofing-testbed"
echo "hash-enforced install: pip --require-hashes -r proofing-testbed/requirements.txt"
