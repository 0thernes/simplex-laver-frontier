# Verification Architecture (`docs/verification.md`)

Every mathematical result in `simplex-laver-frontier` passes through up to four independent verification layers:

1. **Six Independent Lean 4.35.0 Kernels (`scripts/verify_lean_six_kernels.py`):**
   - Primary Lean 4.35.0 kernel (`lake build`) + transitive axiom closure audit (`VerifyAxioms.lean` -> `results/lean_axioms.txt`) confirming axioms strictly within `[propext, Classical.choice, Quot.sound]`, zero `sorryAx`, zero `native_decide` / `Lean.ofReduceBool`, zero custom axioms.
   - Independent C++ checkers `leanchecker --fresh` and `leanchecker-paranoid --fresh` over `PalomarSolution` (transitively re-checking all `28,700` theorems).
   - Pure export via `leanexport` independently replayed by Rust kernel `nanoda_bin`, `con-leche --verified`, and `con-ron --verified`.
   - Live negative tamper test proving Lean actively rejects a falsified theorem (`laverRow1Period 3 = 5`).
2. **Six-Language Differential Parity (`scripts/collect_polyglot_receipts.py`):**
   - Cross-checks x86-64 GAS Assembly + ISO C11 (`100,000` random ASM-vs-C11 fuzz trials, `0` mismatches), C++20 equational prover, `#![forbid(unsafe_code)]` Rust, Zig 0.17.1, and naive exact Python (`reference/naive_oracle.py`).
3. **Live Quantum Circuit Replay (`scripts/replay_moonlab_wasm.mjs`, tagged `numerical_approximation`):**
   - Verifies SHA-256 checksums of `third_party/moonlab/moonlab.{js,wasm}` and executes `858` live 4-qubit and 6-qubit circuits confirming `e_p(Q_4) = 0.480000000000000`, `e_p(R_Frob^(1)) = 0.600000000000000`, 6-qubit Braided YBE (`L2 = 0.00e+0`), and 6-qubit Toffoli Zamolodchikov Tetrahedron (`L2 = 0.00e+0`).
4. **Property, Metamorphic, Mutation, & Hygiene Suite (`tests/test_all.py`):**
   - Strict `bool` rejection, Hypothesis conjugation-invariance tests, single-entry table mutation controls, JSON Schema validation of `repo.yaml`, README axiom-drift guard, and zero-`"LLC"` legal hygiene checks.
