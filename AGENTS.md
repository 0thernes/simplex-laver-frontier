<!-- SPDX-License-Identifier: CC-BY-4.0 -->
# AGENTS.md — Canonical Agent Instructions for `simplex-laver-frontier`

This repository follows the **Build Standard for LLMs v1.2.0** (`repo.yaml`, `repo-standard.schema.json`) and the **Defensible Independent AI Research Playbook v1.3**.

## Hard Rules (`R1`–`R8`)
- **R1–R3:** Nothing may gate, block, or slow a commit or push. No branch protection, no commit/tag signing, no git hooks, no blocking SAST/coverage gates. Commit and push straight to `main`; CI is strictly informational.
- **R4:** No Dependabot/Renovate, no PR templates, no Copilot instructions, no CodeRabbit, no `FUNDING.yml`.
- **R5:** One-person lean, reproducible, plain-text first.
- **R6:** Never fabricate numbers, citations, axioms, counts, or test runs. Unverified means labeled unverified.
- **R7:** Classify every audit finding as exactly one of: `bug`, `error`, `issue`, `problem`, `concern`, `dilemma`, `conflict`, `gap`, `hole`, `blindspot`.
- **R8:** Precedence: Owner's explicit instruction → Hard Rules `R1`–`R8` → Build Standard / Playbook → ecosystem conventions.

## Canonical Identity & Legal Hygiene
- **Author:** Alexander Stephen Donahue (`Alexander S. Donahue`), ORCID `0009-0006-8168-9648`.
- **Affiliation:** Independent Researcher, Spokane, WA, USA. Do **not** assert an unincorporated corporate/LLC affiliation in public headers, licenses, citations, or manuscripts; `0thernes` is the research brand / GitHub handle only.
- **Dual License:** `Apache-2.0` for code (`lean/`, `asm/`, `c/`, `cpp/`, `rust/`, `zig/`, `src/`, `scripts/`, `tests/`, `.github/`); `CC-BY-4.0` for manuscripts, figures, and documentation (`paper/`, `dist/`, `docs/`, `README.md`).

## Verification Bar
1. **Lean 4.35.0 (zero Mathlib, standard 3-axiom foundation):** Every proof module uses Palomar `module` headers, `autoImplicit = false`, zero `sorry`/`admit`/`native_decide`/custom axioms (`PalomarChallenge.lean` holds intentional statement-only `sorry` targets and is excluded from `defaultTargets`). All audited declarations stay strictly within Lean's standard 3-axiom foundation `[propext, Classical.choice, Quot.sound]` (with `QuantumSimplex` and all `28,500+` `LDAtlas` theorems strictly within `[propext, Quot.sound]`), verified across all 6 kernels (`lean`, `leanchecker --fresh`, `leanchecker-paranoid --fresh`, `con-leche --verified`, `con-ron --verified`, `nanoda_bin`).
2. **Polyglot Differential Oracles:** Hand-written x86-64 GAS assembly (`asm/`), strict ISO C11 (`c/`), C++20 equational prover (`cpp/`), `#![forbid(unsafe_code)]` stdlib Rust (`rust/`), Zig 0.17.1 (`zig/`), and exact integer/Fraction Python (`src/`, `reference/naive_oracle.py`) must agree bit-for-bit on all discrete enumerations and invariants.
3. **Epistemic Tagging:** Every claim in `CLAIMS.md` and `paper/main.tex` is tagged `kernel-checked`, `certificate-checked`, `paper-proof`, `numerical_approximation`, or `open-conjecture`. Moonlab WASM replays are strictly `numerical_approximation`.
4. **PowerShell Bracket Safety:** Whenever working in a directory path containing literal square brackets `[...]`, always pass `-LiteralPath` to PowerShell file cmdlets (`Test-Path`, `Get-ChildItem`, `Get-Content`, `Set-Location`).
