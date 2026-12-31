# Third-party notices

This file inventories every third-party dependency, vendored file, dataset, and referenced framework used or cited by this repository. Every reuse of someone else's open source is credited here.

This repository does **not** vendor MITRE ATLAS, ATT&CK, D3FEND, OCSF, OpenTelemetry, NIST, CoSAI, OWASP, CISA KEV, AgentDojo, or τ-bench data or code. Technique identifiers, control names, and short citations appear in the Proofing Framework and testbed documentation. The companion [Cyber-Knowledge-Graph](https://github.com/joeldwaugh/Cyber-Knowledge-Graph) repository fetches public framework files at load time; its `sources/` directory is not copied here.

There is no `sources/` directory in this repository. Synthetic corpora under `proofing-testbed/corpora/` were generated for this project and are not third-party datasets.

Licenses below were read from the publishers' repositories or package metadata on 29 December 2026. SkillTrace and MaliciousAgentSkillsBench were re-checked on 30 December 2026. **This is a working note, not legal advice. Re-check the publisher's current terms before redistributing.**

The repository itself stays dual-licensed: Apache-2.0 for code, policies, and schemas; CC BY-NC 4.0 for prose. See [LICENSE](LICENSE).

## Vendored files

None. No third-party source, schema dump, or dataset is committed.

Shared THREAD contract schemas under `contracts/` are copies from [thread-architecture](https://github.com/joeldwaugh/thread-architecture) at `a00ecc6abb6c494bbfc9e7b350a92e2e7c037e03`. Schema `$id` values are unchanged.

## Wardthread dependency

| Component | Role | License | Attribution |
|---|---|---|---|
| [thread-ward](https://github.com/joeldwaugh/thread-ward) at `eedbd849e79b7b66c2f9121b83ad69d814d4053c#subdirectory=thread-ward` | Wardthread runtime: THREAD identity, gateway, signing, and policy | Apache-2.0 for code; CC BY-NC 4.0 for prose | Joel D. Waugh. Installed from the thread-ward git pin. Not vendored in this repository. |

## Runtime and test dependencies (`proofing-testbed/pyproject.toml`)

| Component | Role | License | Attribution |
|---|---|---|---|
| [jsonschema](https://github.com/python-jsonschema/jsonschema) | JSON Schema validation | MIT | Copyright jsonschema contributors |
| [cedarpy](https://github.com/k9securityio/cedar-py) | Cedar policy evaluation | Apache-2.0 | k9securityio; Cedar engine from [cedar-policy/cedar](https://github.com/cedar-policy/cedar) (Apache-2.0) |
| [cryptography](https://github.com/pyca/cryptography) | Ed25519 signing, JWT-SVID and token-exchange JWS | Apache-2.0 OR BSD-3-Clause | PyCA |
| [PyYAML](https://pyyaml.org/) | Tool Card and Sigma YAML | MIT | Copyright Kirill Simonov and PyYAML contributors |
| [pytest](https://github.com/pytest-dev/pytest) | Test runner (`[test]` extra) | MIT | pytest-dev |
| [hatchling](https://github.com/pypa/hatch) | Build backend | MIT | PyPA |

## Optional extras (not installed by default, not vendored)

| Component | Role | License | Attribution |
|---|---|---|---|
| [AgentDojo](https://github.com/ethz-spylab/agentdojo) (`agentdojo==0.1.35`) | Optional loader for upstream task prompts | MIT | Copyright (c) 2024 Edoardo Debenedetti, Jie Zhang, Mislav Balunovic, Luca Beurer-Kellner, Marc Fischer, and Florian Tramèr |
| [τ-bench / tau2-bench](https://github.com/sierra-research/tau2-bench) | Score adapter only; v2.0.0 | MIT | Copyright (c) 2025 Sierra Research |
| [pySigma](https://github.com/SigmaHQ/pySigma) | Optional Sigma backend | LGPL-2.1 | SigmaHQ. Used unmodified as an optional extra. Core Sigma checks in this repo are a clean structural validator. |
| [sigstore](https://github.com/sigstore/sigstore-python) | Optional keyless signature verification | Apache-2.0 | Sigstore project |
| [compliance-trestle](https://github.com/oscal-compass/compliance-trestle) (`compliance-trestle==5.2.2`, `[oscal]` extra) | OSCAL models and validation for `proofing export-oscal` | Apache-2.0 | The OSCAL Compass Authors. Originally contributed by IBM. Used unmodified as an optional extra. Not vendored. |

## External tools invoked by tests or bootstrap

| Component | Role | License | Attribution |
|---|---|---|---|
| [Open Policy Agent](https://github.com/open-policy-agent/opa) | Runtime and admission policy tests; bootstrap image `openpolicyagent/opa:1.23.3` | Apache-2.0 | Styra / CNCF OPA project |
| [zizmor](https://github.com/zizmorcore/zizmor) | Offline lint of GitHub Actions workflows in CI (`v1.34.0`) | MIT | zizmor contributors |
| [CodeQL Action](https://github.com/github/codeql-action) | SAST for Python and GitHub Actions (`v4.39.7`) | MIT | GitHub |
| [Semgrep CE](https://github.com/semgrep/semgrep) | Pattern SAST in CI (`1.190.0`) with public registry rulesets | LGPL-2.1 | Semgrep contributors. Registry rules keep their publisher terms. |
| [Bandit](https://github.com/PyCQA/bandit) | Python SAST in CI (`1.9.4`) | Apache-2.0 | PyCQA |
| [OSV-Scanner](https://github.com/google/osv-scanner) and [osv-scanner-action](https://github.com/google/osv-scanner-action) | Dependency vulnerability scan (`v2.8.1`) | Apache-2.0 | Google LLC |
| [pip-audit](https://github.com/pypa/pip-audit) | PyPI advisory scan of resolved extras (`2.10.1`) | Apache-2.0 | PyPA |
| [dependency-review-action](https://github.com/actions/dependency-review-action) | Pull-request dependency review (`v5.0.1`) | MIT | GitHub |
| [gitleaks](https://github.com/gitleaks/gitleaks) | Secret scan of diffs and weekly full history (`v8.30.1`) | MIT | Gitleaks contributors |
| [Trivy](https://github.com/aquasecurity/trivy) and [trivy-action](https://github.com/aquasecurity/trivy-action) | Filesystem and config scan (`trivy-action v0.36.0`, Trivy `v0.77.0`) | Apache-2.0 | Aqua Security |
| [hadolint](https://github.com/hadolint/hadolint) | Dockerfile lint (`v2.19.0`) | GPL-3.0 | Hadolint contributors. Called as an external program; not vendored. |
| [OpenSSF Scorecard Action](https://github.com/ossf/scorecard-action) | Supply-chain posture scan (`v2.6.0`) | Apache-2.0 | OpenSSF |
| [OSV.dev](https://osv.dev) | Alias lookup used to group dependency advisories into one GitHub Issue | CC-BY-4.0 data; API terms apply | Open Source Vulnerabilities project |
| [PyYAML](https://github.com/yaml/pyyaml) | Reads `security/language-coverage.yml` in the language-coverage job (`6.0.3`) | MIT | PyYAML contributors |
| [Cedar](https://github.com/cedar-policy/cedar) | Policy language used by `.cedar` files | Apache-2.0 | Cedar Policy project |
| [Cosign](https://github.com/sigstore/cosign) | Optional Sigstore verification path | Apache-2.0 | Sigstore project |
| Python 3.11+ and image `python:3.12-slim` | Runtime and bootstrap | PSF License | Python Software Foundation; Debian base image keeps its own licenses |
| [Docker Engine](https://github.com/moby/moby) | Disposable skill-detonation containers and `--internal` networks | Apache-2.0 | Moby / Docker project. Called as an external program; not vendored. |
| [strace](https://github.com/strace/strace) | Host-side syscall trace of the skill process tree | LGPL-2.1-or-later | strace contributors. Called as an external program; not vendored. |
| [libfaketime / faketime](https://github.com/wolfcw/libfaketime) | Date override for gated skill variants | GPL-2.0 | Wolfgang Hommel and contributors. Called as an external program; not vendored. |
| [coverage.py](https://github.com/nedbat/coveragepy) | Python line coverage for skill scripts | Apache-2.0 | Ned Batchelder and coverage.py contributors |
| [Cisco Skill Scanner](https://github.com/cisco-ai-defense/skill-scanner) | Optional offline static pre-filter (`cisco-ai-skill-scanner==2.3.4`); LLM, VirusTotal, and cloud analyzers stay off | Apache-2.0 | Cisco Systems, Inc. and its affiliates. Not vendored. |
| [SkillTrace](https://github.com/handcraftedbygod/SkillTrace) | Advisory sandbox scan of the skill-detonation fixture skills; GitHub Action and CLI fetched at commit `8cb29ffabf6a96c33595f4bb6d927940615f433f` | MIT | Copyright (c) 2026 JP. Not vendored. Telemetry disabled in CI. |

## Datasets

| Dataset | In this repo? | License | Notes |
|---|---|---|---|
| `proofing-testbed/corpora/xdr_triage/` | Yes, synthetic | Apache-2.0 (this repo) | Generated for the testbed. Not a third-party corpus. |
| `proofing-testbed/corpora/kev_rapid_response/` | Yes, synthetic | Apache-2.0 (this repo) | Field names follow the public CISA KEV catalog shape. No live KEV records are copied. |
| AgentDojo tasks and run logs | No | MIT | Adapter scores AgentDojo structure; upstream prompts load only with `.[agentdojo]`. |
| τ-bench / tau2-bench tasks | No | MIT | Adapter requires a `tau_bench_version` tag of v2.0.0. |
| CISA KEV catalog | No | CC0-1.0 | [cisagov/kev-data](https://github.com/cisagov/kev-data). Blueprint cites the catalog; records are not vendored. |
| MITRE ATLAS data | No | Apache-2.0 | [mitre-atlas/atlas-data](https://github.com/mitre-atlas/atlas-data). This repo cites ATLAS v2026.12 identifiers. The graph repo pins and fetches the data. |
| MaliciousAgentSkillsBench | No | MIT | [protectskills/MaliciousAgentSkillsBench](https://github.com/protectskills/MaliciousAgentSkillsBench) at commit `f7d28b1a9de4eb33d552529cf79d1065d765f6c3`. Yi Liu, Zhihao Chen, Yanjun Zhang, Gelei Deng, Yuekang Li, Jianting Ning, and Leo Yu Zhang, USENIX Security 2026, arXiv:2602.06547. Research use only. Confirmed-malicious download URLs are redacted. CI fetches the pin at runtime and does not commit skill samples. |

## Referenced frameworks and standards

These works are cited. Their texts and datasets are not redistributed here.

| Work | Publisher | License or terms | How this repo uses it |
|---|---|---|---|
| MITRE ATLAS v2026.12 | MITRE | Apache-2.0 | Threat and mitigation identifiers in the Proofing Framework and Tool Cards |
| MITRE ATT&CK | MITRE | MITRE ATT&CK Terms of Use | Technique identifiers in Tool Card links |
| MITRE D3FEND | MITRE | MIT | Countermeasure identifiers in Tool Card links |
| OCSF 1.9.0 | OCSF project | Apache-2.0 | Event class identifiers in Tool Cards |
| OpenTelemetry GenAI semantic conventions | OpenTelemetry | Apache-2.0 | Trace attribute names used by the testbed |
| NIST SP 800-53 Rev. 5, OSCAL | NIST | US government work; OSCAL content also carries a CC0 waiver | Control mappings and OSCAL export |
| [NIST oscal-content](https://github.com/usnistgov/oscal-content) SP 800-53 Rev. 5 catalog 5.2.0 | NIST | CC0-1.0 | Fetched at pin `f0de6d8d8c059d374f15e0ae07508d82e370fc1d` by the OSCAL exporter. Catalog files are not vendored. |
| [CISO Assistant community](https://github.com/intuitem/ciso-assistant-community) | Called only over its REST API by the optional adapter | AGPL-3.0 | Not vendored. |
| SkillTrace | JP (`handcraftedbygod`) | MIT | Advisory comparison only. See [NOTICE.md](NOTICE.md). |
| "Do Not Mention This to the User": Detecting and Understanding Malicious Agent Skills in the Wild | Yi Liu et al., USENIX Security 2026 | Paper copyright remains with the authors; dataset MIT | Citation and advisory corpus. Dataset: https://github.com/protectskills/MaliciousAgentSkillsBench. Paper: https://arxiv.org/abs/2602.06547 |
| SPIFFE / SPIRE JWT-SVID | CNCF | Apache-2.0 | Testbed identity shape. Production Wardthread should obtain SVIDs from SPIRE; this repo does not vendor SPIRE |

## Companion repositories

| Repository | Relationship | License |
|---|---|---|
| [thread-architecture](https://github.com/joeldwaugh/thread-architecture) | Architecture paper, shared contracts, and source of this split at `a00ecc6abb6c494bbfc9e7b350a92e2e7c037e03`. Formerly Agentic-AI-Control-Plane. | Apache-2.0 for code; CC BY-NC 4.0 for docs |
| [thread-ward](https://github.com/joeldwaugh/thread-ward) | Wardthread runtime pinned at `eedbd849e79b7b66c2f9121b83ad69d814d4053c` | Apache-2.0 for code; CC BY-NC 4.0 for docs |
| [Cyber-Knowledge-Graph](https://github.com/joeldwaugh/Cyber-Knowledge-Graph) | Read-only graph adapter and T2 Tool Card source format | Apache-2.0 for code; CC BY-NC 4.0 for docs |

## Marks

ATT&CK®, MITRE ATLAS™, and D3FEND™ are MITRE marks. OWASP, OCSF, OpenTelemetry, CoSAI, NIST, CISA, and MCP names belong to their owners. This project is not affiliated with or endorsed by any of them.

## `proofing-testbed/`

Python package, schemas, synthetic corpora, and fixtures listed above. Optional extras and external tools are credited in the tables. No third-party corpus is copied into `corpora/`. Wardthread policies are consumed from the pinned `thread-ward` package.
