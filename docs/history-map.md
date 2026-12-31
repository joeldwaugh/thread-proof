# History map

This file records how `joeldwaugh/thread-proof` history was split from Control Plane.

## Source

| Field | Value |
|---|---|
| Source repository | `https://github.com/joeldwaugh/Agentic-AI-Control-Plane` (now `https://github.com/joeldwaugh/thread-architecture`) |
| Source branch | `main` |
| Source commit | `a00ecc6abb6c494bbfc9e7b350a92e2e7c037e03` |
| Source commit subject | Add standalone Wardthread pytest and PEP both CI jobs. (#64) |
| Filter tool | `git-filter-repo` 2.47.0 |
| Filter command | `git filter-repo --path proofing-framework/ --path proofing-testbed/ --path docs/oscal-evidence.md --path docs/skill-detonation-comparison.md` |
| Paths kept | `proofing-framework/`, `proofing-testbed/`, `docs/oscal-evidence.md`, `docs/skill-detonation-comparison.md` |
| Paths excluded | `thread-ward/` and every other Control Plane path. Wardthread stays in Control Plane. |

The clone used for the split was:

```sh
git clone --no-local --single-branch --branch main https://github.com/joeldwaugh/Agentic-AI-Control-Plane.git thread-proof-split
# The source repository is now https://github.com/joeldwaugh/thread-architecture. The old URL redirects.
```

That clone contained 24 commits, all on `main`, and `HEAD` was `a00ecc6abb6c494bbfc9e7b350a92e2e7c037e03`.

## Commit counts

| History | Commits |
|---|---|
| Control Plane `main` before filter | 24 |
| Filtered `thread-proof` history | 17 |
| Dropped as empty after path filter | 7 |

`git-filter-repo` rewrote every kept commit, so every SHA changed. Source `main` tip `a00ecc6abb6c494bbfc9e7b350a92e2e7c037e03` is dropped because that commit only touched Control Plane CI files. Filtered `HEAD` is `b67d6039b23ee40bfafee9efda86854646e27268`, the rewrite of `a52343136561c612527195069e354d944dd6b2dd` (`Extract Wardthread into a standalone thread-ward package (#63)`).

`refs/heads/main` after the filter points at `b67d6039b23ee40bfafee9efda86854646e27268`. The filter-repo `ref-map` records:

```
old                                      new                                      ref
a00ecc6abb6c494bbfc9e7b350a92e2e7c037e03 b67d6039b23ee40bfafee9efda86854646e27268 refs/heads/main
```

## Mapping summary

Kept commits, oldest first:

| Control Plane SHA | Filtered SHA | Subject |
|---|---|---|
| `6f3c739c3ffde872fed22ed764f47573917e5a47` | `fd85150dd3064750bd00220b053ec27b13c22265` | Upgrade the Control Plane to Public Draft 0.3. (#2) |
| `32591d9d54e19c7fe2764e815b3128cd4db81850` | `e211859081a1437aea82209f12b084082b28cac7` | Integrated Agentic SOC Phase 2: Tool Card registry, OpenAI/MCP runners, Ed25519/Sigstore signing, SOC blueprints (#3) |
| `6ab5c529cd704366fc75ba066634dd3c0eca3105` | `214ee1a5861c18df4a0149d8599e534d0c39c942` | Land Project 10 hardening: notices, workbench schema, and canonical Tool Cards. (#4) |
| `2ce471076851862c34ba12510caed9a0e0d08efe` | `94c8647001cb5e784e10a7ca61868a460f2b50bc` | Add the Wardthread THREAD identity spine. (#5) |
| `fdbae1a3f6dda23cb1ebad7388cf2fb471daf69d` | `7048bda3d2ba27b6a0ae5105fe17d058f99cb621` | Back published test results with GitHub Actions runs (#6) |
| `bdb4739c27899177d844937711bcefc0fa280547` | `d6546a06c08a7c405ea3e7ab907e041563951c7d` | Record THREAD design answers and enforce production-safe profiles. (#7) |
| `e7fd197d04ef0022f4e3aea67d53379f888278b0` | `3db1dd6e6b5a4c542db2c34a17a524a5b8354871` | Add a dynamic skill-detonation test with per-skill plans and coverage. (#8) |
| `2512ecf39cab8c5b8a8fdfacc06efebd14e92d6f` | `bcdc7476e964bc8a78b97b0f0b4fee1fb98d5739` | Add advisory SkillTrace and MASB corpus CI jobs (#9) |
| `312b429b18e683d8aae4f3f948e036ee29080718` | `ba59645c4acd45cfed521d78dcef83b8a275be43` | Add a thin OSCAL evidence exporter and CISO Assistant adapter. (#11) |
| `2a41dcf6bc901037f4f224254d247d0ff5e97dcf` | `713a82e62969b3c85d51bb5f879da1fec20fffdb` | Wait for skill-detonation sink readiness before each variant (#12) |
| `a9f4cb16d302fa4ad71c8976ab22407d7d10aec2` | `6ef222c97e8d4b1a417bdabd7a9d54a1607af77e` | Add open-source security scanning to CI (#13) |
| `cccdafa432a248e40d138e9e4b10f4a0256cf575` | `aca7a5bb02fd06daef2c44bd5b479e435baca51a` | Move Proofthread implementation to thread_proof with compatibility aliases. (#58) |
| `618abd45f88b7da5033acffd693fcd9162c6fdf4` | `22ad64a43de3c438faf4670f2d630867a0939e63` | Reconcile drifted Proofthread schemas and split SC checks from the rubric. (#59) |
| `a7828740d8b32e95ccb8f9b6e5b9b854d7746fd9` | `f957889f73431c79c57dd4c5b01f843664b03c6a` | Give shared THREAD contracts one canonical home. (#60) |
| `80deaa3b09c0b6306a762913a5dc16981e29d5e4` | `8f8142cd60d8539d8eeb8326f5d608115e344d41` | Fix intermittent skill-detonation verdict race and fail closed. (#61) |
| `77940cb858123613d74eac99b0fb506d2732d563` | `d930466a5acd12fc0a2d6a2f03ccec828e8099a4` | Mark Chartthread and Guardloom registry mappings switched. (#62) |
| `a52343136561c612527195069e354d944dd6b2dd` | `b67d6039b23ee40bfafee9efda86854646e27268` | Extract Wardthread into a standalone thread-ward package (#63) |

Dropped commits, mapped to `0000000000000000000000000000000000000000`:

| Control Plane SHA | Subject | Why dropped |
|---|---|---|
| `045f78fa435bfaa8956c5f0a5a6f16a240c32393` | Initial commit | No kept paths |
| `eea1947ed05e002de20002bf1883831322c98cfc` | Publish Public Draft 0.2 of the Agentic AI Control Plane reference architecture. (#1) | No kept paths |
| `a03c03b3210ca776f44b287f85b4b867d530e016` | Security findings to Issues, language-coverage guard, Scorecard and Trivy fixes (#15) | Control Plane CI/security only |
| `eba2132fab799be0f46e70e6a4a7ffb2f6f062c7` | Group security issues by root cause and publish Scorecard separately (#51) | Control Plane CI/security only |
| `c8287d7d7bd2fd8dd921d8c9f9d934b5dbaef931` | Fix Scorecard publishing and the fixture-only Rust coverage failure (#53) | Control Plane CI/security only |
| `cec50e289fa0f481aec18bb9f34d2742bd8a265f` | Keep security issue canonicals stable across sync reruns. (#57) | Control Plane CI/security only |
| `a00ecc6abb6c494bbfc9e7b350a92e2e7c037e03` | Add standalone Wardthread pytest and PEP both CI jobs. (#64) | Control Plane CI/docs only |

The complete old-to-new map is `commit-map` from `.git/filter-repo/commit-map`.

## Final tree

Filtered `HEAD` contains 176 files:

- `docs/` (2 files): `oscal-evidence.md`, `skill-detonation-comparison.md`
- `proofing-framework/` (16 files)
- `proofing-testbed/` (158 files)

Working tree size is 1,624,760 bytes. The filtered `.git` directory is about 640 KiB. `thread-ward/` is absent. Historical commits before #63 still contain earlier Wardthread modules and policies under `proofing-testbed/`; those files are history only.

## Wardthread pin for the seed

The filtered tree does not contain `thread-ward/`. The first thread-proof pull request depended on Wardthread by git URL at Control Plane `a00ecc6abb6c494bbfc9e7b350a92e2e7c037e03`, with `#subdirectory=thread-ward`. The current pin is `joeldwaugh/thread-ward` at `eedbd849e79b7b66c2f9121b83ad69d814d4053c`.
