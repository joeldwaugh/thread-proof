# Proofthread

[![CI](https://github.com/joeldwaugh/thread-proof/actions/workflows/ci.yml/badge.svg)](https://github.com/joeldwaugh/thread-proof/actions/workflows/ci.yml)

Proofthread is the proofing framework and runnable testbed for the THREAD Architecture. It checks an agent bundle before release with a deterministic security baseline and a statistical quality gate, both scaled to the bundle's consequence class and autonomy level (C×L).

**Author:** Joel D. Waugh

**Licence:** Dual-licensed. Prose, specifications, and documentation are under Creative Commons Attribution-NonCommercial 4.0 International (CC BY-NC 4.0). Code, policies, JSON schemas, scripts, and tests are under Apache License 2.0. See [LICENSE](LICENSE).

This repository was split from Agentic-AI-Control-Plane (now [thread-architecture](https://github.com/joeldwaugh/thread-architecture)) at commit `a00ecc6abb6c494bbfc9e7b350a92e2e7c037e03`. That repository remains the home of the architecture paper and the shared THREAD Run ID contracts. Wardthread now lives in [joeldwaugh/thread-ward](https://github.com/joeldwaugh/thread-ward). Chartthread is the Cyber Knowledge Graph (`joeldwaugh/thread-chart`). THREAD Run ID is the workflow-ID and delegation-chain specification.

**THREAD Architecture names.** Public names are Wardthread, Proofthread, Chartthread, Guardloom, and Lurethread. Code names are `thread_ward`, `thread_proof`, `thread_chart`, `thread_loom`, and `thread_lure`. The testbed distribution is `thread-proof` and the import package is `thread_proof`. The previous `proofing` import path and CLI remain as compatibility aliases. Existing virtualenvs must uninstall `proofing-testbed` before installing `thread-proof`.

This repository depends on Wardthread by git URL at a full commit SHA:

```
thread-ward @ git+https://github.com/joeldwaugh/thread-ward.git@eedbd849e79b7b66c2f9121b83ad69d814d4053c#subdirectory=thread-ward
```

## Contents

| Path | What it covers |
|---|---|
| [proofing-framework/](proofing-framework/README.md) | Proofing Framework Draft 0.3: how an adopter proves an agent meets the Control Plane requirements before release |
| [proofing-testbed/](proofing-testbed/README.md) | Runnable offline `thread-proof` / `proofing` CLI, OPA/Cedar policy consumption, XDR triage corpus, and tests |
| [proofing-testbed/blueprints/](proofing-testbed/blueprints/xdr-alert-triage.md) | Vendor-neutral XDR Alert Triage and CISA KEV Rapid-Response agent blueprints |
| [contracts/](contracts/README.md) | Shared THREAD Run ID contract schemas and the identifier registry, copied from Control Plane `a00ecc6` |
| [TESTING.md](TESTING.md) | How to verify a claimed test result against a GitHub Actions run |
| [docs/oscal-evidence.md](docs/oscal-evidence.md) | Optional OSCAL evidence export |
| [docs/skill-detonation-comparison.md](docs/skill-detonation-comparison.md) | How to read the advisory SkillTrace and MaliciousAgentSkillsBench CI outputs |
| [docs/security-scanning.md](docs/security-scanning.md) | Open-source vulnerability scanning, gating, and triage |
| [docs/history-map.md](docs/history-map.md) | How this repository's history was split from Control Plane |
| [THIRD-PARTY-NOTICES.md](THIRD-PARTY-NOTICES.md) | Third-party dependencies, datasets, and referenced frameworks |
| [NOTICE.md](NOTICE.md) | Short third-party credit list, including SkillTrace and MaliciousAgentSkillsBench |
| [SECURITY.md](SECURITY.md) | Private vulnerability reporting and scanning summary |

The Control Plane architecture paper and THREAD Run ID specification remain in [thread-architecture](https://github.com/joeldwaugh/thread-architecture). The Wardthread runtime lives in [joeldwaugh/thread-ward](https://github.com/joeldwaugh/thread-ward).

## Install

Requires Python 3.11+ and [OPA](https://www.openpolicyagent.org/) 1.x on `PATH`.

```sh
python3 -m venv .venv
. .venv/bin/activate
pip install "thread-ward[test] @ git+https://github.com/joeldwaugh/thread-ward.git@eedbd849e79b7b66c2f9121b83ad69d814d4053c#subdirectory=thread-ward"
pip install -e "./proofing-testbed[test]"
```

If this virtualenv already has the old distribution, uninstall it first:

```sh
pip uninstall -y proofing-testbed
```

## Test

```sh
cd proofing-testbed
./scripts/test.sh
```

GitHub Actions runs the same checks on every pull request and on every push to `main`. A published test count must cite that CI run. See [TESTING.md](TESTING.md).

Advisory jobs `skilltrace-advisory` and `masb-corpus` publish extra evidence. They are not required checks. Read [docs/skill-detonation-comparison.md](docs/skill-detonation-comparison.md) before citing those artifacts.

Skill-detonation treats an inconclusive run as a failure.

## Third-party credits

This repository does not vendor the following projects. CI fetches each one at a pinned commit.

- **SkillTrace**, by JP (`handcraftedbygod`). MIT License, Copyright (c) 2026 JP. https://github.com/handcraftedbygod/SkillTrace. Advisory job `skilltrace-advisory` pins commit `8cb29ffabf6a96c33595f4bb6d927940615f433f`.
- **MaliciousAgentSkillsBench**, by Yi Liu, Zhihao Chen, Yanjun Zhang, Gelei Deng, Yuekang Li, Jianting Ning, and Leo Yu Zhang. MIT License, Copyright (c) 2025 MaliciousAgentSkillsBench Contributors. https://github.com/protectskills/MaliciousAgentSkillsBench. Advisory job `masb-corpus` pins commit `f7d28b1a9de4eb33d552529cf79d1065d765f6c3`. Please cite: Yi Liu et al., *"Do Not Mention This to the User": Detecting and Understanding Malicious Agent Skills in the Wild*, USENIX Security 2026, arXiv:2602.06547, https://arxiv.org/abs/2602.06547.
- **Wardthread** (`thread-ward`) from [joeldwaugh/thread-ward](https://github.com/joeldwaugh/thread-ward) at `eedbd849e79b7b66c2f9121b83ad69d814d4053c`. Dual-licensed on the same terms as this repository.
- Runtime and CI tools: jsonschema (MIT), cedarpy and Cedar (Apache-2.0), cryptography (Apache-2.0 OR BSD-3-Clause), PyYAML (MIT), pytest (MIT), hatchling (MIT), Open Policy Agent (Apache-2.0), zizmor (MIT), CodeQL Action (MIT), Semgrep CE (LGPL-2.1), Bandit (Apache-2.0), OSV-Scanner (Apache-2.0), pip-audit (Apache-2.0), gitleaks (MIT), Trivy (Apache-2.0), hadolint (GPL-3.0), OpenSSF Scorecard (Apache-2.0), compliance-trestle (Apache-2.0), and the optional AgentDojo, τ-bench, pySigma, and sigstore extras.

See [NOTICE.md](NOTICE.md) and [THIRD-PARTY-NOTICES.md](THIRD-PARTY-NOTICES.md).

## Pattern credits

The OSCAL exporter borrows published patterns and does not copy those projects' code:

- [agent-flight-recorder](https://github.com/Mihirajmera/agent-flight-recorder) (MIT)
- [Colophon](https://github.com/joseruiz1571/colophon) (MIT)
- [cloud-evidence-pack](https://github.com/heyvaldemar/cloud-evidence-pack) (MIT)
- [DSPy Security Bench](https://github.com/immu4989/dspy-security-bench) (Apache-2.0)

## Licence and attribution

© 2026 Joel D. Waugh.

This repository is dual-licensed. Which license applies depends on the kind of file. See [LICENSE](LICENSE).

- **CC BY-NC 4.0** for prose, specifications, and documentation. Full text: [LICENSE-CC-BY-NC-4.0](LICENSE-CC-BY-NC-4.0). https://creativecommons.org/licenses/by-nc/4.0/
- **Apache License 2.0** for code, policies, JSON schemas, scripts, and tests. Full text: [LICENSE-APACHE](LICENSE-APACHE).
