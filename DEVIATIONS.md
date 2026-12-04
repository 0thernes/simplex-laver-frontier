<!-- SPDX-License-Identifier: CC-BY-4.0 -->
# Explicit Deviations Log (`DEVIATIONS.md`)

1. **Zero-Mathlib Lean 4.35.0 Architecture (Intentional):**
   - Rather than importing Mathlib4 (~5,000 modules), `SimplexLaver` is built purely on Lean 4.35.0 core `Init`. This keeps clean builds fast, eliminates external dependency drift, and enables clean targeted `leanexport` cones (`19.0 MB`, zero `sorryAx`) across all 6 independent kernels.
2. **Per-Module Axiom Footprint (`Classical.choice` Transparency):**
   - `QuantumSimplex`, all `28,500+` theorems in `LDAtlas`, and the core `SimplexTrinity` biconditionals depend strictly on `[]` or `[propext, Quot.sound]` (zero `Classical.choice`). `LaverTower`, `LaverCert9`, `PentagonOrder3`, `PentagonOrder3Cert`, and `SimplexTrinity.pentagon_order2_exact_counts` use Lean 4.35.0's standard 3-axiom foundation `[propext, Classical.choice, Quot.sound]` via core `Init` decidability/choice lemmas. Zero `sorryAx`, zero `Lean.ofReduceBool` (`native_decide`), and zero custom axioms appear anywhere in `defaultTargets`.
3. **Targeted 15-Root `leanexport` Cone:**
   - Exporting an entire Lean environment (`leanexport PalomarSolution`) dumps unused declarations from `Init.Prelude` including `axiom sorryAx`, causing `nanoda_bin` to fail on unpermitted axioms. Passing all 15 headline theorem roots explicitly to `leanexport` exports the exact transitive proof cone (`19,014,325` bytes, `sorryAx: false`), which passes `nanoda_bin`, `con-leche --verified`, and `con-ron --verified`.
4. **Honest Classical Labeling of Tsotchke Quantum Stack (`Moonlab`, `QGTL`, `QRNG`, `Eshkol`):**
   - `Moonlab` WebAssembly (`858` 4q/6q circuits), `QGTL` (`differential_geometry.c` Fubini–Study geodesics), `QRNG` (verbatim MIT 64-bit classical mixers), and `Eshkol` (`simplex_laver_verify.esk`) execute on classical CPU/WASM hardware. They are explicitly tagged `numerical_approximation` (for float64 / statistical runs) or classical differential verification—never conflated with physical quantum hardware or the Lean 4 logical kernel trust base.
5. **Local Git Commit & Remote GitHub Auth Transparency:**
   - Local `gh auth status` reports an invalid/expired keyring token for account `0thernes`. In accordance with Build Standard Hard Rule `R1` and strict credential integrity, all local commits, unsigned tag `v1.0.0`, offline `git bundle`, and `I:\` archival exports are completed cleanly without bypassing authentication; remote GitHub push / Zenodo DOI minting awaits interactive `gh auth login`.
