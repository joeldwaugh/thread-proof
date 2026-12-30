#!/usr/bin/env bash
# Pinned Wardthread dependency for this Proofthread repository.
# Source: joeldwaugh/Agentic-AI-Control-Plane at a00ecc6abb6c494bbfc9e7b350a92e2e7c037e03
set -euo pipefail

WARD_GIT_URL="git+https://github.com/joeldwaugh/Agentic-AI-Control-Plane.git"
WARD_GIT_SHA="a00ecc6abb6c494bbfc9e7b350a92e2e7c037e03"
WARD_PIN="thread-ward @ ${WARD_GIT_URL}@${WARD_GIT_SHA}#subdirectory=thread-ward"
WARD_PIN_TEST="thread-ward[test] @ ${WARD_GIT_URL}@${WARD_GIT_SHA}#subdirectory=thread-ward"

export WARD_GIT_URL WARD_GIT_SHA WARD_PIN WARD_PIN_TEST
