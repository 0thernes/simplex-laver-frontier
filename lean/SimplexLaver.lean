module
-- SPDX-License-Identifier: Apache-2.0
-- Copyright (c) 2026 Alexander Stephen Donahue

public import SimplexLaver.Basic
public import SimplexLaver.SimplexTrinity
public import SimplexLaver.QuantumSimplex
public import SimplexLaver.LaverTower
public import SimplexLaver.LaverCert9
public import SimplexLaver.PentagonOrder3
public import SimplexLaver.PentagonOrder3Cert
public import SimplexLaver.WitnessesAndAdversarial
public import SimplexLaver.LDAtlas

/-!
# The Self-Distributive & Higher-Simplex Frontier (`SimplexLaver`)

Root umbrella module aggregating all four formally linked research chains:
1. `SimplexLaver.LDAtlas`: Complete machine-checked Tao-style Equational Theories Project inside
   Left-Distributive algebras (`M = 158` laws, `24,806` pairwise theorems + `1,699` direct rewrite
   proofs + `42` minimal finite exotic witnesses + symbolic Marshall Hall-81 Steiner quasigroup,
   `0` unresolved pairs);
2. `SimplexLaver.LaverTower` & `SimplexLaver.LaverCert9`: Universal Laver tables `A_n` for all `n`,
   canonical projection tower, universal non-associativity for `n ≥ 2`, Universal Power-of-Two
   Rigidity Theorem, certified OEIS A098820 periods `A_0 .. A_9`, unconditional period-doubling
   dichotomy, and exact biconditional `I_3` reduction;
3. `SimplexLaver.SimplexTrinity`, `SimplexLaver.PentagonOrder3`, & `SimplexLaver.PentagonOrder3Cert`:
   Yang–Baxter / Pentagon / Zamolodchikov Tetrahedron algebraic trinity, infinite Toffoli &
   Heisenberg 3-simplex families, all `26` bijective 2-color Tetrahedron maps, and complete
   refutation-tree classification of all `387,420,489` order-3 maps (`198` non-isomorphic / `1,115`
   labeled Pentagon solutions, certifying the 4-class correction to Mazzotta 2020/2025);
4. `SimplexLaver.QuantumSimplex`: Exact rack collision-energy formula, Universal Sub-Haar Rack
   Entanglement Barrier for all `d ≥ 2`, Universal 2-Unitary Pentagon No-Go Theorem, `d = 3`
   2-unitary YBE impossibility, and constructive Frobenius-twisted `AME(4, 4^m)` 2-unitary
   Braided Yang–Baxter gates for ALL `d = 4^m` (`m ≥ 1`).
-/
