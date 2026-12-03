module
-- SPDX-License-Identifier: Apache-2.0
-- Copyright (c) 2026 Alexander Stephen Donahue

public import SimplexLaver.LDAtlas.Laws
public import SimplexLaver.LDAtlas.Hall81
public import SimplexLaver.LDAtlas.Models
public import SimplexLaver.LDAtlas.ModelsCerts0
public import SimplexLaver.LDAtlas.ModelsCerts1
public import SimplexLaver.LDAtlas.ModelsCerts2
public import SimplexLaver.LDAtlas.ModelsCerts3
public import SimplexLaver.LDAtlas.Direct00
public import SimplexLaver.LDAtlas.Direct01
public import SimplexLaver.LDAtlas.Direct02
public import SimplexLaver.LDAtlas.Direct03
public import SimplexLaver.LDAtlas.Shards.Shard00
public import SimplexLaver.LDAtlas.Shards.Shard01
public import SimplexLaver.LDAtlas.Shards.Shard02
public import SimplexLaver.LDAtlas.Shards.Shard03
public import SimplexLaver.LDAtlas.Shards.Shard04
public import SimplexLaver.LDAtlas.Shards.Shard05
public import SimplexLaver.LDAtlas.Shards.Shard06
public import SimplexLaver.LDAtlas.Shards.Shard07
public import SimplexLaver.LDAtlas.Shards.Shard08
public import SimplexLaver.LDAtlas.Shards.Shard09
public import SimplexLaver.LDAtlas.Shards.Shard10
public import SimplexLaver.LDAtlas.Shards.Shard11
public import SimplexLaver.LDAtlas.Shards.Shard12
public import SimplexLaver.LDAtlas.Shards.Shard13
public import SimplexLaver.LDAtlas.Shards.Shard14
public import SimplexLaver.LDAtlas.Shards.Shard15
public import SimplexLaver.LDAtlas.Shards.Shard16
public import SimplexLaver.LDAtlas.Shards.Shard17
public import SimplexLaver.LDAtlas.Shards.Shard18
public import SimplexLaver.LDAtlas.Shards.Shard19
public import SimplexLaver.LDAtlas.Shards.Shard20
public import SimplexLaver.LDAtlas.Shards.Shard21
public import SimplexLaver.LDAtlas.Shards.Shard22
public import SimplexLaver.LDAtlas.Shards.Shard23
public import SimplexLaver.LDAtlas.Shards.Shard24
public import SimplexLaver.LDAtlas.Shards.Shard25
public import SimplexLaver.LDAtlas.Shards.Shard26

/-!
# Complete Self-Distributive Equational Implication Atlas (`M = 158`, `24806` Ordered Pairs)

Master module aggregating all `27` pairwise resolution shards covering
100% of the `24806` ordered pairs (`5753` implications + `19040` finite exotic
countermodels + `13` Marshall Hall-81 countermodels, `0` unresolved pairs).
-/

@[expose] public section
namespace SimplexLaver.LDAtlas

/-- Flagship LD-ETP structural separations & implications (including Hall-81 non-mediality
    and Laver `A_1 / A_2 / A_3` pre-periodicity hierarchy). -/
theorem ld_atlas_flagship_highlights :
    ImpliesLD Law_6 Law_4 ∧
    NotImpliesLD Law_6 Law_7 ∧
    NotImpliesLD Law_4 Law_7 ∧
    NotImpliesLD Law_5 Law_7 ∧
    NotImpliesLD Law_3 Law_2 ∧
    NotImpliesLD Law_2 Law_3 ∧
    ImpliesLD Law_18 Law_19 ∧
    ImpliesLD Law_19 Law_20 ∧
    NotImpliesLD Law_20 Law_19 ∧
    NotImpliesLD Law_23 Law_7 :=
  ⟨ld_imp_6_4, ld_nonimp_6_7, ld_nonimp_4_7, ld_nonimp_5_7, ld_nonimp_3_2, ld_nonimp_2_3, ld_imp_18_19, ld_imp_19_20, ld_nonimp_20_19, ld_nonimp_23_7⟩

end SimplexLaver.LDAtlas
