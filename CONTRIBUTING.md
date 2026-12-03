# Contributing (`CONTRIBUTING.md`)

Contributions that expand the LD-ETP corpus, strengthen formal proofs, add independent language verifiers, or identify mathematical/typographical issues are warmly welcomed.

## Standards for Contributions
1. **Zero `sorry` / `admit` / `native_decide` / custom `axiom`** in any Lean 4 module under `defaultTargets`.
2. **Exact Axiom Hygiene:** Run `python3 scripts/verify_lean_six_kernels.py` and confirm all theorems remain strictly within `[propext, Classical.choice, Quot.sound]` and pass all 6 kernels.
3. **Differential Parity:** Any change to Laver, Pentagon, Tetrahedron, or OLS/YBE computational logic must pass `python3 scripts/collect_polyglot_receipts.py` and `pytest`.
4. **Honest Epistemic Tagging:** Keep `CLAIMS.md`, `lean/STATEMENT_FIDELITY.md`, `LIMITATIONS.md`, and `paper/main.tex` strictly synchronized.
5. **Code of Conduct:** Participation is governed by `CODE_OF_CONDUCT.md`.
