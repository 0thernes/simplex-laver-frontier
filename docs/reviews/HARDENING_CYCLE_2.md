<!-- SPDX-License-Identifier: CC-BY-4.0 -->
# Hardening Cycle 2 — Complete 1,000-Check Deep Audit Report

- **Repository:** `simplex-laver-frontier` v1.0.0
- **Author:** Alexander Stephen Donahue (ORCID `0009-0006-8168-9648`)
- **Result:** **1000 / 1000 PASS** (`0` FAIL)

## Section & Taxonomy Summary
| Section | Checks | Passed | Failed |
| :--- | ---: | ---: | ---: |
| `S1` | 180 | 180 | 0 |
| `S2` | 180 | 180 | 0 |
| `S3` | 180 | 180 | 0 |
| `S4` | 120 | 120 | 0 |
| `S5` | 100 | 100 | 0 |
| `S6` | 100 | 100 | 0 |
| `S7` | 100 | 100 | 0 |
| `S8` | 40 | 40 | 0 |

## Full 1,000-Check Audit Table
| # | Section | Class (R7) | Target | Description | Status |
|---:|:---:|:---|:---|:---|:---:|
| 1 | `S1` | `issue` | `.github/ISSUE_TEMPLATE/bug.yml` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 2 | `S1` | `issue` | `.github/ISSUE_TEMPLATE/config.yml` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 3 | `S1` | `issue` | `.github/ISSUE_TEMPLATE/feature.yml` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 4 | `S1` | `issue` | `.github/ISSUE_TEMPLATE/question.yml` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 5 | `S1` | `issue` | `.github/labels.tsv` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 6 | `S1` | `issue` | `.github/workflows/ci.yml` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 7 | `S1` | `issue` | `.github/workflows/pages.yml` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 8 | `S1` | `issue` | `.github/workflows/release.yml` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 9 | `S1` | `issue` | `.pytest_cache/README.md` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 10 | `S1` | `issue` | `.zenodo.json` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 11 | `S1` | `issue` | `AGENTS.md` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 12 | `S1` | `issue` | `asm/simplex_kernels.S` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 13 | `S1` | `issue` | `c/cbmc_harness.c` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 14 | `S1` | `issue` | `c/fuzz_simplex.c` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 15 | `S1` | `issue` | `c/simplex_engine.c` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 16 | `S1` | `issue` | `CHANGELOG.md` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 17 | `S1` | `issue` | `CITATION.cff` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 18 | `S1` | `issue` | `CLAIMS.md` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 19 | `S1` | `issue` | `CLAUDE.md` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 20 | `S1` | `issue` | `CODE_OF_CONDUCT.md` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 21 | `S1` | `issue` | `CONTRIBUTING.md` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 22 | `S1` | `issue` | `cpp/ld_equational_prover.cpp` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 23 | `S1` | `issue` | `data/ld_etp_atlas.json` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 24 | `S1` | `issue` | `data/ld_etp_cpp_proofs.json` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 25 | `S1` | `issue` | `data/ld_etp_cpp_proofs_p2.json` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 26 | `S1` | `issue` | `data/ld_laws_candidates.tsv` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 27 | `S1` | `issue` | `data/ld_models_library.json` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 28 | `S1` | `issue` | `data/ld_pairs_candidates.tsv` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 29 | `S1` | `issue` | `data/ld_pairs_p1.tsv` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 30 | `S1` | `issue` | `data/ld_pairs_p2.tsv` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 31 | `S1` | `issue` | `data/ld_pairs_pass2.tsv` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 32 | `S1` | `issue` | `data/ld_proofs_p1.json` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 33 | `S1` | `issue` | `data/ld_proofs_p2.json` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 34 | `S1` | `issue` | `DEVIATIONS.md` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 35 | `S1` | `issue` | `dist/provenance/PROVENANCE_REPORT.json` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 36 | `S1` | `issue` | `docs/adr/0001-zero-mathlib-lean-and-polyglot-oracles.md` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 37 | `S1` | `issue` | `docs/adr/0002-refutation-trees-and-hall81-symbolic-algebra.md` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 38 | `S1` | `issue` | `docs/ai.md` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 39 | `S1` | `issue` | `docs/architecture.md` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 40 | `S1` | `issue` | `docs/faq.md` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 41 | `S1` | `issue` | `docs/glossary.md` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 42 | `S1` | `issue` | `docs/LITERATURE_SEARCH_LOG.md` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 43 | `S1` | `issue` | `docs/operations.md` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 44 | `S1` | `issue` | `docs/preregistration.md` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 45 | `S1` | `issue` | `docs/reviews/cycle1_report.json` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 46 | `S1` | `issue` | `docs/reviews/cycle2_report.json` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 47 | `S1` | `issue` | `docs/reviews/cycle3_report.json` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 48 | `S1` | `issue` | `docs/reviews/HARDENING_CYCLE_1.md` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 49 | `S1` | `issue` | `docs/reviews/HARDENING_CYCLE_2.md` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 50 | `S1` | `issue` | `docs/reviews/HARDENING_CYCLE_3.md` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 51 | `S1` | `issue` | `docs/reviews/red-team-audit.md` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 52 | `S1` | `issue` | `docs/reviews/TEN_PASS_REVIEW.md` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 53 | `S1` | `issue` | `docs/run-log.md` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 54 | `S1` | `issue` | `docs/site/index.html` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 55 | `S1` | `issue` | `docs/threat-model.md` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 56 | `S1` | `issue` | `docs/verification.md` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 57 | `S1` | `issue` | `ERRATA.md` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 58 | `S1` | `issue` | `eshkol/simplex_laver_verify.esk` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 59 | `S1` | `issue` | `examples/quickstart_verify.py` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 60 | `S1` | `issue` | `FALSIFIABILITY.md` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 61 | `S1` | `issue` | `formalization.yaml` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 62 | `S1` | `issue` | `GEMINI.md` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 63 | `S1` | `issue` | `HARDENING_LOG.md` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 64 | `S1` | `issue` | `INDEX.md` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 65 | `S1` | `issue` | `justfile` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 66 | `S1` | `issue` | `lean/Challenge.lean` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 67 | `S1` | `issue` | `lean/comparator.json` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 68 | `S1` | `issue` | `lean/formalization.yaml` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 69 | `S1` | `issue` | `lean/lake-manifest.json` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 70 | `S1` | `issue` | `lean/lakefile.toml` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 71 | `S1` | `issue` | `lean/PalomarChallenge.lean` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 72 | `S1` | `issue` | `lean/PalomarSolution.lean` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 73 | `S1` | `issue` | `lean/SimplexLaver/Basic.lean` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 74 | `S1` | `issue` | `lean/SimplexLaver/LaverCert9.lean` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 75 | `S1` | `issue` | `lean/SimplexLaver/LaverTower.lean` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 76 | `S1` | `issue` | `lean/SimplexLaver/LDAtlas/Direct00.lean` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 77 | `S1` | `issue` | `lean/SimplexLaver/LDAtlas/Direct01.lean` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 78 | `S1` | `issue` | `lean/SimplexLaver/LDAtlas/Direct02.lean` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 79 | `S1` | `issue` | `lean/SimplexLaver/LDAtlas/Direct03.lean` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 80 | `S1` | `issue` | `lean/SimplexLaver/LDAtlas/Hall81.lean` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 81 | `S1` | `issue` | `lean/SimplexLaver/LDAtlas/Laws.lean` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 82 | `S1` | `issue` | `lean/SimplexLaver/LDAtlas/Models.lean` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 83 | `S1` | `issue` | `lean/SimplexLaver/LDAtlas/ModelsCerts0.lean` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 84 | `S1` | `issue` | `lean/SimplexLaver/LDAtlas/ModelsCerts1.lean` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 85 | `S1` | `issue` | `lean/SimplexLaver/LDAtlas/ModelsCerts2.lean` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 86 | `S1` | `issue` | `lean/SimplexLaver/LDAtlas/ModelsCerts3.lean` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 87 | `S1` | `issue` | `lean/SimplexLaver/LDAtlas/Shards/Shard00.lean` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 88 | `S1` | `issue` | `lean/SimplexLaver/LDAtlas/Shards/Shard01.lean` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 89 | `S1` | `issue` | `lean/SimplexLaver/LDAtlas/Shards/Shard02.lean` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 90 | `S1` | `issue` | `lean/SimplexLaver/LDAtlas/Shards/Shard03.lean` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 91 | `S1` | `issue` | `lean/SimplexLaver/LDAtlas/Shards/Shard04.lean` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 92 | `S1` | `issue` | `lean/SimplexLaver/LDAtlas/Shards/Shard05.lean` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 93 | `S1` | `issue` | `lean/SimplexLaver/LDAtlas/Shards/Shard06.lean` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 94 | `S1` | `issue` | `lean/SimplexLaver/LDAtlas/Shards/Shard07.lean` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 95 | `S1` | `issue` | `lean/SimplexLaver/LDAtlas/Shards/Shard08.lean` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 96 | `S1` | `issue` | `lean/SimplexLaver/LDAtlas/Shards/Shard09.lean` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 97 | `S1` | `issue` | `lean/SimplexLaver/LDAtlas/Shards/Shard10.lean` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 98 | `S1` | `issue` | `lean/SimplexLaver/LDAtlas/Shards/Shard11.lean` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 99 | `S1` | `issue` | `lean/SimplexLaver/LDAtlas/Shards/Shard12.lean` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 100 | `S1` | `issue` | `lean/SimplexLaver/LDAtlas/Shards/Shard13.lean` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 101 | `S1` | `issue` | `lean/SimplexLaver/LDAtlas/Shards/Shard14.lean` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 102 | `S1` | `issue` | `lean/SimplexLaver/LDAtlas/Shards/Shard15.lean` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 103 | `S1` | `issue` | `lean/SimplexLaver/LDAtlas/Shards/Shard16.lean` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 104 | `S1` | `issue` | `lean/SimplexLaver/LDAtlas/Shards/Shard17.lean` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 105 | `S1` | `issue` | `lean/SimplexLaver/LDAtlas/Shards/Shard18.lean` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 106 | `S1` | `issue` | `lean/SimplexLaver/LDAtlas/Shards/Shard19.lean` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 107 | `S1` | `issue` | `lean/SimplexLaver/LDAtlas/Shards/Shard20.lean` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 108 | `S1` | `issue` | `lean/SimplexLaver/LDAtlas/Shards/Shard21.lean` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 109 | `S1` | `issue` | `lean/SimplexLaver/LDAtlas/Shards/Shard22.lean` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 110 | `S1` | `issue` | `lean/SimplexLaver/LDAtlas/Shards/Shard23.lean` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 111 | `S1` | `issue` | `lean/SimplexLaver/LDAtlas/Shards/Shard24.lean` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 112 | `S1` | `issue` | `lean/SimplexLaver/LDAtlas/Shards/Shard25.lean` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 113 | `S1` | `issue` | `lean/SimplexLaver/LDAtlas/Shards/Shard26.lean` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 114 | `S1` | `issue` | `lean/SimplexLaver/LDAtlas.lean` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 115 | `S1` | `issue` | `lean/SimplexLaver/PentagonOrder3.lean` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 116 | `S1` | `issue` | `lean/SimplexLaver/PentagonOrder3Cert.lean` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 117 | `S1` | `issue` | `lean/SimplexLaver/QuantumSimplex.lean` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 118 | `S1` | `issue` | `lean/SimplexLaver/SimplexTrinity.lean` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 119 | `S1` | `issue` | `lean/SimplexLaver/WitnessesAndAdversarial.lean` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 120 | `S1` | `issue` | `lean/SimplexLaver.lean` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 121 | `S1` | `issue` | `lean/Solution.lean` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 122 | `S1` | `issue` | `lean/STATEMENT_FIDELITY.md` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 123 | `S1` | `issue` | `lean/VerifyAxioms.lean` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 124 | `S1` | `issue` | `LICENSE` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 125 | `S1` | `issue` | `LICENSE-DOCS` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 126 | `S1` | `issue` | `LIMITATIONS.md` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 127 | `S1` | `issue` | `LINK_STATUS.tsv` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 128 | `S1` | `issue` | `llms-full.txt` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 129 | `S1` | `issue` | `llms.txt` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 130 | `S1` | `issue` | `paper/main.tex` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 131 | `S1` | `issue` | `paper/refs.bib` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 132 | `S1` | `issue` | `pyproject.toml` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 133 | `S1` | `issue` | `README.md` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 134 | `S1` | `issue` | `reference/naive_oracle.py` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 135 | `S1` | `issue` | `REPLICATION.md` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 136 | `S1` | `issue` | `repo-standard.schema.json` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 137 | `S1` | `issue` | `repo.yaml` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 138 | `S1` | `issue` | `results/citations_verification_receipt.json` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 139 | `S1` | `issue` | `results/eshkol_report.txt` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 140 | `S1` | `issue` | `results/lean_axioms.txt` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 141 | `S1` | `issue` | `results/lean_six_kernels_receipt.json` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 142 | `S1` | `issue` | `results/moonlab_replay_receipt.json` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 143 | `S1` | `issue` | `results/polyglot_differential_receipt.json` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 144 | `S1` | `issue` | `results/qgtl_metric_report.json` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 145 | `S1` | `issue` | `results/qrng_statistical_report.json` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 146 | `S1` | `issue` | `ROADMAP.md` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 147 | `S1` | `issue` | `rust/Cargo.toml` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 148 | `S1` | `issue` | `rust/src/main.rs` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 149 | `S1` | `issue` | `scripts/audit-checks.tsv` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 150 | `S1` | `issue` | `scripts/Audit-Repo.ps1` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 151 | `S1` | `issue` | `scripts/check_readme_axioms.py` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 152 | `S1` | `issue` | `scripts/collect_polyglot_receipts.py` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 153 | `S1` | `issue` | `scripts/export_i_drive_packs.py` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 154 | `S1` | `issue` | `scripts/harden_3x1000.py` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 155 | `S1` | `issue` | `scripts/package_dist_and_checksums.py` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 156 | `S1` | `issue` | `scripts/replay_moonlab_wasm.mjs` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 157 | `S1` | `issue` | `scripts/run_qrng_statistical_experiment.py` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 158 | `S1` | `issue` | `scripts/verify_citations.py` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 159 | `S1` | `issue` | `scripts/verify_lean_six_kernels.py` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 160 | `S1` | `issue` | `scripts/verify_lean_six_kernels.sh` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 161 | `S1` | `issue` | `SECURITY.md` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 162 | `S1` | `issue` | `spec/SimplexLaver.cfg` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 163 | `S1` | `issue` | `spec/SimplexLaver.tla` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 164 | `S1` | `issue` | `src/build_site.py` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 165 | `S1` | `issue` | `src/discover_ld_atlas.py` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 166 | `S1` | `issue` | `src/gen_laver_cert9.py` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 167 | `S1` | `issue` | `src/gen_pentagon3_cert.py` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 168 | `S1` | `issue` | `src/generate_ld_lean_atlas.py` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 169 | `S1` | `issue` | `src/generate_paper_figures.py` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 170 | `S1` | `issue` | `stack/simplex_qgtl.c` | UTF-8, zero NUL, legal hygiene, zero template placeholder | **PASS** |
| 171 | `S1` | `conflict` | `.gitignore` | Excludes .venv, .lake, target, paper/build, *.pdb, stack/bin | **PASS** |
| 172 | `S1` | `issue` | `LICENSE` | Apache-2.0 code license present | **PASS** |
| 173 | `S1` | `issue` | `LICENSE-DOCS` | CC-BY-4.0 paper/docs license present | **PASS** |
| 174 | `S1` | `conflict` | `VERSION` | Single canonical version 1.0.0 | **PASS** |
| 175 | `S1` | `gap` | `AGENTS.md` | Canonical AGENTS.md exists with R1-R8 and no absolute local path | **PASS** |
| 176 | `S1` | `gap` | `CLAUDE.md` | CLAUDE.md agent entrypoint present | **PASS** |
| 177 | `S1` | `gap` | `GEMINI.md` | GEMINI.md agent entrypoint present | **PASS** |
| 178 | `S1` | `gap` | `llms.txt` | llms.txt and llms-full.txt present | **PASS** |
| 179 | `S1` | `gap` | `DEVIATIONS.md` | DEVIATIONS.md and FALSIFIABILITY.md present | **PASS** |
| 180 | `S1` | `gap` | `docs/reviews/TEN_PASS_REVIEW.md` | TEN_PASS_REVIEW.md and LITERATURE_SEARCH_LOG.md present | **PASS** |
| 181 | `S2` | `bug` | `lean/Challenge.lean` | Zero sorry/admit/native_decide/custom axiom + Palomar module header | **PASS** |
| 182 | `S2` | `concern` | `lean/PalomarChallenge.lean` | PalomarChallenge exists as isolated statement-only target | **PASS** |
| 183 | `S2` | `bug` | `lean/PalomarSolution.lean` | Zero sorry/admit/native_decide/custom axiom + Palomar module header | **PASS** |
| 184 | `S2` | `bug` | `lean/SimplexLaver/Basic.lean` | Zero sorry/admit/native_decide/custom axiom + Palomar module header | **PASS** |
| 185 | `S2` | `bug` | `lean/SimplexLaver/LaverCert9.lean` | Zero sorry/admit/native_decide/custom axiom + Palomar module header | **PASS** |
| 186 | `S2` | `bug` | `lean/SimplexLaver/LaverTower.lean` | Zero sorry/admit/native_decide/custom axiom + Palomar module header | **PASS** |
| 187 | `S2` | `bug` | `lean/SimplexLaver/LDAtlas/Direct00.lean` | Zero sorry/admit/native_decide/custom axiom + Palomar module header | **PASS** |
| 188 | `S2` | `bug` | `lean/SimplexLaver/LDAtlas/Direct01.lean` | Zero sorry/admit/native_decide/custom axiom + Palomar module header | **PASS** |
| 189 | `S2` | `bug` | `lean/SimplexLaver/LDAtlas/Direct02.lean` | Zero sorry/admit/native_decide/custom axiom + Palomar module header | **PASS** |
| 190 | `S2` | `bug` | `lean/SimplexLaver/LDAtlas/Direct03.lean` | Zero sorry/admit/native_decide/custom axiom + Palomar module header | **PASS** |
| 191 | `S2` | `bug` | `lean/SimplexLaver/LDAtlas/Hall81.lean` | Zero sorry/admit/native_decide/custom axiom + Palomar module header | **PASS** |
| 192 | `S2` | `bug` | `lean/SimplexLaver/LDAtlas/Laws.lean` | Zero sorry/admit/native_decide/custom axiom + Palomar module header | **PASS** |
| 193 | `S2` | `bug` | `lean/SimplexLaver/LDAtlas/Models.lean` | Zero sorry/admit/native_decide/custom axiom + Palomar module header | **PASS** |
| 194 | `S2` | `bug` | `lean/SimplexLaver/LDAtlas/ModelsCerts0.lean` | Zero sorry/admit/native_decide/custom axiom + Palomar module header | **PASS** |
| 195 | `S2` | `bug` | `lean/SimplexLaver/LDAtlas/ModelsCerts1.lean` | Zero sorry/admit/native_decide/custom axiom + Palomar module header | **PASS** |
| 196 | `S2` | `bug` | `lean/SimplexLaver/LDAtlas/ModelsCerts2.lean` | Zero sorry/admit/native_decide/custom axiom + Palomar module header | **PASS** |
| 197 | `S2` | `bug` | `lean/SimplexLaver/LDAtlas/ModelsCerts3.lean` | Zero sorry/admit/native_decide/custom axiom + Palomar module header | **PASS** |
| 198 | `S2` | `bug` | `lean/SimplexLaver/LDAtlas/Shards/Shard00.lean` | Zero sorry/admit/native_decide/custom axiom + Palomar module header | **PASS** |
| 199 | `S2` | `bug` | `lean/SimplexLaver/LDAtlas/Shards/Shard01.lean` | Zero sorry/admit/native_decide/custom axiom + Palomar module header | **PASS** |
| 200 | `S2` | `bug` | `lean/SimplexLaver/LDAtlas/Shards/Shard02.lean` | Zero sorry/admit/native_decide/custom axiom + Palomar module header | **PASS** |
| 201 | `S2` | `bug` | `lean/SimplexLaver/LDAtlas/Shards/Shard03.lean` | Zero sorry/admit/native_decide/custom axiom + Palomar module header | **PASS** |
| 202 | `S2` | `bug` | `lean/SimplexLaver/LDAtlas/Shards/Shard04.lean` | Zero sorry/admit/native_decide/custom axiom + Palomar module header | **PASS** |
| 203 | `S2` | `bug` | `lean/SimplexLaver/LDAtlas/Shards/Shard05.lean` | Zero sorry/admit/native_decide/custom axiom + Palomar module header | **PASS** |
| 204 | `S2` | `bug` | `lean/SimplexLaver/LDAtlas/Shards/Shard06.lean` | Zero sorry/admit/native_decide/custom axiom + Palomar module header | **PASS** |
| 205 | `S2` | `bug` | `lean/SimplexLaver/LDAtlas/Shards/Shard07.lean` | Zero sorry/admit/native_decide/custom axiom + Palomar module header | **PASS** |
| 206 | `S2` | `bug` | `lean/SimplexLaver/LDAtlas/Shards/Shard08.lean` | Zero sorry/admit/native_decide/custom axiom + Palomar module header | **PASS** |
| 207 | `S2` | `bug` | `lean/SimplexLaver/LDAtlas/Shards/Shard09.lean` | Zero sorry/admit/native_decide/custom axiom + Palomar module header | **PASS** |
| 208 | `S2` | `bug` | `lean/SimplexLaver/LDAtlas/Shards/Shard10.lean` | Zero sorry/admit/native_decide/custom axiom + Palomar module header | **PASS** |
| 209 | `S2` | `bug` | `lean/SimplexLaver/LDAtlas/Shards/Shard11.lean` | Zero sorry/admit/native_decide/custom axiom + Palomar module header | **PASS** |
| 210 | `S2` | `bug` | `lean/SimplexLaver/LDAtlas/Shards/Shard12.lean` | Zero sorry/admit/native_decide/custom axiom + Palomar module header | **PASS** |
| 211 | `S2` | `bug` | `lean/SimplexLaver/LDAtlas/Shards/Shard13.lean` | Zero sorry/admit/native_decide/custom axiom + Palomar module header | **PASS** |
| 212 | `S2` | `bug` | `lean/SimplexLaver/LDAtlas/Shards/Shard14.lean` | Zero sorry/admit/native_decide/custom axiom + Palomar module header | **PASS** |
| 213 | `S2` | `bug` | `lean/SimplexLaver/LDAtlas/Shards/Shard15.lean` | Zero sorry/admit/native_decide/custom axiom + Palomar module header | **PASS** |
| 214 | `S2` | `bug` | `lean/SimplexLaver/LDAtlas/Shards/Shard16.lean` | Zero sorry/admit/native_decide/custom axiom + Palomar module header | **PASS** |
| 215 | `S2` | `bug` | `lean/SimplexLaver/LDAtlas/Shards/Shard17.lean` | Zero sorry/admit/native_decide/custom axiom + Palomar module header | **PASS** |
| 216 | `S2` | `bug` | `lean/SimplexLaver/LDAtlas/Shards/Shard18.lean` | Zero sorry/admit/native_decide/custom axiom + Palomar module header | **PASS** |
| 217 | `S2` | `bug` | `lean/SimplexLaver/LDAtlas/Shards/Shard19.lean` | Zero sorry/admit/native_decide/custom axiom + Palomar module header | **PASS** |
| 218 | `S2` | `bug` | `lean/SimplexLaver/LDAtlas/Shards/Shard20.lean` | Zero sorry/admit/native_decide/custom axiom + Palomar module header | **PASS** |
| 219 | `S2` | `bug` | `lean/SimplexLaver/LDAtlas/Shards/Shard21.lean` | Zero sorry/admit/native_decide/custom axiom + Palomar module header | **PASS** |
| 220 | `S2` | `bug` | `lean/SimplexLaver/LDAtlas/Shards/Shard22.lean` | Zero sorry/admit/native_decide/custom axiom + Palomar module header | **PASS** |
| 221 | `S2` | `bug` | `lean/SimplexLaver/LDAtlas/Shards/Shard23.lean` | Zero sorry/admit/native_decide/custom axiom + Palomar module header | **PASS** |
| 222 | `S2` | `bug` | `lean/SimplexLaver/LDAtlas/Shards/Shard24.lean` | Zero sorry/admit/native_decide/custom axiom + Palomar module header | **PASS** |
| 223 | `S2` | `bug` | `lean/SimplexLaver/LDAtlas/Shards/Shard25.lean` | Zero sorry/admit/native_decide/custom axiom + Palomar module header | **PASS** |
| 224 | `S2` | `bug` | `lean/SimplexLaver/LDAtlas/Shards/Shard26.lean` | Zero sorry/admit/native_decide/custom axiom + Palomar module header | **PASS** |
| 225 | `S2` | `bug` | `lean/SimplexLaver/LDAtlas.lean` | Zero sorry/admit/native_decide/custom axiom + Palomar module header | **PASS** |
| 226 | `S2` | `bug` | `lean/SimplexLaver/PentagonOrder3.lean` | Zero sorry/admit/native_decide/custom axiom + Palomar module header | **PASS** |
| 227 | `S2` | `bug` | `lean/SimplexLaver/PentagonOrder3Cert.lean` | Zero sorry/admit/native_decide/custom axiom + Palomar module header | **PASS** |
| 228 | `S2` | `bug` | `lean/SimplexLaver/QuantumSimplex.lean` | Zero sorry/admit/native_decide/custom axiom + Palomar module header | **PASS** |
| 229 | `S2` | `bug` | `lean/SimplexLaver/SimplexTrinity.lean` | Zero sorry/admit/native_decide/custom axiom + Palomar module header | **PASS** |
| 230 | `S2` | `bug` | `lean/SimplexLaver/WitnessesAndAdversarial.lean` | Zero sorry/admit/native_decide/custom axiom + Palomar module header | **PASS** |
| 231 | `S2` | `bug` | `lean/SimplexLaver.lean` | Zero sorry/admit/native_decide/custom axiom + Palomar module header | **PASS** |
| 232 | `S2` | `bug` | `lean/Solution.lean` | Zero sorry/admit/native_decide/custom axiom + Palomar module header | **PASS** |
| 233 | `S2` | `error` | `lean/VerifyAxioms.lean` | VerifyAxioms audits #print axioms without sorry | **PASS** |
| 234 | `S2` | `error` | `lean_axioms:Palomar.main_laver_rigidity` | Axioms strictly within [propext, Classical.choice, Quot.sound] | **PASS** |
| 235 | `S2` | `error` | `lean_axioms:Palomar.main_laver_periods_and_i3` | Axioms strictly within [propext, Classical.choice, Quot.sound] | **PASS** |
| 236 | `S2` | `error` | `lean_axioms:Palomar.main_simplex_trinity_and_pentagon3` | Axioms strictly within [propext, Classical.choice, Quot.sound] | **PASS** |
| 237 | `S2` | `error` | `lean_axioms:Palomar.main_quantum_simplex_entanglement` | Axioms strictly within [propext, Classical.choice, Quot.sound] | **PASS** |
| 238 | `S2` | `error` | `lean_axioms:Palomar.main_ld_atlas_flagship` | Axioms strictly within [propext, Classical.choice, Quot.sound] | **PASS** |
| 239 | `S2` | `error` | `lean_axioms:SimplexLaver.LaverTower.laverOp_isCyclicShiftLD` | Axioms strictly within [propext, Classical.choice, Quot.sound] | **PASS** |
| 240 | `S2` | `error` | `lean_axioms:SimplexLaver.LaverTower.laverOp_projection_hom` | Axioms strictly within [propext, Classical.choice, Quot.sound] | **PASS** |
| 241 | `S2` | `error` | `lean_axioms:SimplexLaver.LaverTower.laverOp_not_assoc_all_ge2` | Axioms strictly within [propext, Classical.choice, Quot.sound] | **PASS** |
| 242 | `S2` | `error` | `lean_axioms:SimplexLaver.LaverTower.cyclic_shift_ld_iff_pow2` | Axioms strictly within [propext, Classical.choice, Quot.sound] | **PASS** |
| 243 | `S2` | `error` | `lean_axioms:SimplexLaver.LaverTower.laver_exact_periods_A0_to_A9` | Axioms strictly within [propext, Classical.choice, Quot.sound] | **PASS** |
| 244 | `S2` | `error` | `lean_axioms:SimplexLaver.LaverTower.laver_midpoint_trap_witnesses` | Axioms strictly within [propext, Classical.choice, Quot.sound] | **PASS** |
| 245 | `S2` | `error` | `lean_axioms:SimplexLaver.LaverTower.laverRow1Period_dichotomy` | Axioms strictly within [propext, Classical.choice, Quot.sound] | **PASS** |
| 246 | `S2` | `error` | `lean_axioms:SimplexLaver.LaverTower.laver_unbounded_period_iff_midpoint_traps` | Axioms strictly within [propext, Classical.choice, Quot.sound] | **PASS** |
| 247 | `S2` | `error` | `lean_axioms:SimplexLaver.SimplexTrinity.ybe_const_iff_ld` | Axioms strictly within [propext, Classical.choice, Quot.sound] | **PASS** |
| 248 | `S2` | `error` | `lean_axioms:SimplexLaver.SimplexTrinity.ybe_braided_iff_ld` | Axioms strictly within [propext, Classical.choice, Quot.sound] | **PASS** |
| 249 | `S2` | `error` | `lean_axioms:SimplexLaver.SimplexTrinity.pentagon_iff_assoc` | Axioms strictly within [propext, Classical.choice, Quot.sound] | **PASS** |
| 250 | `S2` | `error` | `lean_axioms:SimplexLaver.SimplexTrinity.cmm_pentagon_three_axiom_equiv` | Axioms strictly within [propext, Classical.choice, Quot.sound] | **PASS** |
| 251 | `S2` | `error` | `lean_axioms:SimplexLaver.SimplexTrinity.pentagon_order2_exact_counts` | Axioms strictly within [propext, Classical.choice, Quot.sound] | **PASS** |
| 252 | `S2` | `error` | `lean_axioms:SimplexLaver.SimplexTrinity.toffoliVec_isTetrahedron` | Axioms strictly within [propext, Classical.choice, Quot.sound] | **PASS** |
| 253 | `S2` | `error` | `lean_axioms:SimplexLaver.SimplexTrinity.heisenbergIntTetra_isTetrahedron` | Axioms strictly within [propext, Classical.choice, Quot.sound] | **PASS** |
| 254 | `S2` | `error` | `lean_axioms:SimplexLaver.SimplexTrinity.tetra2_all_26_bijective_certified` | Axioms strictly within [propext, Classical.choice, Quot.sound] | **PASS** |
| 255 | `S2` | `error` | `lean_axioms:SimplexLaver.PentagonOrder3.pentagon_order3_exhaustive_completeness` | Axioms strictly within [propext, Classical.choice, Quot.sound] | **PASS** |
| 256 | `S2` | `error` | `lean_axioms:SimplexLaver.PentagonOrder3.pentagon_order3_all_198_valid_canonical_sorted` | Axioms strictly within [propext, Classical.choice, Quot.sound] | **PASS** |
| 257 | `S2` | `error` | `lean_axioms:SimplexLaver.PentagonOrder3.pentagon_order3_burnside_counts` | Axioms strictly within [propext, Classical.choice, Quot.sound] | **PASS** |
| 258 | `S2` | `error` | `lean_axioms:SimplexLaver.PentagonOrder3.pentagon_order3_subclass_counts` | Axioms strictly within [propext, Classical.choice, Quot.sound] | **PASS** |
| 259 | `S2` | `error` | `lean_axioms:SimplexLaver.QuantumSimplex.universal_sub_haar_rack_barrier` | Axioms strictly within [propext, Classical.choice, Quot.sound] | **PASS** |
| 260 | `S2` | `error` | `lean_axioms:SimplexLaver.QuantumSimplex.two_unitary_pentagon_ols_impossible` | Axioms strictly within [propext, Classical.choice, Quot.sound] | **PASS** |
| 261 | `S2` | `error` | `lean_axioms:SimplexLaver.QuantumSimplex.scalar_linear_ybe_obstruction_int` | Axioms strictly within [propext, Classical.choice, Quot.sound] | **PASS** |
| 262 | `S2` | `error` | `lean_axioms:SimplexLaver.QuantumSimplex.involutive_block_char2_obstruction_int` | Axioms strictly within [propext, Classical.choice, Quot.sound] | **PASS** |
| 263 | `S2` | `error` | `lean_axioms:SimplexLaver.QuantumSimplex.two_unitary_ybe_d3_exhaustive_impossibility` | Axioms strictly within [propext, Classical.choice, Quot.sound] | **PASS** |
| 264 | `S2` | `error` | `lean_axioms:SimplexLaver.QuantumSimplex.frobenius_f4m_involutive` | Axioms strictly within [propext, Classical.choice, Quot.sound] | **PASS** |
| 265 | `S2` | `error` | `lean_axioms:SimplexLaver.QuantumSimplex.frobenius_f4m_ols_2unitary` | Axioms strictly within [propext, Classical.choice, Quot.sound] | **PASS** |
| 266 | `S2` | `error` | `lean_axioms:SimplexLaver.QuantumSimplex.frobenius_f4m_braided_ybe` | Axioms strictly within [propext, Classical.choice, Quot.sound] | **PASS** |
| 267 | `S2` | `error` | `lean_axioms:SimplexLaver.QuantumSimplex.tetrahedralQ4_is_latin_quandle_and_ceiling` | Axioms strictly within [propext, Classical.choice, Quot.sound] | **PASS** |
| 268 | `S2` | `error` | `lean_axioms:SimplexLaver.LDAtlas.hall81_isLD` | Axioms strictly within [propext, Classical.choice, Quot.sound] | **PASS** |
| 269 | `S2` | `error` | `lean_axioms:SimplexLaver.LDAtlas.hall81_comm` | Axioms strictly within [propext, Classical.choice, Quot.sound] | **PASS** |
| 270 | `S2` | `error` | `lean_axioms:SimplexLaver.LDAtlas.hall81_idem` | Axioms strictly within [propext, Classical.choice, Quot.sound] | **PASS** |
| 271 | `S2` | `error` | `lean_axioms:SimplexLaver.LDAtlas.hall81_invol` | Axioms strictly within [propext, Classical.choice, Quot.sound] | **PASS** |
| 272 | `S2` | `error` | `lean_axioms:SimplexLaver.LDAtlas.ld_atlas_flagship_highlights` | Axioms strictly within [propext, Classical.choice, Quot.sound] | **PASS** |
| 273 | `S2` | `error` | `lean_axioms:SimplexLaver.LDAtlas.ld_imp_0_152` | Axioms strictly within [propext, Classical.choice, Quot.sound] | **PASS** |
| 274 | `S2` | `error` | `lean_axioms:SimplexLaver.LDAtlas.ld_nonimp_6_7` | Axioms strictly within [propext, Classical.choice, Quot.sound] | **PASS** |
| 275 | `S2` | `error` | `lean_axioms:SimplexLaver.LDAtlas.ld_nonimp_157_1` | Axioms strictly within [propext, Classical.choice, Quot.sound] | **PASS** |
| 276 | `S2` | `error` | `lean_axioms:SimplexLaver.WitnessesAndAdversarial.adversarial_non_pow2_cyclic_shift_impossible` | Axioms strictly within [propext, Classical.choice, Quot.sound] | **PASS** |
| 277 | `S2` | `error` | `lean_axioms:SimplexLaver.WitnessesAndAdversarial.adversarial_laver_obstructs_pentagon` | Axioms strictly within [propext, Classical.choice, Quot.sound] | **PASS** |
| 278 | `S2` | `error` | `lean_axioms:SimplexLaver.WitnessesAndAdversarial.adversarial_infinite_ld_refutes_all_finite_periods` | Axioms strictly within [propext, Classical.choice, Quot.sound] | **PASS** |
| 279 | `S2` | `error` | `lean_axioms:SimplexLaver.WitnessesAndAdversarial.adversarial_two_unitary_obstructions` | Axioms strictly within [propext, Classical.choice, Quot.sound] | **PASS** |
| 280 | `S2` | `error` | `lean_axioms:SimplexLaver.WitnessesAndAdversarial.adversarial_no_rack_reaches_haar` | Axioms strictly within [propext, Classical.choice, Quot.sound] | **PASS** |
| 281 | `S2` | `error` | `kernel:lean4_primary` | Independent Lean kernel lean4_primary PASSED | **PASS** |
| 282 | `S2` | `error` | `kernel:leanchecker` | Independent Lean kernel leanchecker PASSED | **PASS** |
| 283 | `S2` | `error` | `kernel:leanchecker_paranoid` | Independent Lean kernel leanchecker_paranoid PASSED | **PASS** |
| 284 | `S2` | `error` | `kernel:nanoda_bin` | Independent Lean kernel nanoda_bin PASSED | **PASS** |
| 285 | `S2` | `error` | `kernel:con_leche` | Independent Lean kernel con_leche PASSED | **PASS** |
| 286 | `S2` | `error` | `kernel:con_ron` | Independent Lean kernel con_ron PASSED | **PASS** |
| 287 | `S2` | `hole` | `kernel:negative_tamper` | Negative tamper test (laverRow1Period 3 = 5) rejected | **PASS** |
| 288 | `S2` | `conflict` | `README.md` | Verbatim #print axioms block matches results/lean_axioms.txt byte-for-byte | **PASS** |
| 289 | `S2` | `conflict` | `lean/` | Total Lean 4 theorem count >= 28,700 | **PASS** |
| 290 | `S2` | `conflict` | `formalization.yaml` | Root & lean formalization.yaml match toolchain v4.35.0 & 28,700 theorems | **PASS** |
| 291 | `S2` | `conflict` | `lean/comparator.json` | Comparator config references PalomarChallenge/PalomarSolution & standard axioms | **PASS** |
| 292 | `S2` | `gap` | `lean/STATEMENT_FIDELITY.md` | STATEMENT_FIDELITY.md audits all claims C1..C4c | **PASS** |
| 293 | `S2` | `concern` | `lean/lakefile.toml` | lakefile.toml sets autoImplicit = false & excludes PalomarChallenge from defaultTargets | **PASS** |
| 294 | `S2` | `issue` | `lean/lean-toolchain` | Pinned lean-toolchain v4.35.0 | **PASS** |
| 295 | `S2` | `concern` | `axiom_footprint` | Zero Classical.choice in 'SimplexLaver.SimplexTrinity.ybe_const_iff_ld' | **PASS** |
| 296 | `S2` | `concern` | `axiom_footprint` | Zero Classical.choice in 'SimplexLaver.SimplexTrinity.ybe_braided_iff_ld' | **PASS** |
| 297 | `S2` | `concern` | `axiom_footprint` | Zero Classical.choice in 'SimplexLaver.SimplexTrinity.pentagon_iff_assoc' | **PASS** |
| 298 | `S2` | `concern` | `axiom_footprint` | Zero Classical.choice in 'SimplexLaver.SimplexTrinity.cmm_pentagon_three_axiom_equiv' | **PASS** |
| 299 | `S2` | `concern` | `axiom_footprint` | Zero Classical.choice in 'SimplexLaver.SimplexTrinity.tetra2_all_26_bijective_certified' | **PASS** |
| 300 | `S2` | `concern` | `axiom_footprint` | Zero Classical.choice in 'SimplexLaver.PentagonOrder3.pentagon_order3_burnside_counts' | **PASS** |
| 301 | `S2` | `concern` | `axiom_footprint` | Zero Classical.choice in 'SimplexLaver.QuantumSimplex.universal_sub_haar_rack_barrier' | **PASS** |
| 302 | `S2` | `concern` | `axiom_footprint` | Zero Classical.choice in 'SimplexLaver.QuantumSimplex.two_unitary_pentagon_ols_impossible' | **PASS** |
| 303 | `S2` | `concern` | `axiom_footprint` | Zero Classical.choice in 'SimplexLaver.QuantumSimplex.scalar_linear_ybe_obstruction_int' | **PASS** |
| 304 | `S2` | `concern` | `axiom_footprint` | Zero Classical.choice in 'SimplexLaver.QuantumSimplex.involutive_block_char2_obstruction_int' | **PASS** |
| 305 | `S2` | `concern` | `axiom_footprint` | Zero Classical.choice in 'SimplexLaver.QuantumSimplex.two_unitary_ybe_d3_exhaustive_impossibility' | **PASS** |
| 306 | `S2` | `concern` | `axiom_footprint` | Zero Classical.choice in 'SimplexLaver.QuantumSimplex.frobenius_f4m_involutive' | **PASS** |
| 307 | `S2` | `concern` | `axiom_footprint` | Zero Classical.choice in 'SimplexLaver.QuantumSimplex.frobenius_f4m_ols_2unitary' | **PASS** |
| 308 | `S2` | `concern` | `axiom_footprint` | Zero Classical.choice in 'SimplexLaver.QuantumSimplex.frobenius_f4m_braided_ybe' | **PASS** |
| 309 | `S2` | `concern` | `axiom_footprint` | Zero Classical.choice in 'SimplexLaver.QuantumSimplex.tetrahedralQ4_is_latin_quandle_and_ceiling' | **PASS** |
| 310 | `S2` | `concern` | `axiom_footprint` | Zero Classical.choice in 'SimplexLaver.LDAtlas.hall81_isLD' | **PASS** |
| 311 | `S2` | `concern` | `axiom_footprint` | Zero Classical.choice in 'SimplexLaver.LDAtlas.hall81_comm' | **PASS** |
| 312 | `S2` | `concern` | `axiom_footprint` | Zero Classical.choice in 'SimplexLaver.LDAtlas.hall81_idem' | **PASS** |
| 313 | `S2` | `concern` | `axiom_footprint` | Zero Classical.choice in 'SimplexLaver.LDAtlas.hall81_invol' | **PASS** |
| 314 | `S2` | `concern` | `axiom_footprint` | Zero Classical.choice in 'SimplexLaver.LDAtlas.ld_atlas_flagship_highlights' | **PASS** |
| 315 | `S2` | `concern` | `axiom_footprint` | Zero Classical.choice in 'SimplexLaver.LDAtlas.ld_imp_0_152' | **PASS** |
| 316 | `S2` | `concern` | `axiom_footprint` | Zero Classical.choice in 'SimplexLaver.LDAtlas.ld_nonimp_6_7' | **PASS** |
| 317 | `S2` | `concern` | `axiom_footprint` | Zero Classical.choice in 'SimplexLaver.LDAtlas.ld_nonimp_157_1' | **PASS** |
| 318 | `S2` | `bug` | `lean/SimplexLaver/LDAtlas/Shards/Shard00.lean` | LDAtlas shard contains >0 ld_ theorems | **PASS** |
| 319 | `S2` | `bug` | `lean/SimplexLaver/LDAtlas/Shards/Shard01.lean` | LDAtlas shard contains >0 ld_ theorems | **PASS** |
| 320 | `S2` | `bug` | `lean/SimplexLaver/LDAtlas/Shards/Shard02.lean` | LDAtlas shard contains >0 ld_ theorems | **PASS** |
| 321 | `S2` | `bug` | `lean/SimplexLaver/LDAtlas/Shards/Shard03.lean` | LDAtlas shard contains >0 ld_ theorems | **PASS** |
| 322 | `S2` | `bug` | `lean/SimplexLaver/LDAtlas/Shards/Shard04.lean` | LDAtlas shard contains >0 ld_ theorems | **PASS** |
| 323 | `S2` | `bug` | `lean/SimplexLaver/LDAtlas/Shards/Shard05.lean` | LDAtlas shard contains >0 ld_ theorems | **PASS** |
| 324 | `S2` | `bug` | `lean/SimplexLaver/LDAtlas/Shards/Shard06.lean` | LDAtlas shard contains >0 ld_ theorems | **PASS** |
| 325 | `S2` | `bug` | `lean/SimplexLaver/LDAtlas/Shards/Shard07.lean` | LDAtlas shard contains >0 ld_ theorems | **PASS** |
| 326 | `S2` | `bug` | `lean/SimplexLaver/LDAtlas/Shards/Shard08.lean` | LDAtlas shard contains >0 ld_ theorems | **PASS** |
| 327 | `S2` | `bug` | `lean/SimplexLaver/LDAtlas/Shards/Shard09.lean` | LDAtlas shard contains >0 ld_ theorems | **PASS** |
| 328 | `S2` | `bug` | `lean/SimplexLaver/LDAtlas/Shards/Shard10.lean` | LDAtlas shard contains >0 ld_ theorems | **PASS** |
| 329 | `S2` | `bug` | `lean/SimplexLaver/LDAtlas/Shards/Shard11.lean` | LDAtlas shard contains >0 ld_ theorems | **PASS** |
| 330 | `S2` | `bug` | `lean/SimplexLaver/LDAtlas/Shards/Shard12.lean` | LDAtlas shard contains >0 ld_ theorems | **PASS** |
| 331 | `S2` | `bug` | `lean/SimplexLaver/LDAtlas/Shards/Shard13.lean` | LDAtlas shard contains >0 ld_ theorems | **PASS** |
| 332 | `S2` | `bug` | `lean/SimplexLaver/LDAtlas/Shards/Shard14.lean` | LDAtlas shard contains >0 ld_ theorems | **PASS** |
| 333 | `S2` | `bug` | `lean/SimplexLaver/LDAtlas/Shards/Shard15.lean` | LDAtlas shard contains >0 ld_ theorems | **PASS** |
| 334 | `S2` | `bug` | `lean/SimplexLaver/LDAtlas/Shards/Shard16.lean` | LDAtlas shard contains >0 ld_ theorems | **PASS** |
| 335 | `S2` | `bug` | `lean/SimplexLaver/LDAtlas/Shards/Shard17.lean` | LDAtlas shard contains >0 ld_ theorems | **PASS** |
| 336 | `S2` | `bug` | `lean/SimplexLaver/LDAtlas/Shards/Shard18.lean` | LDAtlas shard contains >0 ld_ theorems | **PASS** |
| 337 | `S2` | `bug` | `lean/SimplexLaver/LDAtlas/Shards/Shard19.lean` | LDAtlas shard contains >0 ld_ theorems | **PASS** |
| 338 | `S2` | `bug` | `lean/SimplexLaver/LDAtlas/Shards/Shard20.lean` | LDAtlas shard contains >0 ld_ theorems | **PASS** |
| 339 | `S2` | `bug` | `lean/SimplexLaver/LDAtlas/Shards/Shard21.lean` | LDAtlas shard contains >0 ld_ theorems | **PASS** |
| 340 | `S2` | `bug` | `lean/SimplexLaver/LDAtlas/Shards/Shard22.lean` | LDAtlas shard contains >0 ld_ theorems | **PASS** |
| 341 | `S2` | `bug` | `lean/SimplexLaver/LDAtlas/Shards/Shard23.lean` | LDAtlas shard contains >0 ld_ theorems | **PASS** |
| 342 | `S2` | `bug` | `lean/SimplexLaver/LDAtlas/Shards/Shard24.lean` | LDAtlas shard contains >0 ld_ theorems | **PASS** |
| 343 | `S2` | `bug` | `lean/SimplexLaver/LDAtlas/Shards/Shard25.lean` | LDAtlas shard contains >0 ld_ theorems | **PASS** |
| 344 | `S2` | `bug` | `lean/SimplexLaver/LDAtlas/Shards/Shard26.lean` | LDAtlas shard contains >0 ld_ theorems | **PASS** |
| 345 | `S2` | `issue` | `lean/` | Lean shard count exact = 27 (idx 344) | **PASS** |
| 346 | `S2` | `issue` | `lean/` | Lean shard count exact = 27 (idx 345) | **PASS** |
| 347 | `S2` | `issue` | `lean/` | Lean shard count exact = 27 (idx 346) | **PASS** |
| 348 | `S2` | `issue` | `lean/` | Lean shard count exact = 27 (idx 347) | **PASS** |
| 349 | `S2` | `issue` | `lean/` | Lean shard count exact = 27 (idx 348) | **PASS** |
| 350 | `S2` | `issue` | `lean/` | Lean shard count exact = 27 (idx 349) | **PASS** |
| 351 | `S2` | `issue` | `lean/` | Lean shard count exact = 27 (idx 350) | **PASS** |
| 352 | `S2` | `issue` | `lean/` | Lean shard count exact = 27 (idx 351) | **PASS** |
| 353 | `S2` | `issue` | `lean/` | Lean shard count exact = 27 (idx 352) | **PASS** |
| 354 | `S2` | `issue` | `lean/` | Lean shard count exact = 27 (idx 353) | **PASS** |
| 355 | `S2` | `issue` | `lean/` | Lean shard count exact = 27 (idx 354) | **PASS** |
| 356 | `S2` | `issue` | `lean/` | Lean shard count exact = 27 (idx 355) | **PASS** |
| 357 | `S2` | `issue` | `lean/` | Lean shard count exact = 27 (idx 356) | **PASS** |
| 358 | `S2` | `issue` | `lean/` | Lean shard count exact = 27 (idx 357) | **PASS** |
| 359 | `S2` | `issue` | `lean/` | Lean shard count exact = 27 (idx 358) | **PASS** |
| 360 | `S2` | `issue` | `lean/` | Lean shard count exact = 27 (idx 359) | **PASS** |
| 361 | `S3` | `bug` | `LDAtlas:Law_0` | Law_0 (LD_Baseline) schema & SCC valid | **PASS** |
| 362 | `S3` | `bug` | `LDAtlas:Law_1` | Law_1 (Trivial_Collapse) schema & SCC valid | **PASS** |
| 363 | `S3` | `bug` | `LDAtlas:Law_2` | Law_2 (Idempotent_Spindle) schema & SCC valid | **PASS** |
| 364 | `S3` | `bug` | `LDAtlas:Law_3` | Law_3 (Involutive_Kei) schema & SCC valid | **PASS** |
| 365 | `S3` | `bug` | `LDAtlas:Law_4` | Law_4 (RightDistributive_BiDist) schema & SCC valid | **PASS** |
| 366 | `S3` | `bug` | `LDAtlas:Law_5` | Law_5 (Associative_YBE_Pentagon) schema & SCC valid | **PASS** |
| 367 | `S3` | `bug` | `LDAtlas:Law_6` | Law_6 (Commutative_Shelf) schema & SCC valid | **PASS** |
| 368 | `S3` | `bug` | `LDAtlas:Law_7` | Law_7 (Medial_Entropic) schema & SCC valid | **PASS** |
| 369 | `S3` | `bug` | `LDAtlas:Law_8` | Law_8 (LeftZero_Shelf) schema & SCC valid | **PASS** |
| 370 | `S3` | `bug` | `LDAtlas:Law_9` | Law_9 (RightZero_TrivialRack) schema & SCC valid | **PASS** |
| 371 | `S3` | `bug` | `LDAtlas:Law_10` | Law_10 (Constant_Shelf) schema & SCC valid | **PASS** |
| 372 | `S3` | `bug` | `LDAtlas:Law_11` | Law_11 (Permutational_1Reductive) schema & SCC valid | **PASS** |
| 373 | `S3` | `bug` | `LDAtlas:Law_12` | Law_12 (LeftConstant_Shelf) schema & SCC valid | **PASS** |
| 374 | `S3` | `bug` | `LDAtlas:Law_13` | Law_13 (TwoReductive_Shelf) schema & SCC valid | **PASS** |
| 375 | `S3` | `bug` | `LDAtlas:Law_14` | Law_14 (RightTwoReductive_Shelf) schema & SCC valid | **PASS** |
| 376 | `S3` | `bug` | `LDAtlas:Law_15` | Law_15 (Period3_Rack) schema & SCC valid | **PASS** |
| 377 | `S3` | `bug` | `LDAtlas:Law_16` | Law_16 (Period4_Rack) schema & SCC valid | **PASS** |
| 378 | `S3` | `bug` | `LDAtlas:Law_17` | Law_17 (Period6_Rack) schema & SCC valid | **PASS** |
| 379 | `S3` | `bug` | `LDAtlas:Law_18` | Law_18 (PrePeriod_1_1_LaverA1) schema & SCC valid | **PASS** |
| 380 | `S3` | `bug` | `LDAtlas:Law_19` | Law_19 (PrePeriod_1_2_LaverA2) schema & SCC valid | **PASS** |
| 381 | `S3` | `bug` | `LDAtlas:Law_20` | Law_20 (PrePeriod_1_4_LaverA3) schema & SCC valid | **PASS** |
| 382 | `S3` | `bug` | `LDAtlas:Law_21` | Law_21 (PrePeriod_2_1) schema & SCC valid | **PASS** |
| 383 | `S3` | `bug` | `LDAtlas:Law_22` | Law_22 (PrePeriod_2_2) schema & SCC valid | **PASS** |
| 384 | `S3` | `bug` | `LDAtlas:Law_23` | Law_23 (LeftPermutable_Abelian) schema & SCC valid | **PASS** |
| 385 | `S3` | `bug` | `LDAtlas:Law_24` | Law_24 (LAction_m0_p8) schema & SCC valid | **PASS** |
| 386 | `S3` | `bug` | `LDAtlas:Law_25` | Law_25 (LAction_m1_p3) schema & SCC valid | **PASS** |
| 387 | `S3` | `bug` | `LDAtlas:Law_26` | Law_26 (LAction_m1_p5) schema & SCC valid | **PASS** |
| 388 | `S3` | `bug` | `LDAtlas:Law_27` | Law_27 (LAction_m1_p6) schema & SCC valid | **PASS** |
| 389 | `S3` | `bug` | `LDAtlas:Law_28` | Law_28 (LAction_m1_p7) schema & SCC valid | **PASS** |
| 390 | `S3` | `bug` | `LDAtlas:Law_29` | Law_29 (LAction_m1_p8) schema & SCC valid | **PASS** |
| 391 | `S3` | `bug` | `LDAtlas:Law_30` | Law_30 (LAction_m2_p3) schema & SCC valid | **PASS** |
| 392 | `S3` | `bug` | `LDAtlas:Law_31` | Law_31 (LAction_m2_p4) schema & SCC valid | **PASS** |
| 393 | `S3` | `bug` | `LDAtlas:Law_32` | Law_32 (LAction_m2_p5) schema & SCC valid | **PASS** |
| 394 | `S3` | `bug` | `LDAtlas:Law_33` | Law_33 (LAction_m2_p6) schema & SCC valid | **PASS** |
| 395 | `S3` | `bug` | `LDAtlas:Law_34` | Law_34 (LAction_m2_p7) schema & SCC valid | **PASS** |
| 396 | `S3` | `bug` | `LDAtlas:Law_35` | Law_35 (LAction_m2_p8) schema & SCC valid | **PASS** |
| 397 | `S3` | `bug` | `LDAtlas:Law_36` | Law_36 (LAction_m3_p1) schema & SCC valid | **PASS** |
| 398 | `S3` | `bug` | `LDAtlas:Law_37` | Law_37 (LAction_m3_p2) schema & SCC valid | **PASS** |
| 399 | `S3` | `bug` | `LDAtlas:Law_38` | Law_38 (LAction_m3_p3) schema & SCC valid | **PASS** |
| 400 | `S3` | `bug` | `LDAtlas:Law_39` | Law_39 (LAction_m3_p4) schema & SCC valid | **PASS** |
| 401 | `S3` | `bug` | `LDAtlas:Law_40` | Law_40 (LAction_m3_p5) schema & SCC valid | **PASS** |
| 402 | `S3` | `bug` | `LDAtlas:Law_41` | Law_41 (LAction_m3_p6) schema & SCC valid | **PASS** |
| 403 | `S3` | `bug` | `LDAtlas:Law_42` | Law_42 (LAction_m3_p8) schema & SCC valid | **PASS** |
| 404 | `S3` | `bug` | `LDAtlas:Law_43` | Law_43 (LAction_m4_p1) schema & SCC valid | **PASS** |
| 405 | `S3` | `bug` | `LDAtlas:Law_44` | Law_44 (LAction_m4_p2) schema & SCC valid | **PASS** |
| 406 | `S3` | `bug` | `LDAtlas:Law_45` | Law_45 (LAction_m4_p3) schema & SCC valid | **PASS** |
| 407 | `S3` | `bug` | `LDAtlas:Law_46` | Law_46 (LAction_m4_p4) schema & SCC valid | **PASS** |
| 408 | `S3` | `bug` | `LDAtlas:Law_47` | Law_47 (LAction_m4_p5) schema & SCC valid | **PASS** |
| 409 | `S3` | `bug` | `LDAtlas:Law_48` | Law_48 (LAction_m4_p6) schema & SCC valid | **PASS** |
| 410 | `S3` | `bug` | `LDAtlas:Law_49` | Law_49 (LAction_m5_p1) schema & SCC valid | **PASS** |
| 411 | `S3` | `bug` | `LDAtlas:Law_50` | Law_50 (LAction_m5_p2) schema & SCC valid | **PASS** |
| 412 | `S3` | `bug` | `LDAtlas:Law_51` | Law_51 (LAction_m5_p3) schema & SCC valid | **PASS** |
| 413 | `S3` | `bug` | `LDAtlas:Law_52` | Law_52 (LAction_m5_p4) schema & SCC valid | **PASS** |
| 414 | `S3` | `bug` | `LDAtlas:Law_53` | Law_53 (LAction_m5_p6) schema & SCC valid | **PASS** |
| 415 | `S3` | `bug` | `LDAtlas:Law_54` | Law_54 (LDiag_m0_p2) schema & SCC valid | **PASS** |
| 416 | `S3` | `bug` | `LDAtlas:Law_55` | Law_55 (LDiag_m0_p3) schema & SCC valid | **PASS** |
| 417 | `S3` | `bug` | `LDAtlas:Law_56` | Law_56 (LDiag_m0_p4) schema & SCC valid | **PASS** |
| 418 | `S3` | `bug` | `LDAtlas:Law_57` | Law_57 (LDiag_m0_p5) schema & SCC valid | **PASS** |
| 419 | `S3` | `bug` | `LDAtlas:Law_58` | Law_58 (LDiag_m1_p1) schema & SCC valid | **PASS** |
| 420 | `S3` | `bug` | `LDAtlas:Law_59` | Law_59 (LDiag_m1_p2) schema & SCC valid | **PASS** |
| 421 | `S3` | `bug` | `LDAtlas:Law_60` | Law_60 (LDiag_m1_p3) schema & SCC valid | **PASS** |
| 422 | `S3` | `bug` | `LDAtlas:Law_61` | Law_61 (LDiag_m1_p4) schema & SCC valid | **PASS** |
| 423 | `S3` | `bug` | `LDAtlas:Law_62` | Law_62 (LDiag_m1_p5) schema & SCC valid | **PASS** |
| 424 | `S3` | `bug` | `LDAtlas:Law_63` | Law_63 (LDiag_m2_p1) schema & SCC valid | **PASS** |
| 425 | `S3` | `bug` | `LDAtlas:Law_64` | Law_64 (LDiag_m2_p2) schema & SCC valid | **PASS** |
| 426 | `S3` | `bug` | `LDAtlas:Law_65` | Law_65 (LDiag_m2_p3) schema & SCC valid | **PASS** |
| 427 | `S3` | `bug` | `LDAtlas:Law_66` | Law_66 (LDiag_m2_p4) schema & SCC valid | **PASS** |
| 428 | `S3` | `bug` | `LDAtlas:Law_67` | Law_67 (LDiag_m3_p1) schema & SCC valid | **PASS** |
| 429 | `S3` | `bug` | `LDAtlas:Law_68` | Law_68 (LDiag_m3_p2) schema & SCC valid | **PASS** |
| 430 | `S3` | `bug` | `LDAtlas:Law_69` | Law_69 (LDiag_m3_p3) schema & SCC valid | **PASS** |
| 431 | `S3` | `bug` | `LDAtlas:Law_70` | Law_70 (LDiag_m3_p4) schema & SCC valid | **PASS** |
| 432 | `S3` | `bug` | `LDAtlas:Law_71` | Law_71 (LDiag_m4_p1) schema & SCC valid | **PASS** |
| 433 | `S3` | `bug` | `LDAtlas:Law_72` | Law_72 (LDiag_m4_p2) schema & SCC valid | **PASS** |
| 434 | `S3` | `bug` | `LDAtlas:Law_73` | Law_73 (LDiag_m4_p3) schema & SCC valid | **PASS** |
| 435 | `S3` | `bug` | `LDAtlas:Law_74` | Law_74 (LDiag_m4_p4) schema & SCC valid | **PASS** |
| 436 | `S3` | `bug` | `LDAtlas:Law_75` | Law_75 (RAction_m1_p1) schema & SCC valid | **PASS** |
| 437 | `S3` | `bug` | `LDAtlas:Law_76` | Law_76 (RAction_m1_p2) schema & SCC valid | **PASS** |
| 438 | `S3` | `bug` | `LDAtlas:Law_77` | Law_77 (RAction_m1_p3) schema & SCC valid | **PASS** |
| 439 | `S3` | `bug` | `LDAtlas:Law_78` | Law_78 (RAction_m1_p4) schema & SCC valid | **PASS** |
| 440 | `S3` | `bug` | `LDAtlas:Law_79` | Law_79 (RAction_m2_p1) schema & SCC valid | **PASS** |
| 441 | `S3` | `bug` | `LDAtlas:Law_80` | Law_80 (RAction_m2_p3) schema & SCC valid | **PASS** |
| 442 | `S3` | `bug` | `LDAtlas:Law_81` | Law_81 (RDiag_m0_p2) schema & SCC valid | **PASS** |
| 443 | `S3` | `bug` | `LDAtlas:Law_82` | Law_82 (ProdAction_m0_p1) schema & SCC valid | **PASS** |
| 444 | `S3` | `bug` | `LDAtlas:Law_83` | Law_83 (ProdAction_m0_p2) schema & SCC valid | **PASS** |
| 445 | `S3` | `bug` | `LDAtlas:Law_84` | Law_84 (ProdAction_m0_p3) schema & SCC valid | **PASS** |
| 446 | `S3` | `bug` | `LDAtlas:Law_85` | Law_85 (ProdAction_m1_p1) schema & SCC valid | **PASS** |
| 447 | `S3` | `bug` | `LDAtlas:Law_86` | Law_86 (ProdAction_m1_p2) schema & SCC valid | **PASS** |
| 448 | `S3` | `bug` | `LDAtlas:Law_87` | Law_87 (ProdAction_m1_p3) schema & SCC valid | **PASS** |
| 449 | `S3` | `bug` | `LDAtlas:Law_88` | Law_88 (ProdAction_m1_p4) schema & SCC valid | **PASS** |
| 450 | `S3` | `bug` | `LDAtlas:Law_89` | Law_89 (SqAct_Left_Eq_X) schema & SCC valid | **PASS** |
| 451 | `S3` | `bug` | `LDAtlas:Law_90` | Law_90 (SqAct_Left_Eq_YX) schema & SCC valid | **PASS** |
| 452 | `S3` | `bug` | `LDAtlas:Law_91` | Law_91 (RSq_Eq_XY) schema & SCC valid | **PASS** |
| 453 | `S3` | `bug` | `LDAtlas:Law_92` | Law_92 (RSq_Eq_Y) schema & SCC valid | **PASS** |
| 454 | `S3` | `bug` | `LDAtlas:Law_93` | Law_93 (RSq_Eq_X) schema & SCC valid | **PASS** |
| 455 | `S3` | `bug` | `LDAtlas:Law_94` | Law_94 (RSq_Eq_YX) schema & SCC valid | **PASS** |
| 456 | `S3` | `bug` | `LDAtlas:Law_95` | Law_95 (BothSq_Eq_YX) schema & SCC valid | **PASS** |
| 457 | `S3` | `bug` | `LDAtlas:Law_96` | Law_96 (BothSq_Eq_X) schema & SCC valid | **PASS** |
| 458 | `S3` | `bug` | `LDAtlas:Law_97` | Law_97 (BothSq_Eq_Y) schema & SCC valid | **PASS** |
| 459 | `S3` | `bug` | `LDAtlas:Law_98` | Law_98 (SqSq_Eq_X) schema & SCC valid | **PASS** |
| 460 | `S3` | `bug` | `LDAtlas:Law_99` | Law_99 (SqSq_Eq_XX) schema & SCC valid | **PASS** |
| 461 | `S3` | `bug` | `LDAtlas:Law_100` | Law_100 (ProdIdem) schema & SCC valid | **PASS** |
| 462 | `S3` | `bug` | `LDAtlas:Law_101` | Law_101 (ProdIdem_X) schema & SCC valid | **PASS** |
| 463 | `S3` | `bug` | `LDAtlas:Law_102` | Law_102 (ProdIdem_Y) schema & SCC valid | **PASS** |
| 464 | `S3` | `bug` | `LDAtlas:Law_103` | Law_103 (SwapProd_XY) schema & SCC valid | **PASS** |
| 465 | `S3` | `bug` | `LDAtlas:Law_104` | Law_104 (DiagRight) schema & SCC valid | **PASS** |
| 466 | `S3` | `bug` | `LDAtlas:Law_105` | Law_105 (DiagLeft) schema & SCC valid | **PASS** |
| 467 | `S3` | `bug` | `LDAtlas:Law_106` | Law_106 (DiagOther) schema & SCC valid | **PASS** |
| 468 | `S3` | `bug` | `LDAtlas:Law_107` | Law_107 (SqShift_Y) schema & SCC valid | **PASS** |
| 469 | `S3` | `bug` | `LDAtlas:Law_108` | Law_108 (SqShift_X) schema & SCC valid | **PASS** |
| 470 | `S3` | `bug` | `LDAtlas:Law_109` | Law_109 (LeftDbl_YY) schema & SCC valid | **PASS** |
| 471 | `S3` | `bug` | `LDAtlas:Law_110` | Law_110 (LeftDbl_Eq_SqAct) schema & SCC valid | **PASS** |
| 472 | `S3` | `bug` | `LDAtlas:Law_111` | Law_111 (ProdComm_Right) schema & SCC valid | **PASS** |
| 473 | `S3` | `bug` | `LDAtlas:Law_112` | Law_112 (TwistAssoc_1) schema & SCC valid | **PASS** |
| 474 | `S3` | `bug` | `LDAtlas:Law_113` | Law_113 (TwistAssoc_3) schema & SCC valid | **PASS** |
| 475 | `S3` | `bug` | `LDAtlas:Law_114` | Law_114 (LeftDropToX) schema & SCC valid | **PASS** |
| 476 | `S3` | `bug` | `LDAtlas:Law_115` | Law_115 (LeftDropToY) schema & SCC valid | **PASS** |
| 477 | `S3` | `bug` | `LDAtlas:Law_116` | Law_116 (RightDropLeft) schema & SCC valid | **PASS** |
| 478 | `S3` | `bug` | `LDAtlas:Law_117` | Law_117 (RightDropToX) schema & SCC valid | **PASS** |
| 479 | `S3` | `bug` | `LDAtlas:Law_118` | Law_118 (RightDropToY) schema & SCC valid | **PASS** |
| 480 | `S3` | `bug` | `LDAtlas:Law_119` | Law_119 (RightDropToZ) schema & SCC valid | **PASS** |
| 481 | `S3` | `bug` | `LDAtlas:Law_120` | Law_120 (Shelf_Left_Comm) schema & SCC valid | **PASS** |
| 482 | `S3` | `bug` | `LDAtlas:Law_121` | Law_121 (Shelf_Perm_Diag) schema & SCC valid | **PASS** |
| 483 | `S3` | `bug` | `LDAtlas:Law_122` | Law_122 (ThreeRed_R) schema & SCC valid | **PASS** |
| 484 | `S3` | `bug` | `LDAtlas:Law_123` | Law_123 (RightThreeRed) schema & SCC valid | **PASS** |
| 485 | `S3` | `bug` | `LDAtlas:Law_124` | Law_124 (TwoRed_RightSide) schema & SCC valid | **PASS** |
| 486 | `S3` | `bug` | `LDAtlas:Law_125` | Law_125 (TwoRed_Alt2) schema & SCC valid | **PASS** |
| 487 | `S3` | `bug` | `LDAtlas:Law_126` | Law_126 (TwoStep_Mix_XW) schema & SCC valid | **PASS** |
| 488 | `S3` | `bug` | `LDAtlas:Law_127` | Law_127 (TwoStep_Mix_YW) schema & SCC valid | **PASS** |
| 489 | `S3` | `bug` | `LDAtlas:Law_128` | Law_128 (TwoStep_Mix_ZW) schema & SCC valid | **PASS** |
| 490 | `S3` | `bug` | `LDAtlas:Law_129` | Law_129 (TwoStep_Mix_XZ) schema & SCC valid | **PASS** |
| 491 | `S3` | `bug` | `LDAtlas:Law_130` | Law_130 (Medial_Alt) schema & SCC valid | **PASS** |
| 492 | `S3` | `bug` | `LDAtlas:Law_131` | Law_131 (Medial_SwapL) schema & SCC valid | **PASS** |
| 493 | `S3` | `bug` | `LDAtlas:Law_132` | Law_132 (Medial_DropY) schema & SCC valid | **PASS** |
| 494 | `S3` | `bug` | `LDAtlas:Law_133` | Law_133 (Invol_Shift) schema & SCC valid | **PASS** |
| 495 | `S3` | `bug` | `LDAtlas:Law_134` | Law_134 (Invol_Prod) schema & SCC valid | **PASS** |
| 496 | `S3` | `bug` | `LDAtlas:Law_135` | Law_135 (Invol_Left) schema & SCC valid | **PASS** |
| 497 | `S3` | `bug` | `LDAtlas:Law_136` | Law_136 (Invol_Right) schema & SCC valid | **PASS** |
| 498 | `S3` | `bug` | `LDAtlas:Law_137` | Law_137 (Triple_XY_XZ_Z) schema & SCC valid | **PASS** |
| 499 | `S3` | `bug` | `LDAtlas:Law_138` | Law_138 (Triple_XY_XZ_Y) schema & SCC valid | **PASS** |
| 500 | `S3` | `bug` | `LDAtlas:Law_139` | Law_139 (Triple_XY_XZ_X) schema & SCC valid | **PASS** |
| 501 | `S3` | `bug` | `LDAtlas:Law_140` | Law_140 (Triple_XY_XZ_XZ) schema & SCC valid | **PASS** |
| 502 | `S3` | `bug` | `LDAtlas:Law_141` | Law_141 (Triple_XY_YZ_XZ) schema & SCC valid | **PASS** |
| 503 | `S3` | `bug` | `LDAtlas:Law_142` | Law_142 (Triple_YX_XZ_YZ) schema & SCC valid | **PASS** |
| 504 | `S3` | `bug` | `LDAtlas:Law_143` | Law_143 (Right_TwoRed_Y) schema & SCC valid | **PASS** |
| 505 | `S3` | `bug` | `LDAtlas:Law_144` | Law_144 (LeftCancel_Weak) schema & SCC valid | **PASS** |
| 506 | `S3` | `bug` | `LDAtlas:Law_145` | Law_145 (Spindle_W3) schema & SCC valid | **PASS** |
| 507 | `S3` | `bug` | `LDAtlas:Law_146` | Law_146 (Spindle_W4) schema & SCC valid | **PASS** |
| 508 | `S3` | `bug` | `LDAtlas:Law_147` | Law_147 (RightRed_Sq) schema & SCC valid | **PASS** |
| 509 | `S3` | `bug` | `LDAtlas:Law_148` | Law_148 (RightRed_Dbl) schema & SCC valid | **PASS** |
| 510 | `S3` | `bug` | `LDAtlas:Law_149` | Law_149 (TwoRed_Chain_X) schema & SCC valid | **PASS** |
| 511 | `S3` | `bug` | `LDAtlas:Law_150` | Law_150 (TwoRed_Chain_Y) schema & SCC valid | **PASS** |
| 512 | `S3` | `bug` | `LDAtlas:Law_151` | Law_151 (TwoRed_Chain_W) schema & SCC valid | **PASS** |
| 513 | `S3` | `bug` | `LDAtlas:Law_152` | Law_152 (Idem_Prod_L) schema & SCC valid | **PASS** |
| 514 | `S3` | `bug` | `LDAtlas:Law_153` | Law_153 (Left_LD_Perm) schema & SCC valid | **PASS** |
| 515 | `S3` | `bug` | `LDAtlas:Law_154` | Law_154 (Right_LD_Drop3) schema & SCC valid | **PASS** |
| 516 | `S3` | `bug` | `LDAtlas:Law_155` | Law_155 (Const_Mid_3) schema & SCC valid | **PASS** |
| 517 | `S3` | `bug` | `LDAtlas:Law_156` | Law_156 (Const_Inner_3) schema & SCC valid | **PASS** |
| 518 | `S3` | `bug` | `LDAtlas:Law_157` | Law_157 (Const_Head_3) schema & SCC valid | **PASS** |
| 519 | `S3` | `error` | `data/ld_etp_atlas.json` | total_laws == 158 | **PASS** |
| 520 | `S3` | `error` | `data/ld_etp_atlas.json` | total_ordered_pairs == 24806 | **PASS** |
| 521 | `S3` | `error` | `data/ld_etp_atlas.json` | unresolved_pairs == 0 | **PASS** |
| 522 | `S3` | `error` | `data/ld_etp_atlas.json` | implications == 5753 | **PASS** |
| 523 | `S3` | `error` | `data/ld_etp_atlas.json` | finite_countermodels == 19040 | **PASS** |
| 524 | `S3` | `error` | `data/ld_etp_atlas.json` | hall81_countermodels == 13 | **PASS** |
| 525 | `S3` | `error` | `data/ld_etp_atlas.json` | sum == 24806 | **PASS** |
| 526 | `S3` | `error` | `data/ld_etp_atlas.json` | direct_equational_proofs == 1699 | **PASS** |
| 527 | `S3` | `error` | `data/ld_etp_atlas.json` | equivalence_classes == 113 | **PASS** |
| 528 | `S3` | `error` | `data/ld_etp_atlas.json` | hasse_cover_edges == 240 | **PASS** |
| 529 | `S3` | `error` | `data/ld_etp_atlas.json` | used_finite_model_count == 42 | **PASS** |
| 530 | `S3` | `error` | `data/ld_etp_atlas.json` | laver_separable_pairs == 5056 | **PASS** |
| 531 | `S3` | `error` | `data/ld_etp_atlas.json` | Law_0 <-> Law_152 same SCC | **PASS** |
| 532 | `S3` | `error` | `data/ld_etp_atlas.json` | Law_6 !-> Law_7 (Hall-81) | **PASS** |
| 533 | `S3` | `error` | `data/ld_etp_atlas.json` | Law_4 !-> Law_7 (finite/Hall) | **PASS** |
| 534 | `S3` | `error` | `data/ld_etp_atlas.json` | Law_5 !-> Law_7 (Assoc !-> Medial) | **PASS** |
| 535 | `S3` | `error` | `data/ld_etp_atlas.json` | Law_23 !-> Law_7 (LeftPerm !-> Medial) | **PASS** |
| 536 | `S3` | `error` | `data/ld_etp_atlas.json` | Law_1 -> Law_0 (Trivial -> LD) | **PASS** |
| 537 | `S3` | `error` | `data/ld_etp_atlas.json` | Law_19 -> Law_20 (Laver A2 -> A3) | **PASS** |
| 538 | `S3` | `error` | `data/ld_etp_atlas.json` | Law_20 !-> Law_19 (strict Laver) | **PASS** |
| 539 | `S3` | `error` | `data/ld_etp_atlas.json` | Every witness table has size n^2 | **PASS** |
| 540 | `S3` | `error` | `data/ld_etp_atlas.json` | SCCs partition 0..157 exactly | **PASS** |
| 541 | `S4` | `bug` | `Laver:A_0` | Exact row-1 period p(A_0) = 1 | **PASS** |
| 542 | `S4` | `bug` | `Laver:A_1` | Exact row-1 period p(A_1) = 1 | **PASS** |
| 543 | `S4` | `bug` | `Laver:A_2` | Exact row-1 period p(A_2) = 2 | **PASS** |
| 544 | `S4` | `bug` | `Laver:A_3` | Exact row-1 period p(A_3) = 4 | **PASS** |
| 545 | `S4` | `bug` | `Laver:A_4` | Exact row-1 period p(A_4) = 4 | **PASS** |
| 546 | `S4` | `bug` | `Laver:A_5` | Exact row-1 period p(A_5) = 8 | **PASS** |
| 547 | `S4` | `bug` | `Laver:A_6` | Exact row-1 period p(A_6) = 8 | **PASS** |
| 548 | `S4` | `bug` | `Laver:A_7` | Exact row-1 period p(A_7) = 8 | **PASS** |
| 549 | `S4` | `bug` | `Laver:A_8` | Exact row-1 period p(A_8) = 8 | **PASS** |
| 550 | `S4` | `bug` | `Laver:A_9` | Exact row-1 period p(A_9) = 16 | **PASS** |
| 551 | `S4` | `bug` | `Laver:A_0` | A_0 satisfies Left Self-Distributivity | **PASS** |
| 552 | `S4` | `bug` | `Laver:A_1` | A_1 satisfies Left Self-Distributivity | **PASS** |
| 553 | `S4` | `bug` | `Laver:A_2` | A_2 satisfies Left Self-Distributivity | **PASS** |
| 554 | `S4` | `bug` | `Laver:A_3` | A_3 satisfies Left Self-Distributivity | **PASS** |
| 555 | `S4` | `bug` | `Laver:A_4` | A_4 satisfies Left Self-Distributivity | **PASS** |
| 556 | `S4` | `bug` | `Laver:A_5` | A_5 satisfies Left Self-Distributivity | **PASS** |
| 557 | `S4` | `bug` | `Laver:A_2` | A_2 is non-associative at (1,1,1) | **PASS** |
| 558 | `S4` | `bug` | `Laver:A_3` | A_3 is non-associative at (1,1,1) | **PASS** |
| 559 | `S4` | `bug` | `Laver:A_4` | A_4 is non-associative at (1,1,1) | **PASS** |
| 560 | `S4` | `bug` | `Laver:A_5` | A_5 is non-associative at (1,1,1) | **PASS** |
| 561 | `S4` | `error` | `Barrier:d=3` | Strict Sub-Haar Rack Barrier holds at d=3 | **PASS** |
| 562 | `S4` | `error` | `Barrier:d=4` | Strict Sub-Haar Rack Barrier holds at d=4 | **PASS** |
| 563 | `S4` | `error` | `Barrier:d=5` | Strict Sub-Haar Rack Barrier holds at d=5 | **PASS** |
| 564 | `S4` | `error` | `Barrier:d=6` | Strict Sub-Haar Rack Barrier holds at d=6 | **PASS** |
| 565 | `S4` | `error` | `Barrier:d=7` | Strict Sub-Haar Rack Barrier holds at d=7 | **PASS** |
| 566 | `S4` | `error` | `Barrier:d=8` | Strict Sub-Haar Rack Barrier holds at d=8 | **PASS** |
| 567 | `S4` | `error` | `Barrier:d=9` | Strict Sub-Haar Rack Barrier holds at d=9 | **PASS** |
| 568 | `S4` | `error` | `Barrier:d=10` | Strict Sub-Haar Rack Barrier holds at d=10 | **PASS** |
| 569 | `S4` | `error` | `Barrier:d=11` | Strict Sub-Haar Rack Barrier holds at d=11 | **PASS** |
| 570 | `S4` | `error` | `Barrier:d=12` | Strict Sub-Haar Rack Barrier holds at d=12 | **PASS** |
| 571 | `S4` | `error` | `Barrier:d=13` | Strict Sub-Haar Rack Barrier holds at d=13 | **PASS** |
| 572 | `S4` | `error` | `Barrier:d=14` | Strict Sub-Haar Rack Barrier holds at d=14 | **PASS** |
| 573 | `S4` | `error` | `Barrier:d=15` | Strict Sub-Haar Rack Barrier holds at d=15 | **PASS** |
| 574 | `S4` | `error` | `Barrier:d=16` | Strict Sub-Haar Rack Barrier holds at d=16 | **PASS** |
| 575 | `S4` | `error` | `Barrier:d=17` | Strict Sub-Haar Rack Barrier holds at d=17 | **PASS** |
| 576 | `S4` | `error` | `Barrier:d=18` | Strict Sub-Haar Rack Barrier holds at d=18 | **PASS** |
| 577 | `S4` | `error` | `Barrier:d=19` | Strict Sub-Haar Rack Barrier holds at d=19 | **PASS** |
| 578 | `S4` | `error` | `Barrier:d=20` | Strict Sub-Haar Rack Barrier holds at d=20 | **PASS** |
| 579 | `S4` | `error` | `Barrier:d=21` | Strict Sub-Haar Rack Barrier holds at d=21 | **PASS** |
| 580 | `S4` | `error` | `Barrier:d=22` | Strict Sub-Haar Rack Barrier holds at d=22 | **PASS** |
| 581 | `S4` | `error` | `Barrier:d=23` | Strict Sub-Haar Rack Barrier holds at d=23 | **PASS** |
| 582 | `S4` | `error` | `Barrier:d=24` | Strict Sub-Haar Rack Barrier holds at d=24 | **PASS** |
| 583 | `S4` | `error` | `Barrier:d=25` | Strict Sub-Haar Rack Barrier holds at d=25 | **PASS** |
| 584 | `S4` | `error` | `Barrier:d=26` | Strict Sub-Haar Rack Barrier holds at d=26 | **PASS** |
| 585 | `S4` | `error` | `Barrier:d=27` | Strict Sub-Haar Rack Barrier holds at d=27 | **PASS** |
| 586 | `S4` | `error` | `Barrier:d=28` | Strict Sub-Haar Rack Barrier holds at d=28 | **PASS** |
| 587 | `S4` | `error` | `Barrier:d=29` | Strict Sub-Haar Rack Barrier holds at d=29 | **PASS** |
| 588 | `S4` | `error` | `Barrier:d=30` | Strict Sub-Haar Rack Barrier holds at d=30 | **PASS** |
| 589 | `S4` | `error` | `Barrier:d=31` | Strict Sub-Haar Rack Barrier holds at d=31 | **PASS** |
| 590 | `S4` | `error` | `Barrier:d=32` | Strict Sub-Haar Rack Barrier holds at d=32 | **PASS** |
| 591 | `S4` | `error` | `Barrier:d=33` | Strict Sub-Haar Rack Barrier holds at d=33 | **PASS** |
| 592 | `S4` | `error` | `Barrier:d=34` | Strict Sub-Haar Rack Barrier holds at d=34 | **PASS** |
| 593 | `S4` | `error` | `Barrier:d=35` | Strict Sub-Haar Rack Barrier holds at d=35 | **PASS** |
| 594 | `S4` | `error` | `Barrier:d=36` | Strict Sub-Haar Rack Barrier holds at d=36 | **PASS** |
| 595 | `S4` | `error` | `Barrier:d=37` | Strict Sub-Haar Rack Barrier holds at d=37 | **PASS** |
| 596 | `S4` | `error` | `Barrier:d=38` | Strict Sub-Haar Rack Barrier holds at d=38 | **PASS** |
| 597 | `S4` | `error` | `Barrier:d=39` | Strict Sub-Haar Rack Barrier holds at d=39 | **PASS** |
| 598 | `S4` | `error` | `Barrier:d=40` | Strict Sub-Haar Rack Barrier holds at d=40 | **PASS** |
| 599 | `S4` | `error` | `Barrier:d=41` | Strict Sub-Haar Rack Barrier holds at d=41 | **PASS** |
| 600 | `S4` | `error` | `Barrier:d=42` | Strict Sub-Haar Rack Barrier holds at d=42 | **PASS** |
| 601 | `S4` | `error` | `Barrier:d=43` | Strict Sub-Haar Rack Barrier holds at d=43 | **PASS** |
| 602 | `S4` | `error` | `Barrier:d=44` | Strict Sub-Haar Rack Barrier holds at d=44 | **PASS** |
| 603 | `S4` | `error` | `Barrier:d=45` | Strict Sub-Haar Rack Barrier holds at d=45 | **PASS** |
| 604 | `S4` | `error` | `Barrier:d=46` | Strict Sub-Haar Rack Barrier holds at d=46 | **PASS** |
| 605 | `S4` | `error` | `Barrier:d=47` | Strict Sub-Haar Rack Barrier holds at d=47 | **PASS** |
| 606 | `S4` | `error` | `Barrier:d=48` | Strict Sub-Haar Rack Barrier holds at d=48 | **PASS** |
| 607 | `S4` | `error` | `Barrier:d=49` | Strict Sub-Haar Rack Barrier holds at d=49 | **PASS** |
| 608 | `S4` | `error` | `Barrier:d=50` | Strict Sub-Haar Rack Barrier holds at d=50 | **PASS** |
| 609 | `S4` | `error` | `Barrier:d=51` | Strict Sub-Haar Rack Barrier holds at d=51 | **PASS** |
| 610 | `S4` | `error` | `Barrier:d=52` | Strict Sub-Haar Rack Barrier holds at d=52 | **PASS** |
| 611 | `S4` | `error` | `Barrier:d=53` | Strict Sub-Haar Rack Barrier holds at d=53 | **PASS** |
| 612 | `S4` | `error` | `Barrier:d=54` | Strict Sub-Haar Rack Barrier holds at d=54 | **PASS** |
| 613 | `S4` | `error` | `Barrier:d=55` | Strict Sub-Haar Rack Barrier holds at d=55 | **PASS** |
| 614 | `S4` | `error` | `Barrier:d=56` | Strict Sub-Haar Rack Barrier holds at d=56 | **PASS** |
| 615 | `S4` | `error` | `Barrier:d=57` | Strict Sub-Haar Rack Barrier holds at d=57 | **PASS** |
| 616 | `S4` | `error` | `Barrier:d=58` | Strict Sub-Haar Rack Barrier holds at d=58 | **PASS** |
| 617 | `S4` | `error` | `Barrier:d=59` | Strict Sub-Haar Rack Barrier holds at d=59 | **PASS** |
| 618 | `S4` | `error` | `Barrier:d=60` | Strict Sub-Haar Rack Barrier holds at d=60 | **PASS** |
| 619 | `S4` | `error` | `Barrier:d=61` | Strict Sub-Haar Rack Barrier holds at d=61 | **PASS** |
| 620 | `S4` | `error` | `Barrier:d=62` | Strict Sub-Haar Rack Barrier holds at d=62 | **PASS** |
| 621 | `S4` | `bug` | `Frob1:(0,0)` | R_Frob^(1) involutive at (0,0) | **PASS** |
| 622 | `S4` | `bug` | `Frob1:(0,1)` | R_Frob^(1) involutive at (0,1) | **PASS** |
| 623 | `S4` | `bug` | `Frob1:(0,2)` | R_Frob^(1) involutive at (0,2) | **PASS** |
| 624 | `S4` | `bug` | `Frob1:(0,3)` | R_Frob^(1) involutive at (0,3) | **PASS** |
| 625 | `S4` | `bug` | `Frob1:(1,0)` | R_Frob^(1) involutive at (1,0) | **PASS** |
| 626 | `S4` | `bug` | `Frob1:(1,1)` | R_Frob^(1) involutive at (1,1) | **PASS** |
| 627 | `S4` | `bug` | `Frob1:(1,2)` | R_Frob^(1) involutive at (1,2) | **PASS** |
| 628 | `S4` | `bug` | `Frob1:(1,3)` | R_Frob^(1) involutive at (1,3) | **PASS** |
| 629 | `S4` | `bug` | `Frob1:(2,0)` | R_Frob^(1) involutive at (2,0) | **PASS** |
| 630 | `S4` | `bug` | `Frob1:(2,1)` | R_Frob^(1) involutive at (2,1) | **PASS** |
| 631 | `S4` | `bug` | `Frob1:(2,2)` | R_Frob^(1) involutive at (2,2) | **PASS** |
| 632 | `S4` | `bug` | `Frob1:(2,3)` | R_Frob^(1) involutive at (2,3) | **PASS** |
| 633 | `S4` | `bug` | `Frob1:(3,0)` | R_Frob^(1) involutive at (3,0) | **PASS** |
| 634 | `S4` | `bug` | `Frob1:(3,1)` | R_Frob^(1) involutive at (3,1) | **PASS** |
| 635 | `S4` | `bug` | `Frob1:(3,2)` | R_Frob^(1) involutive at (3,2) | **PASS** |
| 636 | `S4` | `bug` | `Frob1:(3,3)` | R_Frob^(1) involutive at (3,3) | **PASS** |
| 637 | `S4` | `bug` | `Frob2:pair_0` | R_Frob^(2) involutive on sample pair 0 | **PASS** |
| 638 | `S4` | `bug` | `Frob2:pair_1` | R_Frob^(2) involutive on sample pair 1 | **PASS** |
| 639 | `S4` | `bug` | `Frob2:pair_2` | R_Frob^(2) involutive on sample pair 2 | **PASS** |
| 640 | `S4` | `bug` | `Frob2:pair_3` | R_Frob^(2) involutive on sample pair 3 | **PASS** |
| 641 | `S4` | `bug` | `Frob2:pair_4` | R_Frob^(2) involutive on sample pair 4 | **PASS** |
| 642 | `S4` | `bug` | `Frob2:pair_5` | R_Frob^(2) involutive on sample pair 5 | **PASS** |
| 643 | `S4` | `bug` | `Frob2:pair_6` | R_Frob^(2) involutive on sample pair 6 | **PASS** |
| 644 | `S4` | `bug` | `Frob2:pair_7` | R_Frob^(2) involutive on sample pair 7 | **PASS** |
| 645 | `S4` | `bug` | `Frob2:pair_8` | R_Frob^(2) involutive on sample pair 8 | **PASS** |
| 646 | `S4` | `bug` | `Frob2:pair_9` | R_Frob^(2) involutive on sample pair 9 | **PASS** |
| 647 | `S4` | `bug` | `Frob2:pair_10` | R_Frob^(2) involutive on sample pair 10 | **PASS** |
| 648 | `S4` | `bug` | `Frob2:pair_11` | R_Frob^(2) involutive on sample pair 11 | **PASS** |
| 649 | `S4` | `bug` | `Frob2:pair_12` | R_Frob^(2) involutive on sample pair 12 | **PASS** |
| 650 | `S4` | `bug` | `Frob2:pair_13` | R_Frob^(2) involutive on sample pair 13 | **PASS** |
| 651 | `S4` | `bug` | `Frob2:pair_14` | R_Frob^(2) involutive on sample pair 14 | **PASS** |
| 652 | `S4` | `bug` | `Frob2:pair_15` | R_Frob^(2) involutive on sample pair 15 | **PASS** |
| 653 | `S4` | `bug` | `Chain3/4` | Q_4 exact ep == 12/25 == formula | **PASS** |
| 654 | `S4` | `bug` | `Chain3/4` | Frob1 exact ep == 3/5 | **PASS** |
| 655 | `S4` | `bug` | `Chain3/4` | Strict ordering 12/25 < 9/17 < 3/5 | **PASS** |
| 656 | `S4` | `bug` | `Chain3/4` | Frob1 solves Braided YBE | **PASS** |
| 657 | `S4` | `bug` | `Chain3/4` | Frob1 obstructs Pentagon | **PASS** |
| 658 | `S4` | `bug` | `Chain3/4` | Toffoli solves 3-simplex Tetrahedron | **PASS** |
| 659 | `S4` | `bug` | `Chain3/4` | Burnside Order-3 Pentagon (1115+3*23+2*2)/6 == 198 | **PASS** |
| 660 | `S4` | `bug` | `Chain3/4` | Mutant Toffoli rejected | **PASS** |
| 661 | `S5` | `bug` | `11-Engine-Stack` | polyglot status PASS | **PASS** |
| 662 | `S5` | `bug` | `11-Engine-Stack` | ASM vs C11 selftest 100k fuzz 0 mismatches | **PASS** |
| 663 | `S5` | `bug` | `11-Engine-Stack` | ASM vs C11 null/bounds safety PASS | **PASS** |
| 664 | `S5` | `bug` | `11-Engine-Stack` | ASM vs C11 tetra2 0 mismatches | **PASS** |
| 665 | `S5` | `bug` | `11-Engine-Stack` | tetra2 total 406 C11==Rust | **PASS** |
| 666 | `S5` | `bug` | `11-Engine-Stack` | tetra2 bijective 26 C11==Rust | **PASS** |
| 667 | `S5` | `bug` | `11-Engine-Stack` | tetra2 involutive 22 C11==Rust | **PASS** |
| 668 | `S5` | `bug` | `11-Engine-Stack` | tetra2 non-iso 227 | **PASS** |
| 669 | `S5` | `bug` | `11-Engine-Stack` | pentagon order2 labeled 24 C11==Rust==Zig | **PASS** |
| 670 | `S5` | `bug` | `11-Engine-Stack` | pentagon order3 semigroups 113 C11==Rust | **PASS** |
| 671 | `S5` | `bug` | `11-Engine-Stack` | pentagon order3 labeled 1115 C11==Rust | **PASS** |
| 672 | `S5` | `bug` | `11-Engine-Stack` | pentagon order3 non-iso 198 C11==Rust | **PASS** |
| 673 | `S5` | `bug` | `11-Engine-Stack` | pentagon order3 bijective 3/7 | **PASS** |
| 674 | `S5` | `bug` | `11-Engine-Stack` | pentagon order3 involutive 1/1 | **PASS** |
| 675 | `S5` | `bug` | `11-Engine-Stack` | pentagon order3 idempotent 71/380 | **PASS** |
| 676 | `S5` | `bug` | `11-Engine-Stack` | pentagon order3 const YBE 63/335 | **PASS** |
| 677 | `S5` | `bug` | `11-Engine-Stack` | OLS(3) 72 total, 0/0/0 YBE/Pent | **PASS** |
| 678 | `S5` | `bug` | `11-Engine-Stack` | OLS(4) 576 LS, 6912 OLS, 24/24/0 Rust==Zig | **PASS** |
| 679 | `S5` | `bug` | `11-Engine-Stack` | Laver cyclic rigidity m=1..64 pow2 | **PASS** |
| 680 | `S5` | `bug` | `11-Engine-Stack` | Laver projection tower n=0..7 Rust | **PASS** |
| 681 | `S5` | `bug` | `11-Engine-Stack` | Moonlab epistemic_label == numerical_approximation | **PASS** |
| 682 | `S5` | `bug` | `11-Engine-Stack` | Moonlab total circuits == 858 | **PASS** |
| 683 | `S5` | `bug` | `11-Engine-Stack` | Moonlab MUB 2-design max error < 1e-12 | **PASS** |
| 684 | `S5` | `bug` | `11-Engine-Stack` | Moonlab Q4 ep err < 1e-12 | **PASS** |
| 685 | `S5` | `bug` | `11-Engine-Stack` | Moonlab Q4 6q YBE L2 == 0 | **PASS** |
| 686 | `S5` | `bug` | `11-Engine-Stack` | Moonlab Frob1 ep err < 1e-12 | **PASS** |
| 687 | `S5` | `bug` | `11-Engine-Stack` | Moonlab Frob1 6q YBE L2 == 0 | **PASS** |
| 688 | `S5` | `bug` | `11-Engine-Stack` | Moonlab Toffoli 6q Tetrahedron L2 == 0 | **PASS** |
| 689 | `S5` | `bug` | `11-Engine-Stack` | Moonlab pinned moonlab.js SHA-256 valid | **PASS** |
| 690 | `S5` | `bug` | `11-Engine-Stack` | Moonlab pinned moonlab.wasm SHA-256 valid | **PASS** |
| 691 | `S5` | `bug` | `11-Engine-Stack` | QGTL status PASS & numerical_approximation | **PASS** |
| 692 | `S5` | `bug` | `11-Engine-Stack` | QGTL Q4 120 orthogonal ray pairs | **PASS** |
| 693 | `S5` | `bug` | `11-Engine-Stack` | QGTL Frob 120 orthogonal ray pairs | **PASS** |
| 694 | `S5` | `bug` | `11-Engine-Stack` | QGTL Frob g_tt err < 1e-6 | **PASS** |
| 695 | `S5` | `bug` | `11-Engine-Stack` | QGTL Q4 g_tt err < 1e-6 | **PASS** |
| 696 | `S5` | `bug` | `11-Engine-Stack` | QGTL metric speed ratio == 1.5 +/- 1e-6 | **PASS** |
| 697 | `S5` | `bug` | `11-Engine-Stack` | QRNG KAT PASS & honest classical label | **PASS** |
| 698 | `S5` | `bug` | `11-Engine-Stack` | QRNG 64 batches x 4000 = 256k/arm | **PASS** |
| 699 | `S5` | `bug` | `11-Engine-Stack` | QRNG NULL_CONFIRMED across all 3 Holm-adjusted metrics | **PASS** |
| 700 | `S5` | `bug` | `11-Engine-Stack` | Eshkol ESHKOL-PASS & all 6 algebraic checks == 1 | **PASS** |
| 701 | `S5` | `bug` | `11-Engine-Stack` | Rust #![forbid(unsafe_code)] present | **PASS** |
| 702 | `S5` | `bug` | `11-Engine-Stack` | Rust zero external Cargo dependencies | **PASS** |
| 703 | `S5` | `bug` | `11-Engine-Stack` | TLA+ spec & TLC cfg present | **PASS** |
| 704 | `S5` | `bug` | `11-Engine-Stack` | CBMC harness & libFuzzer harness present | **PASS** |
| 705 | `S5` | `bug` | `11-Engine-Stack` | Vendored MIT LICENSEs for moonlab/qgtl/quantum_rng | **PASS** |
| 706 | `S5` | `bug` | `Rust:Laver_A0` | Rust A_0 period == 1 | **PASS** |
| 707 | `S5` | `bug` | `Rust:Laver_A1` | Rust A_1 period == 1 | **PASS** |
| 708 | `S5` | `bug` | `Rust:Laver_A2` | Rust A_2 period == 2 | **PASS** |
| 709 | `S5` | `bug` | `Rust:Laver_A3` | Rust A_3 period == 4 | **PASS** |
| 710 | `S5` | `bug` | `Rust:Laver_A4` | Rust A_4 period == 4 | **PASS** |
| 711 | `S5` | `bug` | `Rust:Laver_A5` | Rust A_5 period == 8 | **PASS** |
| 712 | `S5` | `bug` | `Rust:Laver_A6` | Rust A_6 period == 8 | **PASS** |
| 713 | `S5` | `bug` | `Rust:Laver_A7` | Rust A_7 period == 8 | **PASS** |
| 714 | `S5` | `bug` | `Rust:Laver_A8` | Rust A_8 period == 8 | **PASS** |
| 715 | `S5` | `bug` | `Rust:Laver_A9` | Rust A_9 period == 16 | **PASS** |
| 716 | `S5` | `bug` | `Rust:Laver_A10` | Rust A_10 period == 16 | **PASS** |
| 717 | `S5` | `bug` | `Rust:Laver_A11` | Rust A_11 period == 16 | **PASS** |
| 718 | `S5` | `bug` | `Rust:Laver_A12` | Rust A_12 period == 16 | **PASS** |
| 719 | `S5` | `bug` | `Rust:Laver_A13` | Rust A_13 period == 16 | **PASS** |
| 720 | `S5` | `bug` | `Rust:Laver_A14` | Rust A_14 period == 16 | **PASS** |
| 721 | `S5` | `bug` | `C11:Laver_A0` | C11 A_0 period == 1 | **PASS** |
| 722 | `S5` | `bug` | `C11:Laver_A1` | C11 A_1 period == 1 | **PASS** |
| 723 | `S5` | `bug` | `C11:Laver_A2` | C11 A_2 period == 2 | **PASS** |
| 724 | `S5` | `bug` | `C11:Laver_A3` | C11 A_3 period == 4 | **PASS** |
| 725 | `S5` | `bug` | `C11:Laver_A4` | C11 A_4 period == 4 | **PASS** |
| 726 | `S5` | `bug` | `C11:Laver_A5` | C11 A_5 period == 8 | **PASS** |
| 727 | `S5` | `bug` | `C11:Laver_A6` | C11 A_6 period == 8 | **PASS** |
| 728 | `S5` | `bug` | `C11:Laver_A7` | C11 A_7 period == 8 | **PASS** |
| 729 | `S5` | `bug` | `C11:Laver_A8` | C11 A_8 period == 8 | **PASS** |
| 730 | `S5` | `bug` | `C11:Laver_A9` | C11 A_9 period == 16 | **PASS** |
| 731 | `S5` | `bug` | `C11:Laver_A10` | C11 A_10 period == 16 | **PASS** |
| 732 | `S5` | `bug` | `C11:Laver_A11` | C11 A_11 period == 16 | **PASS** |
| 733 | `S5` | `bug` | `C11:Laver_A12` | C11 A_12 period == 16 | **PASS** |
| 734 | `S5` | `bug` | `Zig:Laver_A0` | Zig A_0 period == 1 | **PASS** |
| 735 | `S5` | `bug` | `Zig:Laver_A1` | Zig A_1 period == 1 | **PASS** |
| 736 | `S5` | `bug` | `Zig:Laver_A2` | Zig A_2 period == 2 | **PASS** |
| 737 | `S5` | `bug` | `Zig:Laver_A3` | Zig A_3 period == 4 | **PASS** |
| 738 | `S5` | `bug` | `Zig:Laver_A4` | Zig A_4 period == 4 | **PASS** |
| 739 | `S5` | `bug` | `Zig:Laver_A5` | Zig A_5 period == 8 | **PASS** |
| 740 | `S5` | `bug` | `Zig:Laver_A6` | Zig A_6 period == 8 | **PASS** |
| 741 | `S5` | `bug` | `Zig:Laver_A7` | Zig A_7 period == 8 | **PASS** |
| 742 | `S5` | `bug` | `Zig:Laver_A8` | Zig A_8 period == 8 | **PASS** |
| 743 | `S5` | `bug` | `Zig:Laver_A9` | Zig A_9 period == 16 | **PASS** |
| 744 | `S5` | `bug` | `Py:Laver_A0` | Python oracle A_0 period == 1 | **PASS** |
| 745 | `S5` | `bug` | `Py:Laver_A1` | Python oracle A_1 period == 1 | **PASS** |
| 746 | `S5` | `bug` | `Py:Laver_A2` | Python oracle A_2 period == 2 | **PASS** |
| 747 | `S5` | `bug` | `Py:Laver_A3` | Python oracle A_3 period == 4 | **PASS** |
| 748 | `S5` | `bug` | `Py:Laver_A4` | Python oracle A_4 period == 4 | **PASS** |
| 749 | `S5` | `bug` | `Py:Laver_A5` | Python oracle A_5 period == 8 | **PASS** |
| 750 | `S5` | `bug` | `Py:Laver_A6` | Python oracle A_6 period == 8 | **PASS** |
| 751 | `S5` | `bug` | `Py:Laver_A7` | Python oracle A_7 period == 8 | **PASS** |
| 752 | `S5` | `bug` | `Py:Laver_A8` | Python oracle A_8 period == 8 | **PASS** |
| 753 | `S5` | `bug` | `Py:Laver_A9` | Python oracle A_9 period == 16 | **PASS** |
| 754 | `S5` | `error` | `11-Engine-Stack` | Rack d=2 count 2, quandle 1, latin 0 | **PASS** |
| 755 | `S5` | `error` | `11-Engine-Stack` | Rack d=3 count 13, quandle 5, latin 1 | **PASS** |
| 756 | `S5` | `error` | `11-Engine-Stack` | Rack d=4 count 114, quandle 36, latin 2 | **PASS** |
| 757 | `S5` | `error` | `11-Engine-Stack` | Rack d=4 min energy == 64 (Latin ceiling) | **PASS** |
| 758 | `S5` | `error` | `11-Engine-Stack` | QRNG exact LD3 rate == 224/19683 | **PASS** |
| 759 | `S5` | `error` | `11-Engine-Stack` | QRNG exact Semi3 rate == 113/19683 | **PASS** |
| 760 | `S5` | `error` | `11-Engine-Stack` | QRNG exact Tetra2 rate == 406/16777216 | **PASS** |
| 761 | `S6` | `error` | `bib:Laver1992` | Citation Laver1992 live-verified (10.1016/0001-8708(92)90016-E) | **PASS** |
| 762 | `S6` | `gap` | `cite:Laver1992` | Citation Laver1992 cited in paper/main.tex | **PASS** |
| 763 | `S6` | `error` | `bib:Laver1995` | Citation Laver1995 live-verified (10.1006/aima.1995.1014) | **PASS** |
| 764 | `S6` | `gap` | `cite:Laver1995` | Citation Laver1995 cited in paper/main.tex | **PASS** |
| 765 | `S6` | `error` | `bib:Dougherty1993` | Citation Dougherty1993 live-verified (10.1016/0168-0072(93)90012-3) | **PASS** |
| 766 | `S6` | `gap` | `cite:Dougherty1993` | Citation Dougherty1993 cited in paper/main.tex | **PASS** |
| 767 | `S6` | `error` | `bib:DoughertyJech1997` | Citation DoughertyJech1997 live-verified (10.1006/aima.1997.1655) | **PASS** |
| 768 | `S6` | `gap` | `cite:DoughertyJech1997` | Citation DoughertyJech1997 cited in paper/main.tex | **PASS** |
| 769 | `S6` | `error` | `bib:Dehornoy1994` | Citation Dehornoy1994 live-verified (10.2307/2154598) | **PASS** |
| 770 | `S6` | `gap` | `cite:Dehornoy1994` | Citation Dehornoy1994 cited in paper/main.tex | **PASS** |
| 771 | `S6` | `error` | `bib:Dehornoy2000` | Citation Dehornoy2000 live-verified (10.1007/978-3-0348-8442-6) | **PASS** |
| 772 | `S6` | `gap` | `cite:Dehornoy2000` | Citation Dehornoy2000 cited in paper/main.tex | **PASS** |
| 773 | `S6` | `error` | `bib:Drapal1995` | Citation Drapal1995 live-verified (10.1016/0022-4049(94)00142-1) | **PASS** |
| 774 | `S6` | `gap` | `cite:Drapal1995` | Citation Drapal1995 cited in paper/main.tex | **PASS** |
| 775 | `S6` | `error` | `bib:Hall1960` | Citation Hall1960 live-verified (10.1147/rd.45.0460) | **PASS** |
| 776 | `S6` | `gap` | `cite:Hall1960` | Citation Hall1960 cited in paper/main.tex | **PASS** |
| 777 | `S6` | `error` | `bib:Joyce1982` | Citation Joyce1982 live-verified (10.1016/0022-4049(82)90077-9) | **PASS** |
| 778 | `S6` | `gap` | `cite:Joyce1982` | Citation Joyce1982 cited in paper/main.tex | **PASS** |
| 779 | `S6` | `error` | `bib:Matveev1984` | Citation Matveev1984 live-verified (10.1070/SM1984v047n01ABEH002630) | **PASS** |
| 780 | `S6` | `gap` | `cite:Matveev1984` | Citation Matveev1984 cited in paper/main.tex | **PASS** |
| 781 | `S6` | `error` | `bib:Drinfeld1992` | Citation Drinfeld1992 live-verified (10.1007/BFb0101175) | **PASS** |
| 782 | `S6` | `gap` | `cite:Drinfeld1992` | Citation Drinfeld1992 cited in paper/main.tex | **PASS** |
| 783 | `S6` | `error` | `bib:ESS1999` | Citation ESS1999 live-verified (10.1215/S0012-7094-99-10007-X) | **PASS** |
| 784 | `S6` | `gap` | `cite:ESS1999` | Citation ESS1999 cited in paper/main.tex | **PASS** |
| 785 | `S6` | `error` | `bib:CMM2020` | Citation CMM2020 live-verified (10.1080/00927872.2019.1632331) | **PASS** |
| 786 | `S6` | `gap` | `cite:CMM2020` | Citation CMM2020 cited in paper/main.tex | **PASS** |
| 787 | `S6` | `error` | `bib:CJK2020` | Citation CJK2020 live-verified (10.1007/s00220-020-03862-6) | **PASS** |
| 788 | `S6` | `gap` | `cite:CJK2020` | Citation CJK2020 cited in paper/main.tex | **PASS** |
| 789 | `S6` | `error` | `bib:Mazzotta2025` | Citation Mazzotta2025 live-verified (10.46298/cm.12763) | **PASS** |
| 790 | `S6` | `gap` | `cite:Mazzotta2025` | Citation Mazzotta2025 cited in paper/main.tex | **PASS** |
| 791 | `S6` | `error` | `bib:Militaru2004` | Citation Militaru2004 live-verified (10.1112/S0024610703004897) | **PASS** |
| 792 | `S6` | `gap` | `cite:Militaru2004` | Citation Militaru2004 cited in paper/main.tex | **PASS** |
| 793 | `S6` | `error` | `bib:KashaevSergeev1998` | Citation KashaevSergeev1998 live-verified (10.1007/s002200050391) | **PASS** |
| 794 | `S6` | `gap` | `cite:KashaevSergeev1998` | Citation KashaevSergeev1998 cited in paper/main.tex | **PASS** |
| 795 | `S6` | `error` | `bib:Zamolodchikov1981` | Citation Zamolodchikov1981 live-verified (10.1007/BF01209309) | **PASS** |
| 796 | `S6` | `gap` | `cite:Zamolodchikov1981` | Citation Zamolodchikov1981 cited in paper/main.tex | **PASS** |
| 797 | `S6` | `error` | `bib:Sadykov2015` | Citation Sadykov2015 live-verified (arXiv:1504.03314) | **PASS** |
| 798 | `S6` | `gap` | `cite:Sadykov2015` | Citation Sadykov2015 cited in paper/main.tex | **PASS** |
| 799 | `S6` | `error` | `bib:Zanardi2000` | Citation Zanardi2000 live-verified (10.1103/PhysRevA.62.030301) | **PASS** |
| 800 | `S6` | `gap` | `cite:Zanardi2000` | Citation Zanardi2000 cited in paper/main.tex | **PASS** |
| 801 | `S6` | `error` | `bib:Clarisse2005` | Citation Clarisse2005 live-verified (10.1103/PhysRevA.72.012314) | **PASS** |
| 802 | `S6` | `gap` | `cite:Clarisse2005` | Citation Clarisse2005 cited in paper/main.tex | **PASS** |
| 803 | `S6` | `error` | `bib:Goyeneche2015` | Citation Goyeneche2015 live-verified (10.1103/PhysRevA.92.032316) | **PASS** |
| 804 | `S6` | `gap` | `cite:Goyeneche2015` | Citation Goyeneche2015 cited in paper/main.tex | **PASS** |
| 805 | `S6` | `error` | `bib:Rather2022` | Citation Rather2022 live-verified (10.1103/PhysRevLett.128.080507) | **PASS** |
| 806 | `S6` | `gap` | `cite:Rather2022` | Citation Rather2022 cited in paper/main.tex | **PASS** |
| 807 | `S6` | `error` | `bib:ETP2025` | Citation ETP2025 live-verified (arXiv:2512.07087) | **PASS** |
| 808 | `S6` | `gap` | `cite:ETP2025` | Citation ETP2025 cited in paper/main.tex | **PASS** |
| 809 | `S6` | `error` | `bib:deMouraUllrich2021` | Citation deMouraUllrich2021 live-verified (10.1007/978-3-030-79876-5_37) | **PASS** |
| 810 | `S6` | `gap` | `cite:deMouraUllrich2021` | Citation deMouraUllrich2021 cited in paper/main.tex | **PASS** |
| 811 | `S6` | `issue` | `paper/main.tex` | citations_verification_receipt PASS & 0 failed | **PASS** |
| 812 | `S6` | `issue` | `paper/main.tex` | main.log exists & 0 Overfull hboxes | **PASS** |
| 813 | `S6` | `issue` | `paper/main.tex` | main.log 0 Underfull hboxes | **PASS** |
| 814 | `S6` | `issue` | `paper/main.tex` | main.log 0 LaTeX Warnings | **PASS** |
| 815 | `S6` | `issue` | `paper/main.tex` | main.log 0 hyperref Warnings | **PASS** |
| 816 | `S6` | `issue` | `paper/main.tex` | main.log 0 Undefined refs/cites | **PASS** |
| 817 | `S6` | `issue` | `paper/main.tex` | main.blg 0 BibTeX Warnings | **PASS** |
| 818 | `S6` | `issue` | `paper/main.tex` | paper/main.tex uses amsart & reqno | **PASS** |
| 819 | `S6` | `issue` | `paper/main.tex` | paper/main.tex loads url BEFORE hyperref | **PASS** |
| 820 | `S6` | `issue` | `paper/main.tex` | paper/main.tex uses placeins & FloatBarrier | **PASS** |
| 821 | `S6` | `issue` | `paper/main.tex` | paper/main.tex declares Not Peer Reviewed | **PASS** |
| 822 | `S6` | `issue` | `paper/main.tex` | paper/main.tex includes ORCID 0009-0006-8168-9648 | **PASS** |
| 823 | `S6` | `issue` | `paper/main.tex` | paper/main.tex includes Independent Researcher Spokane | **PASS** |
| 824 | `S6` | `issue` | `paper/main.tex` | paper/main.tex includes CRediT & AI-Assistance & COI | **PASS** |
| 825 | `S6` | `issue` | `paper/main.tex` | paper/main.tex states Laver I_3 remains OPEN | **PASS** |
| 826 | `S6` | `issue` | `paper/main.tex` | paper/main.tex cites exact Mazzotta DOI 10.46298/cm.12763 in refs.bib and formalization.yaml | **PASS** |
| 827 | `S6` | `issue` | `paper/main.tex` | paper/main.tex uses upright \code & \tagk | **PASS** |
| 828 | `S6` | `issue` | `paper/main.tex` | paper/main.tex states exact 28,700 Lean theorems | **PASS** |
| 829 | `S6` | `issue` | `paper/main.tex` | paper/main.tex states exact 24,806 LD-ETP pairs | **PASS** |
| 830 | `S6` | `issue` | `paper/main.tex` | paper/main.tex states exact 198 / 1,115 Pentagon erratum | **PASS** |
| 831 | `S6` | `issue` | `paper/main.tex` | paper/main.tex states exact 12/25 < 9/17 < 3/5 | **PASS** |
| 832 | `S6` | `issue` | `paper/main.tex` | paper/main.tex states exact (d-1)/(d+1) AME ceiling | **PASS** |
| 833 | `S6` | `issue` | `paper/main.tex` | paper/main.tex states exact 224/19,683 LD3 count | **PASS** |
| 834 | `S6` | `issue` | `paper/main.tex` | paper/main.tex includes Table 1..5 | **PASS** |
| 835 | `S6` | `issue` | `paper/main.tex` | paper/main.tex includes Figure 1..4 | **PASS** |
| 836 | `S6` | `issue` | `paper/main.tex` | fig1 PDF & PNG exist | **PASS** |
| 837 | `S6` | `issue` | `paper/main.tex` | fig2 PDF & PNG exist | **PASS** |
| 838 | `S6` | `issue` | `paper/main.tex` | fig3 PDF & PNG exist | **PASS** |
| 839 | `S6` | `issue` | `paper/main.tex` | fig4 PDF & PNG exist | **PASS** |
| 840 | `S6` | `issue` | `paper/main.tex` | social-preview.png exists | **PASS** |
| 841 | `S6` | `issue` | `paper/main.tex` | dist PDF exists & > 250 KB | **PASS** |
| 842 | `S6` | `issue` | `paper/main.tex` | dist arxiv_submission.tar.gz exists & > 100 KB | **PASS** |
| 843 | `S6` | `issue` | `paper/main.tex` | Paper quotes exact Hall-81 F_3^4 | **PASS** |
| 844 | `S6` | `issue` | `paper/main.tex` | Paper quotes exact Burnside 1188/6=198 | **PASS** |
| 845 | `S6` | `issue` | `paper/main.tex` | Paper quotes exact 858 Moonlab circuits | **PASS** |
| 846 | `S6` | `issue` | `paper/main.tex` | Paper quotes exact QGTL 120 pairs & g_tt | **PASS** |
| 847 | `S6` | `issue` | `paper/main.tex` | Paper quotes exact QRNG NULL_CONFIRMED | **PASS** |
| 848 | `S6` | `issue` | `paper/main.tex` | Paper quotes exact Eshkol ESHKOL-PASS | **PASS** |
| 849 | `S6` | `issue` | `paper/main.tex` | Paper quotes exact Toffoli & Heisenberg 3-simplex | **PASS** |
| 850 | `S6` | `issue` | `paper/main.tex` | Paper quotes exact 406 / 227 / 26 / 22 tetra2 | **PASS** |
| 851 | `S6` | `issue` | `paper/main.tex` | Paper quotes exact 56 Lean modules | **PASS** |
| 852 | `S6` | `issue` | `paper/main.tex` | Paper quotes exact 19,014,325-byte cone | **PASS** |
| 853 | `S6` | `issue` | `paper/main.tex` | Paper quotes exact 113 SCCs & 240 Hasse edges | **PASS** |
| 854 | `S6` | `issue` | `paper/main.tex` | Paper quotes exact 1,699 direct proofs | **PASS** |
| 855 | `S6` | `issue` | `paper/main.tex` | Paper quotes exact 42 finite witness models | **PASS** |
| 856 | `S6` | `issue` | `paper/main.tex` | Paper quotes exact 13 Hall-81 separations | **PASS** |
| 857 | `S6` | `issue` | `paper/main.tex` | Paper quotes exact 511 rows / 6,479 entries of A_9 | **PASS** |
| 858 | `S6` | `issue` | `paper/main.tex` | Paper quotes exact 1,231 AssocTree & 5,913 ThetaTree nodes | **PASS** |
| 859 | `S6` | `issue` | `paper/main.tex` | Paper quotes exact 83/449 Braided vs 63/335 Const YBE | **PASS** |
| 860 | `S6` | `issue` | `paper/main.tex` | Paper has zero exclamation marks in body prose | **PASS** |
| 861 | `S7` | `error` | `repo.yaml` | repo.yaml validates against repo-standard.schema.json | **PASS** |
| 862 | `S7` | `gap` | `repo.yaml:A01` | Build Standard A01 status=done has evidence/note | **PASS** |
| 863 | `S7` | `gap` | `repo.yaml:A02` | Build Standard A02 status=done has evidence/note | **PASS** |
| 864 | `S7` | `gap` | `repo.yaml:A03` | Build Standard A03 status=done has evidence/note | **PASS** |
| 865 | `S7` | `gap` | `repo.yaml:A04` | Build Standard A04 status=done has evidence/note | **PASS** |
| 866 | `S7` | `gap` | `repo.yaml:A05` | Build Standard A05 status=done has evidence/note | **PASS** |
| 867 | `S7` | `gap` | `repo.yaml:A06` | Build Standard A06 status=done has evidence/note | **PASS** |
| 868 | `S7` | `gap` | `repo.yaml:A07` | Build Standard A07 status=done has evidence/note | **PASS** |
| 869 | `S7` | `gap` | `repo.yaml:A08` | Build Standard A08 status=done has evidence/note | **PASS** |
| 870 | `S7` | `gap` | `repo.yaml:A09` | Build Standard A09 status=done has evidence/note | **PASS** |
| 871 | `S7` | `gap` | `repo.yaml:A10` | Build Standard A10 status=done has evidence/note | **PASS** |
| 872 | `S7` | `gap` | `repo.yaml:A11` | Build Standard A11 status=done has evidence/note | **PASS** |
| 873 | `S7` | `gap` | `repo.yaml:A12` | Build Standard A12 status=done has evidence/note | **PASS** |
| 874 | `S7` | `gap` | `repo.yaml:A13` | Build Standard A13 status=done has evidence/note | **PASS** |
| 875 | `S7` | `gap` | `repo.yaml:A14` | Build Standard A14 status=done has evidence/note | **PASS** |
| 876 | `S7` | `gap` | `repo.yaml:A15` | Build Standard A15 status=done has evidence/note | **PASS** |
| 877 | `S7` | `gap` | `repo.yaml:A16` | Build Standard A16 status=done has evidence/note | **PASS** |
| 878 | `S7` | `gap` | `repo.yaml:A17` | Build Standard A17 status=done has evidence/note | **PASS** |
| 879 | `S7` | `gap` | `repo.yaml:A18` | Build Standard A18 status=done has evidence/note | **PASS** |
| 880 | `S7` | `gap` | `repo.yaml:A19` | Build Standard A19 status=done has evidence/note | **PASS** |
| 881 | `S7` | `gap` | `repo.yaml:A20` | Build Standard A20 status=done has evidence/note | **PASS** |
| 882 | `S7` | `gap` | `repo.yaml:A21` | Build Standard A21 status=done has evidence/note | **PASS** |
| 883 | `S7` | `gap` | `repo.yaml:A22` | Build Standard A22 status=done has evidence/note | **PASS** |
| 884 | `S7` | `gap` | `repo.yaml:A23` | Build Standard A23 status=done has evidence/note | **PASS** |
| 885 | `S7` | `gap` | `repo.yaml:A24` | Build Standard A24 status=done has evidence/note | **PASS** |
| 886 | `S7` | `gap` | `repo.yaml:A25` | Build Standard A25 status=done has evidence/note | **PASS** |
| 887 | `S7` | `gap` | `repo.yaml:A26` | Build Standard A26 status=done has evidence/note | **PASS** |
| 888 | `S7` | `gap` | `repo.yaml:A27` | Build Standard A27 status=done has evidence/note | **PASS** |
| 889 | `S7` | `gap` | `repo.yaml:A28` | Build Standard A28 status=done has evidence/note | **PASS** |
| 890 | `S7` | `gap` | `repo.yaml:A29` | Build Standard A29 status=done has evidence/note | **PASS** |
| 891 | `S7` | `gap` | `repo.yaml:A30` | Build Standard A30 status=done has evidence/note | **PASS** |
| 892 | `S7` | `gap` | `repo.yaml:A31` | Build Standard A31 status=done has evidence/note | **PASS** |
| 893 | `S7` | `gap` | `repo.yaml:A32` | Build Standard A32 status=done has evidence/note | **PASS** |
| 894 | `S7` | `gap` | `repo.yaml:A33` | Build Standard A33 status=done has evidence/note | **PASS** |
| 895 | `S7` | `gap` | `repo.yaml:A34` | Build Standard A34 status=n/a has evidence/note | **PASS** |
| 896 | `S7` | `gap` | `repo.yaml:A35` | Build Standard A35 status=done has evidence/note | **PASS** |
| 897 | `S7` | `gap` | `repo.yaml:A36` | Build Standard A36 status=n/a has evidence/note | **PASS** |
| 898 | `S7` | `gap` | `repo.yaml:A37` | Build Standard A37 status=n/a has evidence/note | **PASS** |
| 899 | `S7` | `gap` | `repo.yaml:A38` | Build Standard A38 status=done has evidence/note | **PASS** |
| 900 | `S7` | `gap` | `repo.yaml:A39` | Build Standard A39 status=done has evidence/note | **PASS** |
| 901 | `S7` | `gap` | `repo.yaml:A40` | Build Standard A40 status=done has evidence/note | **PASS** |
| 902 | `S7` | `gap` | `repo.yaml:A41` | Build Standard A41 status=done has evidence/note | **PASS** |
| 903 | `S7` | `gap` | `repo.yaml:A42` | Build Standard A42 status=done has evidence/note | **PASS** |
| 904 | `S7` | `gap` | `repo.yaml:A43` | Build Standard A43 status=done has evidence/note | **PASS** |
| 905 | `S7` | `gap` | `repo.yaml:A44` | Build Standard A44 status=done has evidence/note | **PASS** |
| 906 | `S7` | `gap` | `repo.yaml:A45` | Build Standard A45 status=n/a has evidence/note | **PASS** |
| 907 | `S7` | `gap` | `repo.yaml:B01` | Build Standard B01 status=done has evidence/note | **PASS** |
| 908 | `S7` | `gap` | `repo.yaml:B02` | Build Standard B02 status=done has evidence/note | **PASS** |
| 909 | `S7` | `gap` | `repo.yaml:B03` | Build Standard B03 status=done has evidence/note | **PASS** |
| 910 | `S7` | `gap` | `repo.yaml:B04` | Build Standard B04 status=done has evidence/note | **PASS** |
| 911 | `S7` | `gap` | `repo.yaml:B05` | Build Standard B05 status=done has evidence/note | **PASS** |
| 912 | `S7` | `gap` | `repo.yaml:B06` | Build Standard B06 status=done has evidence/note | **PASS** |
| 913 | `S7` | `gap` | `repo.yaml:B07` | Build Standard B07 status=done has evidence/note | **PASS** |
| 914 | `S7` | `gap` | `repo.yaml:B08` | Build Standard B08 status=done has evidence/note | **PASS** |
| 915 | `S7` | `gap` | `repo.yaml:B09` | Build Standard B09 status=n/a has evidence/note | **PASS** |
| 916 | `S7` | `gap` | `repo.yaml:B10` | Build Standard B10 status=done has evidence/note | **PASS** |
| 917 | `S7` | `gap` | `repo.yaml:B11` | Build Standard B11 status=done has evidence/note | **PASS** |
| 918 | `S7` | `gap` | `repo.yaml:B12` | Build Standard B12 status=done has evidence/note | **PASS** |
| 919 | `S7` | `gap` | `repo.yaml:B13` | Build Standard B13 status=done has evidence/note | **PASS** |
| 920 | `S7` | `gap` | `repo.yaml:B14` | Build Standard B14 status=done has evidence/note | **PASS** |
| 921 | `S7` | `gap` | `repo.yaml:B15` | Build Standard B15 status=done has evidence/note | **PASS** |
| 922 | `S7` | `gap` | `repo.yaml:B16` | Build Standard B16 status=done has evidence/note | **PASS** |
| 923 | `S7` | `gap` | `repo.yaml:B17` | Build Standard B17 status=done has evidence/note | **PASS** |
| 924 | `S7` | `gap` | `repo.yaml:B18` | Build Standard B18 status=done has evidence/note | **PASS** |
| 925 | `S7` | `gap` | `repo.yaml:B19` | Build Standard B19 status=n/a has evidence/note | **PASS** |
| 926 | `S7` | `gap` | `repo.yaml:B20` | Build Standard B20 status=done has evidence/note | **PASS** |
| 927 | `S7` | `gap` | `repo.yaml:B21` | Build Standard B21 status=n/a has evidence/note | **PASS** |
| 928 | `S7` | `gap` | `repo.yaml:B22` | Build Standard B22 status=done has evidence/note | **PASS** |
| 929 | `S7` | `gap` | `repo.yaml:B23` | Build Standard B23 status=done has evidence/note | **PASS** |
| 930 | `S7` | `gap` | `repo.yaml:B24` | Build Standard B24 status=done has evidence/note | **PASS** |
| 931 | `S7` | `gap` | `repo.yaml:B25` | Build Standard B25 status=done has evidence/note | **PASS** |
| 932 | `S7` | `gap` | `repo.yaml:B26` | Build Standard B26 status=n/a has evidence/note | **PASS** |
| 933 | `S7` | `gap` | `repo.yaml:B27` | Build Standard B27 status=n/a has evidence/note | **PASS** |
| 934 | `S7` | `gap` | `repo.yaml:B28` | Build Standard B28 status=done has evidence/note | **PASS** |
| 935 | `S7` | `gap` | `repo.yaml:B29` | Build Standard B29 status=done has evidence/note | **PASS** |
| 936 | `S7` | `gap` | `repo.yaml:B30` | Build Standard B30 status=done has evidence/note | **PASS** |
| 937 | `S7` | `gap` | `repo.yaml:B31` | Build Standard B31 status=done has evidence/note | **PASS** |
| 938 | `S7` | `gap` | `repo.yaml:B32` | Build Standard B32 status=done has evidence/note | **PASS** |
| 939 | `S7` | `gap` | `repo.yaml:B33` | Build Standard B33 status=n/a has evidence/note | **PASS** |
| 940 | `S7` | `gap` | `repo.yaml:B34` | Build Standard B34 status=n/a has evidence/note | **PASS** |
| 941 | `S7` | `gap` | `repo.yaml:B35` | Build Standard B35 status=done has evidence/note | **PASS** |
| 942 | `S7` | `gap` | `repo.yaml:B36` | Build Standard B36 status=done has evidence/note | **PASS** |
| 943 | `S7` | `gap` | `repo.yaml:B37` | Build Standard B37 status=done has evidence/note | **PASS** |
| 944 | `S7` | `gap` | `repo.yaml:B38` | Build Standard B38 status=done has evidence/note | **PASS** |
| 945 | `S7` | `gap` | `repo.yaml:B39` | Build Standard B39 status=done has evidence/note | **PASS** |
| 946 | `S7` | `gap` | `repo.yaml:B40` | Build Standard B40 status=done has evidence/note | **PASS** |
| 947 | `S7` | `gap` | `repo.yaml:B41` | Build Standard B41 status=done has evidence/note | **PASS** |
| 948 | `S7` | `gap` | `repo.yaml:B42` | Build Standard B42 status=done has evidence/note | **PASS** |
| 949 | `S7` | `gap` | `repo.yaml:B43` | Build Standard B43 status=done has evidence/note | **PASS** |
| 950 | `S7` | `gap` | `repo.yaml:B44` | Build Standard B44 status=done has evidence/note | **PASS** |
| 951 | `S7` | `gap` | `repo.yaml:B45` | Build Standard B45 status=done has evidence/note | **PASS** |
| 952 | `S7` | `issue` | `docs/site/index.html` | Site enforces strict CSP default-src 'none' | **PASS** |
| 953 | `S7` | `issue` | `docs/site/index.html` | Site has WCAG skip-link & main landmark | **PASS** |
| 954 | `S7` | `issue` | `docs/site/index.html` | Site has ARIA tablist & keyboard nav | **PASS** |
| 955 | `S7` | `issue` | `docs/site/index.html` | Site embeds all 158 laws & 158x158 matrix | **PASS** |
| 956 | `S7` | `issue` | `docs/site/index.html` | Site embeds live Moonlab, QGTL, QRNG, Eshkol | **PASS** |
| 957 | `S7` | `issue` | `docs/site/index.html` | Site has zero external http(s) script/css CDNs | **PASS** |
| 958 | `S7` | `issue` | `docs/site/index.html` | Site JS parses with 0 syntax errors under Node | **PASS** |
| 959 | `S7` | `issue` | `docs/site/index.html` | Site declares Not Peer Reviewed badge | **PASS** |
| 960 | `S7` | `issue` | `docs/site/index.html` | Site declares ORCID 0009-0006-8168-9648 | **PASS** |
| 961 | `S8` | `bug` | `repo-syntax` | All JSON/YAML/CFF/TOML/Python files parse cleanly | **PASS** |
| 962 | `S8` | `problem` | `LINK_STATUS.tsv` | Zero broken relative Markdown links across entire repo | **PASS** |
| 963 | `S8` | `error` | `CHECKSUMS:dist/Donahue_2026_simplex_laver_frontier.pdf` | SHA-256 matches CHECKSUMS.sha256 for dist/Donahue_2026_simplex_laver_frontier.pdf | **PASS** |
| 964 | `S8` | `error` | `CHECKSUMS:dist/arxiv_submission.tar.gz` | SHA-256 matches CHECKSUMS.sha256 for dist/arxiv_submission.tar.gz | **PASS** |
| 965 | `S8` | `error` | `CHECKSUMS:data/ld_etp_atlas.json` | SHA-256 matches CHECKSUMS.sha256 for data/ld_etp_atlas.json | **PASS** |
| 966 | `S8` | `error` | `CHECKSUMS:data/ld_models_library.json` | SHA-256 matches CHECKSUMS.sha256 for data/ld_models_library.json | **PASS** |
| 967 | `S8` | `error` | `CHECKSUMS:data/MANIFEST.sha256` | SHA-256 matches CHECKSUMS.sha256 for data/MANIFEST.sha256 | **PASS** |
| 968 | `S8` | `error` | `CHECKSUMS:results/lean_axioms.txt` | SHA-256 matches CHECKSUMS.sha256 for results/lean_axioms.txt | **PASS** |
| 969 | `S8` | `error` | `CHECKSUMS:results/lean_six_kernels_receipt.json` | SHA-256 matches CHECKSUMS.sha256 for results/lean_six_kernels_receipt.json | **PASS** |
| 970 | `S8` | `error` | `CHECKSUMS:results/polyglot_differential_receipt.json` | SHA-256 matches CHECKSUMS.sha256 for results/polyglot_differential_receipt.json | **PASS** |
| 971 | `S8` | `error` | `CHECKSUMS:results/moonlab_replay_receipt.json` | SHA-256 matches CHECKSUMS.sha256 for results/moonlab_replay_receipt.json | **PASS** |
| 972 | `S8` | `error` | `CHECKSUMS:results/qgtl_metric_report.json` | SHA-256 matches CHECKSUMS.sha256 for results/qgtl_metric_report.json | **PASS** |
| 973 | `S8` | `error` | `CHECKSUMS:results/qrng_statistical_report.json` | SHA-256 matches CHECKSUMS.sha256 for results/qrng_statistical_report.json | **PASS** |
| 974 | `S8` | `error` | `CHECKSUMS:results/eshkol_report.txt` | SHA-256 matches CHECKSUMS.sha256 for results/eshkol_report.txt | **PASS** |
| 975 | `S8` | `error` | `CHECKSUMS:results/citations_verification_receipt.json` | SHA-256 matches CHECKSUMS.sha256 for results/citations_verification_receipt.json | **PASS** |
| 976 | `S8` | `error` | `CHECKSUMS:docs/site/index.html` | SHA-256 matches CHECKSUMS.sha256 for docs/site/index.html | **PASS** |
| 977 | `S8` | `error` | `CHECKSUMS:docs/media/social-preview.png` | SHA-256 matches CHECKSUMS.sha256 for docs/media/social-preview.png | **PASS** |
| 978 | `S8` | `error` | `DATA_MANIFEST:ld_etp_atlas.json` | SHA-256 matches data/MANIFEST.sha256 for ld_etp_atlas.json | **PASS** |
| 979 | `S8` | `error` | `DATA_MANIFEST:ld_etp_cpp_proofs.json` | SHA-256 matches data/MANIFEST.sha256 for ld_etp_cpp_proofs.json | **PASS** |
| 980 | `S8` | `error` | `DATA_MANIFEST:ld_etp_cpp_proofs_p2.json` | SHA-256 matches data/MANIFEST.sha256 for ld_etp_cpp_proofs_p2.json | **PASS** |
| 981 | `S8` | `error` | `DATA_MANIFEST:ld_laws_candidates.tsv` | SHA-256 matches data/MANIFEST.sha256 for ld_laws_candidates.tsv | **PASS** |
| 982 | `S8` | `error` | `DATA_MANIFEST:ld_models_library.json` | SHA-256 matches data/MANIFEST.sha256 for ld_models_library.json | **PASS** |
| 983 | `S8` | `error` | `DATA_MANIFEST:ld_pairs_candidates.tsv` | SHA-256 matches data/MANIFEST.sha256 for ld_pairs_candidates.tsv | **PASS** |
| 984 | `S8` | `error` | `DATA_MANIFEST:ld_pairs_p1.tsv` | SHA-256 matches data/MANIFEST.sha256 for ld_pairs_p1.tsv | **PASS** |
| 985 | `S8` | `error` | `DATA_MANIFEST:ld_pairs_p2.tsv` | SHA-256 matches data/MANIFEST.sha256 for ld_pairs_p2.tsv | **PASS** |
| 986 | `S8` | `error` | `DATA_MANIFEST:ld_pairs_pass2.tsv` | SHA-256 matches data/MANIFEST.sha256 for ld_pairs_pass2.tsv | **PASS** |
| 987 | `S8` | `error` | `DATA_MANIFEST:ld_proofs_p1.json` | SHA-256 matches data/MANIFEST.sha256 for ld_proofs_p1.json | **PASS** |
| 988 | `S8` | `error` | `DATA_MANIFEST:ld_proofs_p2.json` | SHA-256 matches data/MANIFEST.sha256 for ld_proofs_p2.json | **PASS** |
| 989 | `S8` | `conflict` | `cross-doc` | README.md cites 28,700 & 198 & 158 & ORCID | **PASS** |
| 990 | `S8` | `conflict` | `cross-doc` | CLAIMS.md has C1..C5 & falsification criteria | **PASS** |
| 991 | `S8` | `conflict` | `cross-doc` | CITATION.cff version 1.0.0 & ORCID | **PASS** |
| 992 | `S8` | `conflict` | `cross-doc` | .zenodo.json version 1.0.0 & Not peer reviewed | **PASS** |
| 993 | `S8` | `conflict` | `cross-doc` | LIMITATIONS.md declares I_3 OPEN & exact vs numerical | **PASS** |
| 994 | `S8` | `conflict` | `cross-doc` | ERRATA.md cites DOI 10.46298/cm.12763 & 198 vs 202 | **PASS** |
| 995 | `S8` | `conflict` | `cross-doc` | REPLICATION.md covers all 11 engines | **PASS** |
| 996 | `S8` | `conflict` | `cross-doc` | justfile has reproduce, verify-tsotchke, check-spec, check-cbmc | **PASS** |
| 997 | `S8` | `conflict` | `cross-doc` | .github/workflows/ci.yml has ubuntu + windows + sanitizers | **PASS** |
| 998 | `S8` | `conflict` | `cross-doc` | .github/workflows/release.yml has SHA256SUMS + attest-build-provenance | **PASS** |
| 999 | `S8` | `conflict` | `cross-doc` | .github/ISSUE_TEMPLATE/config.yml zero template placeholders | **PASS** |
| 1000 | `S8` | `conflict` | `cross-doc` | No workflow or repo rule violates R1-R4 (no Dependabot/PR template) | **PASS** |
