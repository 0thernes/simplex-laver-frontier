module
-- SPDX-License-Identifier: Apache-2.0
-- Copyright (c) 2026 Alexander Stephen Donahue

/-!
# Core Algebraic & Higher-Simplex Definitions (`SimplexLaver.Basic`)

Zero-Mathlib, zero-`Classical.choice` foundational predicates for:
- Left Self-Distributive (LD) magmas, shelves, spindles, racks, quandles, and Latin racks;
- Constant and Braided set-theoretic Yang–Baxter Equations (YBE);
- Set-theoretic Pentagon Equations (operator form and Catino–Mazzotta–Miccoli form);
- 3-Simplex Zamolodchikov Tetrahedron Equation on `α^6`;
- Orthogonal Latin Square pairs (2-unitary permutation gates) and exact integer
  Zanardi linear-entropy collision energy.
-/

@[expose] public section

namespace SimplexLaver

/-- Left Self-Distributivity (LD): `a * (b * c) = (a * b) * (a * c)`. -/
def IsLD {α : Type} (op : α → α → α) : Prop :=
  ∀ a b c : α, op a (op b c) = op (op a b) (op a c)

/-- Associativity (semigroup axiom): `(a * b) * c = a * (b * c)`. -/
def IsAssoc {α : Type} (op : α → α → α) : Prop :=
  ∀ a b c : α, op (op a b) c = op a (op b c)

/-- Idempotence (spindle axiom): `a * a = a`. -/
def IsIdempotent {α : Type} (op : α → α → α) : Prop :=
  ∀ a : α, op a a = a

/-- Left-bijectivity: every left translation `L_a(y) = a * y` is bijective. -/
def IsLeftBijective {α : Type} (op : α → α → α) : Prop :=
  ∀ a : α, (∀ y₁ y₂ : α, op a y₁ = op a y₂ → y₁ = y₂) ∧ (∀ z : α, ∃ y : α, op a y = z)

/-- Right-bijectivity: every right translation `R_b(x) = x * b` is bijective. -/
def IsRightBijective {α : Type} (op : α → α → α) : Prop :=
  ∀ b : α, (∀ x₁ x₂ : α, op x₁ b = op x₂ b → x₁ = x₂) ∧ (∀ z : α, ∃ x : α, op x b = z)

/-- Quasigroup / Latin-square binary operation: both left- and right-bijective. -/
def IsQuasigroup {α : Type} (op : α → α → α) : Prop :=
  IsLeftBijective op ∧ IsRightBijective op

/-- A Rack is a left-self-distributive algebra with bijective left translations. -/
def IsRack {α : Type} (op : α → α → α) : Prop :=
  IsLD op ∧ IsLeftBijective op

/-- A Quandle is an idempotent rack. -/
def IsQuandle {α : Type} (op : α → α → α) : Prop :=
  IsRack op ∧ IsIdempotent op

/-- A Latin Rack (left-distributive quasigroup) has both left and right bijections. -/
def IsLatinRack {α : Type} (op : α → α → α) : Prop :=
  IsLD op ∧ IsQuasigroup op

/-- Constant-column (1-reductive / permutational) magma: `a * b = c * b` for all `a, c, b`. -/
def IsConstantColumn {α : Type} (op : α → α → α) : Prop :=
  ∀ a c b : α, op a b = op c b

/-- Constant set-theoretic Yang–Baxter Equation: `r_12 ∘ r_13 ∘ r_23 = r_23 ∘ r_13 ∘ r_12`. -/
def IsConstYBE {α : Type} (r : α × α → α × α) : Prop :=
  ∀ x y z : α,
    let (y1, z1) := r (y, z)
    let (x1, z2) := r (x, z1)
    let (x2, y2) := r (x1, y1)
    let (a1, b1) := r (x, y)
    let (a2, c1) := r (a1, z)
    let (b2, c2) := r (b1, c1)
    (x2, y2, z2) = (a2, b2, c2)

/-- Braided set-theoretic Yang–Baxter Equation: `R_12 ∘ R_23 ∘ R_12 = R_23 ∘ R_12 ∘ R_23`. -/
def IsBraidedYBE {α : Type} (R : α × α → α × α) : Prop :=
  ∀ x y z : α,
    let (a, b) := R (x, y)
    let (c, e) := R (b, z)
    let (u, v) := R (a, c)
    let (b1, c1) := R (y, z)
    let (a1, b2) := R (x, b1)
    let (b3, c2) := R (b2, c1)
    (u, v, e) = (a1, b3, c2)

/-- Operator-form set-theoretic Pentagon Equation: `S_12 ∘ S_13 ∘ S_23 = S_23 ∘ S_12`. -/
def IsPentagon {α : Type} (S : α × α → α × α) : Prop :=
  ∀ x y z : α,
    let (y1, z1) := S (y, z)
    let (x1, z2) := S (x, z1)
    let (x2, y2) := S (x1, y1)
    let (a1, b1) := S (x, y)
    let (b2, c2) := S (b1, z)
    (x2, y2, z2) = (a1, b2, c2)

/-- Catino–Mazzotta–Miccoli set-theoretic Pentagon Equation: `s_23 ∘ s_13 ∘ s_12 = s_12 ∘ s_23`. -/
def IsCMMPentagon {α : Type} (s : α × α → α × α) : Prop :=
  ∀ x y z : α,
    let (a1, b1) := s (x, y)
    let (a2, c1) := s (a1, z)
    let (b2, c2) := s (b1, c1)
    let (y1, z1) := s (y, z)
    let (x1, y2) := s (x, y1)
    (a2, b2, c2) = (x1, y2, z1)

/-- Involutive binary map: `R(R(x, y)) = (x, y)`. -/
def IsInvolutive2 {α : Type} (R : α × α → α × α) : Prop :=
  ∀ p : α × α, R (R p) = p

/-- Bijective binary map `R : α × α → α × α`. -/
def IsBijective2 {α : Type} (R : α × α → α × α) : Prop :=
  (∀ p q : α × α, R p = R q → p = q) ∧ (∀ q : α × α, ∃ p : α × α, R p = q)

/-- Orthogonal Latin Square pair (2-unitary permutation gate): both coordinate
    operations are quasigroups (Latin squares) and the pair map is bijective. -/
def IsOLSPair {α : Type} (f g : α → α → α) : Prop :=
  IsQuasigroup f ∧ IsQuasigroup g ∧ IsBijective2 (fun p => (f p.1 p.2, g p.1 p.2))

/-- 3-Simplex Zamolodchikov Tetrahedron Equation on `α^6`:
    `T_123 ∘ T_145 ∘ T_246 ∘ T_356 = T_356 ∘ T_246 ∘ T_145 ∘ T_123`. -/
def IsTetrahedron {α : Type} (T : α × α × α → α × α × α) : Prop :=
  ∀ x1 x2 x3 x4 x5 x6 : α,
    -- LHS: T_356 -> T_246 -> T_145 -> T_123
    let (a3, a5, a6) := T (x3, x5, x6)
    let (b2, b4, b6) := T (x2, x4, a6)
    let (c1, c4, c5) := T (x1, b4, a5)
    let (d1, d2, d3) := T (c1, b2, a3)
    -- RHS: T_123 -> T_145 -> T_246 -> T_356
    let (e1, e2, e3) := T (x1, x2, x3)
    let (f1, f4, f5) := T (e1, x4, x5)
    let (g2, g4, g6) := T (e2, f4, x6)
    let (h3, h5, h6) := T (e3, f5, g6)
    (d1, d2, d3, c4, c5, b6) = (f1, g2, h3, g4, h5, h6)

/-- Exact finite sum of `f 0 + f 1 + ... + f (n - 1)` in `Nat`. -/
def sumNat : (n : Nat) → (Fin n → Nat) → Nat
  | 0, _ => 0
  | n + 1, f => sumNat n (fun i => f ⟨i.val, Nat.lt_succ_of_lt i.isLt⟩) + f ⟨n, Nat.lt_succ_self n⟩

/-- Indicator `1` if `a = b` else `0` on `Fin d`. -/
def eqInd {d : Nat} (a b : Fin d) : Nat :=
  if a.val = b.val then 1 else 0

/-- Coincidence count `eq(L_a, L_c) = #{b ∈ Fin d | op a b = op c b}`. -/
def coincCount {d : Nat} (op : Fin d → Fin d → Fin d) (a c : Fin d) : Nat :=
  sumNat d (fun b => eqInd (op a b) (op c b))

/-- Exact integer rack collision energy `c2(op) = ∑_{a,c} eq(L_a, L_c)^2`. -/
def collisionEnergy {d : Nat} (op : Fin d → Fin d → Fin d) : Nat :=
  sumNat d (fun a => sumNat d (fun c => coincCount op a c * coincCount op a c))

/-- Basic lemmas for `sumNat`. -/
theorem sumNat_const (n c : Nat) : sumNat n (fun _ => c) = n * c := by
  induction n with
  | zero => simp [sumNat]
  | succ k ih =>
    simp [sumNat, ih, Nat.succ_mul]

theorem sumNat_le_sumNat {n : Nat} (f g : Fin n → Nat) (h : ∀ i, f i ≤ g i) :
    sumNat n f ≤ sumNat n g := by
  induction n with
  | zero => simp [sumNat]
  | succ k ih =>
    simp only [sumNat]
    have h1 := ih (fun i => f ⟨i.val, Nat.lt_succ_of_lt i.isLt⟩)
                  (fun i => g ⟨i.val, Nat.lt_succ_of_lt i.isLt⟩)
                  (fun i => h ⟨i.val, Nat.lt_succ_of_lt i.isLt⟩)
    have h2 := h ⟨k, Nat.lt_succ_self k⟩
    omega

theorem sumNat_add {n : Nat} (f g : Fin n → Nat) :
    sumNat n (fun i => f i + g i) = sumNat n f + sumNat n g := by
  induction n with
  | zero => simp [sumNat]
  | succ k ih =>
    simp only [sumNat]
    rw [ih]
    omega

theorem sumNat_eq_of_eq {n : Nat} (f g : Fin n → Nat) (h : ∀ i, f i = g i) :
    sumNat n f = sumNat n g := by
  induction n with
  | zero => rfl
  | succ k ih =>
    simp only [sumNat]
    rw [ih (fun i => f ⟨i.val, Nat.lt_succ_of_lt i.isLt⟩)
           (fun i => g ⟨i.val, Nat.lt_succ_of_lt i.isLt⟩)
           (fun i => h ⟨i.val, Nat.lt_succ_of_lt i.isLt⟩),
        h ⟨k, Nat.lt_succ_self k⟩]

theorem sumNat_eq_iff_le_all {n : Nat} (f g : Fin n → Nat) (hle : ∀ i, f i ≤ g i) :
    sumNat n f = sumNat n g ↔ ∀ i, f i = g i := by
  induction n with
  | zero =>
    constructor
    · intro _ i; exact Fin.elim0 i
    · intro _; rfl
  | succ k ih =>
    constructor
    · intro heq i
      simp only [sumNat] at heq
      have hsub := sumNat_le_sumNat
        (fun j : Fin k => f ⟨j.val, Nat.lt_succ_of_lt j.isLt⟩)
        (fun j : Fin k => g ⟨j.val, Nat.lt_succ_of_lt j.isLt⟩)
        (fun j => hle ⟨j.val, Nat.lt_succ_of_lt j.isLt⟩)
      have hlast := hle ⟨k, Nat.lt_succ_self k⟩
      have h1 : sumNat k (fun j : Fin k => f ⟨j.val, Nat.lt_succ_of_lt j.isLt⟩) =
                sumNat k (fun j : Fin k => g ⟨j.val, Nat.lt_succ_of_lt j.isLt⟩) := by omega
      have h2 : f ⟨k, Nat.lt_succ_self k⟩ = g ⟨k, Nat.lt_succ_self k⟩ := by omega
      have hall := (ih (fun j => f ⟨j.val, Nat.lt_succ_of_lt j.isLt⟩)
                       (fun j => g ⟨j.val, Nat.lt_succ_of_lt j.isLt⟩)
                       (fun j => hle ⟨j.val, Nat.lt_succ_of_lt j.isLt⟩)).mp h1
      by_cases hi : i.val < k
      · exact hall ⟨i.val, hi⟩
      · have hilt : i.val < k + 1 := i.isLt
        have hik : i = ⟨k, Nat.lt_succ_self k⟩ := Fin.ext (by dsimp; omega)
        rw [hik]; exact h2
    · intro h
      exact sumNat_eq_of_eq f g h

theorem sumNat_single_indicator {n : Nat} (a : Fin n) (v : Nat) :
    sumNat n (fun c => if a.val = c.val then v else 0) = v := by
  induction n with
  | zero => exact Fin.elim0 a
  | succ k ih =>
    simp only [sumNat]
    by_cases ha : a.val < k
    · have hneq : ¬ (a.val = k) := by omega
      simp only [hneq, ite_false, Nat.add_zero]
      exact ih ⟨a.val, ha⟩
    · have haeq : a.val = k := by omega
      simp only [haeq, ite_true]
      have hzero : sumNat k (fun i : Fin k => if k = i.val then v else 0) = 0 := by
        have h1 : sumNat k (fun i : Fin k => if k = i.val then v else 0) =
                  sumNat k (fun _ : Fin k => 0) := by
          apply sumNat_eq_of_eq
          intro i
          have hne : ¬ (k = i.val) := by omega
          simp [hne]
        rw [h1, sumNat_const, Nat.mul_zero]
      rw [hzero, Nat.zero_add]

end SimplexLaver
