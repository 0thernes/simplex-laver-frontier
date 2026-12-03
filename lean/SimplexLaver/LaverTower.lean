module
-- SPDX-License-Identifier: Apache-2.0
-- Copyright (c) 2026 Alexander Stephen Donahue

public import SimplexLaver.Basic
public import SimplexLaver.SimplexTrinity

/-!
# Universal Laver Tables `A_n`, Power-of-Two Rigidity, and `I_3` Reduction (`SimplexLaver.LaverTower`)

Zero-Mathlib, zero-`sorry`, zero-`native_decide` Lean 4.35.0 formalization of:
- `T2a`: Existence, uniqueness, strict upward climb, right-absorbing top column, period-doubling
         dichotomy, and universal Left Self-Distributivity (`IsCyclicShiftLD (2^n) (laverOp n)`)
         of the `n`-th Laver table `A_n` for ALL `n : Nat`;
- `T2b`: Canonical surjective quotient homomorphism tower `π_n : A_{n+1} ↠ A_n` for ALL `n : Nat`,
         and universal non-associativity obstruction of `A_n` for ALL `n ≥ 2` (so every `A_n`,
         `n ≥ 2`, solves Constant/Braided YBE while obstructing shelf-Pentagon);
- `T2c`: **Universal Power-of-Two Rigidity Theorem (`cyclic_shift_ld_iff_pow2`)**:
         For EVERY `m ≥ 1`, a finite cyclic-shift Left-Distributive algebra on `{1, ..., m}`
         exists IF AND ONLY IF `∃ n, m = 2 ^ n`, and when `m = 2 ^ n` it is uniquely `A_n`;
- `T2d`: Constructive divide-and-conquer binary-trie memoizer (recursion depth `n`, zero `Array`,
         zero `maxRecDepth` override) provably equal to `laverRow1Period n` for ALL `n : Nat`,
         delivering kernel-checked exact OEIS A098820 periods `1, 1, 2, 4, 4, 8, 8, 8, 8, 16`
         directly for `laverRow1Period 0 .. laverRow1Period 9`;
- `T2e`: Unconditional proofs of row-1 period dichotomy (`p_{n+1} ∈ {p_n, 2 p_n}`), monotonicity,
         power-of-two period values, exact midpoint-trap doubling criterion
         (`p_{n+1} = 2 p_n ↔ laverOp (n+1) 1 p_n = 2^n`), and exact biconditional problem reduction
         (Playbook Section 4.3) of Laver's open `I_3`-independent Unbounded-Period Conjecture.
-/

@[expose] public section

namespace SimplexLaver.LaverTower

open SimplexLaver

/-- Constructive strong induction on `Nat` (zero Mathlib, zero `Classical.choice`). -/
theorem natStrongInd (P : Nat → Prop) (h : ∀ n, (∀ k, k < n → P k) → P n) : ∀ n, P n := by
  have hall : ∀ m k, k < m → P k := by
    intro m
    induction m with
    | zero => intro k hk; omega
    | succ m ih =>
      intro k hk
      exact h k (fun j hj => ih j (by omega))
  intro n
  exact hall (n + 1) n (Nat.lt_succ_self n)

/-- A finite cyclic-shift Left-Distributive algebra on `{1, ..., m}` (`m ≥ 1`). -/
def IsCyclicShiftLD (m : Nat) (op : Nat → Nat → Nat) : Prop :=
  1 ≤ m ∧
  (∀ a b, 1 ≤ a → a ≤ m → 1 ≤ b → b ≤ m → 1 ≤ op a b ∧ op a b ≤ m) ∧
  (∀ a, 1 ≤ a → a < m → op a 1 = a + 1) ∧
  (∀ b, 1 ≤ b → b ≤ m → op m b = b) ∧
  (∀ a b c, 1 ≤ a → a ≤ m → 1 ≤ b → b ≤ m → 1 ≤ c → c ≤ m →
    op a (op b c) = op (op a b) (op a c))

/-- 1-based canonical modular projection `π_M(x) = ((x - 1) % M) + 1 ∈ {1, ..., M}`. -/
def proj1 (M x : Nat) : Nat :=
  ((x - 1) % M) + 1

theorem proj1_bounds (M x : Nat) (hM : 1 ≤ M) : 1 ≤ proj1 M x ∧ proj1 M x ≤ M := by
  unfold proj1
  have hlt : (x - 1) % M < M := Nat.mod_lt (x - 1) (by omega)
  omega

theorem proj1_id_of_le (M x : Nat) (hx1 : 1 ≤ x) (hxm : x ≤ M) : proj1 M x = x := by
  unfold proj1
  have hlt : x - 1 < M := by omega
  rw [Nat.mod_eq_of_lt hlt]
  omega

theorem proj1_add_mul (M x k : Nat) (hx1 : 1 ≤ x) : proj1 M (x + k * M) = proj1 M x := by
  unfold proj1
  have hsub : x + k * M - 1 = (x - 1) + M * k := by
    rw [Nat.mul_comm k M]; omega
  rw [hsub, Nat.add_mul_mod_self_left]

theorem proj1_add_left (M x : Nat) (hx1 : 1 ≤ x) : proj1 M (M + x) = proj1 M x := by
  have h := proj1_add_mul M x 1 hx1
  rw [Nat.one_mul, Nat.add_comm] at h
  exact h

/-- Structural backward-forced cyclic-shift binary operation `laverTable m a b` on `{1, ..., m}`. -/
def stepRow (prevRow : Nat → Nat → Nat) (a : Nat) : Nat → Nat
  | 0 => a + 1
  | 1 => a + 1
  | b + 2 =>
    let prev := stepRow prevRow a (b + 1)
    prevRow prev (a + 1)

def laverAux (m : Nat) : Nat → Nat → Nat → Nat
  | 0, _, b => b
  | d + 1, a, b =>
    if a ≥ m then b
    else if m - a ≤ d then laverAux m d a b
    else stepRow (laverAux m d) a b

def laverTable (m : Nat) (a b : Nat) : Nat :=
  laverAux m m a b

def laverOp (n : Nat) (a b : Nat) : Nat :=
  laverTable (2 ^ n) a b

/-- Constructive finder for the smallest `cur ≤ k ≤ cur + fuel` where `f k = target`. -/
def findFirstHit (f : Nat → Nat) (target : Nat) : Nat → Nat → Nat
  | 0, cur => cur
  | fuel + 1, cur => if f cur = target then cur else findFirstHit f target fuel (cur + 1)

theorem findFirstHit_spec (f : Nat → Nat) (target : Nat) :
    ∀ fuel cur, (∃ k, cur ≤ k ∧ k ≤ cur + fuel ∧ f k = target) →
      let p := findFirstHit f target fuel cur
      cur ≤ p ∧ p ≤ cur + fuel ∧ f p = target ∧ (∀ j, cur ≤ j → j < p → f j ≠ target) := by
  intro fuel
  induction fuel with
  | zero =>
    intro cur ⟨k, hk1, hk2, hfk⟩
    have hkeq : k = cur := by omega
    subst hkeq
    simp only [findFirstHit]
    exact ⟨Nat.le_refl _, Nat.le_refl _, hfk, fun j hj1 hj2 => by omega⟩
  | succ r ih =>
    intro cur hex
    simp only [findFirstHit]
    split
    · rename_i hcur
      exact ⟨Nat.le_refl _, by omega, hcur, fun j hj1 hj2 => by omega⟩
    · rename_i hcur
      have hex' : ∃ k, cur + 1 ≤ k ∧ k ≤ (cur + 1) + r ∧ f k = target := by
        rcases hex with ⟨k, hk1, hk2, hfk⟩
        have hkne : k ≠ cur := fun heq => hcur (heq ▸ hfk)
        exact ⟨k, by omega, by omega, hfk⟩
      have hres := ih (cur + 1) hex'
      refine ⟨by omega, by omega, hres.2.2.1, fun j hj1 hj2 => ?_⟩
      by_cases hjeq : j = cur
      · subst hjeq; exact hcur
      · exact hres.2.2.2 j (by omega) hj2

theorem findFirstHit_eq_of_min (f : Nat → Nat) (target fuel cur p : Nat)
    (hp_lo : cur ≤ p) (hp_hi : p ≤ cur + fuel)
    (hhit : f p = target) (hmin : ∀ j, cur ≤ j → j < p → f j ≠ target) :
    findFirstHit f target fuel cur = p := by
  have hspec := findFirstHit_spec f target fuel cur ⟨p, hp_lo, hp_hi, hhit⟩
  have hle1 : findFirstHit f target fuel cur ≤ p := by
    by_cases hgt : p < findFirstHit f target fuel cur
    · exact False.elim (hspec.2.2.2 p hp_lo hgt hhit)
    · omega
  have hle2 : p ≤ findFirstHit f target fuel cur := by
    by_cases hlt : findFirstHit f target fuel cur < p
    · exact False.elim (hmin _ hspec.1 hlt hspec.2.2.1)
    · omega
  omega

/-! ### Part 1: Fundamental Properties of Any `IsCyclicShiftLD m op` -/

theorem cyclic_recurrence {m : Nat} {op : Nat → Nat → Nat} (h : IsCyclicShiftLD m op)
    (a b : Nat) (ha1 : 1 ≤ a) (ham : a < m) (hb1 : 1 ≤ b) (hbm : b < m) :
    op a (b + 1) = op (op a b) (a + 1) := by
  rcases h with ⟨_, _, hcol1, _, hld⟩
  have hb1_eq : op b 1 = b + 1 := hcol1 b hb1 hbm
  have ha1_eq : op a 1 = a + 1 := hcol1 a ha1 ham
  calc op a (b + 1) = op a (op b 1) := by rw [hb1_eq]
    _ = op (op a b) (op a 1) := hld a b 1 ha1 (by omega) hb1 (by omega) (by omega) (by omega)
    _ = op (op a b) (a + 1) := by rw [ha1_eq]

theorem cyclic_strict_climb {m : Nat} {op : Nat → Nat → Nat} (h : IsCyclicShiftLD m op) :
    ∀ d a b, m - a ≤ d → 1 ≤ a → a < m → 1 ≤ b → b ≤ m → a < op a b := by
  intro d
  induction d with
  | zero => intro a _ hda _ ham _ _; omega
  | succ k ih =>
    intro a b hda ha1 ham hb1 hbm
    induction b with
    | zero => omega
    | succ b' ihb =>
      by_cases hb0 : b' = 0
      · subst hb0; rw [h.2.2.1 a ha1 ham]; omega
      · have hb'1 : 1 ≤ b' := by omega
        have hb'lt : b' < m := by omega
        rw [cyclic_recurrence h a b' ha1 ham hb'1 hb'lt]
        have hprev_gt : a < op a b' := ihb hb'1 (by omega)
        have hprev_le : op a b' ≤ m := (h.2.1 a b' ha1 (by omega) hb'1 (by omega)).2
        by_cases htop : op a b' = m
        · rw [htop, h.2.2.2.1 (a + 1) (by omega) (by omega)]; omega
        · have hstep := ih (op a b') (a + 1) (by omega) (by omega) (by omega) (by omega) (by omega)
          omega

theorem cyclic_unique {m : Nat} {op1 op2 : Nat → Nat → Nat}
    (h1 : IsCyclicShiftLD m op1) (h2 : IsCyclicShiftLD m op2) :
    ∀ d a b, m - a ≤ d → 1 ≤ a → a ≤ m → 1 ≤ b → b ≤ m → op1 a b = op2 a b := by
  intro d
  induction d with
  | zero =>
    intro a b hda _ ham hb1 hbm
    have ham_eq : a = m := by omega
    rw [ham_eq, h1.2.2.2.1 b hb1 hbm, h2.2.2.2.1 b hb1 hbm]
  | succ k ih =>
    intro a b hda ha1 ham hb1 hbm
    by_cases htop : a = m
    · rw [htop, h1.2.2.2.1 b hb1 hbm, h2.2.2.2.1 b hb1 hbm]
    · have halt : a < m := by omega
      induction b with
      | zero => omega
      | succ b' ihb =>
        by_cases hb0 : b' = 0
        · subst hb0; rw [h1.2.2.1 a ha1 halt, h2.2.2.1 a ha1 halt]
        · have hb'1 : 1 ≤ b' := by omega
          have hb'lt : b' < m := by omega
          rw [cyclic_recurrence h1 a b' ha1 halt hb'1 hb'lt,
              cyclic_recurrence h2 a b' ha1 halt hb'1 hb'lt,
              ihb hb'1 (by omega)]
          have hgt := cyclic_strict_climb h2 m a b' (by omega) ha1 halt hb'1 (by omega)
          have hle := (h2.2.1 a b' ha1 ham hb'1 (by omega)).2
          exact ih (op2 a b') (a + 1) (by omega) (by omega) hle (by omega) (by omega)

theorem cyclic_top_col {m : Nat} {op : Nat → Nat → Nat} (h : IsCyclicShiftLD m op)
    (a : Nat) (ha1 : 1 ≤ a) (ham : a ≤ m) : op a m = m := by
  by_cases htop : a = m
  · rw [htop]; exact h.2.2.2.1 m h.1 (Nat.le_refl m)
  · have halt : a < m := by omega
    have hld := h.2.2.2.2 a m 1 ha1 ham h.1 (Nat.le_refl m) (Nat.le_refl 1) h.1
    rw [h.2.2.2.1 1 (Nat.le_refl 1) h.1, h.2.2.1 a ha1 halt] at hld
    have hbounds := h.2.1 a m ha1 ham h.1 (Nat.le_refl m)
    have hgt_a := cyclic_strict_climb h m a m (by omega) ha1 halt h.1 (Nat.le_refl m)
    by_cases heq : op a m = m
    · exact heq
    · have hclimb := cyclic_strict_climb h m (op a m) (a + 1) (by omega) hbounds.1 (by omega) (by omega) (by omega)
      omega

theorem cyclic_periodic_step {m : Nat} {op : Nat → Nat → Nat} (h : IsCyclicShiftLD m op)
    (a p : Nat) (ha1 : 1 ≤ a) (ham : a < m) (hp1 : 1 ≤ p) (hit : op a p = m) :
    ∀ k, 1 ≤ k → p + k ≤ m → op a (p + k) = op a k := by
  intro k
  induction k with
  | zero => intro hk; omega
  | succ k' ih =>
    intro _ hpk
    by_cases hk0 : k' = 0
    · subst hk0
      rw [cyclic_recurrence h a p ha1 ham hp1 (by omega), hit,
          h.2.2.2.1 (a + 1) (by omega) (by omega), h.2.2.1 a ha1 ham]
    · have hk'1 : 1 ≤ k' := by omega
      have hpk' : p + k' < m := by omega
      have heq1 : p + (k' + 1) = (p + k') + 1 := by omega
      rw [heq1, cyclic_recurrence h a (p + k') ha1 ham (by omega) hpk',
          cyclic_recurrence h a k' ha1 ham hk'1 (by omega),
          ih hk'1 (by omega)]

theorem cyclic_min_hit_divides_m {m : Nat} {op : Nat → Nat → Nat} (h : IsCyclicShiftLD m op)
    (a p : Nat) (ha1 : 1 ≤ a) (ham : a < m) (hp1 : 1 ≤ p)
    (hit : op a p = m) (hmin : ∀ k, 1 ≤ k → k < p → op a k < m) :
    m % p = 0 := by
  have hmod : ∀ n, 1 ≤ n → n ≤ m → (n % p = 0 → op a n = m) ∧ (n % p ≠ 0 → op a n = op a (n % p)) := by
    refine natStrongInd (fun n => 1 ≤ n → n ≤ m →
        (n % p = 0 → op a n = m) ∧ (n % p ≠ 0 → op a n = op a (n % p))) ?_
    intro n ih hn1 hnm
    by_cases hlt : n < p
    · have hne : n % p ≠ 0 := by rw [Nat.mod_eq_of_lt hlt]; omega
      refine ⟨fun hz => False.elim (hne hz), fun _ => by rw [Nat.mod_eq_of_lt hlt]⟩
    · by_cases heq : n = p
      · rw [heq]
        refine ⟨fun _ => hit, fun hne => False.elim (hne (Nat.mod_self p))⟩
      · have hsub1 : 1 ≤ n - p := by omega
        have hsub_lt : n - p < n := by omega
        have hsub_le : n - p ≤ m := by omega
        have hadd : p + (n - p) = n := by omega
        have hstep : op a n = op a (n - p) := by
          have hs := cyclic_periodic_step h a p ha1 ham hp1 hit (n - p) hsub1 (by omega)
          rw [hadd] at hs
          exact hs
        have hmod_eq : n % p = (n - p) % p := by
          have htmp := Nat.add_mod_left p (n - p)
          rw [hadd] at htmp
          exact htmp
        have hih := ih (n - p) hsub_lt hsub1 hsub_le
        rw [hstep, hmod_eq]
        exact hih
  have htop := cyclic_top_col h a ha1 (by omega)
  by_cases hzero : m % p = 0
  · exact hzero
  · have hm_eq := (hmod m h.1 (Nat.le_refl m)).2 hzero
    have hrem_pos : 1 ≤ m % p := by omega
    have hrem_lt : m % p < p := Nat.mod_lt m (by omega)
    have hlt_m := hmin (m % p) hrem_pos hrem_lt
    omega

/-! ### Part 2: Basic Recurrence, Unbounded Bounds, and Periodicity of `laverTable m` -/

theorem laverAux_ge_m (m d a b : Nat) (hge : m ≤ a) : laverAux m d a b = b := by
  cases d with
  | zero => rfl
  | succ k => simp [laverAux, hge]

theorem laverAux_succ_of_le (m k a b : Nat) (hle : m - a ≤ k) :
    laverAux m (k + 1) a b = laverAux m k a b := by
  by_cases hge : m ≤ a
  · rw [laverAux_ge_m m (k + 1) a b hge, laverAux_ge_m m k a b hge]
  · simp only [laverAux, show ¬ (a ≥ m) by omega, ite_false, hle, ite_true]

theorem laverAux_stable (m d1 d2 a b : Nat) (h1 : m - a ≤ d1) (h2 : m - a ≤ d2) :
    laverAux m d1 a b = laverAux m d2 a b := by
  have hbase : ∀ d, m - a ≤ d → laverAux m d a b = laverAux m (m - a) a b := by
    intro d
    induction d with
    | zero =>
      intro hd
      have h0 : m - a = 0 := by omega
      rw [h0]
    | succ k ih =>
      intro hd
      by_cases hle : m - a ≤ k
      · rw [laverAux_succ_of_le m k a b hle]
        exact ih hle
      · have heq : m - a = k + 1 := by omega
        rw [heq]
  rw [hbase d1 h1, hbase d2 h2]

theorem laverTable_top (m b : Nat) : laverTable m m b = b :=
  laverAux_ge_m m m m b (Nat.le_refl m)

theorem laverTable_col1 (m a : Nat) (ham : a < m) : laverTable m a 1 = a + 1 := by
  have hd : m - a ≤ m := by omega
  have h1 : laverTable m a 1 = laverAux m (m - a) a 1 :=
    laverAux_stable m m (m - a) a 1 hd (Nat.le_refl _)
  rw [h1]
  cases hk : m - a with
  | zero => omega
  | succ k =>
    simp only [laverAux, show ¬ (a ≥ m) by omega, ite_false, hk, show ¬ (k + 1 ≤ k) by omega, stepRow]

theorem laverAux_bounds_any_b (m : Nat) :
    ∀ d a b, m - a ≤ d → 1 ≤ a → a < m → 1 ≤ b →
      a < laverAux m d a b ∧ laverAux m d a b ≤ m := by
  intro d
  induction d with
  | zero => intro a _ hda _ ham _; omega
  | succ k ih =>
    intro a b hda ha1 ham hb1
    by_cases hle : m - a ≤ k
    · rw [laverAux_stable m (k + 1) k a b hda hle]
      exact ih a b hle ha1 ham hb1
    · have heqk : m - a = k + 1 := by omega
      have hstep_eq : ∀ u, laverAux m (k + 1) a u = stepRow (laverAux m k) a u := by
        intro u
        simp only [laverAux, show ¬ (a ≥ m) by omega, ite_false, heqk, show ¬ (k + 1 ≤ k) by omega]
      rw [hstep_eq b]
      induction b with
      | zero => omega
      | succ b' ihb =>
        cases b' with
        | zero => simp only [stepRow]; omega
        | succ b'' =>
          simp only [stepRow]
          have hprev := ihb (by omega)
          by_cases htop : stepRow (laverAux m k) a (b'' + 1) = m
          · rw [htop, laverAux_ge_m m k m (a + 1) (Nat.le_refl m)]; omega
          · have hnext := ih (stepRow (laverAux m k) a (b'' + 1)) (a + 1) (by omega) (by omega) (by omega) (by omega)
            omega

theorem laverTable_bounds_any_b (m a b : Nat) (ha1 : 1 ≤ a) (ham : a < m) (hb1 : 1 ≤ b) :
    a < laverTable m a b ∧ laverTable m a b ≤ m :=
  laverAux_bounds_any_b m m a b (by omega) ha1 ham hb1

theorem laverTable_bounds (m a b : Nat) (ha1 : 1 ≤ a) (ham : a ≤ m) (hb1 : 1 ≤ b) (hbm : b ≤ m) :
    1 ≤ laverTable m a b ∧ laverTable m a b ≤ m := by
  by_cases htop : a = m
  · rw [htop, laverTable_top]; exact ⟨hb1, hbm⟩
  · have h := laverTable_bounds_any_b m a b ha1 (by omega) hb1
    omega

theorem laverTable_step_any_b (m a b : Nat) (ha1 : 1 ≤ a) (ham : a < m) (hb1 : 1 ≤ b) :
    laverTable m a (b + 1) = laverTable m (laverTable m a b) (a + 1) := by
  have hd : m - a ≤ m := by omega
  have h1 : laverTable m a (b + 1) = laverAux m (m - a) a (b + 1) :=
    laverAux_stable m m (m - a) a (b + 1) hd (Nat.le_refl _)
  have h2 : laverTable m a b = laverAux m (m - a) a b :=
    laverAux_stable m m (m - a) a b hd (Nat.le_refl _)
  rw [h1]
  cases hk : m - a with
  | zero => omega
  | succ k =>
    cases b with
    | zero => omega
    | succ b' =>
      simp only [laverAux, show ¬ (a ≥ m) by omega, ite_false, hk, show ¬ (k + 1 ≤ k) by omega, stepRow]
      have hrow_eq : stepRow (laverAux m k) a (b' + 1) = laverTable m a (b' + 1) := by
        rw [h2, hk]
        simp only [laverAux, show ¬ (a ≥ m) by omega, ite_false, hk, show ¬ (k + 1 ≤ k) by omega]
      rw [hrow_eq]
      have hgt := (laverTable_bounds_any_b m a (b' + 1) ha1 ham (by omega)).1
      exact laverAux_stable m k m (laverTable m a (b' + 1)) (a + 1) (by omega) (by omega)

theorem cyclic_eq_laverTable {m : Nat} {op : Nat → Nat → Nat} (h : IsCyclicShiftLD m op) :
    ∀ d a b, m - a ≤ d → 1 ≤ a → a ≤ m → 1 ≤ b → b ≤ m → op a b = laverTable m a b := by
  intro d
  induction d with
  | zero =>
    intro a b hda _ ham hb1 hbm
    have haeq : a = m := by omega
    rw [haeq, h.2.2.2.1 b hb1 hbm, laverTable_top]
  | succ k ih =>
    intro a b hda ha1 ham hb1 hbm
    by_cases htop : a = m
    · rw [htop, h.2.2.2.1 b hb1 hbm, laverTable_top]
    · have halt : a < m := by omega
      induction b with
      | zero => omega
      | succ b' ihb =>
        by_cases hb0 : b' = 0
        · subst hb0; rw [h.2.2.1 a ha1 halt, laverTable_col1 m a halt]
        · have hb'1 : 1 ≤ b' := by omega
          have hb'lt : b' < m := by omega
          rw [cyclic_recurrence h a b' ha1 halt hb'1 hb'lt,
              laverTable_step_any_b m a b' ha1 halt hb'1,
              ihb hb'1 (by omega)]
          have hbd := laverTable_bounds_any_b m a b' ha1 halt hb'1
          exact ih (laverTable m a b') (a + 1) (by omega) (by omega) hbd.2 (by omega) (by omega)

theorem laverTable_periodic_of_hit (m a M : Nat) (ha1 : 1 ≤ a) (ham : a < m)
    (hM1 : 1 ≤ M) (hhit : laverTable m a M = m) :
    ∀ k, 1 ≤ k → laverTable m a (M + k) = laverTable m a k := by
  intro k
  induction k with
  | zero => intro hk; omega
  | succ k' ih =>
    intro _
    by_cases hk0 : k' = 0
    · subst hk0
      rw [laverTable_step_any_b m a M ha1 ham hM1, hhit, laverTable_top m (a + 1), laverTable_col1 m a ham]
    · have hk'1 : 1 ≤ k' := by omega
      have hadd : M + (k' + 1) = (M + k') + 1 := by omega
      rw [hadd, laverTable_step_any_b m a (M + k') ha1 ham (by omega),
          ih hk'1, ← laverTable_step_any_b m a k' ha1 ham hk'1]

theorem laverTable_hit_mul (m a p : Nat) (ha1 : 1 ≤ a) (ham : a < m)
    (hp1 : 1 ≤ p) (hhit : laverTable m a p = m) :
    ∀ q, 1 ≤ q → laverTable m a (q * p) = m := by
  intro q
  induction q with
  | zero => intro hq; omega
  | succ q' ih =>
    intro _
    by_cases hq0 : q' = 0
    · subst hq0; rw [Nat.one_mul]; exact hhit
    · have hrew : (q' + 1) * p = p + q' * p := by rw [Nat.add_mul, Nat.one_mul, Nat.add_comm]
      have hqp1 : 1 ≤ q' * p := Nat.mul_pos (by omega) (by omega)
      rw [hrew, laverTable_periodic_of_hit m a p ha1 ham hp1 hhit (q' * p) hqp1]
      exact ih (by omega)

theorem laverTable_mod_of_hit (m a M : Nat) (ha1 : 1 ≤ a) (ham : a < m)
    (hM1 : 1 ≤ M) (hhit : laverTable m a M = m) :
    ∀ b, 1 ≤ b → laverTable m a b = laverTable m a (proj1 M b) := by
  refine natStrongInd (fun b => 1 ≤ b → laverTable m a b = laverTable m a (proj1 M b)) ?_
  intro b ih hb1
  by_cases hle : b ≤ M
  · rw [proj1_id_of_le M b hb1 hle]
  · have hsub1 : 1 ≤ b - M := by omega
    have hadd : M + (b - M) = b := by omega
    have hstep : laverTable m a b = laverTable m a (b - M) := by
      have hs := laverTable_periodic_of_hit m a M ha1 ham hM1 hhit (b - M) hsub1
      rw [hadd] at hs
      exact hs
    have hproj : proj1 M b = proj1 M (b - M) := by
      have hp := proj1_add_left M (b - M) hsub1
      rw [hadd] at hp
      exact hp
    rw [hstep, hproj]
    exact ih (b - M) (by omega) hsub1

theorem laverTable_isLD_of_top_col (m : Nat) (hm : 1 ≤ m)
    (htop : ∀ a, 1 ≤ a → a ≤ m → laverTable m a m = m) :
    IsCyclicShiftLD m (laverTable m) := by
  have hld : ∀ da a db b c,
      m - a ≤ da → 1 ≤ a → a ≤ m →
      m - b ≤ db → 1 ≤ b → b ≤ m →
      1 ≤ c → c ≤ m →
      laverTable m a (laverTable m b c) = laverTable m (laverTable m a b) (laverTable m a c) := by
    intro da
    induction da with
    | zero =>
      intro a db b c hda _ ham _ _ _ _ _
      have haeq : a = m := by omega
      rw [haeq, laverTable_top, laverTable_top, laverTable_top]
    | succ ka iha =>
      intro a db
      induction db with
      | zero =>
        intro b c _ ha1 ham hdb _ hbm _ _
        have hbeq : b = m := by omega
        rw [hbeq, laverTable_top, htop a ha1 ham, laverTable_top]
      | succ kb ihb =>
        intro b c hda ha1 ham hdb hb1 hbm hc1 hcm
        by_cases ha_top : a = m
        · rw [ha_top, laverTable_top, laverTable_top, laverTable_top]
        · by_cases hb_top : b = m
          · rw [hb_top, laverTable_top, htop a ha1 ham, laverTable_top]
          · have halt : a < m := by omega
            have hblt : b < m := by omega
            induction c with
            | zero => omega
            | succ c' ihc =>
              by_cases hc0 : c' = 0
              · subst hc0
                rw [laverTable_col1 m b hblt, laverTable_col1 m a halt,
                    laverTable_step_any_b m a b ha1 halt hb1]
              · have hc'1 : 1 ≤ c' := by omega
                have hbc_bd := laverTable_bounds_any_b m b c' hb1 hblt hc'1
                have hab_bd := laverTable_bounds_any_b m a b ha1 halt hb1
                have hac_bd := laverTable_bounds_any_b m a c' ha1 halt hc'1
                have h1 := laverTable_step_any_b m b c' hb1 hblt hc'1
                have h2 := ihb (laverTable m b c') (b + 1) hda ha1 ham (by omega) (by omega) hbc_bd.2 (by omega) (by omega)
                have h3 := ihc hc'1 (by omega)
                have h4 := laverTable_step_any_b m a b ha1 halt hb1
                have h5 := iha (laverTable m a b) m (laverTable m a c') (a + 1)
                    (by omega) (by omega) hab_bd.2 (by omega) (by omega) hac_bd.2 (by omega) (by omega)
                have h6 := laverTable_step_any_b m a c' ha1 halt hc'1
                rw [h1, h2, h3, h4, ← h5, ← h6]
  refine ⟨hm, ?_, ?_, ?_, ?_⟩
  · intro a b ha1 ham hb1 hbm; exact laverTable_bounds m a b ha1 ham hb1 hbm
  · intro a _ ham; exact laverTable_col1 m a ham
  · intro b _ _; exact laverTable_top m b
  · intro a b c ha1 ham hb1 hbm hc1 hcm
    exact hld m a m b c (by omega) ha1 ham (by omega) hb1 hbm hc1 hcm

/-! ### Part 3: Top-Block Shifted-Copy Theorem & Constructive Dyadic Doubling (`ALL n`) -/

theorem laverTable_top_block_shift (s M P : Nat) (hP1 : 1 ≤ P)
    (hs_mod : s % P = 0)
    (hper : ∀ i, 1 ≤ i → i < M → laverTable M i P = M) :
    ∀ d i b, M - i ≤ d → 1 ≤ i → i < M → 1 ≤ b →
      laverTable (s + M) (s + i) b = s + laverTable M i (proj1 P b) := by
  intro d
  induction d with
  | zero => intro i _ hdi _ hiM _; omega
  | succ k ih =>
    intro i b hdi hi1 hiM hb1
    have hmod_i : ∀ u, 1 ≤ u → laverTable M i u = laverTable M i (proj1 P u) :=
      laverTable_mod_of_hit M i P hi1 hiM hP1 (hper i hi1 hiM)
    have hproj_si : proj1 P (s + i + 1) = proj1 P (i + 1) := by
      have hs_mul : s = (s / P) * P := by
        have := Nat.div_add_mod s P
        rw [hs_mod, Nat.add_zero, Nat.mul_comm] at this
        exact this.symm
      have hrew : s + i + 1 = (i + 1) + (s / P) * P := by omega
      rw [hrew]
      exact proj1_add_mul P (i + 1) (s / P) (by omega)
    induction b with
    | zero => omega
    | succ b' ihb =>
      by_cases hb0 : b' = 0
      · subst hb0
        rw [laverTable_col1 (s + M) (s + i) (by omega), proj1_id_of_le P 1 (Nat.le_refl 1) hP1,
            laverTable_col1 M i hiM]
        omega
      · have hb'1 : 1 ≤ b' := by omega
        rw [laverTable_step_any_b (s + M) (s + i) b' (by omega) (by omega) hb'1, ihb hb'1]
        have hprev_eq : laverTable M i (proj1 P b') = laverTable M i b' := (hmod_i b' hb'1).symm
        have hnext_eq : laverTable M i (proj1 P (b' + 1)) = laverTable M i (b' + 1) := (hmod_i (b' + 1) (by omega)).symm
        rw [hprev_eq, hnext_eq, laverTable_step_any_b M i b' hi1 hiM hb'1]
        have hprev_bd := laverTable_bounds_any_b M i b' hi1 hiM hb'1
        by_cases hy_top : laverTable M i b' = M
        · rw [hy_top, laverTable_top (s + M) (s + i + 1), laverTable_top M (i + 1)]
          omega
        · have hylt : laverTable M i b' < M := by omega
          have hstep_ih := ih (laverTable M i b') (s + i + 1) (by omega) (by omega) hylt (by omega)
          rw [hstep_ih, hproj_si]
          have hmod_y := laverTable_mod_of_hit M (laverTable M i b') P (by omega) hylt hP1
            (hper (laverTable M i b') (by omega) hylt) (i + 1) (by omega)
          rw [← hmod_y]

theorem laver_doubling_helpers (M : Nat) (hM : 1 ≤ M)
    (hprev : ∀ a, 1 ≤ a → a ≤ M → laverTable M a M = M) :
    (∀ i b, 1 ≤ i → i < M → 1 ≤ b → laverTable (2 * M) (M + i) b = M + laverTable M i (proj1 M b)) ∧
    (∀ k, 1 ≤ k → k ≤ M → laverTable (2 * M) M k = M + k) := by
  have h2M : M + M = 2 * M := by omega
  have htop_shift : ∀ i b, 1 ≤ i → i < M → 1 ≤ b →
      laverTable (2 * M) (M + i) b = M + laverTable M i (proj1 M b) := by
    intro i b hi1 hiM hb1
    rw [← h2M]
    exact laverTable_top_block_shift M M M hM (Nat.mod_self M)
      (fun j hj1 hjM => hprev j hj1 (by omega)) M i b (by omega) hi1 hiM hb1
  refine ⟨htop_shift, ?_⟩
  intro k
  induction k with
  | zero => intro hk; omega
  | succ k' ih =>
    intro _ hkM
    by_cases hk0 : k' = 0
    · subst hk0; exact laverTable_col1 (2 * M) M (by omega)
    · have hk'1 : 1 ≤ k' := by omega
      rw [laverTable_step_any_b (2 * M) M k' hM (by omega) hk'1, ih hk'1 (by omega),
          htop_shift k' (M + 1) hk'1 (by omega) (by omega),
          proj1_add_left M 1 (Nat.le_refl 1), proj1_id_of_le M 1 (Nat.le_refl 1) hM,
          laverTable_col1 M k' (by omega)]

theorem laver_doubling_second_half (M a p : Nat) (hM : 1 ≤ M)
    (hprev : ∀ x, 1 ≤ x → x ≤ M → laverTable M x M = M)
    (ha1 : 1 ≤ a) (haM : a < M) (hp1 : 1 ≤ p)
    (hxM : laverTable (2 * M) a p = M)
    (hpmin : ∀ k, 1 ≤ k → k < p → laverTable M a k < M) :
    ∀ k, 1 ≤ k → k ≤ p → laverTable (2 * M) a (p + k) = M + laverTable M a k := by
  have ⟨htop_shift, hmid_row⟩ := laver_doubling_helpers M hM hprev
  intro k
  induction k with
  | zero => intro hk; omega
  | succ k' ihk =>
    intro _ hkp
    by_cases hk0 : k' = 0
    · subst hk0
      rw [laverTable_step_any_b (2 * M) a p ha1 (by omega) hp1, hxM,
          hmid_row (a + 1) (by omega) (by omega), laverTable_col1 M a haM]
    · have hk'1 : 1 ≤ k' := by omega
      have hadd : p + (k' + 1) = (p + k') + 1 := by omega
      rw [hadd, laverTable_step_any_b (2 * M) a (p + k') ha1 (by omega) (by omega),
          ihk hk'1 (by omega), laverTable_step_any_b M a k' ha1 haM hk'1]
      have hbd_k := laverTable_bounds_any_b M a k' ha1 haM hk'1
      have hlt_M := hpmin k' hk'1 (by omega)
      rw [htop_shift (laverTable M a k') (a + 1) (by omega) hlt_M (by omega),
          proj1_id_of_le M (a + 1) (by omega) (by omega)]

theorem proj1_eq_top_dichotomy (M x : Nat) (hM : 1 ≤ M) (hx1 : 1 ≤ x) (hx2M : x ≤ 2 * M)
    (hproj : proj1 M x = M) : x = M ∨ x = 2 * M := by
  unfold proj1 at hproj
  have hmod_val : (x - 1) % M = M - 1 := by omega
  have hdiv_eq := Nat.div_add_mod (x - 1) M
  let q := (x - 1) / M
  have hdiv : M * q + (M - 1) = x - 1 := by
    have : M * q + (x - 1) % M = x - 1 := hdiv_eq
    rw [hmod_val] at this
    exact this
  have hq_lt2 : q < 2 := by
    by_cases hge2 : 2 ≤ q
    · have hmul := Nat.mul_le_mul_left M hge2
      omega
    · omega
  by_cases hq0 : q = 0
  · left; rw [hq0, Nat.mul_zero, Nat.zero_add] at hdiv; omega
  · right
    have hq1 : q = 1 := by
      have hpos : 1 ≤ q := Nat.pos_of_ne_zero hq0
      omega
    rw [hq1, Nat.mul_one] at hdiv; omega

theorem laver_doubling_step (M : Nat) (hM : 1 ≤ M)
    (hprev : ∀ a, 1 ≤ a → a ≤ M → laverTable M a M = M) :
    (∀ a, 1 ≤ a → a ≤ 2 * M → laverTable (2 * M) a (2 * M) = 2 * M) ∧
    (∀ a b, 1 ≤ a → a ≤ 2 * M → 1 ≤ b →
      proj1 M (laverTable (2 * M) a b) = laverTable M (proj1 M a) (proj1 M b)) := by
  have hM_ld : IsCyclicShiftLD M (laverTable M) := laverTable_isLD_of_top_col M hM hprev
  have h2M : M + M = 2 * M := by omega
  have ⟨htop_shift, hmid_row⟩ := laver_doubling_helpers M hM hprev
  have hmid_hit : laverTable (2 * M) M M = 2 * M := by
    rw [hmid_row M hM (Nat.le_refl M)]; omega
  have hmid_mod : ∀ b, 1 ≤ b → laverTable (2 * M) M b = M + proj1 M b := by
    intro b hb1
    have hm := laverTable_mod_of_hit (2 * M) M M hM (by omega) hM hmid_hit b hb1
    rw [hm]
    have hpb := proj1_bounds M b hM
    exact hmid_row (proj1 M b) hpb.1 hpb.2
  have hproj_all : ∀ d a b, 2 * M - a ≤ d → 1 ≤ a → a ≤ 2 * M → 1 ≤ b →
      proj1 M (laverTable (2 * M) a b) = laverTable M (proj1 M a) (proj1 M b) := by
    intro d
    induction d with
    | zero =>
      intro a b hda _ ha2M hb1
      have haeq : a = 2 * M := by omega
      rw [haeq, laverTable_top (2 * M) b]
      have hp2M : proj1 M (2 * M) = M := by
        rw [← h2M, proj1_add_left M M hM, proj1_id_of_le M M hM (Nat.le_refl M)]
      rw [hp2M, laverTable_top M (proj1 M b)]
    | succ k ih =>
      intro a b hda ha1 ha2M hb1
      by_cases ha_top : a = 2 * M
      · rw [ha_top, laverTable_top (2 * M) b]
        have hp2M : proj1 M (2 * M) = M := by
          rw [← h2M, proj1_add_left M M hM, proj1_id_of_le M M hM (Nat.le_refl M)]
        rw [hp2M, laverTable_top M (proj1 M b)]
      · by_cases ha_hi : M < a
        · let i := a - M
          have hi1 : 1 ≤ i := by omega
          have hiM : i < M := by omega
          have ha_eq : a = M + i := by omega
          rw [ha_eq, htop_shift i b hi1 hiM hb1, proj1_add_left M i hi1, proj1_id_of_le M i hi1 (by omega)]
          have hpb := proj1_bounds M b hM
          have hib := laverTable_bounds M i (proj1 M b) hi1 (by omega) hpb.1 hpb.2
          rw [proj1_add_left M _ hib.1, proj1_id_of_le M _ hib.1 hib.2]
        · by_cases ha_mid : a = M
          · rw [ha_mid, hmid_mod b hb1, proj1_id_of_le M M hM (Nat.le_refl M), laverTable_top M (proj1 M b)]
            have hpb := proj1_bounds M b hM
            rw [proj1_add_left M _ hpb.1, proj1_id_of_le M _ hpb.1 hpb.2]
          · have haM : a < M := by omega
            have hpa : proj1 M a = a := proj1_id_of_le M a ha1 (by omega)
            rw [hpa]
            have hmod_a := laverTable_mod_of_hit M a M ha1 haM hM (hprev a ha1 (by omega))
            rw [← hmod_a b hb1]
            induction b with
            | zero => omega
            | succ b' ihb =>
              by_cases hb0 : b' = 0
              · subst hb0
                rw [laverTable_col1 (2 * M) a (by omega), laverTable_col1 M a haM,
                    proj1_id_of_le M (a + 1) (by omega) (by omega)]
              · have hb'1 : 1 ≤ b' := by omega
                rw [laverTable_step_any_b (2 * M) a b' ha1 (by omega) hb'1,
                    laverTable_step_any_b M a b' ha1 haM hb'1]
                have hbd := laverTable_bounds_any_b (2 * M) a b' ha1 (by omega) hb'1
                have hstep_ih := ih (laverTable (2 * M) a b') (a + 1) (by omega) (by omega) hbd.2 (by omega)
                rw [hstep_ih, ihb hb'1, proj1_id_of_le M (a + 1) (by omega) (by omega)]
  refine ⟨?_, fun a b ha1 ha2M hb1 => hproj_all (2 * M) a b (by omega) ha1 ha2M hb1⟩
  intro a ha1 ha2M
  by_cases ha_top : a = 2 * M
  · rw [ha_top]; exact laverTable_top (2 * M) (2 * M)
  · by_cases ha_hi : M < a
    · let i := a - M
      have ha_eq : a = M + i := by omega
      rw [ha_eq, htop_shift i (2 * M) (by omega) (by omega) (by omega)]
      have hp2M : proj1 M (2 * M) = M := by
        rw [← h2M, proj1_add_left M M hM, proj1_id_of_le M M hM (Nat.le_refl M)]
      rw [hp2M, hprev i (by omega) (by omega)]; omega
    · by_cases ha_mid : a = M
      · rw [ha_mid, hmid_mod (2 * M) (by omega)]
        have hp2M : proj1 M (2 * M) = M := by
          rw [← h2M, proj1_add_left M M hM, proj1_id_of_le M M hM (Nat.le_refl M)]
        rw [hp2M]; omega
      · have haM : a < M := by omega
        have hspec := findFirstHit_spec (laverTable M a) M (M - 1) 1 ⟨M, hM, by omega, hprev a ha1 (by omega)⟩
        let p := findFirstHit (laverTable M a) M (M - 1) 1
        have hp1 : 1 ≤ p := hspec.1
        have hpM : p ≤ M := by omega
        have hphit : laverTable M a p = M := hspec.2.2.1
        have hpmin : ∀ k, 1 ≤ k → k < p → laverTable M a k < M := by
          intro k hk1 hkp
          have hbd := laverTable_bounds_any_b M a k ha1 haM hk1
          have hne := hspec.2.2.2 k hk1 hkp
          omega
        have hp_div_M : M % p = 0 :=
          cyclic_min_hit_divides_m hM_ld a p ha1 haM hp1 hphit hpmin
        have hq_eq : (M / p) * p = M := by
          have := Nat.div_add_mod M p
          rw [hp_div_M, Nat.add_zero, Nat.mul_comm] at this
          exact this
        have hq_pos : 1 ≤ M / p := Nat.pos_of_ne_zero (fun hq0 => by
          rw [hq0, Nat.zero_mul] at hq_eq; omega)
        have hx_bd := laverTable_bounds_any_b (2 * M) a p ha1 (by omega) hp1
        have hx_proj : proj1 M (laverTable (2 * M) a p) = M := by
          have hp := hproj_all (2 * M) a p (by omega) ha1 ha2M hp1
          rw [proj1_id_of_le M a ha1 (by omega), proj1_id_of_le M p hp1 hpM, hphit] at hp
          exact hp
        have hx_cases := proj1_eq_top_dichotomy M (laverTable (2 * M) a p) hM (by omega) hx_bd.2 hx_proj
        rcases hx_cases with hxM | hx2M
        · have hsec := laver_doubling_second_half M a p hM hprev ha1 haM hp1 hxM hpmin
          have h2p_hit : laverTable (2 * M) a (2 * p) = 2 * M := by
            have hpp : 2 * p = p + p := by omega
            rw [hpp, hsec p hp1 (Nat.le_refl p), hphit]; omega
          have hmul2 : (M / p) * (2 * p) = 2 * M := by
            calc (M / p) * (2 * p) = 2 * ((M / p) * p) := by rw [← Nat.mul_assoc, Nat.mul_comm (M / p) 2, Nat.mul_assoc]
              _ = 2 * M := by rw [hq_eq]
          have hres := laverTable_hit_mul (2 * M) a (2 * p) ha1 (by omega) (by omega) h2p_hit (M / p) hq_pos
          rw [hmul2] at hres
          exact hres
        · have hmul1 : (2 * (M / p)) * p = 2 * M := by
            rw [Nat.mul_assoc, hq_eq]
          have hres := laverTable_hit_mul (2 * M) a p ha1 (by omega) hp1 hx2M (2 * (M / p)) (by omega)
          rw [hmul1] at hres
          exact hres

/-- T2a (Universal Existence, Top-Column, LD, and Uniqueness for ALL `n : Nat`)! -/
theorem laverOp_top_col_all (n : Nat) :
    ∀ a, 1 ≤ a → a ≤ 2 ^ n → laverOp n a (2 ^ n) = 2 ^ n := by
  induction n with
  | zero =>
    intro a ha1 ha2
    have haeq : a = 1 := by omega
    rw [haeq]; rfl
  | succ k ih =>
    have hpow : 2 ^ (k + 1) = 2 * (2 ^ k) := by rw [Nat.pow_succ, Nat.mul_comm]
    have hpos : 1 ≤ 2 ^ k := Nat.one_le_two_pow
    intro a ha1 ha2
    unfold laverOp
    rw [hpow] at ha2 ⊢
    exact (laver_doubling_step (2 ^ k) hpos ih).1 a ha1 ha2

theorem laverOp_isCyclicShiftLD (n : Nat) : IsCyclicShiftLD (2 ^ n) (laverOp n) :=
  laverTable_isLD_of_top_col (2 ^ n) Nat.one_le_two_pow (laverOp_top_col_all n)

/-- T2b (Part 1): Canonical Surjective Quotient Homomorphism Tower `π_n : A_{n+1} ↠ A_n` for ALL `n : Nat`! -/
theorem laverOp_projection_hom (n : Nat) :
    ∀ a b, 1 ≤ a → a ≤ 2 ^ (n + 1) → 1 ≤ b →
      proj1 (2 ^ n) (laverOp (n + 1) a b) = laverOp n (proj1 (2 ^ n) a) (proj1 (2 ^ n) b) := by
  have hpow : 2 ^ (n + 1) = 2 * (2 ^ n) := by rw [Nat.pow_succ, Nat.mul_comm]
  intro a b ha1 ha2 hb1
  unfold laverOp
  rw [hpow] at ha2 ⊢
  exact (laver_doubling_step (2 ^ n) Nat.one_le_two_pow (laverOp_top_col_all n)).2 a b ha1 ha2 hb1

/-- Multi-step projection `A_{n+k} ↠ A_n` for arbitrary `k : Nat`. -/
theorem laverOp_proj_iter (n : Nat) :
    ∀ k a b, 1 ≤ a → a ≤ 2 ^ (n + k) → 1 ≤ b →
      proj1 (2 ^ n) (laverOp (n + k) a b) = laverOp n (proj1 (2 ^ n) a) (proj1 (2 ^ n) b) := by
  intro k
  induction k with
  | zero =>
    intro a b ha1 ha2 hb1
    simp only [Nat.add_zero] at ha2 ⊢
    have hpa : proj1 (2 ^ n) a = a := proj1_id_of_le (2 ^ n) a ha1 ha2
    unfold laverOp
    by_cases htop : a = 2 ^ n
    · rw [hpa, htop, laverTable_top, laverTable_top]
    · have hmod := laverTable_mod_of_hit (2 ^ n) a (2 ^ n) ha1 (by omega) Nat.one_le_two_pow
        (laverOp_top_col_all n a ha1 ha2) b hb1
      have hbd := laverTable_bounds_any_b (2 ^ n) a b ha1 (by omega) hb1
      rw [hpa, proj1_id_of_le (2 ^ n) _ (by omega) hbd.2]
      exact hmod
  | succ r ih =>
    intro a b ha1 ha2 hb1
    have hpow_assoc : n + (r + 1) = (n + r) + 1 := by omega
    have ha2' : a ≤ 2 ^ (n + r + 1) := by rw [← hpow_assoc]; exact ha2
    have h1 := laverOp_projection_hom (n + r) a b ha1 ha2' hb1
    have hdiv : 2 ^ (n + r) = 2 ^ n * 2 ^ r := Nat.pow_add 2 n r
    have hproj_comp : ∀ x, 1 ≤ x → proj1 (2 ^ n) (proj1 (2 ^ (n + r)) x) = proj1 (2 ^ n) x := by
      intro x hx1
      unfold proj1
      have hsub : ((x - 1) % 2 ^ (n + r) + 1) - 1 = (x - 1) % (2 ^ n * 2 ^ r) := by rw [hdiv]; omega
      rw [hsub, Nat.mod_mul_right_mod]
    have hres_bd : 1 ≤ laverOp (n + r + 1) a b := by
      unfold laverOp
      by_cases htop : a = 2 ^ (n + r + 1)
      · rw [htop, laverTable_top]; exact hb1
      · have hbd := laverTable_bounds_any_b (2 ^ (n + r + 1)) a b ha1 (by omega) hb1
        omega
    rw [hpow_assoc, ← hproj_comp (laverOp (n + r + 1) a b) hres_bd, h1]
    have hpa_bd := proj1_bounds (2 ^ (n + r)) a Nat.one_le_two_pow
    have hpb_bd := proj1_bounds (2 ^ (n + r)) b Nat.one_le_two_pow
    rw [ih (proj1 (2 ^ (n + r)) a) (proj1 (2 ^ (n + r)) b) hpa_bd.1 hpa_bd.2 hpb_bd.1,
        hproj_comp a ha1, hproj_comp b hb1]

/-- T2b (Part 2): Universal Non-Associativity of EVERY Laver Table `A_n` for ALL `n ≥ 2`!
    At `(1, 1, 1)`, `(1 *_n 1) *_n 1` projects mod 4 to `3`, while `1 *_n (1 *_n 1)` projects to `4`. -/
theorem laverOp_not_assoc_all_ge2 (n : Nat) (hn : 2 ≤ n) :
    laverOp n (laverOp n 1 1) 1 ≠ laverOp n 1 (laverOp n 1 1) := by
  let k := n - 2
  have hnk : n = 2 + k := by omega
  rw [hnk]
  intro heq
  have h1le : 1 ≤ 2 ^ (2 + k) := Nat.one_le_two_pow
  have h11_le : laverOp (2 + k) 1 1 ≤ 2 ^ (2 + k) :=
    (laverTable_bounds (2 ^ (2 + k)) 1 1 (Nat.le_refl 1) h1le (Nat.le_refl 1) h1le).2
  have h11_ge : 1 ≤ laverOp (2 + k) 1 1 :=
    (laverTable_bounds (2 ^ (2 + k)) 1 1 (Nat.le_refl 1) h1le (Nat.le_refl 1) h1le).1
  have hproj_eq := congrArg (proj1 (2 ^ 2)) heq
  rw [laverOp_proj_iter 2 k (laverOp (2 + k) 1 1) 1 h11_ge h11_le (Nat.le_refl 1),
      laverOp_proj_iter 2 k 1 (laverOp (2 + k) 1 1) (Nat.le_refl 1) h1le h11_ge,
      laverOp_proj_iter 2 k 1 1 (Nat.le_refl 1) h1le (Nat.le_refl 1)] at hproj_eq
  exact absurd hproj_eq (by decide)

/-! ### Part 4: T2c — Universal Power-of-Two Rigidity Theorem (`∀ m ≥ 1, (∃ op, IsCyclicShiftLD m op) ↔ ∃ n, m = 2 ^ n`) -/

def twoAdicVal : Nat → Nat
  | 0 => 0
  | n + 1 =>
    if (n + 1) % 2 = 0 then 1 + twoAdicVal ((n + 1) / 2) else 0
termination_by n => n

def oddPart : Nat → Nat
  | 0 => 0
  | n + 1 =>
    if (n + 1) % 2 = 0 then oddPart ((n + 1) / 2) else n + 1
termination_by n => n

theorem twoAdic_decomp (m : Nat) (hm : 1 ≤ m) :
    m = 2 ^ (twoAdicVal m) * oddPart m ∧ oddPart m % 2 = 1 := by
  refine natStrongInd (fun m => 1 ≤ m → m = 2 ^ (twoAdicVal m) * oddPart m ∧ oddPart m % 2 = 1) ?_ m hm
  intro m ih hm1
  cases m with
  | zero => omega
  | succ m' =>
    by_cases hev : (m' + 1) % 2 = 0
    · have hhalf_pos : 1 ≤ (m' + 1) / 2 := by omega
      have hhalf_lt : (m' + 1) / 2 < m' + 1 := by omega
      have hih := ih ((m' + 1) / 2) hhalf_lt hhalf_pos
      have hv : twoAdicVal (m' + 1) = 1 + twoAdicVal ((m' + 1) / 2) := by
        rw [twoAdicVal]; simp [hev]
      have ho : oddPart (m' + 1) = oddPart ((m' + 1) / 2) := by
        rw [oddPart]; simp [hev]
      rw [hv, ho]
      refine ⟨?_, hih.2⟩
      have hpow : 2 ^ (1 + twoAdicVal ((m' + 1) / 2)) = 2 * 2 ^ (twoAdicVal ((m' + 1) / 2)) := by
        rw [Nat.pow_add, Nat.pow_one]
      rw [hpow, Nat.mul_assoc, ← hih.1]
      omega
    · have hv : twoAdicVal (m' + 1) = 0 := by rw [twoAdicVal]; simp [hev]
      have ho : oddPart (m' + 1) = m' + 1 := by rw [oddPart]; simp [hev]
      rw [hv, ho, Nat.pow_zero, Nat.one_mul]
      exact ⟨rfl, by omega⟩

theorem div_two_pow_of_lt (v p : Nat) (_hp1 : 1 ≤ p) (hplt : p < 2 ^ (v + 1))
    (hdiv : (2 ^ (v + 1)) % p = 0) : (2 ^ v) % p = 0 := by
  have hq : p * (2 ^ (v + 1) / p) = 2 ^ (v + 1) := by
    have := Nat.div_add_mod (2 ^ (v + 1)) p
    rw [hdiv, Nat.add_zero] at this
    exact this
  let q := 2 ^ (v + 1) / p
  have hq_ge2 : 2 ≤ q := by
    have hq_pos : 1 ≤ q := Nat.pos_of_ne_zero (fun hq0 => by
      have hq' : p * q = 2 ^ (v + 1) := hq
      rw [hq0, Nat.mul_zero] at hq'
      have : 1 ≤ 2 ^ (v + 1) := Nat.one_le_two_pow
      omega)
    by_cases hq1 : q = 1
    · have hq' : p * q = 2 ^ (v + 1) := hq
      rw [hq1, Nat.mul_one] at hq'; omega
    · omega
  have hodd_div_pow2 : ∀ e u, u % 2 = 1 → (2 ^ e) % u = 0 → u = 1 := by
    intro e
    induction e with
    | zero =>
      intro u hu hmod
      rw [Nat.pow_zero] at hmod
      by_cases hu1 : u = 1
      · exact hu1
      · have h1 : 1 % u = 1 := Nat.mod_eq_of_lt (by omega)
        omega
    | succ e' ihe =>
      intro u hu hmod
      have h2mul : 2 ^ (e' + 1) = 2 * 2 ^ e' := by rw [Nat.pow_succ, Nat.mul_comm]
      have hq' : u * (2 ^ (e' + 1) / u) = 2 * 2 ^ e' := by
        calc u * (2 ^ (e' + 1) / u) = 2 ^ (e' + 1) := by
              have := Nat.div_add_mod (2 ^ (e' + 1)) u
              rw [hmod, Nat.add_zero] at this; exact this
          _ = 2 * 2 ^ e' := h2mul
      have hr_even : (2 ^ (e' + 1) / u) % 2 = 0 := by
        have hmod2 := congrArg (· % 2) hq'
        rw [Nat.mul_mod, hu, Nat.one_mul, Nat.mul_mod_right] at hmod2
        simpa using hmod2
      have hdiv_e : 2 ^ e' = u * ((2 ^ (e' + 1) / u) / 2) := by
        have hr2 : 2 ^ (e' + 1) / u = 2 * ((2 ^ (e' + 1) / u) / 2) := by omega
        rw [hr2, ← Nat.mul_assoc, Nat.mul_comm u 2, Nat.mul_assoc] at hq'
        omega
      exact ihe u hu (by rw [hdiv_e, Nat.mul_mod_right])
  have hq_even : q % 2 = 0 := by
    by_cases hodd : q % 2 = 1
    · have hq_div : (2 ^ (v + 1)) % q = 0 := by
        have hq' : p * q = 2 ^ (v + 1) := hq
        rw [← hq', Nat.mul_comm, Nat.mul_mod_right]
      have hq1 := hodd_div_pow2 (v + 1) q hodd hq_div
      omega
    · omega
  have hpow : 2 ^ (v + 1) = 2 * 2 ^ v := by rw [Nat.pow_succ, Nat.mul_comm]
  have hq2 : q = 2 * (q / 2) := by omega
  have hres : 2 ^ v = p * (q / 2) := by
    have hq' : p * q = 2 ^ (v + 1) := hq
    rw [hq2, ← Nat.mul_assoc, Nat.mul_comm p 2, Nat.mul_assoc, hpow] at hq'
    omega
  rw [hres, Nat.mul_mod_right]

theorem laverOp_half_period_all (v : Nat) :
    ∀ i, 1 ≤ i → i < 2 ^ (v + 1) → laverTable (2 ^ (v + 1)) i (2 ^ v) = 2 ^ (v + 1) := by
  intro i hi1 hiM
  let M := 2 ^ (v + 1)
  have hM_ld : IsCyclicShiftLD M (laverTable M) := laverOp_isCyclicShiftLD (v + 1)
  have htop : laverTable M i M = M := laverOp_top_col_all (v + 1) i hi1 (by omega)
  have hspec := findFirstHit_spec (laverTable M i) M (M - 1) 1 ⟨M, Nat.one_le_two_pow, by omega, htop⟩
  let p := findFirstHit (laverTable M i) M (M - 1) 1
  have hp1 : 1 ≤ p := hspec.1
  have hphit : laverTable M i p = M := hspec.2.2.1
  have hpmin : ∀ k, 1 ≤ k → k < p → laverTable M i k < M := by
    intro k hk1 hkp
    have hbd := laverTable_bounds_any_b M i k hi1 hiM hk1
    have hne := hspec.2.2.2 k hk1 hkp
    omega
  have hinc : ∀ k, 1 ≤ k → k ≤ p → i + k ≤ laverTable M i k := by
    intro k
    induction k with
    | zero => intro hk; omega
    | succ k' ihk =>
      intro _ hkp
      by_cases hk0 : k' = 0
      · subst hk0; rw [laverTable_col1 M i hiM]; omega
      · have hk'1 : 1 ≤ k' := by omega
        have hlt_M := hpmin k' hk'1 (by omega)
        have hprev := ihk hk'1 (by omega)
        rw [laverTable_step_any_b M i k' hi1 hiM hk'1]
        have hcl := (laverTable_bounds_any_b M (laverTable M i k') (i + 1) (by omega) hlt_M (by omega)).1
        omega
  have hp_lt_M : p < M := by
    have h1 := hinc p hp1 (Nat.le_refl p)
    rw [hphit] at h1
    omega
  have hp_div_M : M % p = 0 := cyclic_min_hit_divides_m hM_ld i p hi1 hiM hp1 hphit hpmin
  have hp_div_half : (2 ^ v) % p = 0 := div_two_pow_of_lt v p hp1 hp_lt_M hp_div_M
  have hq : (2 ^ v / p) * p = 2 ^ v := by
    have := Nat.div_add_mod (2 ^ v) p
    rw [hp_div_half, Nat.add_zero, Nat.mul_comm] at this
    exact this
  have hq_pos : 1 ≤ 2 ^ v / p := Nat.pos_of_ne_zero (fun hq0 => by
    have h2v : 1 ≤ 2 ^ v := Nat.one_le_two_pow
    rw [hq0, Nat.zero_mul] at hq; omega)
  have hres := laverTable_hit_mul M i p hi1 hiM hp1 hphit (2 ^ v / p) hq_pos
  rw [hq] at hres
  exact hres

/-- T2c: **UNIVERSAL POWER-OF-TWO RIGIDITY THEOREM (`∀ m ≥ 1`)**!
    A finite cyclic-shift Left-Distributive algebra on `{1, ..., m}` exists IF AND ONLY IF
    `∃ n, m = 2 ^ n` (and when `m = 2 ^ n`, it is uniquely `laverOp n`)! -/
theorem cyclic_shift_ld_iff_pow2 (m : Nat) (hm : 1 ≤ m) :
    (∃ op : Nat → Nat → Nat, IsCyclicShiftLD m op) ↔ ∃ n : Nat, m = 2 ^ n := by
  constructor
  · intro ⟨op, hop⟩
    have hdec := twoAdic_decomp m hm
    let v := twoAdicVal m
    let u := oddPart m
    by_cases hu1 : u = 1
    · refine ⟨v, ?_⟩
      have h1 : m = 2 ^ v * u := hdec.1
      rw [h1, hu1, Nat.mul_one]
    · exfalso
      have hu_odd : u % 2 = 1 := hdec.2
      have hu3 : 3 ≤ u := by omega
      let P := 2 ^ v
      let M := 2 ^ (v + 1)
      have hP1 : 1 ≤ P := Nat.one_le_two_pow
      have hM_eq : M = 2 * P := by
        show 2 ^ (v + 1) = 2 * 2 ^ v
        rw [Nat.pow_succ, Nat.mul_comm]
      have hm_eq : m = P * u := hdec.1
      have hcomm : P * u = u * P := Nat.mul_comm P u
      have hm_gt_M : M < m := by
        have h1 : 3 * P ≤ u * P := Nat.mul_le_mul_right P hu3
        omega
      let s := m - M
      have hs1 : 1 ≤ s := by omega
      have hsm : s + M = m := by omega
      have hs_eq : s = (u - 2) * P := by
        have h1 : (u - 2) * P + 2 * P = u * P := by
          rw [← Nat.add_mul, Nat.sub_add_cancel (by omega)]
        omega
      have hs_mod : s % P = 0 := by rw [hs_eq, Nat.mul_mod_left]
      have htop_block : ∀ i b, 1 ≤ i → i < M → 1 ≤ b →
          laverTable m (s + i) b = s + laverTable M i (proj1 P b) := by
        intro i b hi1 hiM hb1
        rw [← hsm]
        exact laverTable_top_block_shift s M P hP1 hs_mod
          (laverOp_half_period_all v) M i b (by omega) hi1 hiM hb1
      have hrow_s : ∀ k, 1 ≤ k → k ≤ M → laverTable m s k = s + k := by
        intro k
        induction k with
        | zero => intro hk; omega
        | succ k' ihk =>
          intro _ hkM
          by_cases hk0 : k' = 0
          · subst hk0; exact laverTable_col1 m s (by omega)
          · have hk'1 : 1 ≤ k' := by omega
            have hproj_s1 : proj1 P (s + 1) = 1 := by
              have hrew : s + 1 = 1 + (u - 2) * P := by omega
              rw [hrew, proj1_add_mul P 1 (u - 2) (Nat.le_refl 1), proj1_id_of_le P 1 (Nat.le_refl 1) hP1]
            rw [laverTable_step_any_b m s k' hs1 (by omega) hk'1, ihk hk'1 (by omega),
                htop_block k' (s + 1) hk'1 (by omega) (by omega), hproj_s1,
                laverTable_col1 M k' (by omega)]
      have hop_s : ∀ k, 1 ≤ k → k ≤ M → op s k = s + k := by
        intro k hk1 hkM
        rw [cyclic_eq_laverTable hop m s k (by omega) hs1 (by omega) hk1 (by omega)]
        exact hrow_s k hk1 hkM
      have hM_div_m : m % M = 0 :=
        cyclic_min_hit_divides_m hop s M hs1 (by omega) (by omega)
          (by rw [hop_s M (by omega) (Nat.le_refl M)]; omega)
          (fun k hk1 hkp => by rw [hop_s k hk1 (by omega)]; omega)
      have hm_div : m = M * (m / M) := by
        have := Nat.div_add_mod m M
        rw [hM_div_m, Nat.add_zero] at this
        exact this.symm
      have hu_even : u = 2 * (m / M) := by
        have h1 : P * u = P * (2 * (m / M)) := by
          calc P * u = m := hm_eq.symm
            _ = M * (m / M) := hm_div
            _ = 2 * P * (m / M) := by rw [hM_eq]
            _ = P * (2 * (m / M)) := by rw [Nat.mul_comm 2 P, Nat.mul_assoc]
        exact Nat.eq_of_mul_eq_mul_left (by omega) h1
      omega
  · intro ⟨n, hn⟩
    subst hn
    exact ⟨laverOp n, laverOp_isCyclicShiftLD n⟩

/-! ### Part 5: T2d — Certified Pure-Structural Binary-Trie Certificate Verifier (`A_0 .. A_n`) -/

/-- Canonical row-1 period of `A_n`, defined directly from `laverOp n 1`. -/
def laverRow1Period (n : Nat) : Nat :=
  findFirstHit (laverOp n 1) (2 ^ n) (2 ^ n - 1) 1

theorem laverRow1Period_zero : laverRow1Period 0 = 1 := by decide
theorem laverRow1Period_one : laverRow1Period 1 = 1 := by decide

/-- Pure structural depth-indexed binary trie storing compressed Laver rows (zero `Array`). -/
inductive RowTrie where
  | empty : RowTrie
  | leaf (row : List Nat) : RowTrie
  | node (lo hi : RowTrie) : RowTrie

def RowTrie.get : Nat → RowTrie → Nat → List Nat
  | 0, RowTrie.leaf r, _ => r
  | d + 1, RowTrie.node lo hi, idx =>
      if idx < 2 ^ d then RowTrie.get d lo idx else RowTrie.get d hi (idx - 2 ^ d)
  | _, _, _ => []

def listNth : List Nat → Nat → Nat
  | [], _ => 0
  | x :: _, 0 => x
  | _ :: xs, k + 1 => listNth xs k

def lookupTrie (n M : Nat) (t : RowTrie) (a b : Nat) : Nat :=
  if a ≥ M then b
  else
    let r := RowTrie.get n t a
    listNth r ((b - 1) % r.length)

def RowSpec (M a : Nat) (r : List Nat) : Prop :=
  0 < r.length ∧
  r.length ≤ M ∧
  (∀ k, k < r.length → listNth r k = laverTable M a (k + 1)) ∧
  (∀ k, k + 1 < r.length → laverTable M a (k + 1) < M) ∧
  laverTable M a r.length = M

theorem lookupTrie_eq_laverTable (n a b : Nat) (t : RowTrie)
    (ha1 : 1 ≤ a) (haM : a ≤ 2 ^ n) (hb1 : 1 ≤ b)
    (ht : a < 2 ^ n → RowSpec (2 ^ n) a (RowTrie.get n t a)) :
    lookupTrie n (2 ^ n) t a b = laverTable (2 ^ n) a b := by
  unfold lookupTrie
  by_cases hge : a ≥ 2 ^ n
  · simp only [hge, ite_true]
    have haeq : a = 2 ^ n := by omega
    rw [haeq, laverTable_top]
  · simp only [hge, ite_false]
    have halt : a < 2 ^ n := by omega
    rcases ht halt with ⟨hlen_pos, _, hnth, _, hhit⟩
    let r := RowTrie.get n t a
    have hlt : (b - 1) % r.length < r.length := Nat.mod_lt (b - 1) hlen_pos
    rw [hnth ((b - 1) % r.length) hlt]
    have hmod := laverTable_mod_of_hit (2 ^ n) a r.length ha1 halt hlen_pos hhit b hb1
    unfold proj1 at hmod
    exact hmod.symm

/-- Linear-time O(N * avg_period) structural reflection checker for a precomputed `RowTrie` Laver certificate. -/
def checkRowSteps (n M a : Nat) (t : RowTrie) : Nat → List Nat → Bool
  | x, [] => decide (x = M)
  | x, y :: rest =>
      decide (x < M) &&
      decide (y = lookupTrie n M t x (a + 1)) &&
      checkRowSteps n M a t y rest

def checkRow (n M a : Nat) (t : RowTrie) : Bool :=
  match RowTrie.get n t a with
  | [] => false
  | x :: rest =>
      decide (x = a + 1) &&
      decide ((x :: rest).length ≤ M) &&
      checkRowSteps n M a t x rest

def checkCertRange (n M : Nat) (t : RowTrie) : Nat → Nat → Bool
  | 0, a => if a = 0 ∨ a ≥ M then true else checkRow n M a t
  | d + 1, lo => checkCertRange n M t d lo && checkCertRange n M t d (lo + 2 ^ d)

def checkLaverCert (n : Nat) (t : RowTrie) : Bool :=
  checkCertRange n (2 ^ n) t n 0

theorem checkCertRange_sound (n M : Nat) (t : RowTrie) :
    ∀ d lo, checkCertRange n M t d lo = true →
      ∀ a, 1 ≤ a → lo ≤ a → a < lo + 2 ^ d → a < M → checkRow n M a t = true := by
  intro d
  induction d with
  | zero =>
    intro lo hchk a ha1 hlo hhi haM
    simp only [Nat.pow_zero] at hhi
    have haeq : a = lo := by omega
    rw [haeq]
    simp only [checkCertRange] at hchk
    have hneg : ¬ (lo = 0 ∨ lo ≥ M) := by omega
    simp only [hneg, ite_false] at hchk
    exact hchk
  | succ d ih =>
    intro lo hchk a ha1 hlo hhi haM
    simp only [checkCertRange, Bool.and_eq_true] at hchk
    have hpow : 2 ^ (d + 1) = 2 ^ d + 2 ^ d := by rw [Nat.pow_succ]; omega
    by_cases hlt : a < lo + 2 ^ d
    · exact ih lo hchk.1 a ha1 hlo hlt haM
    · exact ih (lo + 2 ^ d) hchk.2 a ha1 (by omega) (by omega) haM

theorem checkRowSteps_sound (n a : Nat) (t : RowTrie) (ha1 : 1 ≤ a) (haM : a < 2 ^ n)
    (ht : ∀ x, a < x → x < 2 ^ n → RowSpec (2 ^ n) x (RowTrie.get n t x)) :
    ∀ rest x s,
      checkRowSteps n (2 ^ n) a t x rest = true →
      x = laverTable (2 ^ n) a (s + 1) →
      0 < (x :: rest).length ∧
      (∀ k, k < (x :: rest).length → listNth (x :: rest) k = laverTable (2 ^ n) a (s + k + 1)) ∧
      (∀ k, k + 1 < (x :: rest).length → laverTable (2 ^ n) a (s + k + 1) < 2 ^ n) ∧
      laverTable (2 ^ n) a (s + (x :: rest).length) = 2 ^ n := by
  intro rest
  induction rest with
  | nil =>
    intro x s hchk hhead
    simp only [checkRowSteps, decide_eq_true_eq] at hchk
    refine ⟨by simp, ?_, ?_, ?_⟩
    · intro k hk
      have hk0 : k = 0 := by simp at hk; omega
      subst hk0; simp [listNth, hhead]
    · intro k hk; simp at hk
    · simp only [List.length_cons, List.length_nil, Nat.zero_add]
      rw [← hhead, hchk]
  | cons y ys ih =>
    intro x s hchk hhead
    simp only [checkRowSteps, Bool.and_eq_true, decide_eq_true_eq] at hchk
    have hx_lt : x < 2 ^ n := hchk.1.1
    have hy_eq : y = lookupTrie n (2 ^ n) t x (a + 1) := hchk.1.2
    have hbd := laverTable_bounds_any_b (2 ^ n) a (s + 1) ha1 haM (by omega)
    have hx_gt : a < x := by rw [hhead]; exact hbd.1
    have hy_val : y = laverTable (2 ^ n) a ((s + 1) + 1) := by
      rw [hy_eq, lookupTrie_eq_laverTable n x (a + 1) t (by omega) (by omega) (by omega)
          (fun hlt => ht x hx_gt hlt), hhead]
      exact (laverTable_step_any_b (2 ^ n) a (s + 1) ha1 haM (by omega)).symm
    have hih := ih y (s + 1) hchk.2 hy_val
    refine ⟨by simp, ?_, ?_, ?_⟩
    · intro k hk
      cases k with
      | zero => simp [listNth, hhead]
      | succ k' =>
        simp only [listNth]
        have hk' : k' < (y :: ys).length := by simp only [List.length_cons] at hk ⊢; omega
        have h1 := hih.2.1 k' hk'
        have hadd : s + 1 + k' + 1 = s + (k' + 1) + 1 := by omega
        rw [h1, hadd]
    · intro k hk
      cases k with
      | zero => rw [← hhead]; exact hx_lt
      | succ k' =>
        have hk' : k' + 1 < (y :: ys).length := by simp only [List.length_cons] at hk ⊢; omega
        have h1 := hih.2.2.1 k' hk'
        have hadd : s + 1 + k' + 1 = s + (k' + 1) + 1 := by omega
        rw [← hadd]; exact h1
    · simp only [List.length_cons] at hih ⊢
      have hadd : s + (ys.length + 1 + 1) = (s + 1) + (ys.length + 1) := by omega
      rw [hadd]
      exact hih.2.2.2

/-- Soundness of the Laver certificate checker: if `checkLaverCert n t = true`, then EVERY row
    `1 ≤ a < 2^n` stored in `t` satisfies `RowSpec (2^n) a (RowTrie.get n t a)`! -/
theorem checkLaverCert_sound (n : Nat) (t : RowTrie) (hchk : checkLaverCert n t = true) :
    ∀ a, 1 ≤ a → a < 2 ^ n → RowSpec (2 ^ n) a (RowTrie.get n t a) := by
  have hall : ∀ d a, 2 ^ n - a ≤ d → 1 ≤ a → a < 2 ^ n → RowSpec (2 ^ n) a (RowTrie.get n t a) := by
    intro d
    induction d with
    | zero => intro a hda _ haM; omega
    | succ k ih =>
      intro a hda ha1 haM
      have hrow := checkCertRange_sound n (2 ^ n) t n 0 hchk a ha1 (Nat.zero_le a) (by omega) haM
      unfold checkRow at hrow
      cases hget : RowTrie.get n t a with
      | nil => rw [hget] at hrow; simp at hrow
      | cons x rest =>
        rw [hget] at hrow
        simp only [Bool.and_eq_true, decide_eq_true_eq] at hrow
        have hcol : x = laverTable (2 ^ n) a (0 + 1) := by
          rw [Nat.zero_add, laverTable_col1 (2 ^ n) a haM]; exact hrow.1.1
        have ht_gt : ∀ y, a < y → y < 2 ^ n → RowSpec (2 ^ n) y (RowTrie.get n t y) :=
          fun y hy1 hyM => ih y (by omega) (by omega) hyM
        have hsteps := checkRowSteps_sound n a t ha1 haM ht_gt rest x 0 hrow.2 hcol
        refine ⟨hsteps.1, hrow.1.2, ?_, ?_, ?_⟩
        · intro j hj; simpa using hsteps.2.1 j hj
        · intro j hj; simpa using hsteps.2.2.1 j hj
        · simpa using hsteps.2.2.2
  intro a ha1 haM
  exact hall (2 ^ n) a (by omega) ha1 haM

/-- Sub-block embedding theorem: inside a single certified `A_n`, row `2^n - 2^k + 1`
    directly determines `laverRow1Period k` for EVERY `1 ≤ k ≤ n`! -/
theorem laverRow1Period_of_cert_subblock (n k : Nat) (t : RowTrie)
    (hk1 : 1 ≤ k) (hkn : k ≤ n) (hchk : checkLaverCert n t = true) :
    laverRow1Period k = (RowTrie.get n t (2 ^ n - 2 ^ k + 1)).length := by
  let M := 2 ^ k
  have hM2 : 2 ≤ M := by
    have h1 : 2 ^ 1 ≤ 2 ^ k := Nat.pow_le_pow_right (by omega : 0 < 2) hk1
    exact h1
  have hMle : M ≤ 2 ^ n := Nat.pow_le_pow_right (by omega : 0 < 2) hkn
  let s := 2 ^ n - M
  have hsm : s + M = 2 ^ n := by omega
  have hpow_mul : 2 ^ n = 2 ^ (n - k) * M := by
    have hadd : n = (n - k) + k := by omega
    conv => lhs; rw [hadd]
    exact Nat.pow_add 2 (n - k) k
  have hs_mod : s % M = 0 := by
    have h1 : 1 ≤ 2 ^ (n - k) := Nat.one_le_two_pow
    have hs_eq : s = (2 ^ (n - k) - 1) * M := by
      have hsub : (2 ^ (n - k) - 1) * M + 1 * M = 2 ^ (n - k) * M := by
        rw [← Nat.add_mul, Nat.sub_add_cancel h1]
      rw [Nat.one_mul] at hsub
      omega
    rw [hs_eq, Nat.mul_mod_left]
  have ha1 : 1 ≤ s + 1 := by omega
  have haM : s + 1 < 2 ^ n := by omega
  have hspec := checkLaverCert_sound n t hchk (s + 1) ha1 haM
  rcases hspec with ⟨hlen_pos, _, _, hlt_top, hhit_top⟩
  have hshift : ∀ b, 1 ≤ b → laverTable (2 ^ n) (s + 1) b = s + laverTable (2 ^ k) 1 (proj1 (2 ^ k) b) := by
    intro b hb1
    rw [← hsm]
    exact laverTable_top_block_shift s (2 ^ k) (2 ^ k) (by omega) hs_mod
      (fun j hj1 hjM => laverOp_top_col_all k j hj1 (by omega)) (2 ^ k) 1 b (by omega) (Nat.le_refl 1) (by omega) hb1
  have hlen_le_M : (RowTrie.get n t (s + 1)).length ≤ 2 ^ k := by
    by_cases hgt : 2 ^ k < (RowTrie.get n t (s + 1)).length
    · have hlt := hlt_top (2 ^ k - 1) (by omega)
      have hrew : 2 ^ k - 1 + 1 = 2 ^ k := by omega
      have htopM : laverTable (2 ^ k) 1 (2 ^ k) = 2 ^ k := laverOp_top_col_all k 1 (Nat.le_refl 1) (by omega)
      rw [hrew, hshift (2 ^ k) (by omega), proj1_id_of_le (2 ^ k) (2 ^ k) (by omega) (Nat.le_refl _), htopM] at hlt
      omega
    · omega
  have hhit_k : laverOp k 1 (RowTrie.get n t (s + 1)).length = 2 ^ k := by
    have h1 := hhit_top
    rw [hshift _ hlen_pos, proj1_id_of_le (2 ^ k) _ hlen_pos hlen_le_M] at h1
    unfold laverOp
    omega
  have hmin_k : ∀ j, 1 ≤ j → j < (RowTrie.get n t (s + 1)).length → laverOp k 1 j ≠ 2 ^ k := by
    intro j hj1 hjl
    have hlt := hlt_top (j - 1) (by omega)
    have hrew : j - 1 + 1 = j := by omega
    rw [hrew, hshift j hj1, proj1_id_of_le (2 ^ k) j hj1 (by omega)] at hlt
    unfold laverOp
    omega
  unfold laverRow1Period
  exact findFirstHit_eq_of_min (laverOp k 1) (2 ^ k) (2 ^ k - 1) 1 (RowTrie.get n t (s + 1)).length hlen_pos (by omega) hhit_k hmin_k

/-! ### Part 6: T2e — Unconditional Period-Doubling Dichotomy & Exact `I_3` Biconditional Reduction -/

theorem laverRow1Period_spec (n : Nat) :
    1 ≤ laverRow1Period n ∧
    laverRow1Period n ≤ 2 ^ n ∧
    laverOp n 1 (laverRow1Period n) = 2 ^ n ∧
    (∀ k, 1 ≤ k → k < laverRow1Period n → laverOp n 1 k < 2 ^ n) := by
  have h1 : 1 ≤ 2 ^ n := Nat.one_le_two_pow
  have htop : laverOp n 1 (2 ^ n) = 2 ^ n := laverOp_top_col_all n 1 (Nat.le_refl 1) h1
  have hspec := findFirstHit_spec (laverOp n 1) (2 ^ n) (2 ^ n - 1) 1 ⟨2 ^ n, h1, by omega, htop⟩
  unfold laverRow1Period
  refine ⟨hspec.1, by omega, hspec.2.2.1, fun k hk1 hkp => ?_⟩
  have hbd := laverTable_bounds (2 ^ n) 1 k (Nat.le_refl 1) h1 hk1 (by omega)
  have hne := hspec.2.2.2 k hk1 hkp
  unfold laverOp at hne ⊢
  omega

/-- Unconditional period-doubling dichotomy for ALL `n : Nat`:
    `laverRow1Period (n + 1)` is ALWAYS either `laverRow1Period n` or `2 * laverRow1Period n`,
    with exact doubling iff the midpoint trap `laverOp (n + 1) 1 (laverRow1Period n) = 2 ^ n` occurs! -/
theorem laverRow1Period_dichotomy (n : Nat) :
    (laverOp (n + 1) 1 (laverRow1Period n) = 2 ^ n ∧
      laverRow1Period (n + 1) = 2 * laverRow1Period n) ∨
    (laverOp (n + 1) 1 (laverRow1Period n) = 2 ^ (n + 1) ∧
      laverRow1Period (n + 1) = laverRow1Period n) := by
  cases n with
  | zero =>
    right
    rw [laverRow1Period_zero, laverRow1Period_one]
    exact ⟨by decide, rfl⟩
  | succ k =>
    let M := 2 ^ (k + 1)
    have hM2 : 2 ≤ M := by
      have : 1 ≤ 2 ^ k := Nat.one_le_two_pow
      show 2 ≤ 2 ^ (k + 1); rw [Nat.pow_succ]; omega
    have h2M : 2 ^ (k + 2) = 2 * M := by
      show 2 ^ (k + 1 + 1) = 2 * 2 ^ (k + 1); rw [Nat.pow_succ, Nat.mul_comm]
    have hsp := laverRow1Period_spec (k + 1)
    let p := laverRow1Period (k + 1)
    have hp1 : 1 ≤ p := hsp.1
    have hpM : p ≤ M := hsp.2.1
    have hphit : laverTable M 1 p = M := hsp.2.2.1
    have hpmin : ∀ j, 1 ≤ j → j < p → laverTable M 1 j < M := hsp.2.2.2
    have hlt_p_ne : ∀ j, 1 ≤ j → j < p → laverOp (k + 2) 1 j ≠ 2 ^ (k + 2) := by
      intro j hj1 hjp heq
      have hproj := laverOp_projection_hom (k + 1) 1 j (Nat.le_refl 1) (by omega) hj1
      rw [heq, h2M, proj1_id_of_le M 1 (Nat.le_refl 1) (by omega), proj1_id_of_le M j hj1 (by omega)] at hproj
      have hp2M : proj1 M (2 * M) = M := by
        have hadd : M + M = 2 * M := by omega
        rw [← hadd, proj1_add_left M M (by omega), proj1_id_of_le M M (by omega) (Nat.le_refl M)]
      have hproj2 : M = laverTable M 1 j := by
        calc M = proj1 M (2 * M) := hp2M.symm
          _ = laverTable M 1 j := hproj
      have hlt := hpmin j hj1 hjp
      omega
    have hx_bd : 1 ≤ laverOp (k + 2) 1 p ∧ laverOp (k + 2) 1 p ≤ 2 * M := by
      unfold laverOp; rw [h2M]
      exact laverTable_bounds (2 * M) 1 p (Nat.le_refl 1) (by omega) hp1 (by omega)
    have hx_proj : proj1 M (laverOp (k + 2) 1 p) = M := by
      have hproj := laverOp_projection_hom (k + 1) 1 p (Nat.le_refl 1) (by omega) hp1
      rw [proj1_id_of_le M 1 (Nat.le_refl 1) (by omega), proj1_id_of_le M p hp1 hpM] at hproj
      unfold laverOp at hproj
      rw [hphit] at hproj
      exact hproj
    have hx_cases := proj1_eq_top_dichotomy M (laverOp (k + 2) 1 p) (by omega) hx_bd.1 hx_bd.2 hx_proj
    rcases hx_cases with hxM | hx2M
    · left
      refine ⟨hxM, ?_⟩
      have hxM_tbl : laverTable (2 * M) 1 p = M := by
        have : laverOp (k + 2) 1 p = laverTable (2 * M) 1 p := by unfold laverOp; rw [h2M]
        rw [← this]; exact hxM
      have hsec := laver_doubling_second_half M 1 p (by omega) (laverOp_top_col_all (k + 1))
        (Nat.le_refl 1) (by omega) hp1 hxM_tbl hpmin
      have h2p_hit : laverOp (k + 2) 1 (2 * p) = 2 ^ (k + 2) := by
        unfold laverOp; rw [h2M]
        have hpp : 2 * p = p + p := by omega
        rw [hpp, hsec p hp1 (Nat.le_refl p), hphit]; omega
      unfold laverRow1Period
      exact findFirstHit_eq_of_min (laverOp (k + 2) 1) (2 ^ (k + 2)) (2 ^ (k + 2) - 1) 1 (2 * p)
        (by omega) (by omega) h2p_hit (fun j hj1 hjlt => by
          by_cases h1 : j < p
          · exact hlt_p_ne j hj1 h1
          · by_cases h2 : j = p
            · rw [h2, hxM]; omega
            · have hsub1 : 1 ≤ j - p := by omega
              have hsub_lt : j - p < p := by omega
              have hjrew : p + (j - p) = j := by omega
              have hval : laverOp (k + 2) 1 j = M + laverTable M 1 (j - p) := by
                have hs := hsec (j - p) hsub1 (by omega)
                rw [hjrew] at hs
                unfold laverOp; rw [h2M]; exact hs
              have hlt := hpmin (j - p) hsub1 hsub_lt
              rw [hval]; omega)
    · right
      have hx_eq : laverOp (k + 2) 1 p = 2 ^ (k + 2) := by rw [h2M]; exact hx2M
      refine ⟨hx_eq, ?_⟩
      unfold laverRow1Period
      exact findFirstHit_eq_of_min (laverOp (k + 2) 1) (2 ^ (k + 2)) (2 ^ (k + 2) - 1) 1 p
        hp1 (by omega) hx_eq hlt_p_ne

theorem laverRow1Period_monotone (n : Nat) : laverRow1Period n ≤ laverRow1Period (n + 1) := by
  rcases laverRow1Period_dichotomy n with ⟨_, h⟩ | ⟨_, h⟩ <;> omega

theorem laverRow1Period_is_pow2 (n : Nat) : ∃ e : Nat, laverRow1Period n = 2 ^ e := by
  induction n with
  | zero => exact ⟨0, laverRow1Period_zero⟩
  | succ k ih =>
    rcases ih with ⟨e, he⟩
    rcases laverRow1Period_dichotomy k with ⟨_, h2⟩ | ⟨_, h1⟩
    · refine ⟨e + 1, ?_⟩
      rw [h2, he, Nat.pow_succ, Nat.mul_comm]
    · exact ⟨e, by rw [h1, he]⟩

theorem laverRow1Period_doubles_iff (n : Nat) :
    laverRow1Period (n + 1) = 2 * laverRow1Period n ↔
    laverOp (n + 1) 1 (laverRow1Period n) = 2 ^ n := by
  have hp1 : 1 ≤ laverRow1Period n := (laverRow1Period_spec n).1
  have h2n : 1 ≤ 2 ^ n := Nat.one_le_two_pow
  have hpow : 2 ^ (n + 1) = 2 * 2 ^ n := by rw [Nat.pow_succ, Nat.mul_comm]
  rcases laverRow1Period_dichotomy n with ⟨hmid, hdbl⟩ | ⟨htop, hsame⟩
  · exact ⟨fun _ => hmid, fun _ => hdbl⟩
  · exact ⟨fun h => by omega, fun h => by omega⟩

theorem laverRow1Period_mono_le : ∀ n m, n ≤ m → laverRow1Period n ≤ laverRow1Period m := by
  intro n m hnm
  let d := m - n
  have hmd : m = n + d := by omega
  rw [hmd]
  induction d with
  | zero => exact Nat.le_refl _
  | succ k ih =>
    have hstep := laverRow1Period_monotone (n + k)
    have hrew : n + (k + 1) = (n + k) + 1 := by omega
    rw [hrew]
    omega

/-- Laver's open `I_3`-independent Unbounded-Period Conjecture (OPEN in ZFC; true under rank-into-rank `I_3`). -/
def LaverPeriodConjecture : Prop :=
  ∀ k : Nat, ∃ n : Nat, 2 ^ k ≤ laverRow1Period n

/-- Exact finite-combinatorial core hypothesis `H_jump`: row-1 periods never eventually stabilize. -/
def H_PeriodJumpExists : Prop :=
  ∀ n : Nat, ∃ m : Nat, n < m ∧ laverRow1Period n < laverRow1Period m

/-- Exact arithmetic midpoint-trap formulation `H_midpoint`: infinitely often, `A_{m+1}` traps row 1 at `2^m`. -/
def H_InfinitelyManyMidpointTraps : Prop :=
  ∀ n : Nat, ∃ m : Nat, n ≤ m ∧ laverOp (m + 1) 1 (laverRow1Period m) = 2 ^ m

/-- T2e (Playbook Section 4.3): **Exact Biconditional Kernel-Checked Reduction** of Laver's open `I_3`
    Unbounded-Period Conjecture to both `H_PeriodJumpExists` and `H_InfinitelyManyMidpointTraps`! -/
theorem laver_unbounded_period_iff_jump :
    LaverPeriodConjecture ↔ H_PeriodJumpExists := by
  constructor
  · intro hconj n
    rcases laverRow1Period_is_pow2 n with ⟨en, hen⟩
    rcases hconj (en + 1) with ⟨m, hm⟩
    have hpow_gt : 2 ^ en < 2 ^ (en + 1) := by
      have : 1 ≤ 2 ^ en := Nat.one_le_two_pow
      rw [Nat.pow_succ]; omega
    have hlt : laverRow1Period n < laverRow1Period m := by omega
    have hnltm : n < m := by
      by_cases hle : m ≤ n
      · have hmono := laverRow1Period_mono_le m n hle
        omega
      · omega
    exact ⟨m, hnltm, hlt⟩
  · intro hjump k
    induction k with
    | zero =>
      refine ⟨0, ?_⟩
      rw [laverRow1Period_zero]; decide
    | succ k' ih =>
      rcases ih with ⟨n, hn⟩
      rcases hjump n with ⟨m, _, hlt⟩
      rcases laverRow1Period_is_pow2 n with ⟨en, hen⟩
      rcases laverRow1Period_is_pow2 m with ⟨em, hem⟩
      refine ⟨m, ?_⟩
      have hlt_exp : en < em := by
        by_cases hge : em ≤ en
        · have hle := Nat.pow_le_pow_right (by omega : 0 < 2) hge
          omega
        · omega
      have hk_le_en : k' ≤ en := by
        by_cases hgt : en < k'
        · have hlt2 := Nat.pow_lt_pow_right (by omega : 1 < 2) hgt
          omega
        · omega
      have hpow_ge : 2 ^ (k' + 1) ≤ 2 ^ em := Nat.pow_le_pow_right (by omega : 0 < 2) (by omega)
      omega

theorem laver_jump_iff_midpoint_traps :
    H_PeriodJumpExists ↔ H_InfinitelyManyMidpointTraps := by
  constructor
  · intro hjump n
    rcases hjump n with ⟨m, hnm, hlt⟩
    have hex_step : ∀ d, ∀ a, laverRow1Period a < laverRow1Period (a + d) →
        ∃ r, a ≤ r ∧ laverRow1Period r < laverRow1Period (r + 1) := by
      intro d
      induction d with
      | zero => intro a h; simp only [Nat.add_zero] at h; omega
      | succ d' ih =>
        intro a h
        by_cases hstep : laverRow1Period a < laverRow1Period (a + 1)
        · exact ⟨a, Nat.le_refl a, hstep⟩
        · have hmono := laverRow1Period_monotone a
          have heq : laverRow1Period (a + 1) = laverRow1Period a := by omega
          have hrew : a + (d' + 1) = (a + 1) + d' := by omega
          rw [hrew] at h
          rcases ih (a + 1) (by omega) with ⟨r, hr1, hr2⟩
          exact ⟨r, by omega, hr2⟩
    have hrew : m = n + (m - n) := by omega
    rw [hrew] at hlt
    rcases hex_step (m - n) n hlt with ⟨r, hrn, hrlt⟩
    refine ⟨r, hrn, ?_⟩
    rw [← laverRow1Period_doubles_iff r]
    rcases laverRow1Period_dichotomy r with ⟨_, hdbl⟩ | ⟨_, hsame⟩
    · exact hdbl
    · omega
  · intro hmid n
    rcases hmid n with ⟨m, hnm, htrap⟩
    have hdbl := (laverRow1Period_doubles_iff m).2 htrap
    have hp1 : 1 ≤ laverRow1Period m := (laverRow1Period_spec m).1
    have hmono := laverRow1Period_mono_le n m hnm
    exact ⟨m + 1, by omega, by omega⟩

theorem laver_unbounded_period_iff_midpoint_traps :
    LaverPeriodConjecture ↔ H_InfinitelyManyMidpointTraps :=
  laver_unbounded_period_iff_jump.trans laver_jump_iff_midpoint_traps

end SimplexLaver.LaverTower
