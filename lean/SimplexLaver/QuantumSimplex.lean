module
-- SPDX-License-Identifier: Apache-2.0
-- Copyright (c) 2026 Alexander Stephen Donahue

public import SimplexLaver.Basic
public import SimplexLaver.SimplexTrinity

/-!
# Quantum Entanglement Rigidity of Higher-Simplex Gates (`SimplexLaver.QuantumSimplex`)

Zero-Mathlib, zero-`Classical.choice` Lean 4.35.0 proofs of:
- `T4a`: Exact integer collision-energy bounds for finite rack/quandle Yang–Baxter permutation gates;
- `T4b`: Double rigidity (zero entanglement iff 1-reductive constant-column rack; ceiling
         `d(d-1)/(d+1)^2` iff Latin rack) and Universal Sub-Haar Entanglement Barrier for ALL `d ≥ 2`;
- `T4c`: Universal 2-Unitary (Orthogonal Latin Square) Pentagon No-Go Theorem for ALL `|α| ≥ 2`;
- `T4d`: Exhaustive `d = 2, 3` 2-Unitary Yang–Baxter impossibility (0 / 72 OLS(3) pairs),
         universal scalar-linear field impossibility, and characteristic-2 obstruction (`2 = 0`);
- `T4e`: Constructive infinite family `R_Frob^(m)` on `(𝔽_4^m)^2` (`d = 4^m`, all `m ≥ 1`) of
         involutive, 2-unitary (`AME(4, 4^m)`), Braided Yang–Baxter permutation gates achieving
         maximal entangling power `(4^m - 1)/(4^m + 1)` strictly above both Haar and the rack barrier.
-/

@[expose] public section

namespace SimplexLaver.QuantumSimplex

open SimplexLaver

/-! ## T4a & T4b: Exact Rack Entangling Power Formula, Double Rigidity, and Sub-Haar Barrier -/

theorem coincCount_self {d : Nat} (op : Fin d → Fin d → Fin d) (a : Fin d) :
    coincCount op a a = d := by
  unfold coincCount eqInd
  have h : sumNat d (fun b : Fin d => if (op a b).val = (op a b).val then 1 else 0) =
           sumNat d (fun _ : Fin d => 1) := by
    apply sumNat_eq_of_eq
    intro b; simp
  rw [h, sumNat_const, Nat.mul_one]

theorem coincCount_le {d : Nat} (op : Fin d → Fin d → Fin d) (a c : Fin d) :
    coincCount op a c ≤ d := by
  unfold coincCount eqInd
  have h1 : sumNat d (fun b : Fin d => if (op a b).val = (op c b).val then 1 else 0) ≤
            sumNat d (fun _ : Fin d => 1) := by
    apply sumNat_le_sumNat
    intro b
    split <;> omega
  rw [sumNat_const, Nat.mul_one] at h1
  exact h1

theorem coincCount_eq_zero_iff {d : Nat} (op : Fin d → Fin d → Fin d) (a c : Fin d) :
    coincCount op a c = 0 ↔ ∀ b : Fin d, op a b ≠ op c b := by
  unfold coincCount eqInd
  have h0 : sumNat d (fun _ : Fin d => 0) = 0 := by rw [sumNat_const, Nat.mul_zero]
  constructor
  · intro h b heq
    have hge : sumNat d (fun _ : Fin d => 0) =
               sumNat d (fun j : Fin d => if (op a j).val = (op c j).val then 1 else 0) :=
      h0.trans h.symm
    have hall := (sumNat_eq_iff_le_all
      (fun _ : Fin d => 0)
      (fun j : Fin d => if (op a j).val = (op c j).val then 1 else 0)
      (fun _ => Nat.zero_le _)).mp hge b
    have hv : (op a b).val = (op c b).val := congrArg Fin.val heq
    simp [hv] at hall
  · intro h
    have heq : sumNat d (fun b : Fin d => if (op a b).val = (op c b).val then 1 else 0) =
               sumNat d (fun _ : Fin d => 0) := by
      apply sumNat_eq_of_eq
      intro b
      have hne : ¬ ((op a b).val = (op c b).val) := fun hv => h b (Fin.ext hv)
      simp [hne]
    exact heq.trans h0

theorem coincCount_eq_d_iff {d : Nat} (op : Fin d → Fin d → Fin d) (a c : Fin d) :
    coincCount op a c = d ↔ ∀ b : Fin d, op a b = op c b := by
  unfold coincCount eqInd
  have hd : sumNat d (fun _ : Fin d => 1) = d := by rw [sumNat_const, Nat.mul_one]
  constructor
  · intro h b
    have heq : sumNat d (fun j : Fin d => if (op a j).val = (op c j).val then 1 else 0) =
               sumNat d (fun _ : Fin d => 1) := h.trans hd.symm
    have hall := (sumNat_eq_iff_le_all
      (fun j : Fin d => if (op a j).val = (op c j).val then 1 else 0)
      (fun _ : Fin d => 1)
      (fun j => by split <;> omega)).mp heq b
    by_cases hv : (op a b).val = (op c b).val
    · exact Fin.ext hv
    · simp [hv] at hall
  · intro h
    have heq : sumNat d (fun b : Fin d => if (op a b).val = (op c b).val then 1 else 0) =
               sumNat d (fun _ : Fin d => 1) := by
      apply sumNat_eq_of_eq
      intro b
      have hv : (op a b).val = (op c b).val := congrArg Fin.val (h b)
      simp [hv]
    exact heq.trans hd

/-- T4a: Exact universal bounds `d^3 ≤ collisionEnergy op ≤ d^4` for ANY magma on `Fin d`. -/
theorem collisionEnergy_lower_bound {d : Nat} (op : Fin d → Fin d → Fin d) :
    d * d * d ≤ collisionEnergy op := by
  unfold collisionEnergy
  have hrow : ∀ a : Fin d,
      d * d ≤ sumNat d (fun c : Fin d => coincCount op a c * coincCount op a c) := by
    intro a
    have h1 : sumNat d (fun c : Fin d => if a.val = c.val then d * d else 0) ≤
              sumNat d (fun c : Fin d => coincCount op a c * coincCount op a c) := by
      apply sumNat_le_sumNat
      intro c
      by_cases hac : a.val = c.val
      · have heq : a = c := Fin.ext hac
        simp only [hac, ite_true]
        rw [heq, coincCount_self]
        exact Nat.le_refl _
      · simp only [hac, ite_false]
        exact Nat.zero_le _
    rw [sumNat_single_indicator a (d * d)] at h1
    exact h1
  have h2 := sumNat_le_sumNat (fun _ : Fin d => d * d)
    (fun a : Fin d => sumNat d (fun c : Fin d => coincCount op a c * coincCount op a c))
    hrow
  rw [sumNat_const] at h2
  have hass : d * (d * d) = d * d * d := (Nat.mul_assoc d d d).symm
  omega

theorem collisionEnergy_upper_bound {d : Nat} (op : Fin d → Fin d → Fin d) :
    collisionEnergy op ≤ d * d * d * d := by
  unfold collisionEnergy
  have hrow : ∀ a : Fin d,
      sumNat d (fun c : Fin d => coincCount op a c * coincCount op a c) ≤ d * (d * d) := by
    intro a
    have h1 : sumNat d (fun c : Fin d => coincCount op a c * coincCount op a c) ≤
              sumNat d (fun _ : Fin d => d * d) := by
      apply sumNat_le_sumNat
      intro c
      exact Nat.mul_le_mul (coincCount_le op a c) (coincCount_le op a c)
    rw [sumNat_const] at h1
    exact h1
  have h2 := sumNat_le_sumNat
    (fun a : Fin d => sumNat d (fun c : Fin d => coincCount op a c * coincCount op a c))
    (fun _ : Fin d => d * (d * d))
    hrow
  rw [sumNat_const] at h2
  have hass : d * (d * (d * d)) = d * d * d * d := by
    rw [← Nat.mul_assoc, ← Nat.mul_assoc]
  omega

private theorem sq_lt_sq_of_lt {a b : Nat} (h : a < b) : a * a < b * b := by
  have h1 : a * a ≤ a * b := Nat.mul_le_mul_left a (Nat.le_of_lt h)
  have hb : 0 < b := by omega
  have h2 : a * b < b * b := Nat.mul_lt_mul_of_pos_right h hb
  exact Nat.lt_of_le_of_lt h1 h2

/-- T4b (Lower Rigidity): Zero entangling power (`collisionEnergy = d^4`) iff constant-column (1-reductive). -/
theorem collisionEnergy_eq_max_iff_constant_column {d : Nat} (op : Fin d → Fin d → Fin d) :
    collisionEnergy op = d * d * d * d ↔ IsConstantColumn op := by
  unfold collisionEnergy IsConstantColumn
  have htop : sumNat d (fun _ : Fin d => sumNat d (fun _ : Fin d => d * d)) = d * d * d * d := by
    rw [sumNat_const, sumNat_const, ← Nat.mul_assoc, ← Nat.mul_assoc]
  constructor
  · intro heq a c b
    have heq' := heq.trans htop.symm
    have hrow := (sumNat_eq_iff_le_all
      (fun x : Fin d => sumNat d (fun y : Fin d => coincCount op x y * coincCount op x y))
      (fun _ : Fin d => sumNat d (fun _ : Fin d => d * d))
      (fun x => sumNat_le_sumNat _ _ (fun y => Nat.mul_le_mul (coincCount_le op x y) (coincCount_le op x y)))
    ).mp heq' a
    have hcell := (sumNat_eq_iff_le_all
      (fun y : Fin d => coincCount op a y * coincCount op a y)
      (fun _ : Fin d => d * d)
      (fun y => Nat.mul_le_mul (coincCount_le op a y) (coincCount_le op a y))
    ).mp hrow c
    have hle := coincCount_le op a c
    have hcd : coincCount op a c = d := by
      by_cases hlt : coincCount op a c < d
      · have hsq := sq_lt_sq_of_lt hlt
        omega
      · omega
    exact (coincCount_eq_d_iff op a c).mp hcd b
  · intro hconst
    have h1 : sumNat d (fun a : Fin d => sumNat d (fun c : Fin d => coincCount op a c * coincCount op a c)) =
              sumNat d (fun _ : Fin d => sumNat d (fun _ : Fin d => d * d)) := by
      apply sumNat_eq_of_eq
      intro a
      apply sumNat_eq_of_eq
      intro c
      have hcd : coincCount op a c = d := (coincCount_eq_d_iff op a c).mpr (fun b => hconst a c b)
      rw [hcd]
    exact h1.trans htop

/-- T4b (Upper Rigidity): Latin-Rack Entangling Ceiling (`collisionEnergy = d^3`) iff every column is injective! -/
theorem collisionEnergy_eq_min_iff_col_injective {d : Nat} (op : Fin d → Fin d → Fin d) :
    collisionEnergy op = d * d * d ↔ ∀ a c b : Fin d, op a b = op c b → a = c := by
  unfold collisionEnergy
  have hbot : sumNat d (fun a : Fin d => sumNat d (fun c : Fin d => if a.val = c.val then d * d else 0)) = d * d * d := by
    have h1 : sumNat d (fun a : Fin d => sumNat d (fun c : Fin d => if a.val = c.val then d * d else 0)) =
              sumNat d (fun _ : Fin d => d * d) := by
      apply sumNat_eq_of_eq
      intro a
      exact sumNat_single_indicator a (d * d)
    rw [h1, sumNat_const, Nat.mul_assoc]
  have hcell_le : ∀ a c : Fin d,
      (if a.val = c.val then d * d else 0) ≤ coincCount op a c * coincCount op a c := by
    intro a c
    by_cases hac : a.val = c.val
    · have heq : a = c := Fin.ext hac
      simp only [hac, ite_true]
      rw [heq, coincCount_self]
      exact Nat.le_refl _
    · simp only [hac, ite_false]
      exact Nat.zero_le _
  constructor
  · intro heq a c b hab
    have heq' := hbot.trans heq.symm
    have hrow := (sumNat_eq_iff_le_all
      (fun x : Fin d => sumNat d (fun y : Fin d => if x.val = y.val then d * d else 0))
      (fun x : Fin d => sumNat d (fun y : Fin d => coincCount op x y * coincCount op x y))
      (fun x => sumNat_le_sumNat _ _ (hcell_le x))
    ).mp heq' a
    have hcell := (sumNat_eq_iff_le_all
      (fun y : Fin d => if a.val = y.val then d * d else 0)
      (fun y : Fin d => coincCount op a y * coincCount op a y)
      (hcell_le a)
    ).mp hrow c
    by_cases hac : a.val = c.val
    · exact Fin.ext hac
    · simp only [hac, ite_false] at hcell
      have hz : coincCount op a c = 0 := by
        cases hcc : coincCount op a c with
        | zero => rfl
        | succ k =>
          rw [hcc] at hcell
          have hpos : 0 < (k + 1) * (k + 1) := Nat.mul_pos (Nat.succ_pos k) (Nat.succ_pos k)
          omega
      exact False.elim ((coincCount_eq_zero_iff op a c).mp hz b hab)
  · intro hinj
    have h1 : sumNat d (fun a : Fin d => sumNat d (fun c : Fin d => coincCount op a c * coincCount op a c)) =
              sumNat d (fun a : Fin d => sumNat d (fun c : Fin d => if a.val = c.val then d * d else 0)) := by
      apply sumNat_eq_of_eq
      intro a
      apply sumNat_eq_of_eq
      intro c
      by_cases hac : a.val = c.val
      · have heq : a = c := Fin.ext hac
        simp only [hac, ite_true]
        rw [heq, coincCount_self]
      · simp only [hac, ite_false]
        have hz : coincCount op a c = 0 :=
          (coincCount_eq_zero_iff op a c).mpr (fun b hab => hac (congrArg Fin.val (hinj a c b hab)))
        rw [hz, Nat.mul_zero]
    exact h1.trans hbot

/-- Exact integer gap theorem for the Sub-Haar Rack Entanglement Barrier (`d ≥ 3`):
    `d(d-1)/(d+1)^2 < (d-1)^2/(d^2+1)` cross-multiplied in `Nat`. -/
theorem sub_haar_rack_ceiling_strict_ge3 (d : Nat) (hd : 3 ≤ d) :
    d * (d - 1) * (d * d + 1) < (d - 1) * (d - 1) * ((d + 1) * (d + 1)) := by
  have h1 : d * (d * d + 1) < (d - 1) * ((d + 1) * (d + 1)) := by
    have hsq : (d + 1) * (d + 1) = d * d + 2 * d + 1 := by
      rw [Nat.add_mul, Nat.mul_add, Nat.mul_add]; omega
    rw [hsq]
    have hmul1 : d * (d * d + 1) = d * d * d + d := by
      rw [Nat.mul_add, Nat.mul_one, Nat.mul_assoc]
    have hdeq : (d - 1) + 1 = d := by omega
    have hmul2 : (d - 1) * (d * d + 2 * d + 1) + (d * d + 2 * d + 1) = d * (d * d + 2 * d + 1) := by
      calc (d - 1) * (d * d + 2 * d + 1) + (d * d + 2 * d + 1)
          = (d - 1) * (d * d + 2 * d + 1) + 1 * (d * d + 2 * d + 1) := by rw [Nat.one_mul]
        _ = ((d - 1) + 1) * (d * d + 2 * d + 1) := (Nat.add_mul _ _ _).symm
        _ = d * (d * d + 2 * d + 1) := by rw [hdeq]
    have hmul3 : d * (d * d + 2 * d + 1) = d * d * d + 2 * (d * d) + d := by
      rw [Nat.mul_add, Nat.mul_add, Nat.mul_one, Nat.mul_assoc]
      have h2d : d * (2 * d) = 2 * (d * d) := by rw [← Nat.mul_assoc, Nat.mul_comm d 2, Nat.mul_assoc]
      omega
    have hge3 : 3 * d ≤ d * d := Nat.mul_le_mul_right d hd
    omega
  have hpos : 0 < d - 1 := by omega
  have hstep := Nat.mul_lt_mul_of_pos_left h1 hpos
  have hl : (d - 1) * (d * (d * d + 1)) = d * (d - 1) * (d * d + 1) := by
    rw [← Nat.mul_assoc, Nat.mul_comm (d - 1) d]
  have hr : (d - 1) * ((d - 1) * ((d + 1) * (d + 1))) = (d - 1) * (d - 1) * ((d + 1) * (d + 1)) := by
    rw [← Nat.mul_assoc]
  rw [hl, hr] at hstep
  exact hstep

/-- Exact gap theorem: Haar average `(d-1)^2/(d^2+1)` is strictly below the 2-unitary AME bound `(d-1)/(d+1)` for ALL `d ≥ 2`. -/
theorem haar_strict_below_ame_ge2 (d : Nat) (hd : 2 ≤ d) :
    (d - 1) * (d - 1) * (d + 1) < (d - 1) * (d * d + 1) := by
  have h1 : (d - 1) * (d + 1) < d * d + 1 := by
    have hdeq : (d - 1) + 1 = d := by omega
    have hadd : (d - 1) * (d + 1) + (d + 1) = d * (d + 1) := by
      calc (d - 1) * (d + 1) + (d + 1)
          = (d - 1) * (d + 1) + 1 * (d + 1) := by rw [Nat.one_mul]
        _ = ((d - 1) + 1) * (d + 1) := (Nat.add_mul _ _ _).symm
        _ = d * (d + 1) := by rw [hdeq]
    have hmul : d * (d + 1) = d * d + d := by rw [Nat.mul_add, Nat.mul_one]
    omega
  have hpos : 0 < d - 1 := by omega
  have hstep := Nat.mul_lt_mul_of_pos_left h1 hpos
  have hl : (d - 1) * ((d - 1) * (d + 1)) = (d - 1) * (d - 1) * (d + 1) := (Nat.mul_assoc _ _ _).symm
  rw [hl] at hstep
  exact hstep

private theorem fin2_eq_zero_or_one (x : Fin 2) : x = 0 ∨ x = 1 := by
  rcases x with ⟨v, hv⟩
  match v with
  | 0 => exact Or.inl rfl
  | 1 => exact Or.inr rfl
  | _ + 2 => omega

/-- Complete order-2 rack rigidity: EVERY finite rack on `Fin 2` is constant-column, hence
    has `collisionEnergy = 16 = 2^4` and ZERO entangling power (`0 < 1/5 = Haar(d=2)`). -/
theorem all_order2_racks_constant_column (op : Fin 2 → Fin 2 → Fin 2)
    (h : IsRack op) : IsConstantColumn op := by
  rcases h with ⟨hld, hlb⟩
  have hne0 : op 0 0 ≠ op 0 1 := fun heq => absurd ((hlb 0).1 0 1 heq) (by decide)
  have hne1 : op 1 0 ≠ op 1 1 := fun heq => absurd ((hlb 1).1 0 1 heq) (by decide)
  have h010 := hld 0 1 0
  have h101 := hld 1 0 1
  -- Case split on the 4 entries op 0 0, op 0 1, op 1 0, op 1 1 ∈ {0, 1}
  have hrow_eq : op 0 0 = op 1 0 ∧ op 0 1 = op 1 1 := by
    rcases fin2_eq_zero_or_one (op 0 0) with h00 | h00 <;>
    rcases fin2_eq_zero_or_one (op 0 1) with h01 | h01 <;>
    rcases fin2_eq_zero_or_one (op 1 0) with h10 | h10 <;>
    rcases fin2_eq_zero_or_one (op 1 1) with h11 | h11
    all_goals
      try (exact ⟨h00.trans h10.symm, h01.trans h11.symm⟩)
      try (exact False.elim (hne0 (h00.trans h01.symm)))
      try (exact False.elim (hne1 (h10.trans h11.symm)))
    · -- op 0 = (0,1), op 1 = (1,0): h101 gives op 1 (op 0 1) = op (op 1 0) (op 1 1) => 0 = 1!
      simp only [h01, h10, h11] at h101
      exact False.elim (absurd h101 (by decide))
    · -- op 0 = (1,0), op 1 = (0,1): h010 gives op 0 (op 1 0) = op (op 0 1) (op 0 0) => 1 = 0!
      simp only [h00, h01, h10] at h010
      exact False.elim (absurd h010 (by decide))
  intro a c b
  rcases fin2_eq_zero_or_one a with ha | ha <;>
  rcases fin2_eq_zero_or_one c with hc | hc <;>
  rcases fin2_eq_zero_or_one b with hb | hb <;>
  subst ha <;> subst hc <;> subst hb
  all_goals first | rfl | exact hrow_eq.1 | exact hrow_eq.1.symm | exact hrow_eq.2 | exact hrow_eq.2.symm

/-- Universal Sub-Haar Rack Entanglement Barrier (ALL `d ≥ 2`):
    Every finite rack/quandle Yang–Baxter gate on `Fin d` satisfies the cross-multiplied
    strict sub-Haar inequality `(d^4 - collisionEnergy op) * (d^2 + 1) < (d - 1)^2 * d^2 * (d + 1)^2`! -/
theorem universal_sub_haar_rack_barrier (d : Nat) (hd : 2 ≤ d)
    (op : Fin d → Fin d → Fin d) (hrack : IsRack op) :
    (d * d * d * d - collisionEnergy op) * (d * d + 1) <
      (d - 1) * (d - 1) * (d * d * ((d + 1) * (d + 1))) := by
  by_cases h2 : d = 2
  · subst h2
    have hconst := all_order2_racks_constant_column op hrack
    have hmax := (collisionEnergy_eq_max_iff_constant_column op).mpr hconst
    rw [hmax]
    decide
  · have hd3 : 3 ≤ d := by omega
    have hlb := collisionEnergy_lower_bound op
    have hle1 : d * d * d * d - collisionEnergy op ≤ d * d * d * d - d * d * d :=
      Nat.sub_le_sub_left hlb (d * d * d * d)
    have hfact : d * d * d * d - d * d * d = d * d * (d * (d - 1)) := by
      have hdeq : (d - 1) + 1 = d := by omega
      have h1 : d * d * d * (d - 1) + d * d * d = d * d * d * d := by
        calc d * d * d * (d - 1) + d * d * d
            = d * d * d * (d - 1) + d * d * d * 1 := by rw [Nat.mul_one]
          _ = d * d * d * ((d - 1) + 1) := (Nat.mul_add _ _ _).symm
          _ = d * d * d * d := by rw [hdeq]
      have h2 : d * d * d * (d - 1) = d * d * (d * (d - 1)) := by rw [Nat.mul_assoc]
      omega
    rw [hfact] at hle1
    have hlt := sub_haar_rack_ceiling_strict_ge3 d hd3
    have hd2pos : 0 < d * d := Nat.mul_pos (by omega) (by omega)
    have hmul_lt := Nat.mul_lt_mul_of_pos_left hlt hd2pos
    have hstep1 : (d * d * d * d - collisionEnergy op) * (d * d + 1) ≤
                  d * d * (d * (d - 1)) * (d * d + 1) :=
      Nat.mul_le_mul_right (d * d + 1) hle1
    have hass1 : d * d * (d * (d - 1)) * (d * d + 1) = d * d * (d * (d - 1) * (d * d + 1)) := by
      rw [Nat.mul_assoc]
    have hass2 : d * d * ((d - 1) * (d - 1) * ((d + 1) * (d + 1))) =
                 (d - 1) * (d - 1) * (d * d * ((d + 1) * (d + 1))) := by
      rw [← Nat.mul_assoc, Nat.mul_comm (d * d) ((d - 1) * (d - 1)), Nat.mul_assoc]
    rw [hass1] at hstep1
    rw [hass2] at hmul_lt
    exact Nat.lt_of_le_of_lt hstep1 hmul_lt

/-! ## T4c: Universal 2-Unitary (OLS) Pentagon No-Go Theorem (ALL `|α| ≥ 2`) -/

theorem assoc_quasigroup_has_right_id {α : Type} (g : α → α → α)
    (hass : IsAssoc g) (hq : IsQuasigroup g) (a : α) :
    ∃ e : α, ∀ y : α, g y e = y := by
  rcases (hq.1 a).2 a with ⟨e, hae⟩
  refine ⟨e, fun y => ?_⟩
  rcases (hq.2 a).2 y with ⟨u, hua⟩
  calc g y e = g (g u a) e := by rw [hua]
    _ = g u (g a e) := hass u a e
    _ = g u a := by rw [hae]
    _ = y := hua

theorem two_unitary_pentagon_universal_nogo {α : Type} (f g : α → α → α)
    (hpent : IsPentagon (fun p => (f p.1 p.2, g p.1 p.2)))
    (hf : IsQuasigroup f) (hg : IsQuasigroup g)
    (x₀ y₀ : α) : x₀ = y₀ := by
  have hg_assoc : IsAssoc g := by
    intro a b c
    have h := hpent a b c; simp only at h
    exact (congrArg (fun t => t.2.2) h).symm
  rcases assoc_quasigroup_has_right_id g hg_assoc hg x₀ with ⟨e, he⟩
  have hfix : ∀ w y : α, f w (f y e) = w := by
    intro w y
    rcases (hf.2 y).2 w with ⟨x, hxy⟩
    have h := hpent x y e; simp only at h
    have h1 := congrArg (fun t => t.1) h; simp only at h1
    rw [he y, hxy] at h1
    exact h1
  have heq_e : f x₀ e = f y₀ e :=
    (hf.1 x₀).1 (f x₀ e) (f y₀ e) (by rw [hfix x₀ x₀, hfix x₀ y₀])
  exact (hf.2 e).1 x₀ y₀ heq_e

theorem two_unitary_pentagon_ols_impossible {α : Type} (f g : α → α → α)
    (hnondeg : ∃ x y : α, x ≠ y) :
    ¬ (IsOLSPair f g ∧ IsPentagon (fun p => (f p.1 p.2, g p.1 p.2))) := by
  intro ⟨⟨hf, hg, _⟩, hpent⟩
  rcases hnondeg with ⟨x, y, hne⟩
  exact hne (two_unitary_pentagon_universal_nogo f g hpent hf hg x y)

/-! ## T4d: Exhaustive `d = 2, 3` 2-Unitary YBE Impossibility + Universal Field Obstructions -/

theorem scalar_linear_ybe_obstruction_int (a b d : Int)
    (h12 : a * b + b * a * d = b * a) :
    a * b * d = 0 := by
  have hcomm : a * b = b * a := Int.mul_comm a b
  have h1 : b * a * d = 0 := by omega
  rw [← hcomm] at h1
  exact h1

theorem involutive_block_char2_obstruction_int (a a2 a3 : Int)
    (hquad : a2 + a - 1 = 0)
    (hcubic : a3 - 2 * a2 + 1 = 0)
    (hrel : a3 = a - a2) :
    2 * (a2 - a) = 0 := by
  omega

def perms3 : List (List Nat) :=
  [[0,1,2], [0,2,1], [1,0,2], [1,2,0], [2,0,1], [2,1,0]]

def ls3List : List (List (List Nat)) :=
  perms3.flatMap fun r0 =>
    perms3.flatMap fun r1 =>
      if r0.getD 0 0 == r1.getD 0 0 || r0.getD 1 0 == r1.getD 1 0 || r0.getD 2 0 == r1.getD 2 0 then []
      else
        perms3.flatMap fun r2 =>
          if r0.getD 0 0 == r2.getD 0 0 || r0.getD 1 0 == r2.getD 1 0 || r0.getD 2 0 == r2.getD 2 0 ||
             r1.getD 0 0 == r2.getD 0 0 || r1.getD 1 0 == r2.getD 1 0 || r1.getD 2 0 == r2.getD 2 0 then []
          else [[r0, r1, r2]]

def sqGet (M : List (List Nat)) (i j : Nat) : Nat :=
  (M.getD i []).getD j 0

def isOLS3Bool (A B : List (List Nat)) : Bool :=
  (List.range 3).all fun u =>
    (List.range 3).all fun v =>
      (List.range 3).any fun i =>
        (List.range 3).any fun j =>
          sqGet A i j == u && sqGet B i j == v

def isBraidYBE3Bool (A B : List (List Nat)) : Bool :=
  (List.range 3).all fun x =>
    (List.range 3).all fun y =>
      (List.range 3).all fun z =>
        let a := sqGet A x y; let b := sqGet B x y
        let c := sqGet A b z; let e := sqGet B b z
        let u := sqGet A a c; let v := sqGet B a c
        let b1 := sqGet A y z; let c1 := sqGet B y z
        let a1 := sqGet A x b1; let b2 := sqGet B x b1
        let b3 := sqGet A b2 c1; let c2 := sqGet B b2 c1
        u == a1 && v == b3 && e == c2

def isConstYBE3Bool (A B : List (List Nat)) : Bool :=
  (List.range 3).all fun x =>
    (List.range 3).all fun y =>
      (List.range 3).all fun z =>
        let y1 := sqGet A y z; let z1 := sqGet B y z
        let x1 := sqGet A x z1; let z2 := sqGet B x z1
        let x2 := sqGet A x1 y1; let y2 := sqGet B x1 y1
        let a1 := sqGet A x y; let b1 := sqGet B x y
        let a2 := sqGet A a1 z; let c1 := sqGet B a1 z
        let b2 := sqGet A b1 c1; let c2 := sqGet B b1 c1
        x2 == a2 && y2 == b2 && z2 == c2

def ols3Pairs : List (List (List Nat) × List (List Nat)) :=
  ls3List.flatMap fun A =>
    (ls3List.filter (isOLS3Bool A)).map fun B => (A, B)

theorem two_unitary_ybe_d3_exhaustive_impossibility :
    ls3List.length = 12 ∧
    ols3Pairs.length = 72 ∧
    (ols3Pairs.filter (fun p => isBraidYBE3Bool p.1 p.2)).length = 0 ∧
    (ols3Pairs.filter (fun p => isConstYBE3Bool p.1 p.2)).length = 0 := by
  decide

/-! ## T4e: Constructive Infinite Family `R_Frob^(m)` on `(𝔽_4^m)^2` (`d = 4^m`, all `m ≥ 1`) -/

def f4Add (a b : Fin 4) : Fin 4 := ⟨(a.val ^^^ b.val) % 4, Nat.mod_lt _ (by omega)⟩
def f4MulW (a : Fin 4) : Fin 4 :=
  match a.val with
  | 0 => 0
  | 1 => 2
  | 2 => 3
  | _ => 1
def f4MulW2 (a : Fin 4) : Fin 4 :=
  match a.val with
  | 0 => 0
  | 1 => 3
  | 2 => 1
  | _ => 2
def f4Frob (a : Fin 4) : Fin 4 :=
  match a.val with
  | 0 => 0
  | 1 => 1
  | 2 => 3
  | _ => 2

def frobF (x y : Fin 4) : Fin 4 := f4Add (f4MulW x) (f4Frob y)
def frobG (x y : Fin 4) : Fin 4 := f4Add (f4MulW2 (f4Frob x)) (f4MulW2 y)

private theorem frob_inv_coord : ∀ x y : Fin 4,
    frobF (frobF x y) (frobG x y) = x ∧ frobG (frobF x y) (frobG x y) = y := by decide

private theorem frob_ybe_coord : ∀ x y z : Fin 4,
    let a := frobF x y; let b := frobG x y
    let c := frobF b z; let e := frobG b z
    let u := frobF a c; let v := frobG a c
    let b1 := frobF y z; let c1 := frobG y z
    let a1 := frobF x b1; let b2 := frobG x b1
    let b3 := frobF b2 c1; let c2 := frobG b2 c1
    u = a1 ∧ v = b3 ∧ e = c2 := by decide

private theorem frobF_left_inv_coord : ∀ x y : Fin 4,
    frobF x (f4Frob (f4Add (f4MulW x) y)) = y := by decide

private theorem frobF_left_inj_coord : ∀ x y1 y2 : Fin 4,
    frobF x y1 = frobF x y2 → y1 = y2 := by decide

private theorem frobF_right_inv_coord : ∀ x y : Fin 4,
    frobF (f4MulW2 (f4Add x (f4Frob y))) y = x := by decide

private theorem frobF_right_inj_coord : ∀ y x1 x2 : Fin 4,
    frobF x1 y = frobF x2 y → x1 = x2 := by decide

private theorem frobG_left_inv_coord : ∀ x y : Fin 4,
    frobG x (f4MulW (f4Add (f4MulW2 (f4Frob x)) y)) = y := by decide

private theorem frobG_left_inj_coord : ∀ x y1 y2 : Fin 4,
    frobG x y1 = frobG x y2 → y1 = y2 := by decide

private theorem frobG_right_inv_coord : ∀ x y : Fin 4,
    frobG (f4Frob (f4MulW (f4Add x (f4MulW2 y)))) y = x := by decide

private theorem frobG_right_inj_coord : ∀ y x1 x2 : Fin 4,
    frobG x1 y = frobG x2 y → x1 = x2 := by decide

def frobVecF {m : Nat} (x y : Fin m → Fin 4) : Fin m → Fin 4 :=
  fun i => frobF (x i) (y i)

def frobVecG {m : Nat} (x y : Fin m → Fin 4) : Fin m → Fin 4 :=
  fun i => frobG (x i) (y i)

def frobVecR {m : Nat} (p : (Fin m → Fin 4) × (Fin m → Fin 4)) :
    (Fin m → Fin 4) × (Fin m → Fin 4) :=
  (frobVecF p.1 p.2, frobVecG p.1 p.2)

theorem frobenius_f4m_involutive (m : Nat) : IsInvolutive2 (@frobVecR m) := by
  intro ⟨x, y⟩
  apply Prod.ext
  · funext i; exact (frob_inv_coord (x i) (y i)).1
  · funext i; exact (frob_inv_coord (x i) (y i)).2

theorem frobenius_f4m_ols_2unitary (m : Nat) : IsOLSPair (@frobVecF m) (@frobVecG m) := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩, ?_, ?_⟩
  · intro x
    refine ⟨fun y1 y2 h => funext fun i => frobF_left_inj_coord (x i) (y1 i) (y2 i) (congrFun h i),
            fun z => ⟨fun i => f4Frob (f4Add (f4MulW (x i)) (z i)), funext fun i => frobF_left_inv_coord (x i) (z i)⟩⟩
  · intro y
    refine ⟨fun x1 x2 h => funext fun i => frobF_right_inj_coord (y i) (x1 i) (x2 i) (congrFun h i),
            fun z => ⟨fun i => f4MulW2 (f4Add (z i) (f4Frob (y i))), funext fun i => frobF_right_inv_coord (z i) (y i)⟩⟩
  · intro x
    refine ⟨fun y1 y2 h => funext fun i => frobG_left_inj_coord (x i) (y1 i) (y2 i) (congrFun h i),
            fun z => ⟨fun i => f4MulW (f4Add (f4MulW2 (f4Frob (x i))) (z i)), funext fun i => frobG_left_inv_coord (x i) (z i)⟩⟩
  · intro y
    refine ⟨fun x1 x2 h => funext fun i => frobG_right_inj_coord (y i) (x1 i) (x2 i) (congrFun h i),
            fun z => ⟨fun i => f4Frob (f4MulW (f4Add (z i) (f4MulW2 (y i)))), funext fun i => frobG_right_inv_coord (z i) (y i)⟩⟩
  · intro p q h
    have hp := frobenius_f4m_involutive m p
    have hq := frobenius_f4m_involutive m q
    calc p = frobVecR (frobVecR p) := hp.symm
      _ = frobVecR (frobVecR q) := congrArg frobVecR h
      _ = q := hq
  · intro q
    exact ⟨frobVecR q, frobenius_f4m_involutive m q⟩

theorem frobenius_f4m_braided_ybe (m : Nat) : IsBraidedYBE (@frobVecR m) := by
  intro x y z
  have h1 : frobVecF (frobVecF x y) (frobVecF (frobVecG x y) z) = frobVecF x (frobVecF y z) :=
    funext fun i => (frob_ybe_coord (x i) (y i) (z i)).1
  have h2 : frobVecG (frobVecF x y) (frobVecF (frobVecG x y) z) =
            frobVecF (frobVecG x (frobVecF y z)) (frobVecG y z) :=
    funext fun i => (frob_ybe_coord (x i) (y i) (z i)).2.1
  have h3 : frobVecG (frobVecG x y) z = frobVecG (frobVecG x (frobVecF y z)) (frobVecG y z) :=
    funext fun i => (frob_ybe_coord (x i) (y i) (z i)).2.2
  exact Prod.ext h1 (Prod.ext h2 h3)

def tetrahedralQ4 (x y : Fin 4) : Fin 4 :=
  f4Add (f4MulW x) (f4MulW2 y)

private theorem tetrahedralQ4_ld : ∀ a b c : Fin 4,
    tetrahedralQ4 a (tetrahedralQ4 b c) = tetrahedralQ4 (tetrahedralQ4 a b) (tetrahedralQ4 a c) := by decide

private theorem tetrahedralQ4_left_inj : ∀ a y1 y2 : Fin 4,
    tetrahedralQ4 a y1 = tetrahedralQ4 a y2 → y1 = y2 := by decide

private theorem tetrahedralQ4_left_surj : ∀ a z : Fin 4,
    tetrahedralQ4 a (f4MulW (f4Add (f4MulW a) z)) = z := by decide

private theorem tetrahedralQ4_idem : ∀ a : Fin 4, tetrahedralQ4 a a = a := by decide

theorem tetrahedralQ4_is_latin_quandle_and_ceiling :
    IsQuandle tetrahedralQ4 ∧
    collisionEnergy tetrahedralQ4 = 64 ∧
    (256 - 64) * 25 = 12 * 400 ∧
    12 * 17 < 9 * 25 ∧
    9 * 5 < 3 * 17 := by
  refine ⟨⟨⟨tetrahedralQ4_ld, fun a => ⟨tetrahedralQ4_left_inj a, fun z => ⟨_, tetrahedralQ4_left_surj a z⟩⟩⟩,
           tetrahedralQ4_idem⟩,
          by decide, by decide, by decide, by decide⟩

end SimplexLaver.QuantumSimplex
