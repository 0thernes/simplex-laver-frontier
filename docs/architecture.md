# Architecture (`docs/architecture.md`)

`simplex-laver-frontier` unites formal theorem proving in Lean 4.35.0 (`28,700` theorems, zero Mathlib) with a six-language bare-metal differential verification stack (x86-64 GAS Assembly, ISO C11, C++20, safe Rust, Zig 0.17.1, Python exact oracle) and an offline WebAssembly quantum statevector replay (`third_party/moonlab/`).

```mermaid
flowchart TD
    A["Polyglot Discovery & Enumeration<br/>(ASM + C11, Rust, Zig, C++20 Prover, Python Oracle)"] --> B["Frozen Certificates & Atlas<br/>(data/ld_models_library.json, ld_etp_atlas.json)"]
    B --> C["Lean 4.35.0 Codegen & Core Proofs<br/>(28,700 theorems across 56 modules, 0 Mathlib)"]
    C --> D["6 Independent Lean Kernels<br/>(lean4, leanchecker, paranoid, nanoda, con-leche, con-ron)"]
    A --> E["Live Moonlab WASM 4q/6q Replay<br/>(858 circuits, numerical_approximation)"]
    D --> F["AMS-LaTeX Preprint & Interactive Explorer<br/>(paper/main.tex, docs/site/index.html)"]
    E --> F
```

## Module Dependency Hierarchy (`lean/SimplexLaver/`)
1. **`Basic.lean`**: Shared algebraic predicates (`IsLD`, `IsRack`, `IsQuandle`, `IsAssoc`, `IsQuasigroup`, `IsOLSPair`, `IsConstYBE`, `IsBraidedYBE`, `IsPentagon`, `IsCMMPentagon`, `IsTetrahedron`).
2. **`SimplexTrinity.lean`**: Higher-simplex biconditionals, order-2 exact counts, multi-qubit Toffoli & integer Heisenberg Tetrahedron families, and all `26` bijective 2-color Tetrahedron maps.
3. **`QuantumSimplex.lean`**: Rack collision energy, Universal Sub-Haar Rack Entanglement Barrier (`∀ d ≥ 2`), 2-Unitary Pentagon No-Go, `d = 3` OLS YBE impossibility, and constructive Frobenius `AME(4, 4^m)` Braided YBE family (`∀ m`).
4. **`LaverTower.lean` & `LaverCert9.lean`**: Universal Laver tables `A_n`, quotient tower, non-associativity (`n ≥ 2`), Power-of-Two Rigidity (`∀ m ≥ 1`), sound `RowTrie` reflection certifier for `A_0 .. A_9`, period-doubling dichotomy, and exact biconditional `I_3` reduction.
5. **`PentagonOrder3.lean` & `PentagonOrder3Cert.lean`**: Sound refutation-tree reflection certifying all `113` order-3 semigroups (`24` non-iso) and all `1,115` labeled (`198` non-iso) order-3 Pentagon solutions across all `3^18` maps.
6. **`LDAtlas/` (`Laws`, `Hall81`, `Models`, `ModelsCerts0..3`, `Direct00..03`, `Shards/Shard00..26`, `LDAtlas.lean`)**: Complete `M = 158`, `24,806`-pair equational implication atlas (`0` unresolved).
7. **`WitnessesAndAdversarial.lean`, `Challenge.lean`, `Solution.lean`, `PalomarSolution.lean`, `VerifyAxioms.lean`**: Non-vacuity witnesses, adversarial refutations, and Palomar Comparator packaging.
