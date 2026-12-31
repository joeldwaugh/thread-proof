# Pinned Wardthread dependency for this Proofthread repository.
# Source: joeldwaugh/thread-ward at eedbd849e79b7b66c2f9121b83ad69d814d4053c
set -euo pipefail

WARD_GIT_URL="git+https://github.com/joeldwaugh/thread-ward.git"
WARD_GIT_SHA="eedbd849e79b7b66c2f9121b83ad69d814d4053c"
WARD_PIN="thread-ward @ ${WARD_GIT_URL}@${WARD_GIT_SHA}#subdirectory=thread-ward"
WARD_PIN_TEST="thread-ward[test] @ ${WARD_GIT_URL}@${WARD_GIT_SHA}#subdirectory=thread-ward"

export WARD_GIT_URL WARD_GIT_SHA WARD_PIN WARD_PIN_TEST
