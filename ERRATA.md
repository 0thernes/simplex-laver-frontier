# Errata & Corrections Ledger (`ERRATA.md`)

## 1. Repository Errata
No post-release errata have been reported for `simplex-laver-frontier` v1.0.0. All pre-release findings detected and fixed during Hardening Cycles 1–3 are documented transparently in `HARDENING_LOG.md`.

## 2. Published Literature Erratum Certified by This Repository
- **Target Citation:** M. Mazzotta, *Set-theoretical solutions to the pentagon equation: a survey*, *Communications in Mathematics* **33**(3) (2025), cm:12763, DOI [`10.46298/cm.12763`](https://doi.org/10.46298/cm.12763), [`arXiv:2312.16958`](https://arxiv.org/abs/2312.16958), Section 1 (citing M. Mazzotta, PhD Thesis, 2020, Appendix B), reporting `202` non-isomorphic set-theoretic solutions of order `3` to the pentagon equation `s_23 s_13 s_12 = s_12 s_23` (Definition 1.1).
- **Machine-Checked Correction:** Across all `3^18 = 387,420,489` maps `s : Fin 3 × Fin 3 → Fin 3 × Fin 3`, there exist **exactly `1,115` labeled** and **exactly `198` pairwise non-isomorphic** solutions under `S_3`-conjugation (`Δ = -4` isomorphism classes).
- **Independent Verification:**
  1. Complete Lean 4.35.0 refutation-tree proof covering both lower and upper bounds (`SimplexLaver.PentagonOrder3Cert.pentagon_order3_exhaustive_completeness`, `pentagon_order3_all_198_valid_canonical_sorted`, `pentagon_order3_burnside_counts`: `(1115 + 3×23 + 2×2)/6 = 1188/6 = 198`), replayed across 6 independent Lean kernels.
  2. Independent exhaustive enumerations in ISO C11 (`c/simplex_engine.c`), safe Rust (`rust/src/main.rs`), and Python (`src/gen_pentagon3_cert.py`), all agreeing bit-for-bit (`113` labeled / `24` non-iso semigroups; `1,115` labeled / `198` non-iso Pentagon solutions).
- **How to Contest:** Open a GitHub issue with a single `3 × 3` pair `(·, θ)` satisfying `s_23 s_13 s_12 = s_12 s_23` whose `S_3`-canonical packed code `m * 19683 + θ` is not in `SimplexLaver.PentagonOrder3.pentagon198List`, or a permutation `π ∈ S_3` conjugating two distinct entries of `pentagon198List`.
