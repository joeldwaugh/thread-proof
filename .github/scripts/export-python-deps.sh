#!/usr/bin/env bash
# Resolve this repository's Python extras into a temporary freeze file.
# This is a CI scan input, not a committed lockfile.
set -euo pipefail

root="$(cd "$(dirname "$0")/../.." && pwd)"
out="${1:-$root/ci-results/python-deps/requirements-resolved.txt}"
mkdir -p "$(dirname "$out")"

venv="${PYTHON_AUDIT_VENV:-$root/.tools/audit-venv}"
python3 -m venv "$venv"
"$venv/bin/pip" install -q --upgrade pip
"$venv/bin/pip" install -q "thread-ward @ git+https://github.com/joeldwaugh/Agentic-AI-Control-Plane.git@a00ecc6abb6c494bbfc9e7b350a92e2e7c037e03#subdirectory=thread-ward"
"$venv/bin/pip" install -q -e "$root/proofing-testbed[test,oscal,skilldet]"
"$venv/bin/pip" freeze | grep -v '^-e ' | grep -v '^thread-proof==' | grep -v '^proofing-testbed==' | grep -v '^thread-ward==' | grep -v '^thread-proof @' | grep -v '^proofing-testbed @' | grep -v '^thread-ward @' >"$out"
echo "wrote $out"
