#!/usr/bin/env bash
# Run the proofing-framework example and policy checks documented in
# proofing-framework/README.md.
set -euo pipefail

root="$(cd "$(dirname "$0")/../.." && pwd)"
PY="${PYTHON:-python3}"
OPA="${OPA:-opa}"
results="${RESULTS_DIR:-$root/ci-results/proofing-framework}"
commit="$("$root/.github/scripts/commit-sha.sh")"
mkdir -p "$results"
checks="$results/checks.json"
rm -f "$checks"

record() {
  python3 "$root/.github/scripts/record-check.py" \
    --results "$checks" \
    --name "$1" \
    --status "$2" \
    --detail "${3:-}"
}

failed=0
run_check() {
  local name="$1"
  shift
  local log="$results/$(echo "$name" | tr ' /' '--').txt"
  set +e
  "$@" >"$log" 2>&1
  local status=$?
  set -e
  if [[ $status -eq 0 ]]; then
    record "$name" pass "exit 0"
    return 0
  fi
  record "$name" fail "exit $status"
  echo "framework check failed: $name" >&2
  cat "$log" >&2 || true
  failed=1
  return 0
}

run_check "examples/gate.py" "$PY" "$root/proofing-framework/examples/gate.py"
run_check "examples/validate.py" "$PY" "$root/proofing-framework/examples/validate.py"
run_check "opa check tool_authz" "$OPA" check --strict \
  "$root/proofing-framework/policies/tool_authz.rego" \
  "$root/proofing-framework/policies/tool_authz_test.rego"
run_check "opa test tool_authz" "$OPA" test \
  "$root/proofing-framework/policies/tool_authz.rego" \
  "$root/proofing-framework/policies/tool_authz_test.rego"
run_check "cedar adapter" bash -c "cd \"$root/proofing-framework/policies\" && \"$PY\" test_cedar_adapter.py"
run_check "rego cedar differential" bash -c "cd \"$root/proofing-framework/policies\" && OPA=\"$OPA\" \"$PY\" test_differential.py"

outcome=pass
if [[ $failed -ne 0 ]]; then
  outcome=fail
fi

python3 "$root/.github/scripts/write-summary.py" \
  --suite "proofing-framework" \
  --commit "$commit" \
  --outcome "$outcome" \
  --checks-json "$checks" \
  --counts-out "$results/counts.json"

if [[ "$outcome" != pass ]]; then
  exit 1
fi
