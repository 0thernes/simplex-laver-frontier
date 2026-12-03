---------------------------- MODULE SimplexLaver ----------------------------
\* SPDX-License-Identifier: Apache-2.0
\* Copyright (c) 2026 Alexander Stephen Donahue
\*
\* TLA+ formal design specification (Build Standard B23) modeling the finite
\* Laver table tower A_n, the canonical quotient projection pi_n : A_{n+1} -> A_n,
\* and the midpoint-trap period-doubling transition invariant proved in
\* `lean/SimplexLaver/LaverTower.lean`.

EXTENDS Naturals, Sequences

CONSTANT MaxLevel \* e.g., MaxLevel = 4 (order 2^4 = 16)

VARIABLES level, period, midpointTrapFired

vars == <<level, period, midpointTrapFired>>

IsPowerOfTwo(k) == \E e \in 0..MaxLevel : k = 2^e

TypeInvariant ==
  /\ level \in 0..MaxLevel
  /\ period \in 1..(2^MaxLevel)
  /\ IsPowerOfTwo(period)
  /\ period <= 2^level
  /\ midpointTrapFired \in BOOLEAN

Init ==
  /\ level = 0
  /\ period = 1
  /\ midpointTrapFired = FALSE

\* Unconditional Laver period-doubling dichotomy: p_{n+1} \in {p_n, 2 * p_n},
\* doubling iff the midpoint trap laverOp(n+1, 1, p_n) = 2^n fires.
StepStay ==
  /\ level < MaxLevel
  /\ level' = level + 1
  /\ period' = period
  /\ midpointTrapFired' = FALSE

StepDouble ==
  /\ level < MaxLevel
  /\ 2 * period <= 2^(level + 1)
  /\ level' = level + 1
  /\ period' = 2 * period
  /\ midpointTrapFired' = TRUE

Next == StepStay \/ StepDouble \/ UNCHANGED vars

Spec == Init /\ [][Next]_vars

\* Safety invariant matching `laverRow1Period_dichotomy` and `laverRow1Period_is_pow2`
DichotomySafety ==
  /\ TypeInvariant
  /\ (midpointTrapFired => period >= 2)

=============================================================================
