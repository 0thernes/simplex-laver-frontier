module
-- SPDX-License-Identifier: Apache-2.0
-- Copyright (c) 2026 Alexander Stephen Donahue

public import SimplexLaver.Basic

/-!
# Self-Distributive Equational Implication Atlas — Law Corpus (`M = 158` Laws)

Defines all `158` canonical equational laws inside the variety of Left-Distributive
algebras (`IsLD op`), universally quantified over ALL carrier types `α : Type` (finite and
infinite), together with `ImpliesLD` and `NotImpliesLD` combinators.
-/

@[expose] public section

namespace SimplexLaver.LDAtlas

open SimplexLaver

def ImpliesLD (L1 L2 : ∀ (α : Type), (α → α → α) → Prop) : Prop :=
  ∀ (α : Type) (op : α → α → α), IsLD op → L1 α op → L2 α op

def NotImpliesLD (L1 L2 : ∀ (α : Type), (α → α → α) → Prop) : Prop :=
  ¬ ImpliesLD L1 L2

theorem impliesLD_refl (L : ∀ (α : Type), (α → α → α) → Prop) : ImpliesLD L L :=
  fun _ _ _ h => h

theorem impliesLD_trans {L1 L2 L3 : ∀ (α : Type), (α → α → α) → Prop}
    (h12 : ImpliesLD L1 L2) (h23 : ImpliesLD L2 L3) : ImpliesLD L1 L3 :=
  fun α op hld h => h23 α op hld (h12 α op hld h)

theorem not_implies_of_model {L1 L2 : ∀ (α : Type), (α → α → α) → Prop}
    {α : Type} (op : α → α → α) (hld : IsLD op)
    (h1 : L1 α op) (h2 : ¬ L2 α op) : NotImpliesLD L1 L2 :=
  fun himp => h2 (himp α op hld h1)

/-- Law 0 (`LD_Baseline`): `(x*(y*z)) = ((x*y)*(x*z))`. -/
def Law_0 (α : Type) (op : α → α → α) : Prop := ∀ x y z : α, (op x (op y z)) = (op (op x y) (op x z))
/-- Law 1 (`Trivial_Collapse`): `x = y`. -/
def Law_1 (α : Type) (_op : α → α → α) : Prop := ∀ x y : α, x = y
/-- Law 2 (`Idempotent_Spindle`): `(x*x) = x`. -/
def Law_2 (α : Type) (op : α → α → α) : Prop := ∀ x : α, (op x x) = x
/-- Law 3 (`Involutive_Kei`): `(x*(x*y)) = y`. -/
def Law_3 (α : Type) (op : α → α → α) : Prop := ∀ x y : α, (op x (op x y)) = y
/-- Law 4 (`RightDistributive_BiDist`): `((x*y)*z) = ((x*z)*(y*z))`. -/
def Law_4 (α : Type) (op : α → α → α) : Prop := ∀ x y z : α, (op (op x y) z) = (op (op x z) (op y z))
/-- Law 5 (`Associative_YBE_Pentagon`): `((x*y)*z) = (x*(y*z))`. -/
def Law_5 (α : Type) (op : α → α → α) : Prop := ∀ x y z : α, (op (op x y) z) = (op x (op y z))
/-- Law 6 (`Commutative_Shelf`): `(x*y) = (y*x)`. -/
def Law_6 (α : Type) (op : α → α → α) : Prop := ∀ x y : α, (op x y) = (op y x)
/-- Law 7 (`Medial_Entropic`): `((x*y)*(z*w)) = ((x*z)*(y*w))`. -/
def Law_7 (α : Type) (op : α → α → α) : Prop := ∀ w x y z : α, (op (op x y) (op z w)) = (op (op x z) (op y w))
/-- Law 8 (`LeftZero_Shelf`): `(x*y) = x`. -/
def Law_8 (α : Type) (op : α → α → α) : Prop := ∀ x y : α, (op x y) = x
/-- Law 9 (`RightZero_TrivialRack`): `(x*y) = y`. -/
def Law_9 (α : Type) (op : α → α → α) : Prop := ∀ x y : α, (op x y) = y
/-- Law 10 (`Constant_Shelf`): `(x*y) = (z*w)`. -/
def Law_10 (α : Type) (op : α → α → α) : Prop := ∀ w x y z : α, (op x y) = (op z w)
/-- Law 11 (`Permutational_1Reductive`): `(x*y) = (z*y)`. -/
def Law_11 (α : Type) (op : α → α → α) : Prop := ∀ x y z : α, (op x y) = (op z y)
/-- Law 12 (`LeftConstant_Shelf`): `(x*y) = (x*z)`. -/
def Law_12 (α : Type) (op : α → α → α) : Prop := ∀ x y z : α, (op x y) = (op x z)
/-- Law 13 (`TwoReductive_Shelf`): `((x*y)*z) = (y*z)`. -/
def Law_13 (α : Type) (op : α → α → α) : Prop := ∀ x y z : α, (op (op x y) z) = (op y z)
/-- Law 14 (`RightTwoReductive_Shelf`): `(x*(y*z)) = (x*z)`. -/
def Law_14 (α : Type) (op : α → α → α) : Prop := ∀ x y z : α, (op x (op y z)) = (op x z)
/-- Law 15 (`Period3_Rack`): `(x*(x*(x*y))) = y`. -/
def Law_15 (α : Type) (op : α → α → α) : Prop := ∀ x y : α, (op x (op x (op x y))) = y
/-- Law 16 (`Period4_Rack`): `(x*(x*(x*(x*y)))) = y`. -/
def Law_16 (α : Type) (op : α → α → α) : Prop := ∀ x y : α, (op x (op x (op x (op x y)))) = y
/-- Law 17 (`Period6_Rack`): `(x*(x*(x*(x*(x*(x*y)))))) = y`. -/
def Law_17 (α : Type) (op : α → α → α) : Prop := ∀ x y : α, (op x (op x (op x (op x (op x (op x y)))))) = y
/-- Law 18 (`PrePeriod_1_1_LaverA1`): `(x*(x*y)) = (x*y)`. -/
def Law_18 (α : Type) (op : α → α → α) : Prop := ∀ x y : α, (op x (op x y)) = (op x y)
/-- Law 19 (`PrePeriod_1_2_LaverA2`): `(x*(x*(x*y))) = (x*y)`. -/
def Law_19 (α : Type) (op : α → α → α) : Prop := ∀ x y : α, (op x (op x (op x y))) = (op x y)
/-- Law 20 (`PrePeriod_1_4_LaverA3`): `(x*(x*(x*(x*(x*y))))) = (x*y)`. -/
def Law_20 (α : Type) (op : α → α → α) : Prop := ∀ x y : α, (op x (op x (op x (op x (op x y))))) = (op x y)
/-- Law 21 (`PrePeriod_2_1`): `(x*(x*(x*y))) = (x*(x*y))`. -/
def Law_21 (α : Type) (op : α → α → α) : Prop := ∀ x y : α, (op x (op x (op x y))) = (op x (op x y))
/-- Law 22 (`PrePeriod_2_2`): `(x*(x*(x*(x*y)))) = (x*(x*y))`. -/
def Law_22 (α : Type) (op : α → α → α) : Prop := ∀ x y : α, (op x (op x (op x (op x y)))) = (op x (op x y))
/-- Law 23 (`LeftPermutable_Abelian`): `(x*(y*z)) = (y*(x*z))`. -/
def Law_23 (α : Type) (op : α → α → α) : Prop := ∀ x y z : α, (op x (op y z)) = (op y (op x z))
/-- Law 24 (`LAction_m0_p8`): `(x*(x*(x*(x*(x*(x*(x*(x*y)))))))) = y`. -/
def Law_24 (α : Type) (op : α → α → α) : Prop := ∀ x y : α, (op x (op x (op x (op x (op x (op x (op x (op x y)))))))) = y
/-- Law 25 (`LAction_m1_p3`): `(x*(x*(x*(x*y)))) = (x*y)`. -/
def Law_25 (α : Type) (op : α → α → α) : Prop := ∀ x y : α, (op x (op x (op x (op x y)))) = (op x y)
/-- Law 26 (`LAction_m1_p5`): `(x*(x*(x*(x*(x*(x*y)))))) = (x*y)`. -/
def Law_26 (α : Type) (op : α → α → α) : Prop := ∀ x y : α, (op x (op x (op x (op x (op x (op x y)))))) = (op x y)
/-- Law 27 (`LAction_m1_p6`): `(x*(x*(x*(x*(x*(x*(x*y))))))) = (x*y)`. -/
def Law_27 (α : Type) (op : α → α → α) : Prop := ∀ x y : α, (op x (op x (op x (op x (op x (op x (op x y))))))) = (op x y)
/-- Law 28 (`LAction_m1_p7`): `(x*(x*(x*(x*(x*(x*(x*(x*y)))))))) = (x*y)`. -/
def Law_28 (α : Type) (op : α → α → α) : Prop := ∀ x y : α, (op x (op x (op x (op x (op x (op x (op x (op x y)))))))) = (op x y)
/-- Law 29 (`LAction_m1_p8`): `(x*(x*(x*(x*(x*(x*(x*(x*(x*y))))))))) = (x*y)`. -/
def Law_29 (α : Type) (op : α → α → α) : Prop := ∀ x y : α, (op x (op x (op x (op x (op x (op x (op x (op x (op x y))))))))) = (op x y)
/-- Law 30 (`LAction_m2_p3`): `(x*(x*(x*(x*(x*y))))) = (x*(x*y))`. -/
def Law_30 (α : Type) (op : α → α → α) : Prop := ∀ x y : α, (op x (op x (op x (op x (op x y))))) = (op x (op x y))
/-- Law 31 (`LAction_m2_p4`): `(x*(x*(x*(x*(x*(x*y)))))) = (x*(x*y))`. -/
def Law_31 (α : Type) (op : α → α → α) : Prop := ∀ x y : α, (op x (op x (op x (op x (op x (op x y)))))) = (op x (op x y))
/-- Law 32 (`LAction_m2_p5`): `(x*(x*(x*(x*(x*(x*(x*y))))))) = (x*(x*y))`. -/
def Law_32 (α : Type) (op : α → α → α) : Prop := ∀ x y : α, (op x (op x (op x (op x (op x (op x (op x y))))))) = (op x (op x y))
/-- Law 33 (`LAction_m2_p6`): `(x*(x*(x*(x*(x*(x*(x*(x*y)))))))) = (x*(x*y))`. -/
def Law_33 (α : Type) (op : α → α → α) : Prop := ∀ x y : α, (op x (op x (op x (op x (op x (op x (op x (op x y)))))))) = (op x (op x y))
/-- Law 34 (`LAction_m2_p7`): `(x*(x*(x*(x*(x*(x*(x*(x*(x*y))))))))) = (x*(x*y))`. -/
def Law_34 (α : Type) (op : α → α → α) : Prop := ∀ x y : α, (op x (op x (op x (op x (op x (op x (op x (op x (op x y))))))))) = (op x (op x y))
/-- Law 35 (`LAction_m2_p8`): `(x*(x*(x*(x*(x*(x*(x*(x*(x*(x*y)))))))))) = (x*(x*y))`. -/
def Law_35 (α : Type) (op : α → α → α) : Prop := ∀ x y : α, (op x (op x (op x (op x (op x (op x (op x (op x (op x (op x y)))))))))) = (op x (op x y))
/-- Law 36 (`LAction_m3_p1`): `(x*(x*(x*(x*y)))) = (x*(x*(x*y)))`. -/
def Law_36 (α : Type) (op : α → α → α) : Prop := ∀ x y : α, (op x (op x (op x (op x y)))) = (op x (op x (op x y)))
/-- Law 37 (`LAction_m3_p2`): `(x*(x*(x*(x*(x*y))))) = (x*(x*(x*y)))`. -/
def Law_37 (α : Type) (op : α → α → α) : Prop := ∀ x y : α, (op x (op x (op x (op x (op x y))))) = (op x (op x (op x y)))
/-- Law 38 (`LAction_m3_p3`): `(x*(x*(x*(x*(x*(x*y)))))) = (x*(x*(x*y)))`. -/
def Law_38 (α : Type) (op : α → α → α) : Prop := ∀ x y : α, (op x (op x (op x (op x (op x (op x y)))))) = (op x (op x (op x y)))
/-- Law 39 (`LAction_m3_p4`): `(x*(x*(x*(x*(x*(x*(x*y))))))) = (x*(x*(x*y)))`. -/
def Law_39 (α : Type) (op : α → α → α) : Prop := ∀ x y : α, (op x (op x (op x (op x (op x (op x (op x y))))))) = (op x (op x (op x y)))
/-- Law 40 (`LAction_m3_p5`): `(x*(x*(x*(x*(x*(x*(x*(x*y)))))))) = (x*(x*(x*y)))`. -/
def Law_40 (α : Type) (op : α → α → α) : Prop := ∀ x y : α, (op x (op x (op x (op x (op x (op x (op x (op x y)))))))) = (op x (op x (op x y)))
/-- Law 41 (`LAction_m3_p6`): `(x*(x*(x*(x*(x*(x*(x*(x*(x*y))))))))) = (x*(x*(x*y)))`. -/
def Law_41 (α : Type) (op : α → α → α) : Prop := ∀ x y : α, (op x (op x (op x (op x (op x (op x (op x (op x (op x y))))))))) = (op x (op x (op x y)))
/-- Law 42 (`LAction_m3_p8`): `(x*(x*(x*(x*(x*(x*(x*(x*(x*(x*(x*y))))))))))) = (x*(x*(x*y)))`. -/
def Law_42 (α : Type) (op : α → α → α) : Prop := ∀ x y : α, (op x (op x (op x (op x (op x (op x (op x (op x (op x (op x (op x y))))))))))) = (op x (op x (op x y)))
/-- Law 43 (`LAction_m4_p1`): `(x*(x*(x*(x*(x*y))))) = (x*(x*(x*(x*y))))`. -/
def Law_43 (α : Type) (op : α → α → α) : Prop := ∀ x y : α, (op x (op x (op x (op x (op x y))))) = (op x (op x (op x (op x y))))
/-- Law 44 (`LAction_m4_p2`): `(x*(x*(x*(x*(x*(x*y)))))) = (x*(x*(x*(x*y))))`. -/
def Law_44 (α : Type) (op : α → α → α) : Prop := ∀ x y : α, (op x (op x (op x (op x (op x (op x y)))))) = (op x (op x (op x (op x y))))
/-- Law 45 (`LAction_m4_p3`): `(x*(x*(x*(x*(x*(x*(x*y))))))) = (x*(x*(x*(x*y))))`. -/
def Law_45 (α : Type) (op : α → α → α) : Prop := ∀ x y : α, (op x (op x (op x (op x (op x (op x (op x y))))))) = (op x (op x (op x (op x y))))
/-- Law 46 (`LAction_m4_p4`): `(x*(x*(x*(x*(x*(x*(x*(x*y)))))))) = (x*(x*(x*(x*y))))`. -/
def Law_46 (α : Type) (op : α → α → α) : Prop := ∀ x y : α, (op x (op x (op x (op x (op x (op x (op x (op x y)))))))) = (op x (op x (op x (op x y))))
/-- Law 47 (`LAction_m4_p5`): `(x*(x*(x*(x*(x*(x*(x*(x*(x*y))))))))) = (x*(x*(x*(x*y))))`. -/
def Law_47 (α : Type) (op : α → α → α) : Prop := ∀ x y : α, (op x (op x (op x (op x (op x (op x (op x (op x (op x y))))))))) = (op x (op x (op x (op x y))))
/-- Law 48 (`LAction_m4_p6`): `(x*(x*(x*(x*(x*(x*(x*(x*(x*(x*y)))))))))) = (x*(x*(x*(x*y))))`. -/
def Law_48 (α : Type) (op : α → α → α) : Prop := ∀ x y : α, (op x (op x (op x (op x (op x (op x (op x (op x (op x (op x y)))))))))) = (op x (op x (op x (op x y))))
/-- Law 49 (`LAction_m5_p1`): `(x*(x*(x*(x*(x*(x*y)))))) = (x*(x*(x*(x*(x*y)))))`. -/
def Law_49 (α : Type) (op : α → α → α) : Prop := ∀ x y : α, (op x (op x (op x (op x (op x (op x y)))))) = (op x (op x (op x (op x (op x y)))))
/-- Law 50 (`LAction_m5_p2`): `(x*(x*(x*(x*(x*(x*(x*y))))))) = (x*(x*(x*(x*(x*y)))))`. -/
def Law_50 (α : Type) (op : α → α → α) : Prop := ∀ x y : α, (op x (op x (op x (op x (op x (op x (op x y))))))) = (op x (op x (op x (op x (op x y)))))
/-- Law 51 (`LAction_m5_p3`): `(x*(x*(x*(x*(x*(x*(x*(x*y)))))))) = (x*(x*(x*(x*(x*y)))))`. -/
def Law_51 (α : Type) (op : α → α → α) : Prop := ∀ x y : α, (op x (op x (op x (op x (op x (op x (op x (op x y)))))))) = (op x (op x (op x (op x (op x y)))))
/-- Law 52 (`LAction_m5_p4`): `(x*(x*(x*(x*(x*(x*(x*(x*(x*y))))))))) = (x*(x*(x*(x*(x*y)))))`. -/
def Law_52 (α : Type) (op : α → α → α) : Prop := ∀ x y : α, (op x (op x (op x (op x (op x (op x (op x (op x (op x y))))))))) = (op x (op x (op x (op x (op x y)))))
/-- Law 53 (`LAction_m5_p6`): `(x*(x*(x*(x*(x*(x*(x*(x*(x*(x*(x*y))))))))))) = (x*(x*(x*(x*(x*y)))))`. -/
def Law_53 (α : Type) (op : α → α → α) : Prop := ∀ x y : α, (op x (op x (op x (op x (op x (op x (op x (op x (op x (op x (op x y))))))))))) = (op x (op x (op x (op x (op x y)))))
/-- Law 54 (`LDiag_m0_p2`): `(x*(x*x)) = x`. -/
def Law_54 (α : Type) (op : α → α → α) : Prop := ∀ x : α, (op x (op x x)) = x
/-- Law 55 (`LDiag_m0_p3`): `(x*(x*(x*x))) = x`. -/
def Law_55 (α : Type) (op : α → α → α) : Prop := ∀ x : α, (op x (op x (op x x))) = x
/-- Law 56 (`LDiag_m0_p4`): `(x*(x*(x*(x*x)))) = x`. -/
def Law_56 (α : Type) (op : α → α → α) : Prop := ∀ x : α, (op x (op x (op x (op x x)))) = x
/-- Law 57 (`LDiag_m0_p5`): `(x*(x*(x*(x*(x*x))))) = x`. -/
def Law_57 (α : Type) (op : α → α → α) : Prop := ∀ x : α, (op x (op x (op x (op x (op x x))))) = x
/-- Law 58 (`LDiag_m1_p1`): `(x*(x*x)) = (x*x)`. -/
def Law_58 (α : Type) (op : α → α → α) : Prop := ∀ x : α, (op x (op x x)) = (op x x)
/-- Law 59 (`LDiag_m1_p2`): `(x*(x*(x*x))) = (x*x)`. -/
def Law_59 (α : Type) (op : α → α → α) : Prop := ∀ x : α, (op x (op x (op x x))) = (op x x)
/-- Law 60 (`LDiag_m1_p3`): `(x*(x*(x*(x*x)))) = (x*x)`. -/
def Law_60 (α : Type) (op : α → α → α) : Prop := ∀ x : α, (op x (op x (op x (op x x)))) = (op x x)
/-- Law 61 (`LDiag_m1_p4`): `(x*(x*(x*(x*(x*x))))) = (x*x)`. -/
def Law_61 (α : Type) (op : α → α → α) : Prop := ∀ x : α, (op x (op x (op x (op x (op x x))))) = (op x x)
/-- Law 62 (`LDiag_m1_p5`): `(x*(x*(x*(x*(x*(x*x)))))) = (x*x)`. -/
def Law_62 (α : Type) (op : α → α → α) : Prop := ∀ x : α, (op x (op x (op x (op x (op x (op x x)))))) = (op x x)
/-- Law 63 (`LDiag_m2_p1`): `(x*(x*(x*x))) = (x*(x*x))`. -/
def Law_63 (α : Type) (op : α → α → α) : Prop := ∀ x : α, (op x (op x (op x x))) = (op x (op x x))
/-- Law 64 (`LDiag_m2_p2`): `(x*(x*(x*(x*x)))) = (x*(x*x))`. -/
def Law_64 (α : Type) (op : α → α → α) : Prop := ∀ x : α, (op x (op x (op x (op x x)))) = (op x (op x x))
/-- Law 65 (`LDiag_m2_p3`): `(x*(x*(x*(x*(x*x))))) = (x*(x*x))`. -/
def Law_65 (α : Type) (op : α → α → α) : Prop := ∀ x : α, (op x (op x (op x (op x (op x x))))) = (op x (op x x))
/-- Law 66 (`LDiag_m2_p4`): `(x*(x*(x*(x*(x*(x*x)))))) = (x*(x*x))`. -/
def Law_66 (α : Type) (op : α → α → α) : Prop := ∀ x : α, (op x (op x (op x (op x (op x (op x x)))))) = (op x (op x x))
/-- Law 67 (`LDiag_m3_p1`): `(x*(x*(x*(x*x)))) = (x*(x*(x*x)))`. -/
def Law_67 (α : Type) (op : α → α → α) : Prop := ∀ x : α, (op x (op x (op x (op x x)))) = (op x (op x (op x x)))
/-- Law 68 (`LDiag_m3_p2`): `(x*(x*(x*(x*(x*x))))) = (x*(x*(x*x)))`. -/
def Law_68 (α : Type) (op : α → α → α) : Prop := ∀ x : α, (op x (op x (op x (op x (op x x))))) = (op x (op x (op x x)))
/-- Law 69 (`LDiag_m3_p3`): `(x*(x*(x*(x*(x*(x*x)))))) = (x*(x*(x*x)))`. -/
def Law_69 (α : Type) (op : α → α → α) : Prop := ∀ x : α, (op x (op x (op x (op x (op x (op x x)))))) = (op x (op x (op x x)))
/-- Law 70 (`LDiag_m3_p4`): `(x*(x*(x*(x*(x*(x*(x*x))))))) = (x*(x*(x*x)))`. -/
def Law_70 (α : Type) (op : α → α → α) : Prop := ∀ x : α, (op x (op x (op x (op x (op x (op x (op x x))))))) = (op x (op x (op x x)))
/-- Law 71 (`LDiag_m4_p1`): `(x*(x*(x*(x*(x*x))))) = (x*(x*(x*(x*x))))`. -/
def Law_71 (α : Type) (op : α → α → α) : Prop := ∀ x : α, (op x (op x (op x (op x (op x x))))) = (op x (op x (op x (op x x))))
/-- Law 72 (`LDiag_m4_p2`): `(x*(x*(x*(x*(x*(x*x)))))) = (x*(x*(x*(x*x))))`. -/
def Law_72 (α : Type) (op : α → α → α) : Prop := ∀ x : α, (op x (op x (op x (op x (op x (op x x)))))) = (op x (op x (op x (op x x))))
/-- Law 73 (`LDiag_m4_p3`): `(x*(x*(x*(x*(x*(x*(x*x))))))) = (x*(x*(x*(x*x))))`. -/
def Law_73 (α : Type) (op : α → α → α) : Prop := ∀ x : α, (op x (op x (op x (op x (op x (op x (op x x))))))) = (op x (op x (op x (op x x))))
/-- Law 74 (`LDiag_m4_p4`): `(x*(x*(x*(x*(x*(x*(x*(x*x)))))))) = (x*(x*(x*(x*x))))`. -/
def Law_74 (α : Type) (op : α → α → α) : Prop := ∀ x : α, (op x (op x (op x (op x (op x (op x (op x (op x x)))))))) = (op x (op x (op x (op x x))))
/-- Law 75 (`RAction_m1_p1`): `((x*y)*y) = (x*y)`. -/
def Law_75 (α : Type) (op : α → α → α) : Prop := ∀ x y : α, (op (op x y) y) = (op x y)
/-- Law 76 (`RAction_m1_p2`): `(((x*y)*y)*y) = (x*y)`. -/
def Law_76 (α : Type) (op : α → α → α) : Prop := ∀ x y : α, (op (op (op x y) y) y) = (op x y)
/-- Law 77 (`RAction_m1_p3`): `((((x*y)*y)*y)*y) = (x*y)`. -/
def Law_77 (α : Type) (op : α → α → α) : Prop := ∀ x y : α, (op (op (op (op x y) y) y) y) = (op x y)
/-- Law 78 (`RAction_m1_p4`): `(((((x*y)*y)*y)*y)*y) = (x*y)`. -/
def Law_78 (α : Type) (op : α → α → α) : Prop := ∀ x y : α, (op (op (op (op (op x y) y) y) y) y) = (op x y)
/-- Law 79 (`RAction_m2_p1`): `(((x*y)*y)*y) = ((x*y)*y)`. -/
def Law_79 (α : Type) (op : α → α → α) : Prop := ∀ x y : α, (op (op (op x y) y) y) = (op (op x y) y)
/-- Law 80 (`RAction_m2_p3`): `(((((x*y)*y)*y)*y)*y) = ((x*y)*y)`. -/
def Law_80 (α : Type) (op : α → α → α) : Prop := ∀ x y : α, (op (op (op (op (op x y) y) y) y) y) = (op (op x y) y)
/-- Law 81 (`RDiag_m0_p2`): `((x*x)*x) = x`. -/
def Law_81 (α : Type) (op : α → α → α) : Prop := ∀ x : α, (op (op x x) x) = x
/-- Law 82 (`ProdAction_m0_p1`): `((x*y)*z) = z`. -/
def Law_82 (α : Type) (op : α → α → α) : Prop := ∀ x y z : α, (op (op x y) z) = z
/-- Law 83 (`ProdAction_m0_p2`): `((x*y)*((x*y)*z)) = z`. -/
def Law_83 (α : Type) (op : α → α → α) : Prop := ∀ x y z : α, (op (op x y) (op (op x y) z)) = z
/-- Law 84 (`ProdAction_m0_p3`): `((x*y)*((x*y)*((x*y)*z))) = z`. -/
def Law_84 (α : Type) (op : α → α → α) : Prop := ∀ x y z : α, (op (op x y) (op (op x y) (op (op x y) z))) = z
/-- Law 85 (`ProdAction_m1_p1`): `((x*y)*((x*y)*z)) = ((x*y)*z)`. -/
def Law_85 (α : Type) (op : α → α → α) : Prop := ∀ x y z : α, (op (op x y) (op (op x y) z)) = (op (op x y) z)
/-- Law 86 (`ProdAction_m1_p2`): `((x*y)*((x*y)*((x*y)*z))) = ((x*y)*z)`. -/
def Law_86 (α : Type) (op : α → α → α) : Prop := ∀ x y z : α, (op (op x y) (op (op x y) (op (op x y) z))) = (op (op x y) z)
/-- Law 87 (`ProdAction_m1_p3`): `((x*y)*((x*y)*((x*y)*((x*y)*z)))) = ((x*y)*z)`. -/
def Law_87 (α : Type) (op : α → α → α) : Prop := ∀ x y z : α, (op (op x y) (op (op x y) (op (op x y) (op (op x y) z)))) = (op (op x y) z)
/-- Law 88 (`ProdAction_m1_p4`): `((x*y)*((x*y)*((x*y)*((x*y)*((x*y)*z))))) = ((x*y)*z)`. -/
def Law_88 (α : Type) (op : α → α → α) : Prop := ∀ x y z : α, (op (op x y) (op (op x y) (op (op x y) (op (op x y) (op (op x y) z))))) = (op (op x y) z)
/-- Law 89 (`SqAct_Left_Eq_X`): `((x*x)*y) = x`. -/
def Law_89 (α : Type) (op : α → α → α) : Prop := ∀ x y : α, (op (op x x) y) = x
/-- Law 90 (`SqAct_Left_Eq_YX`): `((x*x)*y) = (y*x)`. -/
def Law_90 (α : Type) (op : α → α → α) : Prop := ∀ x y : α, (op (op x x) y) = (op y x)
/-- Law 91 (`RSq_Eq_XY`): `(x*(y*y)) = (x*y)`. -/
def Law_91 (α : Type) (op : α → α → α) : Prop := ∀ x y : α, (op x (op y y)) = (op x y)
/-- Law 92 (`RSq_Eq_Y`): `(x*(y*y)) = y`. -/
def Law_92 (α : Type) (op : α → α → α) : Prop := ∀ x y : α, (op x (op y y)) = y
/-- Law 93 (`RSq_Eq_X`): `(x*(y*y)) = x`. -/
def Law_93 (α : Type) (op : α → α → α) : Prop := ∀ x y : α, (op x (op y y)) = x
/-- Law 94 (`RSq_Eq_YX`): `(x*(y*y)) = (y*x)`. -/
def Law_94 (α : Type) (op : α → α → α) : Prop := ∀ x y : α, (op x (op y y)) = (op y x)
/-- Law 95 (`BothSq_Eq_YX`): `((x*x)*(y*y)) = (y*x)`. -/
def Law_95 (α : Type) (op : α → α → α) : Prop := ∀ x y : α, (op (op x x) (op y y)) = (op y x)
/-- Law 96 (`BothSq_Eq_X`): `((x*x)*(y*y)) = x`. -/
def Law_96 (α : Type) (op : α → α → α) : Prop := ∀ x y : α, (op (op x x) (op y y)) = x
/-- Law 97 (`BothSq_Eq_Y`): `((x*x)*(y*y)) = y`. -/
def Law_97 (α : Type) (op : α → α → α) : Prop := ∀ x y : α, (op (op x x) (op y y)) = y
/-- Law 98 (`SqSq_Eq_X`): `((x*x)*(x*x)) = x`. -/
def Law_98 (α : Type) (op : α → α → α) : Prop := ∀ x : α, (op (op x x) (op x x)) = x
/-- Law 99 (`SqSq_Eq_XX`): `((x*x)*(x*x)) = (x*x)`. -/
def Law_99 (α : Type) (op : α → α → α) : Prop := ∀ x : α, (op (op x x) (op x x)) = (op x x)
/-- Law 100 (`ProdIdem`): `((x*y)*(x*y)) = (x*y)`. -/
def Law_100 (α : Type) (op : α → α → α) : Prop := ∀ x y : α, (op (op x y) (op x y)) = (op x y)
/-- Law 101 (`ProdIdem_X`): `((x*y)*(x*y)) = x`. -/
def Law_101 (α : Type) (op : α → α → α) : Prop := ∀ x y : α, (op (op x y) (op x y)) = x
/-- Law 102 (`ProdIdem_Y`): `((x*y)*(x*y)) = y`. -/
def Law_102 (α : Type) (op : α → α → α) : Prop := ∀ x y : α, (op (op x y) (op x y)) = y
/-- Law 103 (`SwapProd_XY`): `((x*y)*(y*x)) = (x*y)`. -/
def Law_103 (α : Type) (op : α → α → α) : Prop := ∀ x y : α, (op (op x y) (op y x)) = (op x y)
/-- Law 104 (`DiagRight`): `(x*x) = (x*y)`. -/
def Law_104 (α : Type) (op : α → α → α) : Prop := ∀ x y : α, (op x x) = (op x y)
/-- Law 105 (`DiagLeft`): `(x*x) = (y*x)`. -/
def Law_105 (α : Type) (op : α → α → α) : Prop := ∀ x y : α, (op x x) = (op y x)
/-- Law 106 (`DiagOther`): `(x*x) = y`. -/
def Law_106 (α : Type) (op : α → α → α) : Prop := ∀ x y : α, (op x x) = y
/-- Law 107 (`SqShift_Y`): `(x*y) = (y*y)`. -/
def Law_107 (α : Type) (op : α → α → α) : Prop := ∀ x y : α, (op x y) = (op y y)
/-- Law 108 (`SqShift_X`): `(x*y) = (x*x)`. -/
def Law_108 (α : Type) (op : α → α → α) : Prop := ∀ x y : α, (op x y) = (op x x)
/-- Law 109 (`LeftDbl_YY`): `(x*(x*y)) = (y*y)`. -/
def Law_109 (α : Type) (op : α → α → α) : Prop := ∀ x y : α, (op x (op x y)) = (op y y)
/-- Law 110 (`LeftDbl_Eq_SqAct`): `(x*(x*y)) = ((x*x)*y)`. -/
def Law_110 (α : Type) (op : α → α → α) : Prop := ∀ x y : α, (op x (op x y)) = (op (op x x) y)
/-- Law 111 (`ProdComm_Right`): `((x*y)*z) = ((y*x)*z)`. -/
def Law_111 (α : Type) (op : α → α → α) : Prop := ∀ x y z : α, (op (op x y) z) = (op (op y x) z)
/-- Law 112 (`TwistAssoc_1`): `((x*y)*z) = (x*(z*y))`. -/
def Law_112 (α : Type) (op : α → α → α) : Prop := ∀ x y z : α, (op (op x y) z) = (op x (op z y))
/-- Law 113 (`TwistAssoc_3`): `((x*y)*z) = (y*(x*z))`. -/
def Law_113 (α : Type) (op : α → α → α) : Prop := ∀ x y z : α, (op (op x y) z) = (op y (op x z))
/-- Law 114 (`LeftDropToX`): `((x*y)*z) = x`. -/
def Law_114 (α : Type) (op : α → α → α) : Prop := ∀ x y z : α, (op (op x y) z) = x
/-- Law 115 (`LeftDropToY`): `((x*y)*z) = y`. -/
def Law_115 (α : Type) (op : α → α → α) : Prop := ∀ x y z : α, (op (op x y) z) = y
/-- Law 116 (`RightDropLeft`): `(x*(y*z)) = (y*z)`. -/
def Law_116 (α : Type) (op : α → α → α) : Prop := ∀ x y z : α, (op x (op y z)) = (op y z)
/-- Law 117 (`RightDropToX`): `(x*(y*z)) = x`. -/
def Law_117 (α : Type) (op : α → α → α) : Prop := ∀ x y z : α, (op x (op y z)) = x
/-- Law 118 (`RightDropToY`): `(x*(y*z)) = y`. -/
def Law_118 (α : Type) (op : α → α → α) : Prop := ∀ x y z : α, (op x (op y z)) = y
/-- Law 119 (`RightDropToZ`): `(x*(y*z)) = z`. -/
def Law_119 (α : Type) (op : α → α → α) : Prop := ∀ x y z : α, (op x (op y z)) = z
/-- Law 120 (`Shelf_Left_Comm`): `((x*y)*z) = ((x*z)*z)`. -/
def Law_120 (α : Type) (op : α → α → α) : Prop := ∀ x y z : α, (op (op x y) z) = (op (op x z) z)
/-- Law 121 (`Shelf_Perm_Diag`): `((x*y)*z) = ((z*x)*z)`. -/
def Law_121 (α : Type) (op : α → α → α) : Prop := ∀ x y z : α, (op (op x y) z) = (op (op z x) z)
/-- Law 122 (`ThreeRed_R`): `(x*(y*(z*w))) = (y*(z*w))`. -/
def Law_122 (α : Type) (op : α → α → α) : Prop := ∀ w x y z : α, (op x (op y (op z w))) = (op y (op z w))
/-- Law 123 (`RightThreeRed`): `(x*(y*(z*w))) = (x*(z*w))`. -/
def Law_123 (α : Type) (op : α → α → α) : Prop := ∀ w x y z : α, (op x (op y (op z w))) = (op x (op z w))
/-- Law 124 (`TwoRed_RightSide`): `((x*y)*(z*w)) = (y*(z*w))`. -/
def Law_124 (α : Type) (op : α → α → α) : Prop := ∀ w x y z : α, (op (op x y) (op z w)) = (op y (op z w))
/-- Law 125 (`TwoRed_Alt2`): `((x*y)*(x*z)) = (y*z)`. -/
def Law_125 (α : Type) (op : α → α → α) : Prop := ∀ x y z : α, (op (op x y) (op x z)) = (op y z)
/-- Law 126 (`TwoStep_Mix_XW`): `((x*y)*(z*w)) = (x*w)`. -/
def Law_126 (α : Type) (op : α → α → α) : Prop := ∀ w x y z : α, (op (op x y) (op z w)) = (op x w)
/-- Law 127 (`TwoStep_Mix_YW`): `((x*y)*(z*w)) = (y*w)`. -/
def Law_127 (α : Type) (op : α → α → α) : Prop := ∀ w x y z : α, (op (op x y) (op z w)) = (op y w)
/-- Law 128 (`TwoStep_Mix_ZW`): `((x*y)*(z*w)) = (z*w)`. -/
def Law_128 (α : Type) (op : α → α → α) : Prop := ∀ w x y z : α, (op (op x y) (op z w)) = (op z w)
/-- Law 129 (`TwoStep_Mix_XZ`): `((x*y)*(z*w)) = (x*z)`. -/
def Law_129 (α : Type) (op : α → α → α) : Prop := ∀ w x y z : α, (op (op x y) (op z w)) = (op x z)
/-- Law 130 (`Medial_Alt`): `((x*y)*(z*w)) = ((z*y)*(x*w))`. -/
def Law_130 (α : Type) (op : α → α → α) : Prop := ∀ w x y z : α, (op (op x y) (op z w)) = (op (op z y) (op x w))
/-- Law 131 (`Medial_SwapL`): `((x*y)*(z*w)) = ((y*x)*(z*w))`. -/
def Law_131 (α : Type) (op : α → α → α) : Prop := ∀ w x y z : α, (op (op x y) (op z w)) = (op (op y x) (op z w))
/-- Law 132 (`Medial_DropY`): `((x*y)*(z*w)) = (x*(z*w))`. -/
def Law_132 (α : Type) (op : α → α → α) : Prop := ∀ w x y z : α, (op (op x y) (op z w)) = (op x (op z w))
/-- Law 133 (`Invol_Shift`): `((x*(x*y))*z) = (y*z)`. -/
def Law_133 (α : Type) (op : α → α → α) : Prop := ∀ x y z : α, (op (op x (op x y)) z) = (op y z)
/-- Law 134 (`Invol_Prod`): `(x*(x*(y*z))) = (y*z)`. -/
def Law_134 (α : Type) (op : α → α → α) : Prop := ∀ x y z : α, (op x (op x (op y z))) = (op y z)
/-- Law 135 (`Invol_Left`): `((x*(x*y))*x) = (y*x)`. -/
def Law_135 (α : Type) (op : α → α → α) : Prop := ∀ x y : α, (op (op x (op x y)) x) = (op y x)
/-- Law 136 (`Invol_Right`): `((x*(x*y))*y) = (y*y)`. -/
def Law_136 (α : Type) (op : α → α → α) : Prop := ∀ x y : α, (op (op x (op x y)) y) = (op y y)
/-- Law 137 (`Triple_XY_XZ_Z`): `((x*y)*(x*z)) = z`. -/
def Law_137 (α : Type) (op : α → α → α) : Prop := ∀ x y z : α, (op (op x y) (op x z)) = z
/-- Law 138 (`Triple_XY_XZ_Y`): `((x*y)*(x*z)) = y`. -/
def Law_138 (α : Type) (op : α → α → α) : Prop := ∀ x y z : α, (op (op x y) (op x z)) = y
/-- Law 139 (`Triple_XY_XZ_X`): `((x*y)*(x*z)) = x`. -/
def Law_139 (α : Type) (op : α → α → α) : Prop := ∀ x y z : α, (op (op x y) (op x z)) = x
/-- Law 140 (`Triple_XY_XZ_XZ`): `((x*y)*(x*z)) = (x*z)`. -/
def Law_140 (α : Type) (op : α → α → α) : Prop := ∀ x y z : α, (op (op x y) (op x z)) = (op x z)
/-- Law 141 (`Triple_XY_YZ_XZ`): `((x*y)*(y*z)) = (x*z)`. -/
def Law_141 (α : Type) (op : α → α → α) : Prop := ∀ x y z : α, (op (op x y) (op y z)) = (op x z)
/-- Law 142 (`Triple_YX_XZ_YZ`): `((y*x)*(x*z)) = (y*z)`. -/
def Law_142 (α : Type) (op : α → α → α) : Prop := ∀ x y z : α, (op (op y x) (op x z)) = (op y z)
/-- Law 143 (`Right_TwoRed_Y`): `((x*y)*(z*y)) = y`. -/
def Law_143 (α : Type) (op : α → α → α) : Prop := ∀ x y z : α, (op (op x y) (op z y)) = y
/-- Law 144 (`LeftCancel_Weak`): `((x*y)*(x*y)) = (x*(x*y))`. -/
def Law_144 (α : Type) (op : α → α → α) : Prop := ∀ x y : α, (op (op x y) (op x y)) = (op x (op x y))
/-- Law 145 (`Spindle_W3`): `((x*y)*y) = (y*(x*y))`. -/
def Law_145 (α : Type) (op : α → α → α) : Prop := ∀ x y : α, (op (op x y) y) = (op y (op x y))
/-- Law 146 (`Spindle_W4`): `(x*(y*x)) = ((y*x)*x)`. -/
def Law_146 (α : Type) (op : α → α → α) : Prop := ∀ x y : α, (op x (op y x)) = (op (op y x) x)
/-- Law 147 (`RightRed_Sq`): `(x*((y*y)*z)) = (x*z)`. -/
def Law_147 (α : Type) (op : α → α → α) : Prop := ∀ x y z : α, (op x (op (op y y) z)) = (op x z)
/-- Law 148 (`RightRed_Dbl`): `(x*(y*(y*z))) = (x*z)`. -/
def Law_148 (α : Type) (op : α → α → α) : Prop := ∀ x y z : α, (op x (op y (op y z))) = (op x z)
/-- Law 149 (`TwoRed_Chain_X`): `((x*y)*(z*w)) = x`. -/
def Law_149 (α : Type) (op : α → α → α) : Prop := ∀ w x y z : α, (op (op x y) (op z w)) = x
/-- Law 150 (`TwoRed_Chain_Y`): `((x*y)*(z*w)) = y`. -/
def Law_150 (α : Type) (op : α → α → α) : Prop := ∀ w x y z : α, (op (op x y) (op z w)) = y
/-- Law 151 (`TwoRed_Chain_W`): `((x*y)*(z*w)) = w`. -/
def Law_151 (α : Type) (op : α → α → α) : Prop := ∀ w x y z : α, (op (op x y) (op z w)) = w
/-- Law 152 (`Idem_Prod_L`): `((x*y)*(x*z)) = (x*(y*z))`. -/
def Law_152 (α : Type) (op : α → α → α) : Prop := ∀ x y z : α, (op (op x y) (op x z)) = (op x (op y z))
/-- Law 153 (`Left_LD_Perm`): `(x*(y*z)) = ((x*z)*y)`. -/
def Law_153 (α : Type) (op : α → α → α) : Prop := ∀ x y z : α, (op x (op y z)) = (op (op x z) y)
/-- Law 154 (`Right_LD_Drop3`): `((x*z)*(y*z)) = z`. -/
def Law_154 (α : Type) (op : α → α → α) : Prop := ∀ x y z : α, (op (op x z) (op y z)) = z
/-- Law 155 (`Const_Mid_3`): `((x*y)*z) = ((x*w)*z)`. -/
def Law_155 (α : Type) (op : α → α → α) : Prop := ∀ w x y z : α, (op (op x y) z) = (op (op x w) z)
/-- Law 156 (`Const_Inner_3`): `(x*(y*z)) = (x*(w*z))`. -/
def Law_156 (α : Type) (op : α → α → α) : Prop := ∀ w x y z : α, (op x (op y z)) = (op x (op w z))
/-- Law 157 (`Const_Head_3`): `(x*(y*z)) = (w*(y*z))`. -/
def Law_157 (α : Type) (op : α → α → α) : Prop := ∀ w x y z : α, (op x (op y z)) = (op w (op y z))

end SimplexLaver.LDAtlas
