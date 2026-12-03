module
-- SPDX-License-Identifier: Apache-2.0
-- Copyright (c) 2026 Alexander Stephen Donahue

public import Challenge
public import Solution

/-!
# Palomar Comparator Verified Solution (`PalomarSolution`)

Exact signature match to `PalomarChallenge.lean` with ZERO `sorry`, ZERO `native_decide`,
and ZERO custom axioms (strictly within `[propext, Classical.choice, Quot.sound]`).
-/

@[expose] public section

namespace Palomar

open SimplexLaver.ChallengeSpec
open SimplexLaver.Solution

theorem main_laver_rigidity : Claim_LaverRigidityAndTower := prove_LaverRigidityAndTower
theorem main_laver_periods_and_i3 : Claim_LaverPeriodsAndI3Reduction := prove_LaverPeriodsAndI3Reduction
theorem main_simplex_trinity_and_pentagon3 : Claim_SimplexTrinityAndOrder3Pentagon := prove_SimplexTrinityAndOrder3Pentagon
theorem main_quantum_simplex_entanglement : Claim_QuantumSimplexEntanglement := prove_QuantumSimplexEntanglement
theorem main_ld_atlas_flagship : Claim_LDAtlasFlagship := prove_LDAtlasFlagship

end Palomar
