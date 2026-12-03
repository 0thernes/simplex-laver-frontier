# Red-Team & Self-Review Audit (`docs/reviews/red-team-audit.md`)

Prepared per Build Standard B45 and Playbook v1.3 Section 5. **Not an external peer review**; documents adversarial internal review catches resolved before v1.0.0 freeze.

## Key Adversarial Catches Resolved During Construction
1. **Braided vs. Constant YBE Subclass Conflation in Order-3 Pentagon (`PentagonOrder3Cert.lean`):** During reflection testing, Lean 4's kernel rejected a claimed count of `63 / 335` for `isBraidedYBECompatPair`. Red-team cross-check revealed `63 / 335` is the exact count for **Constant YBE** (`s_12 s_13 s_23 = s_23 s_13 s_12`), whereas **Braided YBE** (`s_12 s_23 s_12 = s_23 s_12 s_23`) has exact count **`83 / 449`**. Both are now distinctly defined and kernel-certified.
2. **Associativity & Left-Permutability vs. Mediality in LD (`Challenge.lean`):** Lean 4's typechecker caught two initially misstated implications (`Assoc → Medial` and `LeftPermutable → Medial`) — both are genuinely FALSE inside LD and explicitly certified as `NotImpliesLD` with concrete finite countermodels.
3. **Axiom-Footprint Precision (`VerifyAxioms.lean`):** Early docstrings claimed zero `Classical.choice` across all modules; live `#print axioms` revealed `QuantumSimplex` and all `28,500+` `LDAtlas` theorems use strictly `[propext, Quot.sound]`, whereas `LaverTower` and `PentagonOrder3` pull `Classical.choice` from Lean 4.35.0 core `Init`. Every docstring, `comparator.json`, `formalization.yaml`, and manuscript statement was corrected to match verbatim `#print axioms`.
4. **Row-Period Truncation in Figure 2(b):** Visual inspection of `fig2_laver_tower_rigidity.png` revealed `31` high-period dyadic spike rows (`p ∈ {32, 64, 128, 256}` at `a = 256, 384, 448, 480, ...`) were clipped above `y = 28`; the plot was expanded to display all `511 / 511` non-trivial rows of `A_9`.
5. **2-Qubit MUB Overlap in Moonlab Replay:** Our self-checking `verifyMUB2Design()` assertion caught a Pauli `YY` collision between bases B2 and B3 (`maxErr = 0.25`); corrected to the exact 5-triple partition `{ZI,IZ,ZZ}`, `{XI,IX,XX}`, `{YI,IY,YY}`, `{YZ,ZX,XY}`, `{XZ,ZY,YX}` (`maxErr < 1e-15`).
6. **Toffoli 3-Simplex Coordinate Index (`SimplexTrinity.lean`):** Caught wrong coordinate `x_2` vs `x_4` during formal proof, which also revealed the infinite integer Heisenberg 3-simplex solution `T(x,y,z) = (x, y + xz, z)`.

See `HARDENING_LOG.md` for all three comprehensive post-build hardening audit cycles across all 10 finding classes.
