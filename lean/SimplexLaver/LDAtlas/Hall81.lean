module
-- SPDX-License-Identifier: Apache-2.0
-- Copyright (c) 2026 Alexander Stephen Donahue

public import SimplexLaver.LDAtlas.Laws

/-!
# Marshall Hall's 81-Element Non-Medial Commutative Distributive Steiner Quasigroup (`Hall81`)

Symbolic zero-Mathlib, zero-`Classical.choice` formalization of Marshall Hall's classic
81-element commutative idempotent involutive distributive (both LD and RD) non-medial
Steiner quasigroup on `(Fin 3)^4` (exponent-3 commutative Moufang loop construction).
Proved symbolically via `𝔽_3` cubic determinant algebra in milliseconds (zero `81^3` brute force),
separating commutativity/bi-distributivity from mediality (`Medial_Entropic`, `Medial_Alt`).
-/

@[expose] public section

namespace SimplexLaver.LDAtlas

open SimplexLaver

abbrev F3 := Fin 3
abbrev Hall81Elem := F3 × F3 × F3 × F3

def f3add (a b : F3) : F3 := ⟨(a.val + b.val) % 3, Nat.mod_lt _ (by decide)⟩
def f3sub (a b : F3) : F3 := ⟨(a.val + 3 - b.val) % 3, Nat.mod_lt _ (by decide)⟩
def f3mul (a b : F3) : F3 := ⟨(a.val * b.val) % 3, Nat.mod_lt _ (by decide)⟩
def f3neg (a : F3) : F3 := ⟨(2 * a.val) % 3, Nat.mod_lt _ (by decide)⟩
def f3mid (a b : F3) : F3 := f3neg (f3add a b)

/-- Alternating 2×2 determinant `b*z - c*y (mod 3)`. -/
def f3det (b c y z : F3) : F3 := f3sub (f3mul b z) (f3mul c y)

/-- Cubic twist `Δ(p, q) = (a - x) * (b*z - c*y) (mod 3)`. -/
def hallDelta (a b c x y z : F3) : F3 := f3mul (f3sub a x) (f3det b c y z)

/-- Marshall Hall's 81-element quasigroup operation on `(Fin 3)^4`. -/
def hall81Op (p q : Hall81Elem) : Hall81Elem :=
  let (a, b, c, d) := p
  let (x, y, z, w) := q
  (f3mid a x, f3mid b y, f3mid c z, f3neg (f3add (f3add d w) (hallDelta a b c x y z)))

-- Elementary `𝔽_3` polynomial identities (all tiny `3^k`-case decidable lemmas!)
theorem f3mid_comm : ∀ a b : F3, f3mid a b = f3mid b a := by decide
theorem f3mid_idem : ∀ a : F3, f3mid a a = a := by decide
theorem f3mid_invol : ∀ a b : F3, f3mid a (f3mid a b) = b := by decide
theorem f3mid_ld : ∀ a b c : F3, f3mid a (f3mid b c) = f3mid (f3mid a b) (f3mid a c) := by decide
theorem f3add_comm : ∀ a b : F3, f3add a b = f3add b a := by decide
theorem f3add_assoc : ∀ a b c : F3, f3add (f3add a b) c = f3add a (f3add b c) := by decide
theorem f3add_zero : ∀ a : F3, f3add a 0 = a := by decide
theorem f3mul_add : ∀ a b c : F3, f3mul a (f3add b c) = f3add (f3mul a b) (f3mul a c) := by decide
theorem f3mul_sub : ∀ a b c : F3, f3mul a (f3sub b c) = f3sub (f3mul a b) (f3mul a c) := by decide
theorem f3sub_self : ∀ a : F3, f3sub a a = 0 := by decide
theorem f3mul_zero_left : ∀ a : F3, f3mul 0 a = 0 := by decide
theorem f3mul_neg_neg : ∀ a b c d : F3, f3mul (f3sub a b) (f3sub c d) = f3mul (f3sub b a) (f3sub d c) := by decide
theorem f3det_anti : ∀ b c y z : F3, f3det y z b c = f3neg (f3det b c y z) := by decide
theorem f3det_self : ∀ b c : F3, f3det b c b c = 0 := by decide
theorem f3det_mid_right : ∀ b1 c1 b2 c2 b3 c3 : F3,
    f3det b1 c1 (f3mid b2 b3) (f3mid c2 c3) = f3neg (f3add (f3det b1 c1 b2 c2) (f3det b1 c1 b3 c3)) := by decide
theorem f3det_mid_both : ∀ b1 c1 b2 c2 b3 c3 : F3,
    f3det (f3mid b1 b2) (f3mid c1 c2) (f3mid b1 b3) (f3mid c1 c3) =
      f3add (f3sub (f3det b1 c1 b3 c3) (f3det b1 c1 b2 c2)) (f3det b2 c2 b3 c3) := by decide
theorem f3_delta_ld_algebra : ∀ a1 a2 a3 D12 D13 D23 : F3,
    f3neg (f3add (f3neg (f3mul (f3sub a2 a3) D23)) (f3mul (f3sub a1 (f3mid a2 a3)) (f3neg (f3add D12 D13)))) =
    f3neg (f3add (f3add (f3neg (f3mul (f3sub a1 a2) D12)) (f3neg (f3mul (f3sub a1 a3) D13)))
                 (f3mul (f3sub (f3mid a1 a2) (f3mid a1 a3)) (f3add (f3sub D13 D12) D23))) := by decide
theorem f3_d_split_ld : ∀ d1 d2 d3 t1 t2 : F3,
    f3neg (f3add (f3add d1 (f3neg (f3add (f3add d2 d3) t1))) t2) =
    f3add (f3neg (f3add d1 (f3neg (f3add d2 d3)))) (f3neg (f3add (f3neg t1) t2)) := by decide
theorem f3_d_split_rhs : ∀ d1 d2 d3 t1 t2 t3 : F3,
    f3neg (f3add (f3add (f3neg (f3add (f3add d1 d2) t1)) (f3neg (f3add (f3add d1 d3) t2))) t3) =
    f3add (f3neg (f3add d1 (f3neg (f3add d2 d3)))) (f3neg (f3add (f3add (f3neg t1) (f3neg t2)) t3)) := by decide
theorem f3_invol_d : ∀ d1 d2 t : F3,
    f3neg (f3add (f3add d1 (f3neg (f3add (f3add d1 d2) t))) t) = d2 := by decide
theorem f3_invol_delta_coeff : ∀ a1 a2 D : F3,
    f3mul (f3sub a1 (f3mid a1 a2)) (f3neg D) = f3mul (f3sub a1 a2) D := by decide
theorem f3_det_mul_comm : ∀ a b c x y z : F3,
    f3mul (f3sub a x) (f3sub (f3mul b z) (f3mul c y)) =
    f3mul (f3sub x a) (f3sub (f3mul y c) (f3mul z b)) := by decide

theorem hallDelta_comm (a b c x y z : F3) : hallDelta a b c x y z = hallDelta x y z a b c :=
  f3_det_mul_comm a b c x y z

theorem hallDelta_self (a b c : F3) : hallDelta a b c a b c = 0 := by
  unfold hallDelta; rw [f3sub_self, f3mul_zero_left]

theorem hall81_comm : ∀ x y : Hall81Elem, hall81Op x y = hall81Op y x := by
  intro ⟨a, b, c, d⟩ ⟨x, y, z, w⟩
  unfold hall81Op; dsimp only
  rw [f3mid_comm a x, f3mid_comm b y, f3mid_comm c z, f3add_comm d w, hallDelta_comm]

theorem hall81_idem : ∀ x : Hall81Elem, hall81Op x x = x := by
  intro ⟨a, b, c, d⟩
  unfold hall81Op; dsimp only
  rw [f3mid_idem, f3mid_idem, f3mid_idem, hallDelta_self, f3add_zero]
  have hdd : f3neg (f3add d d) = d := f3mid_idem d
  rw [hdd]

theorem hall81_invol : ∀ x y : Hall81Elem, hall81Op x (hall81Op x y) = y := by
  intro ⟨a1, b1, c1, d1⟩ ⟨a2, b2, c2, d2⟩
  unfold hall81Op
  dsimp only
  rw [f3mid_invol, f3mid_invol, f3mid_invol]
  have hdet : f3det b1 c1 (f3mid b1 b2) (f3mid c1 c2) = f3neg (f3det b1 c1 b2 c2) := by
    rw [f3det_mid_right, f3det_self, f3add_comm, f3add_zero]
  have hdl : hallDelta a1 b1 c1 (f3mid a1 a2) (f3mid b1 b2) (f3mid c1 c2) =
      hallDelta a1 b1 c1 a2 b2 c2 := by
    unfold hallDelta; rw [hdet]; exact f3_invol_delta_coeff a1 a2 (f3det b1 c1 b2 c2)
  rw [hdl, f3_invol_d]

theorem hall81_isLD : IsLD hall81Op := by
  intro ⟨a1, b1, c1, d1⟩ ⟨a2, b2, c2, d2⟩ ⟨a3, b3, c3, d3⟩
  unfold hall81Op
  dsimp only
  rw [f3mid_ld a1 a2 a3, f3mid_ld b1 b2 b3, f3mid_ld c1 c2 c3]
  congr 1; congr 1; congr 1
  rw [f3_d_split_ld, f3_d_split_rhs]
  congr 1
  unfold hallDelta
  rw [f3det_mid_right b1 c1 b2 c2 b3 c3, f3det_mid_both b1 c1 b2 c2 b3 c3]
  exact f3_delta_ld_algebra a1 a2 a3 (f3det b1 c1 b2 c2) (f3det b1 c1 b3 c3) (f3det b2 c2 b3 c3)

theorem hall81_rd : ∀ x y z : Hall81Elem, hall81Op (hall81Op x y) z = hall81Op (hall81Op x z) (hall81Op y z) := by
  intro x y z
  rw [hall81_comm (hall81Op x y) z, hall81_isLD z x y, hall81_comm z x, hall81_comm z y]

theorem hall81_holds_4 : Law_4 Hall81Elem hall81Op := fun x y z => hall81_rd x y z
theorem hall81_holds_6 : Law_6 Hall81Elem hall81Op := fun x y => hall81_comm x y
theorem hall81_holds_90 : Law_90 Hall81Elem hall81Op := fun x y => by rw [hall81_idem x, hall81_comm]
theorem hall81_holds_94 : Law_94 Hall81Elem hall81Op := fun x y => by rw [hall81_idem y, hall81_comm]
theorem hall81_holds_95 : Law_95 Hall81Elem hall81Op := fun x y => by rw [hall81_idem x, hall81_idem y, hall81_comm]
theorem hall81_holds_111 : Law_111 Hall81Elem hall81Op := fun x y z => by rw [hall81_comm x y]
theorem hall81_holds_131 : Law_131 Hall81Elem hall81Op := fun w x y z => by rw [hall81_comm x y]

theorem hall81_refutes_7 : ¬ Law_7 Hall81Elem hall81Op :=
  fun h => absurd (h (0, 0, 0, 0) (1, 0, 0, 0) (0, 1, 0, 0) (0, 0, 1, 0)) (by decide)
theorem hall81_refutes_130 : ¬ Law_130 Hall81Elem hall81Op :=
  fun h => absurd (h (0, 0, 0, 0) (1, 0, 0, 0) (0, 1, 0, 0) (0, 0, 1, 0)) (by decide)

end SimplexLaver.LDAtlas
