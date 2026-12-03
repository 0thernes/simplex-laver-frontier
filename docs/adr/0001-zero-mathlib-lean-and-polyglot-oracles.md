# ADR-0001: Zero-Mathlib Lean 4.35.0 Core & Polyglot Bare-Metal Differential Oracles

- **Status:** Accepted (2026-12-03)
- **Context:** Large formal verification projects frequently inherit fragile external library caches (Mathlib) that complicate multi-kernel export (`leanexport` -> `nanoda_bin`, `con-leche`, `con-ron`) and inflate trust bases. Simultaneously, exhaustive combinatorial scans (order-3 Pentagon `3^18` space, `8^8` 2-color Tetrahedron, `6,912` OLS(4) pairs, `A_0..A_14` Laver tables) benefit from independent high-speed implementations.
- **Decision:**
  1. Write 100% of Lean 4.35.0 proofs (`28,700` theorems) with **zero Mathlib dependencies** and Palomar `module` headers, enabling clean verification across all 6 bundled Lean 4.35.0 kernels.
  2. Implement independent discovery/enumeration engines in **x86-64 GAS Assembly, ISO C11, C++20, safe Rust (`#![forbid(unsafe_code)]`), Zig 0.17.1, and naive exact Python**, treating C++20/Rust/C11/Zig as untrusted certificate generators whose proofs/witnesses are independently kernel-checked by Lean 4.
- **Consequences:** Build time for all `28,700` Lean theorems is ~35s from scratch; zero external dependency bitrot; every native optimization is differentially audited against a slow exact reference oracle.
