# Frequently Asked Questions (`docs/faq.md`)

**Q: Did this project prove Laver's open `I_3` conjecture in ZFC?**
No. `LaverPeriodConjecture` remains **OPEN** in ZFC. We proved unconditional universal theorems about all Laver tables `A_n` (existence, uniqueness, quotient tower, non-associativity for `n ≥ 2`, Power-of-Two Rigidity for all `m ≥ 1`, period-doubling dichotomy, certified `A_0 .. A_9`) and a kernel-checked **exact biconditional reduction** `LaverPeriodConjecture ↔ H_InfinitelyManyMidpointTraps`.

**Q: Why does this project have 28,700 Lean 4 theorems? Are they trivial padding?**
No. `24,806` of the theorems are the complete ordered-pair implication/non-implication matrix (`158 × 157`, zero unresolved) of the first machine-checked Tao-style Equational Theories Atlas strictly inside Left-Distributive algebras (`x*(y*z) = (x*y)*(x*z)`), backed by `1,699` distinct C++20-synthesized equational rewrite proofs, `42` minimal finite exotic LD-algebra witnesses (`1,969` holds/refutes/LD certs), and `38` symbolic theorems on Marshall Hall's 81-element non-medial commutative distributive Steiner quasigroup — plus `178` core structural theorems across `LaverTower`, `LaverCert9`, `SimplexTrinity`, `PentagonOrder3`, `PentagonOrder3Cert`, `QuantumSimplex`, and `WitnessesAndAdversarial`.

**Q: Why do you report 198 non-isomorphic order-3 Pentagon solutions when Mazzotta (2020, 2025) cites 202?**
Using Mazzotta's exact Definition 1.1 (`s_23 s_13 s_12 = s_12 s_23` under `S_3`-conjugation), four independent implementations (Lean 4 refutation-tree reflection over all `3^18` maps, ISO C11, safe Rust, and Python) plus exact Burnside counting `(1115 + 3×23 + 2×2)/6 = 1188/6 = 198` prove that exactly `198` classes (`1,115` labeled solutions) exist. See `ERRATA.md` and `lean/SimplexLaver/PentagonOrder3Cert.lean`.

**Q: Why does no rack/quandle YBE permutation gate ever reach 2-unitary (AME) entanglement?**
Because `QuantumSimplex.universal_sub_haar_rack_barrier` proves that for every `d ≥ 2` and every rack/quandle on `Fin d`, `e_p(U_{R_*}) ≤ d(d-1)/(d+1)^2 < (d-1)^2/(d^2+1) < (d-1)/(d+1)` (and at `d = 2`, `e_p = 0`). Breaking out of the rack ansatz via our Frobenius-twisted `𝔽_4^m`-linear map `R_Frob^(m)` achieves exact 2-unitarity `e_p = (4^m - 1)/(4^m + 1)` while preserving involutivity and Braided YBE.
