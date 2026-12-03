module
-- SPDX-License-Identifier: Apache-2.0
-- Copyright (c) 2026 Alexander Stephen Donahue

public import SimplexLaver
public import PalomarSolution

/-!
# Exhaustive Axiom Audit (`VerifyAxioms`)

Prints the complete transitive axiom closure of EVERY flagship theorem across all 4 chains,
the `LDAtlas` flagship & sample pairwise shard theorems, `WitnessesAndAdversarial`, and all
5 `Palomar.*` entry points. Strictly permitted axioms: `[propext, Classical.choice, Quot.sound]`
(with `QuantumSimplex` and `LDAtlas` strictly within `[propext, Quot.sound]`; ZERO `sorryAx`,
ZERO `Lean.ofReduceBool` / `native_decide`, ZERO custom axioms).
-/

#print axioms Palomar.main_laver_rigidity
#print axioms Palomar.main_laver_periods_and_i3
#print axioms Palomar.main_simplex_trinity_and_pentagon3
#print axioms Palomar.main_quantum_simplex_entanglement
#print axioms Palomar.main_ld_atlas_flagship
#print axioms SimplexLaver.LaverTower.laverOp_isCyclicShiftLD
#print axioms SimplexLaver.LaverTower.laverOp_projection_hom
#print axioms SimplexLaver.LaverTower.laverOp_not_assoc_all_ge2
#print axioms SimplexLaver.LaverTower.cyclic_shift_ld_iff_pow2
#print axioms SimplexLaver.LaverTower.laver_exact_periods_A0_to_A9
#print axioms SimplexLaver.LaverTower.laver_midpoint_trap_witnesses
#print axioms SimplexLaver.LaverTower.laverRow1Period_dichotomy
#print axioms SimplexLaver.LaverTower.laver_unbounded_period_iff_midpoint_traps
#print axioms SimplexLaver.SimplexTrinity.ybe_const_iff_ld
#print axioms SimplexLaver.SimplexTrinity.ybe_braided_iff_ld
#print axioms SimplexLaver.SimplexTrinity.pentagon_iff_assoc
#print axioms SimplexLaver.SimplexTrinity.cmm_pentagon_three_axiom_equiv
#print axioms SimplexLaver.SimplexTrinity.pentagon_order2_exact_counts
#print axioms SimplexLaver.SimplexTrinity.toffoliVec_isTetrahedron
#print axioms SimplexLaver.SimplexTrinity.heisenbergIntTetra_isTetrahedron
#print axioms SimplexLaver.SimplexTrinity.tetra2_all_26_bijective_certified
#print axioms SimplexLaver.PentagonOrder3.pentagon_order3_exhaustive_completeness
#print axioms SimplexLaver.PentagonOrder3.pentagon_order3_all_198_valid_canonical_sorted
#print axioms SimplexLaver.PentagonOrder3.pentagon_order3_burnside_counts
#print axioms SimplexLaver.PentagonOrder3.pentagon_order3_subclass_counts
#print axioms SimplexLaver.QuantumSimplex.universal_sub_haar_rack_barrier
#print axioms SimplexLaver.QuantumSimplex.two_unitary_pentagon_ols_impossible
#print axioms SimplexLaver.QuantumSimplex.scalar_linear_ybe_obstruction_int
#print axioms SimplexLaver.QuantumSimplex.involutive_block_char2_obstruction_int
#print axioms SimplexLaver.QuantumSimplex.two_unitary_ybe_d3_exhaustive_impossibility
#print axioms SimplexLaver.QuantumSimplex.frobenius_f4m_involutive
#print axioms SimplexLaver.QuantumSimplex.frobenius_f4m_ols_2unitary
#print axioms SimplexLaver.QuantumSimplex.frobenius_f4m_braided_ybe
#print axioms SimplexLaver.QuantumSimplex.tetrahedralQ4_is_latin_quandle_and_ceiling
#print axioms SimplexLaver.LDAtlas.hall81_isLD
#print axioms SimplexLaver.LDAtlas.hall81_comm
#print axioms SimplexLaver.LDAtlas.hall81_idem
#print axioms SimplexLaver.LDAtlas.hall81_invol
#print axioms SimplexLaver.LDAtlas.ld_atlas_flagship_highlights
#print axioms SimplexLaver.LDAtlas.ld_imp_0_152
#print axioms SimplexLaver.LDAtlas.ld_nonimp_6_7
#print axioms SimplexLaver.LDAtlas.ld_nonimp_157_1
#print axioms SimplexLaver.WitnessesAndAdversarial.adversarial_non_pow2_cyclic_shift_impossible
#print axioms SimplexLaver.WitnessesAndAdversarial.adversarial_laver_obstructs_pentagon
#print axioms SimplexLaver.WitnessesAndAdversarial.adversarial_infinite_ld_refutes_all_finite_periods
#print axioms SimplexLaver.WitnessesAndAdversarial.adversarial_two_unitary_obstructions
#print axioms SimplexLaver.WitnessesAndAdversarial.adversarial_no_rack_reaches_haar
