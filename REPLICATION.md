# Replication Protocol (`REPLICATION.md`)

This document specifies exact clean-clone reproduction commands for every formal proof, native executable, differential check, Moonlab quantum replay, figure, and manuscript artifact (Build Standard B01, B43, B44).

## 1. Pinned Toolchains
- **Lean 4:** `leanprover/lean4:v4.35.0` (pinned in `lean/lean-toolchain`; zero Mathlib; 6 independent kernels)
- **Zig / Clang:** Zig `0.17.1` (includes `zig cc` / `zig c++` for C11 + x86-64 GAS ASM + C++20 + QGTL + QRNG)
- **Rust:** `rustc 1.94.1` / `cargo 1.94.1` (zero external crates; `#![forbid(unsafe_code)]`)
- **Eshkol:** `eshkol-run` (compiled Scheme/AD exact verifier `eshkol/simplex_laver_verify.esk`)
- **Python:** Python `3.11+` (`3.13` tested) with `pyproject.toml` dependencies
- **Node.js:** Node `20+` (`25.8.2` tested) for pinned Tsotchke Moonlab WASM replay
- **LaTeX:** Tectonic `0.17.0` (reproducible offline-cached AMS-LaTeX compiler)

## 2. Clean-Clone Step-by-Step Verification (All 11 Engines)
```bash
# 1. Build all bare-metal & Tsotchke native binaries (x86-64 ASM + C11, C++20, Rust, Zig, Eshkol, QGTL, QRNG)
mkdir -p c/bin cpp/bin stack/bin
zig cc -O3 -std=c11 -Wall -Wextra -Werror -Wpedantic -Wconversion -Wshadow c/simplex_engine.c asm/simplex_kernels.S -o c/bin/simplex_engine
zig c++ -O3 -std=c++20 -Wall -Wextra -Werror cpp/ld_equational_prover.cpp -o cpp/bin/ld_equational_prover
(cd rust && cargo build --release)
(cd zig && zig build-exe src/main.zig -OReleaseFast -femit-bin=simplex-laver-zig)
eshkol-run eshkol/simplex_laver_verify.esk -o stack/bin/simplex_eshkol && ./stack/bin/simplex_eshkol
zig cc -std=gnu11 -O2 -I third_party/qgtl/include -I third_party/qgtl/stub third_party/qgtl/src/quantum_geometric/distributed/differential_geometry.c stack/simplex_qgtl.c -o stack/bin/simplex_qgtl -lm && ./stack/bin/simplex_qgtl
zig cc -std=c11 -O2 -Wall -Wextra -Werror -Wpedantic -Wconversion -Wshadow stack/simplex_qrng.c -o stack/bin/simplex_qrng
python3 scripts/run_qrng_statistical_experiment.py

# 2. Verify 6-language differential parity (ASM, C11, C++20, Rust, Zig, Python exact oracle)
python3 scripts/collect_polyglot_receipts.py

# 3. Run live Tsotchke Moonlab WebAssembly 4-qubit & 6-qubit quantum replay (858 circuits)
node scripts/replay_moonlab_wasm.mjs

# 4. Build and independently verify all 28,700 Lean 4.35.0 theorems across ALL 6 kernels
python3 scripts/verify_lean_six_kernels.py

# 5. Run unit, property-based (Hypothesis), mutation, schema, and hygiene tests
pytest

# 6. Verify README verbatim axiom block has zero drift
python3 scripts/check_readme_axioms.py

# 7. Regenerate all 4 vector figures and compile AMS-LaTeX white paper
python3 src/generate_paper_figures.py
(cd paper && tectonic -X compile main.tex --outdir build --keep-intermediates)
```

## 3. Replication Log

| Date | Replicator | Platform & Toolchains | Lean 6-Kernel | Polyglot Parity | Moonlab WASM | Pytest & Audit | Notes |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| 2026-12-03 | Alexander Stephen Donahue (author clean run) | Windows 11 x86-64, Lean 4.35.0, Zig 0.17.1, Rust 1.94.1, Python 3.13, Node 25.8.2, Tectonic 0.17.0 | PASS (6/6 kernels + negative tamper) | PASS (0 mismatches across 6 langs) | PASS (858 circuits, err <= 1.11e-16) | PASS | Baseline v1.0.0 verification |
