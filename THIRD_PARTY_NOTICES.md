# Third-Party Notices (`THIRD_PARTY_NOTICES.md`)

This repository is licensed under **Apache-2.0** (code and formal proofs; see `LICENSE`) and **CC-BY-4.0** (manuscript, figures, and documentation; see `LICENSE-DOCS`).

## Bundled Third-Party Components

### 1. Tsotchke Moonlab WebAssembly Runtime (`third_party/moonlab/`)
- **Files:** `third_party/moonlab/moonlab.js`, `third_party/moonlab/moonlab.wasm`, `LICENSE`, `PROVENANCE.md`
- **Upstream Project:** Tsotchke Moonlab Quantum Simulator (**MIT License**)
- **Pinned SHA-256 Checksums:**
  - `moonlab.js`: `40d9ba95c0de395c43dbeaf4ee88e44f48abd4020d0cbe0bbd42aff9074e528a`
  - `moonlab.wasm`: `96eadbd927e77dbb6d2d6155c43f6440a8030a226b91c5b17d90ff890cfd0950`
- **Usage:** Offline 4-qubit and 6-qubit statevector verification of `Q_4`, `R_Frob^(1)`, and Toffoli circuits in `scripts/replay_moonlab_wasm.mjs` (explicitly tagged `numerical_approximation`).

### 2. Tsotchke Quantum Geometric Tensor Library (`third_party/qgtl/`)
- **Files:** Unmodified `third_party/qgtl/src/quantum_geometric/distributed/differential_geometry.c`, `include/`, `stub/cblas.h`, `LICENSE`, `PROVENANCE.md`
- **Upstream Project:** Tsotchke `quantum_geometric_tensor` (**MIT License**)
- **Usage:** Linked by `stack/simplex_qgtl.c` to compute Fubini–Study geodesic distances and quantum metric trajectories $g_{\theta\theta}(\theta)$ in $\mathbb{CP}^{15}$ (`numerical_approximation`).

### 3. Tsotchke Quantum RNG Deterministic Mixers (`third_party/quantum_rng/`)
- **Files:** `third_party/quantum_rng/src/`, `LICENSE`, `PROVENANCE.md`
- **Upstream Project:** Tsotchke `quantum_rng` (**MIT License**, Copyright (c) 2024 Tsotchke)
- **Usage:** Verbatim 64-bit integer mixers (`splitmix64`, `hadamard_mix`, `absorb_seed`) linked in `stack/simplex_qrng.c` for paired classical PRNG statistical benchmarking (honestly labeled as deterministic classical integer arithmetic, NOT hardware quantum randomness).

## External Toolchains (Not Bundled)
- **Lean 4 (`v4.35.0`)** and independent checkers (`leanchecker`, `leanchecker-paranoid`, `leanexport`, `nanoda_bin`, `con-leche`, `con-ron`) — Apache-2.0.
- **Eshkol** (`eshkol-run`) — MIT / Apache-2.0.
- **Rust (`1.94.1`)** — Apache-2.0 / MIT (zero external Cargo crates used).
- **Zig (`0.17.1`)** — MIT (zero external Zig packages used).
- **Tectonic (`0.17.0`)** — MIT (used to compile `paper/main.tex`).
- **Python Scientific Stack (`matplotlib`, `numpy`, `pytest`, `hypothesis`, `pyyaml`, `jsonschema`, `pymupdf`, `openpyxl`)** — PSF / BSD / MIT / MPL-2.0 / AGPL-3.0 (dev-only PDF rasterizer).
