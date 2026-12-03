# Pre-Registration of Research Hypotheses (`docs/preregistration.md`)

Recorded before final verification runs (Build Standard B32):

1. **H-LD:** A corpus of `M ≥ 145` distinct equational laws inside Left-Distributive algebras (including all 24 flagship laws) can be 100% internally resolved (`0` unresolved pairs) using finite LD-algebras + Marshall Hall-81 + C++20 equational rewriting and verified in Lean 4.35.0 with zero Mathlib. *(Outcome: Confirmed at `M = 158`, `24,806` pairs, `0` unresolved.)*
2. **H-Laver:** Finite cyclic-shift LD algebras exist exclusively at powers of two (`m = 2^n`), and Laver's open `I_3` conjecture admits an exact biconditional reduction to infinitely many midpoint-trap hits `A_{m+1}(1, p_m) = 2^m`. *(Outcome: Confirmed and kernel-checked in `LaverTower.lean` & `LaverCert9.lean`.)*
3. **H-Pent3:** Exhaustive refutation-tree verification across all `3^18` order-3 maps will determine the exact non-isomorphic count of order-3 Pentagon solutions and resolve any discrepancy with published tables. *(Outcome: Certified `198` non-iso / `1,115` labeled, identifying a 4-class correction to Mazzotta 2020/2025's cited `202`.)*
4. **H-Quantum:** Every finite rack/quandle YBE gate of order `d ≥ 2` is strictly bounded below the Haar-random average `(d-1)^2/(d^2+1)`, whereas non-rack 2-unitary OLS Braided YBE gates exist at `d = 4^m` (`m ≥ 1`) via Frobenius-twisted `𝔽_4^m` maps (and fail at `d = 2, 3`). *(Outcome: Confirmed and kernel-checked in `QuantumSimplex.lean` + live Moonlab WASM replay at `d = 4`.)*
