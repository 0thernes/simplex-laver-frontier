<!-- SPDX-License-Identifier: CC-BY-4.0 -->
# Falsifiability Protocol (`FALSIFIABILITY.md` — Build Standard B42)

Every claim in [`CLAIMS.md`](CLAIMS.md) defines a sharp, mechanical refutation condition:

1. **Lean 4.35.0 Formal Proofs (`C1`, `C2a`–`C2e`, `C3a`–`C3b`, `C4a`–`C4c` — `28,700` theorems):**
   - **Would falsify:** Any non-zero exit from `lake build`, `VerifyAxioms.lean`, `leanchecker --fresh PalomarSolution`, `leanchecker-paranoid --fresh PalomarSolution`, `nanoda_bin`, `con-leche --verified`, or `con-ron --verified`; any appearance of `sorryAx`, `Lean.ofReduceBool`, `Lean.trustCompiler`, or a custom axiom outside `[propext, Classical.choice, Quot.sound]`; any statement-fidelity discrepancy against [`lean/STATEMENT_FIDELITY.md`](lean/STATEMENT_FIDELITY.md); or acceptance of the negative tamper proof `laverRow1Period 3 = 5`.
2. **LD-ETP Implication Atlas (`C1` — `M = 158`, `24,806` pairs, `0` unresolved):**
   - **Would falsify:** Exhibiting any Left-Distributive algebra (finite or infinite) violating an implication marked `ld_imp_i_j`, or deriving a valid equational proof for any pair marked `ld_nonimp_i_j`.
3. **Laver Rigidity & OEIS A098820 (`C2a`–`C2e`):**
   - **Would falsify:** Constructing a cyclic-shift LD algebra on `{1, ..., m}` for any non-power-of-two `m >= 1` (`m = 3, 5, 6, 7, ...`), computing a different row-1 period for any `A_n` (`0 <= n <= 14`), or refuting either direction of `LaverPeriodConjecture <-> H_InfinitelyManyMidpointTraps`. *(Note: resolving the parent open `I_3` conjecture in ZFC would NOT falsify the biconditional reduction.)*
4. **Order-3 Pentagon 4-Class Erratum (`C3b` — `198` non-iso / `1,115` labeled vs. `202`):**
   - **Would falsify:** Exhibiting a 199th `S_3`-inequivalent map `s : Fin 3 x Fin 3 -> Fin 3 x Fin 3` satisfying `s_23 s_13 s_12 = s_12 s_23`, OR exhibiting a permutation `pi in S_3` conjugating two distinct entries of `SimplexLaver.PentagonOrder3.pentagon198List`.
5. **Universal Sub-Haar Rack Barrier & Constructive Frobenius `AME(4, 4^m)` (`C4a`–`C4c`):**
   - **Would falsify:** Exhibiting any finite rack/quandle of order `d >= 2` with `e_p >= (d-1)^2/(d^2+1)`, any OLS(3) Braided/Constant YBE pair, any OLS Pentagon solution with `|alpha| >= 2`, or any `m >= 1` where `R_Frob^(m)` fails involutivity, `IsOLSPair`, or Braided YBE.
6. **Polyglot 11-Engine Parity (`ASM`, `C11`, `C++20`, `Rust`, `Zig`, `Eshkol`, `Python`):**
   - **Would falsify:** Any single mismatch across `collect_polyglot_receipts.py`, `eshkol/simplex_laver_verify.esk`, or the 100,000-trial ASM-vs-C11 fuzzer.
7. **Tsotchke Moonlab WASM & QGTL Metric Replay (`numerical_approximation`):**
   - **Would falsify:** Independent exact unitary simulation yielding `|e_p(Q_4) - 12/25| > 1e-12`, `|e_p(R_Frob^(1)) - 3/5| > 1e-12`, non-zero 6-qubit YBE/Toffoli residuals, or Fubini–Study trajectory metrics departing from `g_tt(Frob) = 1.0` or `g_tt(Q_4) = 2/3` beyond `O(dt^2)` discretization error.
8. **QRNG vs. PRNG Pre-Registered Null Result (`B28`–`B31`):**
   - **Would falsify:** Re-running `scripts/run_qrng_statistical_experiment.py` with a larger pre-registered sample (or genuine physical hardware QRNG stream) and observing a replicable Holm–Bonferroni-adjusted `p < 0.05` with non-trivial Cliff's `|delta| > 0.2`.
