# Upgrading & Compatibility Guide (`UPGRADING.md`)

## Semantic Versioning Policy
`simplex-laver-frontier` follows Semantic Versioning (`VERSION` is the single source of truth):
- **MAJOR (`X.0.0`)**: Breaking changes to Lean theorem names in `Challenge.lean` / `PalomarChallenge.lean`, JSON schema of `data/ld_etp_atlas.json`, or CLI arguments of native engines.
- **MINOR (`1.X.0`)**: Backwards-compatible additions (e.g., expanding `M` beyond `158` laws while preserving `Law_0 .. Law_23` flagship indices, or adding order-4 Pentagon / higher-dimension 2-unitary results).
- **PATCH (`1.0.X`)**: Documentation, build script, or non-breaking proof refactorings with identical theorem signatures.

## Upgrading Lean Toolchains
To test against a newer Lean 4 release, update `lean/lean-toolchain` and re-run `python3 scripts/verify_lean_six_kernels.py`. Because `SimplexLaver` has **zero Mathlib dependency**, toolchain upgrades require no Mathlib cache migration.
