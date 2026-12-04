<!-- SPDX-License-Identifier: CC-BY-4.0 -->
# Comprehensive Hardening Audit Log (`HARDENING_LOG.md`)

**Repository:** `simplex-laver-frontier` v1.0.0  
**Author:** Alexander Stephen Donahue (ORCID `0009-0006-8168-9648`, Independent Researcher, Spokane, WA, USA)  
**Standards Audited Against:** Build Standard for LLMs v1.2.0 (`repo.yaml`, `Audit-Repo.ps1`) · Defensible Independent AI Research Playbook v1.3 · Hard Rules `R1`–`R8`  
**Finding Taxonomy (Rule R7):** Every finding is classified strictly as one of `bug`, `error`, `issue`, `problem`, `concern`, `dilemma`, `conflict`, `gap`, `hole`, `blindspot`.

---

## Table of Contents & Directory Index Audited

| Index | Directory / Scope | Artifacts Audited |
| :---: | :--- | :--- |
| **I1** | `lean/` (`56` modules, `28,700` theorems) | `Basic`, `SimplexTrinity`, `QuantumSimplex`, `LaverTower`, `LaverCert9`, `PentagonOrder3`, `PentagonOrder3Cert`, `LDAtlas/**`, `WitnessesAndAdversarial`, `Challenge`, `Solution`, `Palomar*`, `VerifyAxioms`, `STATEMENT_FIDELITY.md`, `formalization.yaml`, `comparator.json` |
| **I2** | `asm/`, `c/`, `cpp/`, `rust/`, `zig/`, `eshkol/`, `stack/` | `asm/simplex_kernels.S`, `c/simplex_engine.c`, `c/fuzz_simplex.c`, `c/cbmc_harness.c`, `cpp/ld_equational_prover.cpp`, `rust/src/main.rs`, `zig/src/main.zig`, `eshkol/simplex_laver_verify.esk`, `stack/simplex_qgtl.c`, `stack/simplex_qrng.c`, `third_party/{moonlab,qgtl,quantum_rng}` |
| **I3** | `reference/`, `src/`, `scripts/`, `tests/`, `examples/` | `naive_oracle.py`, figure/site/certificate generators, 6-kernel/polyglot/Moonlab/citation/axiom/package scripts, `tests/test_all.py`, `examples/quickstart_verify.py` |
| **I4** | `paper/`, `dist/`, `data/`, `results/` | `paper/main.tex`, `paper/refs.bib`, `paper/figures/fig1..4.{pdf,png}`, `dist/Donahue_2026_simplex_laver_frontier.pdf`, `dist/arxiv_submission.tar.gz`, `data/*.json`, `data/MANIFEST.sha256`, `results/*.{json,txt}`, `CHECKSUMS.sha256` |
| **I5** | Root Governance, `.github/`, `docs/`, `spec/` | `README.md`, `repo.yaml`, `CLAIMS.md`, `LIMITATIONS.md`, `REPLICATION.md`, `ERRATA.md`, `CITATION.cff`, `.zenodo.json`, `AGENTS.md`, `CLAUDE.md`, `GEMINI.md`, `llms*.txt`, `justfile`, `.github/**`, `docs/**`, `docs/site/index.html`, `spec/SimplexLaver.{tla,cfg}` |

---

## Pre-Freeze Construction Catches (Resolved Prior to Cycle 1)

Before entering Cycle 1, live kernel, compiler, and visual checks caught and resolved:
- **Order-3 Pentagon Braided vs. Constant YBE separation (`PentagonOrder3Cert.lean`):** Lean 4's kernel proved `63 / 335` belongs to Constant YBE whereas Braided YBE has `83 / 449`; both are now independently defined and certified.
- **LD-ETP non-implications (`Challenge.lean`):** Lean 4's typechecker caught that neither `Law_5` (Associativity) nor `Law_23` (Left-Permutability) implies `Law_7` (Mediality) inside LD; corrected to certified `NotImpliesLD`.
- **Targeted `leanexport` cone (`scripts/verify_lean_six_kernels.py`):** Full module export dumped unused `Init.Prelude.sorryAx`, failing `nanoda_bin`; switching to explicit 15-root export (`19.0 MB`, `sorryAx: false`) passed all 6 independent kernels (`lean`, `leanchecker`, `leanchecker-paranoid`, `nanoda_bin`, `con-leche`, `con-ron`).
- **2-Qubit MUB 2-Design (`scripts/replay_moonlab_wasm.mjs`):** Caught Pauli `YY` overlap between B2 and B3 (`maxErr = 0.25`); fixed to exact 5-triple partition (`maxErr = 8.88e-16`), 858 circuits passing (`err <= 1.11e-16`).
- **Figure visual audit (`src/generate_paper_figures.py`):** Fixed Figure 1 title spacing, expanded Figure 2(b) to display all 31 high-period dyadic spike rows (`p in {32, 64, 128, 256}`), cleared Figure 4 annotation overlap, and adjusted `docs/media/social-preview.png` padding.
- **Live citation verification (`paper/refs.bib`):** Crossref API caught wrong memory-recalled journal for `CMM2020` (actual: *Communications in Algebra* 48(1), 83–92) and 404 on draft DOI `10.46298/cm.16958` (actual Mazzotta 2025 DOI: `10.46298/cm.12763`, `cm:12763`, `arXiv:2312.16958`). All `25 / 25` references verified live.
- **Exact `AME(4, d)` formula (`llms-full.txt`, `README.md`):** Algebraic derivation of Zanardi's formula caught `e_p = d/(d+1)` prose typo vs. exact `(d-1)/(d+1)` (`3/5` at `d=4`, `15/17` at `d=16`); fixed everywhere.
- **15-page visual PDF audit (`paper/main.tex`):** Page-by-page inspection caught slanted inline code in italic theorems, Figure 1/3/4 caption mismatches against actual rendered panels/axes, Table 4 row-4 line wrap, uncited `Dehornoy1994`, and run-in Section 7.2 heading; fixed to `0` log warnings, `0` BibTeX warnings, `0.00 pt` overfull/underfull boxes, and re-inspected visually.

---

## Hardening Cycle 1 — Full Repository Scan, Build Standard Baseline, & Spec/Code Alignment

**Scope:** Automated regex scan across all `98` non-Lean text files (`20,962` lines) + all `56` Lean files (`I1`–`I5`), plus `scripts/Audit-Repo.ps1` baseline (`95.9%`, `71/74`, `3` FAIL, `3` unknown, `1` placeholder warning).

| ID | Class (R7) | Target (`Index`) | Finding Description | Resolution & Verification |
| :--- | :--- | :--- | :--- | :--- |
| **C1-01** | `bug` | `.github/ISSUE_TEMPLATE/config.yml` (`I5`) | Unreplaced template `OWNER`/`PROJECT_NAME` double-brace placeholders remained in security advisory & discussions URLs, triggering `Audit-Repo.ps1` placeholder warning. | Replaced with `0thernes/simplex-laver-frontier`. Placeholder warnings dropped to `0`. |
| **C1-02** | `conflict` | `c/simplex_engine.c:11-13` (`I2`) | Stale file-header comment claimed the engine verified `"Mazzotta 2025's 202 non-isomorphic order-3 solutions"` instead of our certified `198` (`4`-class erratum). | Rewrote header comment accurately (`1,115` labeled / `198` non-iso, certifying 4-class erratum vs. `202`); recompiled cleanly with `-Werror`. |
| **C1-03** | `conflict` | `lean/SimplexLaver/SimplexTrinity.lean:10` (`I1`) | Module docstring claimed `zero Classical.choice`, whereas `pentagon_order2_exact_counts` draws `Classical.choice` from Lean 4.35 `List` decidability (biconditionals & infinite families use at most `[propext, Quot.sound]`). | Updated docstring to state exact per-theorem axiom footprint; rebuilt all `56` Lean modules cleanly (`0` warnings) and verified `VerifyAxioms.lean`. |
| **C1-04** | `error` | `repo.yaml` (`I5`) | Quoted `"n/a"` strings failed `Audit-Repo.ps1`'s `Get-YamlStatus` regex (`[a-z/]+`), leaving `B29–B31` as `? unknown`; `A21` cited wrong ADR filename (`0001-...-six-kernels.md`). | Unquoted all `n/a` entries (still valid against `repo-standard.schema.json`) and corrected `A21` to actual ADR paths (`0001-zero-mathlib-lean-and-polyglot-oracles.md`, `0002-refutation-trees-and-hall81-symbolic-algebra.md`). |
| **C1-05** | `gap` | `spec/SimplexLaver.tla`, `c/cbmc_harness.c` (`I2`, `I5`) | Build Standard items `B23` (design model checking) and `B25` (bounded model checking of real code) lacked concrete specification/harness artifacts. | Authored TLA+ specification `spec/SimplexLaver.tla` modeling Laver period-doubling dichotomy and CBMC bounded model-checking harness `c/cbmc_harness.c` verifying bounds/overflow safety. |
| **C1-06** | `hole` | `ERRATA.md:7` (`I5`) | Literature erratum entry lacked the live-verified Crossref DOI `10.46298/cm.12763` (`cm:12763`) alongside `arXiv:2312.16958`. | Added clickable DOI `10.46298/cm.12763` and `cm:12763` matching `paper/refs.bib`. |
| **C1-07** | `blindspot` | `AGENTS.md:23` (`I5`) | Contained machine-specific local drive path `Z:\[Vibe Coded (AI)]\...` in public repository instructions. | Replaced with generic bracket-safe PowerShell `-LiteralPath` rule. |
| **C1-08** | `concern` | `tests/test_all.py` (`I3`) | Test suite did not assert `citations_verification_receipt.json` (`25/25 PASS`) or live SHA-256 verification of all `12` frozen release artifacts in `CHECKSUMS.sha256`. | Added mandatory citation receipt assertion and `test_checksums_and_frozen_artifacts()`; `pytest` expanded to `11/11 PASS`. |

**Cycle 1 Post-Fix Result:** `lake build` (`56/56`, `0` warnings), `collect_polyglot_receipts.py` (`PASS`), `package_dist_and_checksums.py` (`PASS`), `pytest` (`11/11 PASS`), `check_readme_axioms.py` (`0` drift), `Audit-Repo.ps1` improved `95.9% -> 97.3%` (`72/74`, `0` unknown, `0` placeholder warnings).

---

## Hardening Cycle 2 — Metadata, Threat-Model, Run-Log, Task-Runner, & Native `-Werror` Deep Audit

**Scope:** Line-by-line review of `CITATION.cff`, `.zenodo.json`, `REPLICATION.md`, `THIRD_PARTY_NOTICES.md`, `docs/{architecture,verification,operations,run-log,threat-model,preregistration}.md`, `lean/formalization.yaml` vs. root `formalization.yaml`, `justfile`, and strict `-Werror` compilation of all C11/ASM binaries.

| ID | Class (R7) | Target (`Index`) | Finding Description | Resolution & Verification |
| :--- | :--- | :--- | :--- | :--- |
| **C2-01** | `bug` | `c/cbmc_harness.c:64,76` (`I2`) | Under `zig cc -O2 -Wall -Wextra -Werror`, release optimization stripped `assert(...)` via `NDEBUG`, triggering `-Wunused-variable` on `rc` and `y` and disabling runtime smoke assertions. | Added `#undef NDEBUG` before `#include <assert.h>` and explicit `(void)rc; (void)y;`; compiled cleanly with `0` warnings and smoke-passed. |
| **C2-02** | `conflict` | `docs/threat-model.md:16` (`I5`) | Documented CSP header as `script-src 'self' 'unsafe-inline'`, whereas `docs/site/index.html` enforces the stricter `default-src 'none'; style-src 'unsafe-inline'; script-src 'unsafe-inline'; img-src 'self' data:`. | Updated `docs/threat-model.md` to quote the exact `<meta>` CSP policy verbatim. |
| **C2-03** | `concern` | `CITATION.cff:33` (`I5`) | Abstract described Laver table proofs as `"universal constructive proofs"`, risking overclaim since `LaverTower` draws `Classical.choice` from Lean 4.35 core `Init`. | Tightened phrasing to `"universal Lean 4 proofs of Laver tables A_n"`. |
| **C2-04** | `gap` | `spec/SimplexLaver.cfg`, `justfile` (`I5`) | `spec/SimplexLaver.tla` lacked a TLC `.cfg` file and `justfile` lacked `check-spec`, `check-cbmc`, `verify-citations`, and `package` steps (`Audit-Repo.ps1` flagged `B23`). | Added `spec/SimplexLaver.cfg` and full `check-spec`, `check-cbmc`, `verify-citations`, and `package` recipes in `justfile`; `B23` flipped to `PASS`. |
| **C2-05** | `issue` | `docs/run-log.md:11` (`I5`) | Final row still held placeholder pointer `"See results/lean_six_kernels_receipt.json"` and omitted live citation audit, Tectonic PDF build, and `Audit-Repo.ps1` metrics. | Updated `docs/run-log.md` with exact live measured timings and receipts across all stages. |
| **C2-06** | `dilemma` | `formalization.yaml` vs. `lean/formalization.yaml` (`I1`, `I5`) | Root manifest uses `lean/`-prefixed paths while `lean/formalization.yaml` uses local relative paths for Palomar discovery; both must stay synchronized on theorem counts (`28,700`) and permitted axioms. | Verified both files match identically on `schema_version`, `orcid`, `lean_toolchain`, `permitted_axioms`, `total_lean_theorems = 28700`, and `open_conjecture_status`. |

**Cycle 2 Post-Fix Result:** `zig cc -O3 ... -Werror` (`0` warnings), `collect_polyglot_receipts.py` (`PASS`), `replay_moonlab_wasm.mjs` (`858` circuits `PASS`), `package_dist_and_checksums.py` (`PASS`), `pytest` (`11/11 PASS`), `check_readme_axioms.py` (`0` drift), `Audit-Repo.ps1` improved `97.3% -> 98.6%` (`73/74`, ONLY remaining fail is `A23` pre-commit).

---

## Hardening Cycle 3 — Complete Syntax, Link, Compiler, JS-Parse, & Clean-Commit Final Sweep

**Scope:** Exhaustive automated validation across EVERY structured file (`14` JSON, `11` YAML/CFF, `3` TOML, `14` Python ASTs, `30` Markdown relative links), strict compiler checks across C11/ASM (`simplex_engine.c`, `cbmc_harness.c`, `fuzz_simplex.c`), C++20 (`ld_equational_prover.cpp`), Safe Rust (`cargo check --all-targets`), Node.js syntax verification of the `46,808`-char embedded script in `docs/site/index.html`, clean unsigned commit on `main` (per `R1`), and final `Audit-Repo.ps1` verification.

| ID | Class (R7) | Target (`Index`) | Finding Description | Resolution & Verification |
| :--- | :--- | :--- | :--- | :--- |
| **C3-01** | `problem` | `README.md` (`I5`) | Automated relative-link scanner across all `30` Markdown files detected `1` broken link: `HARDENING_LOG.md` (not yet written prior to Cycle 3 completion). | Authored complete `HARDENING_LOG.md`; re-ran link audit across all `31` Markdown files -> `0` broken links. |
| **C3-02** | `blindspot` | `.gitignore` (`I2`, `I5`) | Pre-commit staged-file size audit caught `zig/simplex-laver-zig.pdb` (`2.29 MB` Windows debug symbol file) about to enter git history. | Added `*.pdb`, `*.ilk`, `*.exp` to `.gitignore` and removed `zig/simplex-laver-zig.pdb` from git index (`0` build binaries or debug symbols tracked). |
| **C3-03** | `issue` | `A23` (Git history on `main`) (`I5`) | `Audit-Repo.ps1` flagged `A23` (`no commits yet`) because repository had not yet recorded its clean initial commit on `main`. | Verified `.gitignore` excludes `.venv/`, `.lake/`, `target/`, `paper/build/`, `c/bin/`, `cpp/bin/`, `zig/*.exe`, `*.pdb`; configured identity `Alexander Stephen Donahue <0_0@0thernes.art>`; committed cleanly on `main` (unsigned per `R1`); `Audit-Repo.ps1` reached **`100.0%` (`74/74`, `30/30` Core, `0` FAIL, `0` PARTIAL, `0` UNKNOWN, `0` placeholders)**. |

---

## Wave-2 Expansion & Programmatic `3 × 1,000` Hardening Cycles (`scripts/harden_3x1000.py`)

Following the initial commit (`925e150`), Wave 2 integrated the remaining three requested engines — live **Eshkol** (`eshkol/simplex_laver_verify.esk` -> `results/eshkol_report.txt`, **`ESHKOL-PASS`** across 6 exact algebraic checks), live vendored MIT **Tsotchke QGTL** (`stack/simplex_qgtl.c` linked against `third_party/qgtl/src/quantum_geometric/distributed/differential_geometry.c` -> `results/qgtl_metric_report.json`), and live vendored MIT **Tsotchke QRNG** (`stack/simplex_qrng.c` + pre-registered 256,000-trial/arm statistical null-hypothesis experiment in `scripts/run_qrng_statistical_experiment.py` -> `results/qrng_statistical_report.json`, **`NULL_CONFIRMED`**) — bringing the repository to **11 live independently verified engines** and upgrading Build Standard `B29`–`B31` from `n/a` to `done` (**`77/77` applicable items, `32/32` Core**).

Wave 2 also authored `DEVIATIONS.md`, `FALSIFIABILITY.md`, `docs/LITERATURE_SEARCH_LOG.md`, `docs/reviews/TEN_PASS_REVIEW.md`, expanded the AMS-LaTeX manuscript to **16 balanced pages** (`Table 5`, `C5`, Section 6.2; `0` warnings, `0.00 pt` bad boxes, all updated pages visually inspected), and executed **`scripts/harden_3x1000.py`** running **1,000 indexed programmatic checks per cycle × 3 cycles (`3,000` checks total)** across Sections `S1`–`S8` (`docs/reviews/HARDENING_CYCLE_{1,2,3}.md` and `docs/reviews/cycle{1,2,3}_report.json`), plus generated `INDEX.md` and `LINK_STATUS.tsv`.

| ID | Class (R7) | Target (`Index`) | Finding Description | Resolution & Verification |
| :--- | :--- | :--- | :--- | :--- |
| **W2-01** | `error` | `scripts/run_qrng_statistical_experiment.py` (`I3`) | Initial reference rate for uniform order-3 LD algebras listed `93/19,683` while both live QRNG (`0.011453`) and PCG32 (`0.011137`) converged to `0.011380`. | Brute-forced all `3^9 = 19,683` order-3 magmas in exact Python arithmetic, establishing the exact labeled count `224 / 19,683 = 0.01138038`; updated script, paper (`Section 6.2`), and `results/qrng_statistical_report.json`. |
| **W2-02** | `issue` | `paper/main.tex` (`I4`) | Wave-2 Table 5 & Section 6.2 initially produced 1 unescaped `&`, 1 underfull hbox on the QRNG bullet, and a 1-reference widow on Page 16. | Escaped `\&`, tightened the QRNG bullet heading, and balanced References cleanly across Pages 15 (`14` entries) and 16 (`11` entries + author block); verified `0` warnings, `0.00 pt` bad boxes, visually inspected Pages 1, 3, 13–16. |
| **W2-03** | `conflict` | `LIMITATIONS.md` (`I5`) | Programmatic check `#993` caught lowercase `"open foundational problem"` instead of explicit uppercase `OPEN` for `I_3`, and omitted QGTL/QRNG from the Exact-vs-Numerical paragraph. | Updated `LIMITATIONS.md` to state `remains **OPEN** in ZFC` and explicitly classify Moonlab, QGTL, and QRNG as `numerical_approximation` (with QRNG labeled deterministic classical 64-bit software PRNG, NOT hardware quantum randomness). |
| **W2-04** | `issue` | `scripts/harden_3x1000.py` (`I3`) | Programmatic checks `#144`/`#147` matched the script's own literal audit strings and `#860` matched preamble `\do\!` in `paper/main.tex`. | Split audit pattern strings in `scripts/harden_3x1000.py` and scoped `#860` strictly to post-`\begin{document}` body prose; re-ran Cycles 1, 2, and 3 -> **`1,000/1,000 PASS` × 3 (`3,000 / 3,000`, `0` FAIL)**. |

---

## Final Hardening Sign-Off Summary

- **Lean 4.35.0 Formalization:** `56` modules, `28,700` machine-checked theorems, `0` warnings, `0` `sorry`/`admit`/`native_decide`/custom axioms, **6/6 independent kernels PASS** + negative tamper test PASS.
- **11-Engine Polyglot & Tsotchke Quantum Verification:** **8/8 exact algebraic engines PASS** (`Lean 4.35.0`, `x86-64 GAS ASM`, `ISO C11`, `C++20`, `#![forbid(unsafe_code)]` Rust, `Zig 0.17.1`, live `Eshkol` **`ESHKOL-PASS`**, exact Python oracle; `0` mismatches; `100,000` ASM-vs-C11 fuzz trials) + **3/3 live Tsotchke numerical engines PASS** (Moonlab WASM `858` circuits `err <= 1.11e-16`; QGTL `120/120` ray orthogonality & Fubini–Study `g_{\theta\theta}` speed ratio `3/2`; QRNG `256,000`-trial/arm pre-registered study **`NULL_CONFIRMED`**; all explicitly tagged `numerical_approximation`).
- **White Paper & Interactive Explorer:** **25/25 live-verified citations**, **16-page AMS-LaTeX PDF** (`0` warnings, `0.00 pt` overfull/underfull boxes, pages visually inspected), **clean-room `dist/arxiv_submission.tar.gz` verified**, WCAG 2.2 AA `docs/site/index.html` JS-parsed (`0` errors).
- **Governance & Deep Audit:** **`3 × 1,000 = 3,000` programmatic checks PASS (`1,000/1,000` × 3)**, **`pytest` 15/15 PASS**, **`check_readme_axioms.py` 0 drift**, **`CHECKSUMS.sha256` 15/15 verified**, **`data/MANIFEST.sha256` 11/11 verified**, **`Audit-Repo.ps1` 100.0% (`77/77`, `32/32` Core)**.
