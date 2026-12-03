# Threat Model (`docs/threat-model.md`)

## Scope & Assets
- **Trusted Computing Base (TCB):** Lean 4.35.0 kernel + 5 independent external checkers (`leanchecker`, `leanchecker-paranoid`, `nanoda_bin`, `con-leche`, `con-ron`), OS/CPU, and compiler toolchains.
- **Untrusted Certificate Generators:** `cpp/ld_equational_prover.cpp`, `src/discover_ld_atlas.py`, `src/gen_laver_cert9.py`, `src/gen_pentagon3_cert.py`. A bug in any generator CANNOT produce a false Lean theorem because every certificate is checked by sound reflection theorems inside Lean's kernel.
- **No Network / No Secrets / No Personal Data:** No runtime network access, no credentials, no telemetry, no user PII.

## Threat Classes & Mitigations
| Threat | Mitigation |
| :--- | :--- |
| Soundness bug in a single proof-assistant kernel | Replay across 6 independent kernels (`lean4`, `leanchecker`, `leanchecker-paranoid`, `nanoda_bin`, `con-leche`, `con-ron`). |
| Hidden `sorry`, `native_decide`, or custom axiom | Automated `#print axioms` audit (`VerifyAxioms.lean`), `nanoda_bin` hard error on unpermitted axioms, `test_lean_no_sorry_in_default_targets`, and `scripts/check_readme_axioms.py`. |
| Vacuous theorem or statement/prose mismatch | Explicit `WitnessesAndAdversarial.lean` non-vacuity witnesses + adversarial refutations + line-by-line `lean/STATEMENT_FIDELITY.md`. |
| Memory corruption / UB in native C11/ASM/C++20 | Compiled with `-Wall -Wextra -Werror -Wpedantic -Wconversion -Wshadow`, NULL/bounds self-tests, `100,000` ASM-vs-C11 fuzz trials, and differential verification against safe Rust (`#![forbid(unsafe_code)]`) and Python. |
| Supply-chain tampering of Moonlab WASM | Hard-coded SHA-256 verification before WebAssembly instantiation in `scripts/replay_moonlab_wasm.mjs`. |
| XSS / injection in static interactive explorer (`docs/site/index.html`) | Strict Content-Security-Policy (`default-src 'none'; style-src 'unsafe-inline'; script-src 'unsafe-inline'; img-src 'self' data:`), zero external CDN scripts, zero `eval`. |
