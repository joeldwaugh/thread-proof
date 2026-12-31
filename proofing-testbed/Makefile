OPA ?= opa
PYTHON ?= python3
export OPA PYTHON

.PHONY: install opa test check fixtures

install:
	$(PYTHON) -m pip install "thread-ward[test] @ git+https://github.com/joeldwaugh/thread-ward.git@eedbd849e79b7b66c2f9121b83ad69d814d4053c#subdirectory=thread-ward" -e ".[test]"
	@echo "Distribution name is thread-proof. Existing virtualenvs must uninstall proofing-testbed before installing thread-proof."

opa:
	policy_root="$$($(PYTHON) -c 'from thread_ward.util import policies_home; print(policies_home())')"; \
	for k in runtime admission; do \
	  $(OPA) check --strict $$policy_root/$$k/$$k.rego $$policy_root/$$k/$${k}_test.rego && \
	  $(OPA) test $$policy_root/$$k/$$k.rego $$policy_root/$$k/$${k}_test.rego || exit 1; \
	done

test:
	$(PYTHON) -m pytest -v

check:
	./scripts/test.sh

fixtures:
	$(PYTHON) scripts/build_fixtures.py
