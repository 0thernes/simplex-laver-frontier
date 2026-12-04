# SPDX-License-Identifier: Apache-2.0
# Copyright (c) 2026 Alexander Stephen Donahue
# Task runner for simplex-laver-frontier (Build Standard A31, B01)

set shell := ["bash", "-euo", "pipefail", "-c"]

# Build all native engines (x86-64 GAS ASM + C11, C++20, Rust, Zig)
build-native:
    mkdir -p c/bin cpp/bin
    zig cc -O3 -std=c11 -Wall -Wextra -Werror -Wpedantic -Wconversion -Wshadow c/simplex_engine.c asm/simplex_kernels.S -o c/bin/simplex_engine
    zig c++ -O3 -std=c++20 -Wall -Wextra -Werror cpp/ld_equational_prover.cpp -o cpp/bin/ld_equational_prover
    cd rust && cargo build --release
    cd zig && zig build-exe src/main.zig -OReleaseFast -femit-bin=simplex-laver-zig

# Build and verify all 28,700 Lean 4.35.0 theorems across all 6 kernels
verify-lean:
    python3 scripts/verify_lean_six_kernels.py

# Run 6-language differential parity checks (ASM, C11, C++20, Rust, Zig, Python)
verify-polyglot:
    python3 scripts/collect_polyglot_receipts.py

# Run live Tsotchke Quantum Stack (Moonlab WASM, QGTL Fubini-Study metric, QRNG stats, Eshkol)
verify-tsotchke:
    node scripts/replay_moonlab_wasm.mjs
    mkdir -p stack/bin
    zig cc -std=gnu11 -O2 -I third_party/qgtl/include -I third_party/qgtl/stub third_party/qgtl/src/quantum_geometric/distributed/differential_geometry.c stack/simplex_qgtl.c -o stack/bin/simplex_qgtl -lm && ./stack/bin/simplex_qgtl > results/qgtl_metric_report.json
    zig cc -std=c11 -O2 -Wall -Wextra -Werror -Wpedantic -Wconversion -Wshadow stack/simplex_qrng.c -o stack/bin/simplex_qrng
    python3 scripts/run_qrng_statistical_experiment.py
    eshkol-run eshkol/simplex_laver_verify.esk -o stack/bin/simplex_eshkol && ./stack/bin/simplex_eshkol > results/eshkol_report.txt

# Run live Moonlab WebAssembly 4-qubit & 6-qubit quantum replay
verify-moonlab:
    node scripts/replay_moonlab_wasm.mjs

# Verify all 25 primary-source citations live against Crossref & arXiv APIs
verify-citations:
    python3 scripts/verify_citations.py

# Run TLA+ design model check (requires TLC) and CBMC bounded model check (requires CBMC)
check-spec:
    tlc -config spec/SimplexLaver.cfg spec/SimplexLaver.tla

check-cbmc:
    cbmc c/cbmc_harness.c --bounds-check --pointer-check --signed-overflow-check --unsigned-overflow-check --unwind 17

# Run pytest, Hypothesis property tests, mutation controls, and hygiene checks
test:
    pytest

# Check README verbatim axiom block has zero drift from results/lean_axioms.txt
check-axioms:
    python3 scripts/check_readme_axioms.py

# Generate vector figures, compile AMS-LaTeX paper, freeze PDF/tarball/checksums, and build site
paper:
    python3 src/generate_paper_figures.py
    cd paper && tectonic -X compile main.tex --outdir build --keep-intermediates --keep-logs
    python3 src/build_site.py
    python3 scripts/package_dist_and_checksums.py

# Full clean-clone reproduction pipeline (Build Standard B01)
reproduce: build-native verify-polyglot verify-moonlab verify-lean verify-citations paper test check-axioms

# Run Build Standard v1.2.0 repository audit
audit:
    pwsh -NoProfile -File scripts/Audit-Repo.ps1 -Path .
