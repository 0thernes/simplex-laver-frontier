module
-- SPDX-License-Identifier: Apache-2.0
-- Copyright (c) 2026 Alexander Stephen Donahue

public import SimplexLaver.LDAtlas.Laws

/-!
# Minimal Finite Exotic LD-Witness Models (`42` Verified Algebras)

Each finite countermodel `(Fin n, witOp_w)` is kernel-certified to satisfy `IsLD`.
-/

@[expose] public section

namespace SimplexLaver.LDAtlas

open SimplexLaver

/-- Witness 0 (`ld_n2_000`, order `2`). -/
def witOp_0 (a b : Fin 2) : Fin 2 :=
  match a.val * 2 + b.val with
  | 0 => ⟨0, by decide⟩
  | 1 => ⟨0, by decide⟩
  | 2 => ⟨0, by decide⟩
  | _ => ⟨0, by decide⟩
theorem witIsLD_0 : IsLD witOp_0 := by unfold IsLD; decide

/-- Witness 1 (`ld_n2_001`, order `2`). -/
def witOp_1 (a b : Fin 2) : Fin 2 :=
  match a.val * 2 + b.val with
  | 0 => ⟨0, by decide⟩
  | 1 => ⟨0, by decide⟩
  | 2 => ⟨0, by decide⟩
  | _ => ⟨1, by decide⟩
theorem witIsLD_1 : IsLD witOp_1 := by unfold IsLD; decide

/-- Witness 2 (`ld_n2_002`, order `2`). -/
def witOp_2 (a b : Fin 2) : Fin 2 :=
  match a.val * 2 + b.val with
  | 0 => ⟨0, by decide⟩
  | 1 => ⟨0, by decide⟩
  | 2 => ⟨1, by decide⟩
  | _ => ⟨1, by decide⟩
theorem witIsLD_2 : IsLD witOp_2 := by unfold IsLD; decide

/-- Witness 3 (`ld_n2_003`, order `2`). -/
def witOp_3 (a b : Fin 2) : Fin 2 :=
  match a.val * 2 + b.val with
  | 0 => ⟨0, by decide⟩
  | 1 => ⟨1, by decide⟩
  | 2 => ⟨0, by decide⟩
  | _ => ⟨0, by decide⟩
theorem witIsLD_3 : IsLD witOp_3 := by unfold IsLD; decide

/-- Witness 4 (`ld_n2_004`, order `2`). -/
def witOp_4 (a b : Fin 2) : Fin 2 :=
  match a.val * 2 + b.val with
  | 0 => ⟨0, by decide⟩
  | 1 => ⟨1, by decide⟩
  | 2 => ⟨0, by decide⟩
  | _ => ⟨1, by decide⟩
theorem witIsLD_4 : IsLD witOp_4 := by unfold IsLD; decide

/-- Witness 5 (`ld_n2_005`, order `2`). -/
def witOp_5 (a b : Fin 2) : Fin 2 :=
  match a.val * 2 + b.val with
  | 0 => ⟨1, by decide⟩
  | 1 => ⟨0, by decide⟩
  | 2 => ⟨1, by decide⟩
  | _ => ⟨0, by decide⟩
theorem witIsLD_5 : IsLD witOp_5 := by unfold IsLD; decide

/-- Witness 6 (`ld_n3_001`, order `3`). -/
def witOp_6 (a b : Fin 3) : Fin 3 :=
  match a.val * 3 + b.val with
  | 0 => ⟨0, by decide⟩
  | 1 => ⟨0, by decide⟩
  | 2 => ⟨0, by decide⟩
  | 3 => ⟨0, by decide⟩
  | 4 => ⟨0, by decide⟩
  | 5 => ⟨0, by decide⟩
  | 6 => ⟨0, by decide⟩
  | 7 => ⟨0, by decide⟩
  | _ => ⟨1, by decide⟩
theorem witIsLD_6 : IsLD witOp_6 := by unfold IsLD; decide

/-- Witness 7 (`ld_n3_003`, order `3`). -/
def witOp_7 (a b : Fin 3) : Fin 3 :=
  match a.val * 3 + b.val with
  | 0 => ⟨0, by decide⟩
  | 1 => ⟨0, by decide⟩
  | 2 => ⟨0, by decide⟩
  | 3 => ⟨0, by decide⟩
  | 4 => ⟨0, by decide⟩
  | 5 => ⟨0, by decide⟩
  | 6 => ⟨0, by decide⟩
  | 7 => ⟨1, by decide⟩
  | _ => ⟨2, by decide⟩
theorem witIsLD_7 : IsLD witOp_7 := by unfold IsLD; decide

/-- Witness 8 (`ld_n3_004`, order `3`). -/
def witOp_8 (a b : Fin 3) : Fin 3 :=
  match a.val * 3 + b.val with
  | 0 => ⟨0, by decide⟩
  | 1 => ⟨0, by decide⟩
  | 2 => ⟨0, by decide⟩
  | 3 => ⟨0, by decide⟩
  | 4 => ⟨0, by decide⟩
  | 5 => ⟨0, by decide⟩
  | 6 => ⟨0, by decide⟩
  | 7 => ⟨2, by decide⟩
  | _ => ⟨0, by decide⟩
theorem witIsLD_8 : IsLD witOp_8 := by unfold IsLD; decide

/-- Witness 9 (`ld_n3_006`, order `3`). -/
def witOp_9 (a b : Fin 3) : Fin 3 :=
  match a.val * 3 + b.val with
  | 0 => ⟨0, by decide⟩
  | 1 => ⟨0, by decide⟩
  | 2 => ⟨0, by decide⟩
  | 3 => ⟨0, by decide⟩
  | 4 => ⟨0, by decide⟩
  | 5 => ⟨1, by decide⟩
  | 6 => ⟨0, by decide⟩
  | 7 => ⟨0, by decide⟩
  | _ => ⟨1, by decide⟩
theorem witIsLD_9 : IsLD witOp_9 := by unfold IsLD; decide

/-- Witness 10 (`ld_n3_014`, order `3`). -/
def witOp_10 (a b : Fin 3) : Fin 3 :=
  match a.val * 3 + b.val with
  | 0 => ⟨0, by decide⟩
  | 1 => ⟨0, by decide⟩
  | 2 => ⟨0, by decide⟩
  | 3 => ⟨0, by decide⟩
  | 4 => ⟨1, by decide⟩
  | 5 => ⟨2, by decide⟩
  | 6 => ⟨1, by decide⟩
  | 7 => ⟨1, by decide⟩
  | _ => ⟨1, by decide⟩
theorem witIsLD_10 : IsLD witOp_10 := by unfold IsLD; decide

/-- Witness 11 (`ld_n3_015`, order `3`). -/
def witOp_11 (a b : Fin 3) : Fin 3 :=
  match a.val * 3 + b.val with
  | 0 => ⟨0, by decide⟩
  | 1 => ⟨0, by decide⟩
  | 2 => ⟨0, by decide⟩
  | 3 => ⟨0, by decide⟩
  | 4 => ⟨1, by decide⟩
  | 5 => ⟨2, by decide⟩
  | 6 => ⟨2, by decide⟩
  | 7 => ⟨2, by decide⟩
  | _ => ⟨2, by decide⟩
theorem witIsLD_11 : IsLD witOp_11 := by unfold IsLD; decide

/-- Witness 12 (`ld_n3_017`, order `3`). -/
def witOp_12 (a b : Fin 3) : Fin 3 :=
  match a.val * 3 + b.val with
  | 0 => ⟨0, by decide⟩
  | 1 => ⟨0, by decide⟩
  | 2 => ⟨0, by decide⟩
  | 3 => ⟨1, by decide⟩
  | 4 => ⟨1, by decide⟩
  | 5 => ⟨0, by decide⟩
  | 6 => ⟨2, by decide⟩
  | 7 => ⟨2, by decide⟩
  | _ => ⟨2, by decide⟩
theorem witIsLD_12 : IsLD witOp_12 := by unfold IsLD; decide

/-- Witness 13 (`ld_n3_018`, order `3`). -/
def witOp_13 (a b : Fin 3) : Fin 3 :=
  match a.val * 3 + b.val with
  | 0 => ⟨0, by decide⟩
  | 1 => ⟨0, by decide⟩
  | 2 => ⟨0, by decide⟩
  | 3 => ⟨1, by decide⟩
  | 4 => ⟨1, by decide⟩
  | 5 => ⟨1, by decide⟩
  | 6 => ⟨1, by decide⟩
  | 7 => ⟨0, by decide⟩
  | _ => ⟨2, by decide⟩
theorem witIsLD_13 : IsLD witOp_13 := by unfold IsLD; decide

/-- Witness 14 (`ld_n3_020`, order `3`). -/
def witOp_14 (a b : Fin 3) : Fin 3 :=
  match a.val * 3 + b.val with
  | 0 => ⟨0, by decide⟩
  | 1 => ⟨0, by decide⟩
  | 2 => ⟨0, by decide⟩
  | 3 => ⟨2, by decide⟩
  | 4 => ⟨1, by decide⟩
  | 5 => ⟨1, by decide⟩
  | 6 => ⟨1, by decide⟩
  | 7 => ⟨2, by decide⟩
  | _ => ⟨2, by decide⟩
theorem witIsLD_14 : IsLD witOp_14 := by unfold IsLD; decide

/-- Witness 15 (`ld_n3_021`, order `3`). -/
def witOp_15 (a b : Fin 3) : Fin 3 :=
  match a.val * 3 + b.val with
  | 0 => ⟨0, by decide⟩
  | 1 => ⟨0, by decide⟩
  | 2 => ⟨1, by decide⟩
  | 3 => ⟨0, by decide⟩
  | 4 => ⟨0, by decide⟩
  | 5 => ⟨0, by decide⟩
  | 6 => ⟨0, by decide⟩
  | 7 => ⟨0, by decide⟩
  | _ => ⟨0, by decide⟩
theorem witIsLD_15 : IsLD witOp_15 := by unfold IsLD; decide

/-- Witness 16 (`ld_n3_022`, order `3`). -/
def witOp_16 (a b : Fin 3) : Fin 3 :=
  match a.val * 3 + b.val with
  | 0 => ⟨0, by decide⟩
  | 1 => ⟨0, by decide⟩
  | 2 => ⟨1, by decide⟩
  | 3 => ⟨0, by decide⟩
  | 4 => ⟨0, by decide⟩
  | 5 => ⟨0, by decide⟩
  | 6 => ⟨0, by decide⟩
  | 7 => ⟨0, by decide⟩
  | _ => ⟨1, by decide⟩
theorem witIsLD_16 : IsLD witOp_16 := by unfold IsLD; decide

/-- Witness 17 (`ld_n3_023`, order `3`). -/
def witOp_17 (a b : Fin 3) : Fin 3 :=
  match a.val * 3 + b.val with
  | 0 => ⟨0, by decide⟩
  | 1 => ⟨0, by decide⟩
  | 2 => ⟨1, by decide⟩
  | 3 => ⟨0, by decide⟩
  | 4 => ⟨0, by decide⟩
  | 5 => ⟨1, by decide⟩
  | 6 => ⟨0, by decide⟩
  | 7 => ⟨0, by decide⟩
  | _ => ⟨0, by decide⟩
theorem witIsLD_17 : IsLD witOp_17 := by unfold IsLD; decide

/-- Witness 18 (`ld_n3_024`, order `3`). -/
def witOp_18 (a b : Fin 3) : Fin 3 :=
  match a.val * 3 + b.val with
  | 0 => ⟨0, by decide⟩
  | 1 => ⟨0, by decide⟩
  | 2 => ⟨1, by decide⟩
  | 3 => ⟨0, by decide⟩
  | 4 => ⟨0, by decide⟩
  | 5 => ⟨1, by decide⟩
  | 6 => ⟨0, by decide⟩
  | 7 => ⟨0, by decide⟩
  | _ => ⟨1, by decide⟩
theorem witIsLD_18 : IsLD witOp_18 := by unfold IsLD; decide

/-- Witness 19 (`ld_n3_027`, order `3`). -/
def witOp_19 (a b : Fin 3) : Fin 3 :=
  match a.val * 3 + b.val with
  | 0 => ⟨0, by decide⟩
  | 1 => ⟨0, by decide⟩
  | 2 => ⟨2, by decide⟩
  | 3 => ⟨0, by decide⟩
  | 4 => ⟨0, by decide⟩
  | 5 => ⟨2, by decide⟩
  | 6 => ⟨0, by decide⟩
  | 7 => ⟨1, by decide⟩
  | _ => ⟨2, by decide⟩
theorem witIsLD_19 : IsLD witOp_19 := by unfold IsLD; decide

/-- Witness 20 (`ld_n3_030`, order `3`). -/
def witOp_20 (a b : Fin 3) : Fin 3 :=
  match a.val * 3 + b.val with
  | 0 => ⟨0, by decide⟩
  | 1 => ⟨0, by decide⟩
  | 2 => ⟨2, by decide⟩
  | 3 => ⟨0, by decide⟩
  | 4 => ⟨1, by decide⟩
  | 5 => ⟨2, by decide⟩
  | 6 => ⟨0, by decide⟩
  | 7 => ⟨1, by decide⟩
  | _ => ⟨2, by decide⟩
theorem witIsLD_20 : IsLD witOp_20 := by unfold IsLD; decide

/-- Witness 21 (`ld_n3_034`, order `3`). -/
def witOp_21 (a b : Fin 3) : Fin 3 :=
  match a.val * 3 + b.val with
  | 0 => ⟨0, by decide⟩
  | 1 => ⟨1, by decide⟩
  | 2 => ⟨1, by decide⟩
  | 3 => ⟨0, by decide⟩
  | 4 => ⟨1, by decide⟩
  | 5 => ⟨2, by decide⟩
  | 6 => ⟨0, by decide⟩
  | 7 => ⟨1, by decide⟩
  | _ => ⟨2, by decide⟩
theorem witIsLD_21 : IsLD witOp_21 := by unfold IsLD; decide

/-- Witness 22 (`ld_n3_037`, order `3`). -/
def witOp_22 (a b : Fin 3) : Fin 3 :=
  match a.val * 3 + b.val with
  | 0 => ⟨0, by decide⟩
  | 1 => ⟨1, by decide⟩
  | 2 => ⟨2, by decide⟩
  | 3 => ⟨0, by decide⟩
  | 4 => ⟨0, by decide⟩
  | 5 => ⟨0, by decide⟩
  | 6 => ⟨0, by decide⟩
  | 7 => ⟨1, by decide⟩
  | _ => ⟨2, by decide⟩
theorem witIsLD_22 : IsLD witOp_22 := by unfold IsLD; decide

/-- Witness 23 (`ld_n3_041`, order `3`). -/
def witOp_23 (a b : Fin 3) : Fin 3 :=
  match a.val * 3 + b.val with
  | 0 => ⟨0, by decide⟩
  | 1 => ⟨1, by decide⟩
  | 2 => ⟨2, by decide⟩
  | 3 => ⟨0, by decide⟩
  | 4 => ⟨1, by decide⟩
  | 5 => ⟨2, by decide⟩
  | 6 => ⟨1, by decide⟩
  | 7 => ⟨0, by decide⟩
  | _ => ⟨2, by decide⟩
theorem witIsLD_23 : IsLD witOp_23 := by unfold IsLD; decide

/-- Witness 24 (`ld_n3_045`, order `3`). -/
def witOp_24 (a b : Fin 3) : Fin 3 :=
  match a.val * 3 + b.val with
  | 0 => ⟨0, by decide⟩
  | 1 => ⟨2, by decide⟩
  | 2 => ⟨1, by decide⟩
  | 3 => ⟨2, by decide⟩
  | 4 => ⟨1, by decide⟩
  | 5 => ⟨0, by decide⟩
  | 6 => ⟨1, by decide⟩
  | 7 => ⟨0, by decide⟩
  | _ => ⟨2, by decide⟩
theorem witIsLD_24 : IsLD witOp_24 := by unfold IsLD; decide

/-- Witness 25 (`ld_n3_047`, order `3`). -/
def witOp_25 (a b : Fin 3) : Fin 3 :=
  match a.val * 3 + b.val with
  | 0 => ⟨1, by decide⟩
  | 1 => ⟨2, by decide⟩
  | 2 => ⟨0, by decide⟩
  | 3 => ⟨1, by decide⟩
  | 4 => ⟨2, by decide⟩
  | 5 => ⟨0, by decide⟩
  | 6 => ⟨1, by decide⟩
  | 7 => ⟨2, by decide⟩
  | _ => ⟨0, by decide⟩
theorem witIsLD_25 : IsLD witOp_25 := by unfold IsLD; decide

/-- Witness 26 (`rack_n4_002`, order `4`). -/
def witOp_26 (a b : Fin 4) : Fin 4 :=
  match a.val * 4 + b.val with
  | 0 => ⟨0, by decide⟩
  | 1 => ⟨1, by decide⟩
  | 2 => ⟨2, by decide⟩
  | 3 => ⟨3, by decide⟩
  | 4 => ⟨0, by decide⟩
  | 5 => ⟨1, by decide⟩
  | 6 => ⟨2, by decide⟩
  | 7 => ⟨3, by decide⟩
  | 8 => ⟨0, by decide⟩
  | 9 => ⟨1, by decide⟩
  | 10 => ⟨2, by decide⟩
  | 11 => ⟨3, by decide⟩
  | 12 => ⟨1, by decide⟩
  | 13 => ⟨2, by decide⟩
  | 14 => ⟨0, by decide⟩
  | _ => ⟨3, by decide⟩
theorem witIsLD_26 : IsLD witOp_26 := by unfold IsLD; decide

/-- Witness 27 (`rack_n4_007`, order `4`). -/
def witOp_27 (a b : Fin 4) : Fin 4 :=
  match a.val * 4 + b.val with
  | 0 => ⟨0, by decide⟩
  | 1 => ⟨1, by decide⟩
  | 2 => ⟨2, by decide⟩
  | 3 => ⟨3, by decide⟩
  | 4 => ⟨0, by decide⟩
  | 5 => ⟨1, by decide⟩
  | 6 => ⟨3, by decide⟩
  | 7 => ⟨2, by decide⟩
  | 8 => ⟨0, by decide⟩
  | 9 => ⟨3, by decide⟩
  | 10 => ⟨2, by decide⟩
  | 11 => ⟨1, by decide⟩
  | 12 => ⟨0, by decide⟩
  | 13 => ⟨2, by decide⟩
  | 14 => ⟨1, by decide⟩
  | _ => ⟨3, by decide⟩
theorem witIsLD_27 : IsLD witOp_27 := by unfold IsLD; decide

/-- Witness 28 (`rack_n4_014`, order `4`). -/
def witOp_28 (a b : Fin 4) : Fin 4 :=
  match a.val * 4 + b.val with
  | 0 => ⟨0, by decide⟩
  | 1 => ⟨2, by decide⟩
  | 2 => ⟨3, by decide⟩
  | 3 => ⟨1, by decide⟩
  | 4 => ⟨3, by decide⟩
  | 5 => ⟨1, by decide⟩
  | 6 => ⟨0, by decide⟩
  | 7 => ⟨2, by decide⟩
  | 8 => ⟨1, by decide⟩
  | 9 => ⟨3, by decide⟩
  | 10 => ⟨2, by decide⟩
  | 11 => ⟨0, by decide⟩
  | 12 => ⟨2, by decide⟩
  | 13 => ⟨0, by decide⟩
  | 14 => ⟨1, by decide⟩
  | _ => ⟨3, by decide⟩
theorem witIsLD_28 : IsLD witOp_28 := by unfold IsLD; decide

/-- Witness 29 (`rack_n4_018`, order `4`). -/
def witOp_29 (a b : Fin 4) : Fin 4 :=
  match a.val * 4 + b.val with
  | 0 => ⟨1, by decide⟩
  | 1 => ⟨2, by decide⟩
  | 2 => ⟨3, by decide⟩
  | 3 => ⟨0, by decide⟩
  | 4 => ⟨1, by decide⟩
  | 5 => ⟨2, by decide⟩
  | 6 => ⟨3, by decide⟩
  | 7 => ⟨0, by decide⟩
  | 8 => ⟨1, by decide⟩
  | 9 => ⟨2, by decide⟩
  | 10 => ⟨3, by decide⟩
  | 11 => ⟨0, by decide⟩
  | 12 => ⟨1, by decide⟩
  | 13 => ⟨2, by decide⟩
  | 14 => ⟨3, by decide⟩
  | _ => ⟨0, by decide⟩
theorem witIsLD_29 : IsLD witOp_29 := by unfold IsLD; decide

/-- Witness 30 (`ext_n4_078`, order `4`). -/
def witOp_30 (a b : Fin 4) : Fin 4 :=
  match a.val * 4 + b.val with
  | 0 => ⟨0, by decide⟩
  | 1 => ⟨0, by decide⟩
  | 2 => ⟨0, by decide⟩
  | 3 => ⟨3, by decide⟩
  | 4 => ⟨0, by decide⟩
  | 5 => ⟨0, by decide⟩
  | 6 => ⟨0, by decide⟩
  | 7 => ⟨3, by decide⟩
  | 8 => ⟨0, by decide⟩
  | 9 => ⟨0, by decide⟩
  | 10 => ⟨1, by decide⟩
  | 11 => ⟨3, by decide⟩
  | 12 => ⟨0, by decide⟩
  | 13 => ⟨1, by decide⟩
  | 14 => ⟨2, by decide⟩
  | _ => ⟨3, by decide⟩
theorem witIsLD_30 : IsLD witOp_30 := by unfold IsLD; decide

/-- Witness 31 (`nilpotent_shift_m4`, order `4`). -/
def witOp_31 (a b : Fin 4) : Fin 4 :=
  match a.val * 4 + b.val with
  | 0 => ⟨1, by decide⟩
  | 1 => ⟨2, by decide⟩
  | 2 => ⟨3, by decide⟩
  | 3 => ⟨3, by decide⟩
  | 4 => ⟨1, by decide⟩
  | 5 => ⟨2, by decide⟩
  | 6 => ⟨3, by decide⟩
  | 7 => ⟨3, by decide⟩
  | 8 => ⟨1, by decide⟩
  | 9 => ⟨2, by decide⟩
  | 10 => ⟨3, by decide⟩
  | 11 => ⟨3, by decide⟩
  | 12 => ⟨1, by decide⟩
  | 13 => ⟨2, by decide⟩
  | 14 => ⟨3, by decide⟩
  | _ => ⟨3, by decide⟩
theorem witIsLD_31 : IsLD witOp_31 := by unfold IsLD; decide

/-- Witness 32 (`alex_m5_a2`, order `5`). -/
def witOp_32 (a b : Fin 5) : Fin 5 :=
  match a.val * 5 + b.val with
  | 0 => ⟨0, by decide⟩
  | 1 => ⟨2, by decide⟩
  | 2 => ⟨4, by decide⟩
  | 3 => ⟨1, by decide⟩
  | 4 => ⟨3, by decide⟩
  | 5 => ⟨4, by decide⟩
  | 6 => ⟨1, by decide⟩
  | 7 => ⟨3, by decide⟩
  | 8 => ⟨0, by decide⟩
  | 9 => ⟨2, by decide⟩
  | 10 => ⟨3, by decide⟩
  | 11 => ⟨0, by decide⟩
  | 12 => ⟨2, by decide⟩
  | 13 => ⟨4, by decide⟩
  | 14 => ⟨1, by decide⟩
  | 15 => ⟨2, by decide⟩
  | 16 => ⟨4, by decide⟩
  | 17 => ⟨1, by decide⟩
  | 18 => ⟨3, by decide⟩
  | 19 => ⟨0, by decide⟩
  | 20 => ⟨1, by decide⟩
  | 21 => ⟨3, by decide⟩
  | 22 => ⟨0, by decide⟩
  | 23 => ⟨2, by decide⟩
  | _ => ⟨4, by decide⟩
theorem witIsLD_32 : IsLD witOp_32 := by unfold IsLD; decide

/-- Witness 33 (`alex_m5_a3`, order `5`). -/
def witOp_33 (a b : Fin 5) : Fin 5 :=
  match a.val * 5 + b.val with
  | 0 => ⟨0, by decide⟩
  | 1 => ⟨3, by decide⟩
  | 2 => ⟨1, by decide⟩
  | 3 => ⟨4, by decide⟩
  | 4 => ⟨2, by decide⟩
  | 5 => ⟨3, by decide⟩
  | 6 => ⟨1, by decide⟩
  | 7 => ⟨4, by decide⟩
  | 8 => ⟨2, by decide⟩
  | 9 => ⟨0, by decide⟩
  | 10 => ⟨1, by decide⟩
  | 11 => ⟨4, by decide⟩
  | 12 => ⟨2, by decide⟩
  | 13 => ⟨0, by decide⟩
  | 14 => ⟨3, by decide⟩
  | 15 => ⟨4, by decide⟩
  | 16 => ⟨2, by decide⟩
  | 17 => ⟨0, by decide⟩
  | 18 => ⟨3, by decide⟩
  | 19 => ⟨1, by decide⟩
  | 20 => ⟨2, by decide⟩
  | 21 => ⟨0, by decide⟩
  | 22 => ⟨3, by decide⟩
  | 23 => ⟨1, by decide⟩
  | _ => ⟨4, by decide⟩
theorem witIsLD_33 : IsLD witOp_33 := by unfold IsLD; decide

/-- Witness 34 (`shift_rack_m5`, order `5`). -/
def witOp_34 (a b : Fin 5) : Fin 5 :=
  match a.val * 5 + b.val with
  | 0 => ⟨1, by decide⟩
  | 1 => ⟨2, by decide⟩
  | 2 => ⟨3, by decide⟩
  | 3 => ⟨4, by decide⟩
  | 4 => ⟨0, by decide⟩
  | 5 => ⟨1, by decide⟩
  | 6 => ⟨2, by decide⟩
  | 7 => ⟨3, by decide⟩
  | 8 => ⟨4, by decide⟩
  | 9 => ⟨0, by decide⟩
  | 10 => ⟨1, by decide⟩
  | 11 => ⟨2, by decide⟩
  | 12 => ⟨3, by decide⟩
  | 13 => ⟨4, by decide⟩
  | 14 => ⟨0, by decide⟩
  | 15 => ⟨1, by decide⟩
  | 16 => ⟨2, by decide⟩
  | 17 => ⟨3, by decide⟩
  | 18 => ⟨4, by decide⟩
  | 19 => ⟨0, by decide⟩
  | 20 => ⟨1, by decide⟩
  | 21 => ⟨2, by decide⟩
  | 22 => ⟨3, by decide⟩
  | 23 => ⟨4, by decide⟩
  | _ => ⟨0, by decide⟩
theorem witIsLD_34 : IsLD witOp_34 := by unfold IsLD; decide

/-- Witness 35 (`nilpotent_shift_m5`, order `5`). -/
def witOp_35 (a b : Fin 5) : Fin 5 :=
  match a.val * 5 + b.val with
  | 0 => ⟨1, by decide⟩
  | 1 => ⟨2, by decide⟩
  | 2 => ⟨3, by decide⟩
  | 3 => ⟨4, by decide⟩
  | 4 => ⟨4, by decide⟩
  | 5 => ⟨1, by decide⟩
  | 6 => ⟨2, by decide⟩
  | 7 => ⟨3, by decide⟩
  | 8 => ⟨4, by decide⟩
  | 9 => ⟨4, by decide⟩
  | 10 => ⟨1, by decide⟩
  | 11 => ⟨2, by decide⟩
  | 12 => ⟨3, by decide⟩
  | 13 => ⟨4, by decide⟩
  | 14 => ⟨4, by decide⟩
  | 15 => ⟨1, by decide⟩
  | 16 => ⟨2, by decide⟩
  | 17 => ⟨3, by decide⟩
  | 18 => ⟨4, by decide⟩
  | 19 => ⟨4, by decide⟩
  | 20 => ⟨1, by decide⟩
  | 21 => ⟨2, by decide⟩
  | 22 => ⟨3, by decide⟩
  | 23 => ⟨4, by decide⟩
  | _ => ⟨4, by decide⟩
theorem witIsLD_35 : IsLD witOp_35 := by unfold IsLD; decide

/-- Witness 36 (`nilpotent_shift_m6`, order `6`). -/
def witOp_36 (a b : Fin 6) : Fin 6 :=
  match a.val * 6 + b.val with
  | 0 => ⟨1, by decide⟩
  | 1 => ⟨2, by decide⟩
  | 2 => ⟨3, by decide⟩
  | 3 => ⟨4, by decide⟩
  | 4 => ⟨5, by decide⟩
  | 5 => ⟨5, by decide⟩
  | 6 => ⟨1, by decide⟩
  | 7 => ⟨2, by decide⟩
  | 8 => ⟨3, by decide⟩
  | 9 => ⟨4, by decide⟩
  | 10 => ⟨5, by decide⟩
  | 11 => ⟨5, by decide⟩
  | 12 => ⟨1, by decide⟩
  | 13 => ⟨2, by decide⟩
  | 14 => ⟨3, by decide⟩
  | 15 => ⟨4, by decide⟩
  | 16 => ⟨5, by decide⟩
  | 17 => ⟨5, by decide⟩
  | 18 => ⟨1, by decide⟩
  | 19 => ⟨2, by decide⟩
  | 20 => ⟨3, by decide⟩
  | 21 => ⟨4, by decide⟩
  | 22 => ⟨5, by decide⟩
  | 23 => ⟨5, by decide⟩
  | 24 => ⟨1, by decide⟩
  | 25 => ⟨2, by decide⟩
  | 26 => ⟨3, by decide⟩
  | 27 => ⟨4, by decide⟩
  | 28 => ⟨5, by decide⟩
  | 29 => ⟨5, by decide⟩
  | 30 => ⟨1, by decide⟩
  | 31 => ⟨2, by decide⟩
  | 32 => ⟨3, by decide⟩
  | 33 => ⟨4, by decide⟩
  | 34 => ⟨5, by decide⟩
  | _ => ⟨5, by decide⟩
theorem witIsLD_36 : IsLD witOp_36 := by unfold IsLD; decide

/-- Witness 37 (`alex_m7_a2`, order `7`). -/
def witOp_37 (a b : Fin 7) : Fin 7 :=
  match a.val * 7 + b.val with
  | 0 => ⟨0, by decide⟩
  | 1 => ⟨2, by decide⟩
  | 2 => ⟨4, by decide⟩
  | 3 => ⟨6, by decide⟩
  | 4 => ⟨1, by decide⟩
  | 5 => ⟨3, by decide⟩
  | 6 => ⟨5, by decide⟩
  | 7 => ⟨6, by decide⟩
  | 8 => ⟨1, by decide⟩
  | 9 => ⟨3, by decide⟩
  | 10 => ⟨5, by decide⟩
  | 11 => ⟨0, by decide⟩
  | 12 => ⟨2, by decide⟩
  | 13 => ⟨4, by decide⟩
  | 14 => ⟨5, by decide⟩
  | 15 => ⟨0, by decide⟩
  | 16 => ⟨2, by decide⟩
  | 17 => ⟨4, by decide⟩
  | 18 => ⟨6, by decide⟩
  | 19 => ⟨1, by decide⟩
  | 20 => ⟨3, by decide⟩
  | 21 => ⟨4, by decide⟩
  | 22 => ⟨6, by decide⟩
  | 23 => ⟨1, by decide⟩
  | 24 => ⟨3, by decide⟩
  | 25 => ⟨5, by decide⟩
  | 26 => ⟨0, by decide⟩
  | 27 => ⟨2, by decide⟩
  | 28 => ⟨3, by decide⟩
  | 29 => ⟨5, by decide⟩
  | 30 => ⟨0, by decide⟩
  | 31 => ⟨2, by decide⟩
  | 32 => ⟨4, by decide⟩
  | 33 => ⟨6, by decide⟩
  | 34 => ⟨1, by decide⟩
  | 35 => ⟨2, by decide⟩
  | 36 => ⟨4, by decide⟩
  | 37 => ⟨6, by decide⟩
  | 38 => ⟨1, by decide⟩
  | 39 => ⟨3, by decide⟩
  | 40 => ⟨5, by decide⟩
  | 41 => ⟨0, by decide⟩
  | 42 => ⟨1, by decide⟩
  | 43 => ⟨3, by decide⟩
  | 44 => ⟨5, by decide⟩
  | 45 => ⟨0, by decide⟩
  | 46 => ⟨2, by decide⟩
  | 47 => ⟨4, by decide⟩
  | _ => ⟨6, by decide⟩
theorem witIsLD_37 : IsLD witOp_37 := by unfold IsLD; decide

/-- Witness 38 (`alex_m7_a4`, order `7`). -/
def witOp_38 (a b : Fin 7) : Fin 7 :=
  match a.val * 7 + b.val with
  | 0 => ⟨0, by decide⟩
  | 1 => ⟨4, by decide⟩
  | 2 => ⟨1, by decide⟩
  | 3 => ⟨5, by decide⟩
  | 4 => ⟨2, by decide⟩
  | 5 => ⟨6, by decide⟩
  | 6 => ⟨3, by decide⟩
  | 7 => ⟨4, by decide⟩
  | 8 => ⟨1, by decide⟩
  | 9 => ⟨5, by decide⟩
  | 10 => ⟨2, by decide⟩
  | 11 => ⟨6, by decide⟩
  | 12 => ⟨3, by decide⟩
  | 13 => ⟨0, by decide⟩
  | 14 => ⟨1, by decide⟩
  | 15 => ⟨5, by decide⟩
  | 16 => ⟨2, by decide⟩
  | 17 => ⟨6, by decide⟩
  | 18 => ⟨3, by decide⟩
  | 19 => ⟨0, by decide⟩
  | 20 => ⟨4, by decide⟩
  | 21 => ⟨5, by decide⟩
  | 22 => ⟨2, by decide⟩
  | 23 => ⟨6, by decide⟩
  | 24 => ⟨3, by decide⟩
  | 25 => ⟨0, by decide⟩
  | 26 => ⟨4, by decide⟩
  | 27 => ⟨1, by decide⟩
  | 28 => ⟨2, by decide⟩
  | 29 => ⟨6, by decide⟩
  | 30 => ⟨3, by decide⟩
  | 31 => ⟨0, by decide⟩
  | 32 => ⟨4, by decide⟩
  | 33 => ⟨1, by decide⟩
  | 34 => ⟨5, by decide⟩
  | 35 => ⟨6, by decide⟩
  | 36 => ⟨3, by decide⟩
  | 37 => ⟨0, by decide⟩
  | 38 => ⟨4, by decide⟩
  | 39 => ⟨1, by decide⟩
  | 40 => ⟨5, by decide⟩
  | 41 => ⟨2, by decide⟩
  | 42 => ⟨3, by decide⟩
  | 43 => ⟨0, by decide⟩
  | 44 => ⟨4, by decide⟩
  | 45 => ⟨1, by decide⟩
  | 46 => ⟨5, by decide⟩
  | 47 => ⟨2, by decide⟩
  | _ => ⟨6, by decide⟩
theorem witIsLD_38 : IsLD witOp_38 := by unfold IsLD; decide

/-- Witness 39 (`shift_rack_m7`, order `7`). -/
def witOp_39 (a b : Fin 7) : Fin 7 :=
  match a.val * 7 + b.val with
  | 0 => ⟨1, by decide⟩
  | 1 => ⟨2, by decide⟩
  | 2 => ⟨3, by decide⟩
  | 3 => ⟨4, by decide⟩
  | 4 => ⟨5, by decide⟩
  | 5 => ⟨6, by decide⟩
  | 6 => ⟨0, by decide⟩
  | 7 => ⟨1, by decide⟩
  | 8 => ⟨2, by decide⟩
  | 9 => ⟨3, by decide⟩
  | 10 => ⟨4, by decide⟩
  | 11 => ⟨5, by decide⟩
  | 12 => ⟨6, by decide⟩
  | 13 => ⟨0, by decide⟩
  | 14 => ⟨1, by decide⟩
  | 15 => ⟨2, by decide⟩
  | 16 => ⟨3, by decide⟩
  | 17 => ⟨4, by decide⟩
  | 18 => ⟨5, by decide⟩
  | 19 => ⟨6, by decide⟩
  | 20 => ⟨0, by decide⟩
  | 21 => ⟨1, by decide⟩
  | 22 => ⟨2, by decide⟩
  | 23 => ⟨3, by decide⟩
  | 24 => ⟨4, by decide⟩
  | 25 => ⟨5, by decide⟩
  | 26 => ⟨6, by decide⟩
  | 27 => ⟨0, by decide⟩
  | 28 => ⟨1, by decide⟩
  | 29 => ⟨2, by decide⟩
  | 30 => ⟨3, by decide⟩
  | 31 => ⟨4, by decide⟩
  | 32 => ⟨5, by decide⟩
  | 33 => ⟨6, by decide⟩
  | 34 => ⟨0, by decide⟩
  | 35 => ⟨1, by decide⟩
  | 36 => ⟨2, by decide⟩
  | 37 => ⟨3, by decide⟩
  | 38 => ⟨4, by decide⟩
  | 39 => ⟨5, by decide⟩
  | 40 => ⟨6, by decide⟩
  | 41 => ⟨0, by decide⟩
  | 42 => ⟨1, by decide⟩
  | 43 => ⟨2, by decide⟩
  | 44 => ⟨3, by decide⟩
  | 45 => ⟨4, by decide⟩
  | 46 => ⟨5, by decide⟩
  | 47 => ⟨6, by decide⟩
  | _ => ⟨0, by decide⟩
theorem witIsLD_39 : IsLD witOp_39 := by unfold IsLD; decide

/-- Witness 40 (`shift_rack_m8`, order `8`). -/
def witOp_40 (a b : Fin 8) : Fin 8 :=
  match a.val * 8 + b.val with
  | 0 => ⟨1, by decide⟩
  | 1 => ⟨2, by decide⟩
  | 2 => ⟨3, by decide⟩
  | 3 => ⟨4, by decide⟩
  | 4 => ⟨5, by decide⟩
  | 5 => ⟨6, by decide⟩
  | 6 => ⟨7, by decide⟩
  | 7 => ⟨0, by decide⟩
  | 8 => ⟨1, by decide⟩
  | 9 => ⟨2, by decide⟩
  | 10 => ⟨3, by decide⟩
  | 11 => ⟨4, by decide⟩
  | 12 => ⟨5, by decide⟩
  | 13 => ⟨6, by decide⟩
  | 14 => ⟨7, by decide⟩
  | 15 => ⟨0, by decide⟩
  | 16 => ⟨1, by decide⟩
  | 17 => ⟨2, by decide⟩
  | 18 => ⟨3, by decide⟩
  | 19 => ⟨4, by decide⟩
  | 20 => ⟨5, by decide⟩
  | 21 => ⟨6, by decide⟩
  | 22 => ⟨7, by decide⟩
  | 23 => ⟨0, by decide⟩
  | 24 => ⟨1, by decide⟩
  | 25 => ⟨2, by decide⟩
  | 26 => ⟨3, by decide⟩
  | 27 => ⟨4, by decide⟩
  | 28 => ⟨5, by decide⟩
  | 29 => ⟨6, by decide⟩
  | 30 => ⟨7, by decide⟩
  | 31 => ⟨0, by decide⟩
  | 32 => ⟨1, by decide⟩
  | 33 => ⟨2, by decide⟩
  | 34 => ⟨3, by decide⟩
  | 35 => ⟨4, by decide⟩
  | 36 => ⟨5, by decide⟩
  | 37 => ⟨6, by decide⟩
  | 38 => ⟨7, by decide⟩
  | 39 => ⟨0, by decide⟩
  | 40 => ⟨1, by decide⟩
  | 41 => ⟨2, by decide⟩
  | 42 => ⟨3, by decide⟩
  | 43 => ⟨4, by decide⟩
  | 44 => ⟨5, by decide⟩
  | 45 => ⟨6, by decide⟩
  | 46 => ⟨7, by decide⟩
  | 47 => ⟨0, by decide⟩
  | 48 => ⟨1, by decide⟩
  | 49 => ⟨2, by decide⟩
  | 50 => ⟨3, by decide⟩
  | 51 => ⟨4, by decide⟩
  | 52 => ⟨5, by decide⟩
  | 53 => ⟨6, by decide⟩
  | 54 => ⟨7, by decide⟩
  | 55 => ⟨0, by decide⟩
  | 56 => ⟨1, by decide⟩
  | 57 => ⟨2, by decide⟩
  | 58 => ⟨3, by decide⟩
  | 59 => ⟨4, by decide⟩
  | 60 => ⟨5, by decide⟩
  | 61 => ⟨6, by decide⟩
  | 62 => ⟨7, by decide⟩
  | _ => ⟨0, by decide⟩
theorem witIsLD_40 : IsLD witOp_40 := by unfold IsLD; decide

/-- Witness 41 (`a4_3cycles_quandle_8`, order `8`). -/
def witOp_41 (a b : Fin 8) : Fin 8 :=
  match a.val * 8 + b.val with
  | 0 => ⟨0, by decide⟩
  | 1 => ⟨1, by decide⟩
  | 2 => ⟨6, by decide⟩
  | 3 => ⟨7, by decide⟩
  | 4 => ⟨3, by decide⟩
  | 5 => ⟨2, by decide⟩
  | 6 => ⟨5, by decide⟩
  | 7 => ⟨4, by decide⟩
  | 8 => ⟨0, by decide⟩
  | 9 => ⟨1, by decide⟩
  | 10 => ⟨5, by decide⟩
  | 11 => ⟨4, by decide⟩
  | 12 => ⟨7, by decide⟩
  | 13 => ⟨6, by decide⟩
  | 14 => ⟨2, by decide⟩
  | 15 => ⟨3, by decide⟩
  | 16 => ⟨7, by decide⟩
  | 17 => ⟨6, by decide⟩
  | 18 => ⟨2, by decide⟩
  | 19 => ⟨3, by decide⟩
  | 20 => ⟨0, by decide⟩
  | 21 => ⟨1, by decide⟩
  | 22 => ⟨5, by decide⟩
  | 23 => ⟨4, by decide⟩
  | 24 => ⟨4, by decide⟩
  | 25 => ⟨5, by decide⟩
  | 26 => ⟨2, by decide⟩
  | 27 => ⟨3, by decide⟩
  | 28 => ⟨7, by decide⟩
  | 29 => ⟨6, by decide⟩
  | 30 => ⟨1, by decide⟩
  | 31 => ⟨0, by decide⟩
  | 32 => ⟨7, by decide⟩
  | 33 => ⟨6, by decide⟩
  | 34 => ⟨1, by decide⟩
  | 35 => ⟨0, by decide⟩
  | 36 => ⟨4, by decide⟩
  | 37 => ⟨5, by decide⟩
  | 38 => ⟨2, by decide⟩
  | 39 => ⟨3, by decide⟩
  | 40 => ⟨3, by decide⟩
  | 41 => ⟨2, by decide⟩
  | 42 => ⟨6, by decide⟩
  | 43 => ⟨7, by decide⟩
  | 44 => ⟨4, by decide⟩
  | 45 => ⟨5, by decide⟩
  | 46 => ⟨1, by decide⟩
  | 47 => ⟨0, by decide⟩
  | 48 => ⟨4, by decide⟩
  | 49 => ⟨5, by decide⟩
  | 50 => ⟨1, by decide⟩
  | 51 => ⟨0, by decide⟩
  | 52 => ⟨3, by decide⟩
  | 53 => ⟨2, by decide⟩
  | 54 => ⟨6, by decide⟩
  | 55 => ⟨7, by decide⟩
  | 56 => ⟨3, by decide⟩
  | 57 => ⟨2, by decide⟩
  | 58 => ⟨5, by decide⟩
  | 59 => ⟨4, by decide⟩
  | 60 => ⟨0, by decide⟩
  | 61 => ⟨1, by decide⟩
  | 62 => ⟨6, by decide⟩
  | _ => ⟨7, by decide⟩
theorem witIsLD_41 : IsLD witOp_41 := by unfold IsLD; decide

end SimplexLaver.LDAtlas
