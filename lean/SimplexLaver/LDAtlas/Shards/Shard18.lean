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

/-!
# LD-ETP Pairwise Resolution Shard 18 (Source Laws `108 .. 113`)
-/

@[expose] public section
namespace SimplexLaver.LDAtlas

theorem ld_imp_108_0 : ImpliesLD Law_108 Law_0 := direct_108_0
theorem ld_nonimp_108_1 : NotImpliesLD Law_108 Law_1 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_108 witRefutes_0_1
theorem ld_nonimp_108_2 : NotImpliesLD Law_108 Law_2 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_108 witRefutes_0_2
theorem ld_nonimp_108_3 : NotImpliesLD Law_108 Law_3 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_108 witRefutes_0_3
theorem ld_imp_108_4 : ImpliesLD Law_108 Law_4 := direct_108_4
theorem ld_imp_108_5 : ImpliesLD Law_108 Law_5 := direct_108_5
theorem ld_nonimp_108_6 : NotImpliesLD Law_108 Law_6 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_108 witRefutes_2_6
theorem ld_imp_108_7 : ImpliesLD Law_108 Law_7 := direct_108_7
theorem ld_nonimp_108_8 : NotImpliesLD Law_108 Law_8 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_108 witRefutes_0_8
theorem ld_nonimp_108_9 : NotImpliesLD Law_108 Law_9 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_108 witRefutes_0_9
theorem ld_nonimp_108_10 : NotImpliesLD Law_108 Law_10 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_108 witRefutes_2_10
theorem ld_nonimp_108_11 : NotImpliesLD Law_108 Law_11 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_108 witRefutes_2_11
theorem ld_imp_108_12 : ImpliesLD Law_108 Law_12 := direct_108_12
theorem ld_nonimp_108_13 : NotImpliesLD Law_108 Law_13 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_108 witRefutes_2_13
theorem ld_imp_108_14 : ImpliesLD Law_108 Law_14 := direct_108_14
theorem ld_nonimp_108_15 : NotImpliesLD Law_108 Law_15 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_108 witRefutes_0_15
theorem ld_nonimp_108_16 : NotImpliesLD Law_108 Law_16 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_108 witRefutes_0_16
theorem ld_nonimp_108_17 : NotImpliesLD Law_108 Law_17 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_108 witRefutes_0_17
theorem ld_imp_108_18 : ImpliesLD Law_108 Law_18 := direct_108_18
theorem ld_imp_108_19 : ImpliesLD Law_108 Law_19 := direct_108_19
theorem ld_imp_108_20 : ImpliesLD Law_108 Law_20 := direct_108_20
theorem ld_imp_108_21 : ImpliesLD Law_108 Law_21 := direct_108_21
theorem ld_imp_108_22 : ImpliesLD Law_108 Law_22 := direct_108_22
theorem ld_nonimp_108_23 : NotImpliesLD Law_108 Law_23 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_108 witRefutes_2_23
theorem ld_nonimp_108_24 : NotImpliesLD Law_108 Law_24 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_108 witRefutes_0_24
theorem ld_imp_108_25 : ImpliesLD Law_108 Law_25 := fun α op hld h => (direct_12_25 α op hld (direct_108_12 α op hld h))
theorem ld_imp_108_26 : ImpliesLD Law_108 Law_26 := fun α op hld h => (direct_12_26 α op hld (direct_108_12 α op hld h))
theorem ld_imp_108_27 : ImpliesLD Law_108 Law_27 := fun α op hld h => (direct_12_27 α op hld (direct_108_12 α op hld h))
theorem ld_imp_108_28 : ImpliesLD Law_108 Law_28 := fun α op hld h => (direct_12_28 α op hld (direct_108_12 α op hld h))
theorem ld_imp_108_29 : ImpliesLD Law_108 Law_29 := fun α op hld h => (direct_12_29 α op hld (direct_108_12 α op hld h))
theorem ld_imp_108_30 : ImpliesLD Law_108 Law_30 := fun α op hld h => (direct_5_30 α op hld (direct_108_5 α op hld h))
theorem ld_imp_108_31 : ImpliesLD Law_108 Law_31 := fun α op hld h => (direct_5_31 α op hld (direct_108_5 α op hld h))
theorem ld_imp_108_32 : ImpliesLD Law_108 Law_32 := fun α op hld h => (direct_5_32 α op hld (direct_108_5 α op hld h))
theorem ld_imp_108_33 : ImpliesLD Law_108 Law_33 := fun α op hld h => (direct_5_33 α op hld (direct_108_5 α op hld h))
theorem ld_imp_108_34 : ImpliesLD Law_108 Law_34 := fun α op hld h => (direct_5_34 α op hld (direct_108_5 α op hld h))
theorem ld_imp_108_35 : ImpliesLD Law_108 Law_35 := fun α op hld h => (direct_5_35 α op hld (direct_108_5 α op hld h))
theorem ld_imp_108_36 : ImpliesLD Law_108 Law_36 := fun α op hld h => (direct_5_36 α op hld (direct_108_5 α op hld h))
theorem ld_imp_108_37 : ImpliesLD Law_108 Law_37 := fun α op hld h => (direct_5_37 α op hld (direct_108_5 α op hld h))
theorem ld_imp_108_38 : ImpliesLD Law_108 Law_38 := fun α op hld h => (direct_5_38 α op hld (direct_108_5 α op hld h))
theorem ld_imp_108_39 : ImpliesLD Law_108 Law_39 := fun α op hld h => (direct_5_39 α op hld (direct_108_5 α op hld h))
theorem ld_imp_108_40 : ImpliesLD Law_108 Law_40 := fun α op hld h => (direct_5_40 α op hld (direct_108_5 α op hld h))
theorem ld_imp_108_41 : ImpliesLD Law_108 Law_41 := fun α op hld h => (direct_5_41 α op hld (direct_108_5 α op hld h))
theorem ld_imp_108_42 : ImpliesLD Law_108 Law_42 := fun α op hld h => (direct_12_42 α op hld (direct_108_12 α op hld h))
theorem ld_imp_108_43 : ImpliesLD Law_108 Law_43 := fun α op hld h => (direct_5_43 α op hld (direct_108_5 α op hld h))
theorem ld_imp_108_44 : ImpliesLD Law_108 Law_44 := fun α op hld h => (direct_5_44 α op hld (direct_108_5 α op hld h))
theorem ld_imp_108_45 : ImpliesLD Law_108 Law_45 := fun α op hld h => (direct_5_45 α op hld (direct_108_5 α op hld h))
theorem ld_imp_108_46 : ImpliesLD Law_108 Law_46 := fun α op hld h => (direct_5_46 α op hld (direct_108_5 α op hld h))
theorem ld_imp_108_47 : ImpliesLD Law_108 Law_47 := fun α op hld h => (direct_5_47 α op hld (direct_108_5 α op hld h))
theorem ld_imp_108_48 : ImpliesLD Law_108 Law_48 := fun α op hld h => (direct_5_48 α op hld (direct_108_5 α op hld h))
theorem ld_imp_108_49 : ImpliesLD Law_108 Law_49 := fun α op hld h => (direct_5_49 α op hld (direct_108_5 α op hld h))
theorem ld_imp_108_50 : ImpliesLD Law_108 Law_50 := fun α op hld h => (direct_5_50 α op hld (direct_108_5 α op hld h))
theorem ld_imp_108_51 : ImpliesLD Law_108 Law_51 := fun α op hld h => (direct_5_51 α op hld (direct_108_5 α op hld h))
theorem ld_imp_108_52 : ImpliesLD Law_108 Law_52 := fun α op hld h => (direct_5_52 α op hld (direct_108_5 α op hld h))
theorem ld_imp_108_53 : ImpliesLD Law_108 Law_53 := fun α op hld h => (direct_5_53 α op hld (direct_108_5 α op hld h))
theorem ld_nonimp_108_54 : NotImpliesLD Law_108 Law_54 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_108 witRefutes_0_54
theorem ld_nonimp_108_55 : NotImpliesLD Law_108 Law_55 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_108 witRefutes_0_55
theorem ld_nonimp_108_56 : NotImpliesLD Law_108 Law_56 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_108 witRefutes_0_56
theorem ld_nonimp_108_57 : NotImpliesLD Law_108 Law_57 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_108 witRefutes_0_57
theorem ld_imp_108_58 : ImpliesLD Law_108 Law_58 := fun α op hld h => (direct_12_58 α op hld (direct_108_12 α op hld h))
theorem ld_imp_108_59 : ImpliesLD Law_108 Law_59 := fun α op hld h => (direct_12_59 α op hld (direct_108_12 α op hld h))
theorem ld_imp_108_60 : ImpliesLD Law_108 Law_60 := fun α op hld h => (direct_12_60 α op hld (direct_108_12 α op hld h))
theorem ld_imp_108_61 : ImpliesLD Law_108 Law_61 := fun α op hld h => (direct_12_61 α op hld (direct_108_12 α op hld h))
theorem ld_imp_108_62 : ImpliesLD Law_108 Law_62 := fun α op hld h => (direct_12_62 α op hld (direct_108_12 α op hld h))
theorem ld_imp_108_63 : ImpliesLD Law_108 Law_63 := fun α op hld h => (direct_4_63 α op hld (direct_108_4 α op hld h))
theorem ld_imp_108_64 : ImpliesLD Law_108 Law_64 := fun α op hld h => (direct_4_64 α op hld (direct_108_4 α op hld h))
theorem ld_imp_108_65 : ImpliesLD Law_108 Law_65 := fun α op hld h => (direct_4_65 α op hld (direct_108_4 α op hld h))
theorem ld_imp_108_66 : ImpliesLD Law_108 Law_66 := fun α op hld h => (direct_4_66 α op hld (direct_108_4 α op hld h))
theorem ld_imp_108_67 : ImpliesLD Law_108 Law_67 := fun α op hld h => (direct_4_67 α op hld (direct_108_4 α op hld h))
theorem ld_imp_108_68 : ImpliesLD Law_108 Law_68 := fun α op hld h => (direct_4_68 α op hld (direct_108_4 α op hld h))
theorem ld_imp_108_69 : ImpliesLD Law_108 Law_69 := fun α op hld h => (direct_4_69 α op hld (direct_108_4 α op hld h))
theorem ld_imp_108_70 : ImpliesLD Law_108 Law_70 := fun α op hld h => (direct_4_70 α op hld (direct_108_4 α op hld h))
theorem ld_imp_108_71 : ImpliesLD Law_108 Law_71 := fun α op hld h => (direct_4_71 α op hld (direct_108_4 α op hld h))
theorem ld_imp_108_72 : ImpliesLD Law_108 Law_72 := fun α op hld h => (direct_4_72 α op hld (direct_108_4 α op hld h))
theorem ld_imp_108_73 : ImpliesLD Law_108 Law_73 := fun α op hld h => (direct_4_73 α op hld (direct_108_4 α op hld h))
theorem ld_imp_108_74 : ImpliesLD Law_108 Law_74 := fun α op hld h => (direct_4_74 α op hld (direct_108_4 α op hld h))
theorem ld_imp_108_75 : ImpliesLD Law_108 Law_75 := fun α op hld h => (direct_12_75 α op hld (direct_108_12 α op hld h))
theorem ld_imp_108_76 : ImpliesLD Law_108 Law_76 := fun α op hld h => (direct_12_76 α op hld (direct_108_12 α op hld h))
theorem ld_imp_108_77 : ImpliesLD Law_108 Law_77 := fun α op hld h => (direct_12_77 α op hld (direct_108_12 α op hld h))
theorem ld_imp_108_78 : ImpliesLD Law_108 Law_78 := fun α op hld h => (direct_76_78 α op hld (direct_12_76 α op hld (direct_108_12 α op hld h)))
theorem ld_imp_108_79 : ImpliesLD Law_108 Law_79 := fun α op hld h => (direct_5_79 α op hld (direct_108_5 α op hld h))
theorem ld_imp_108_80 : ImpliesLD Law_108 Law_80 := fun α op hld h => (direct_5_80 α op hld (direct_108_5 α op hld h))
theorem ld_nonimp_108_81 : NotImpliesLD Law_108 Law_81 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_108 witRefutes_0_81
theorem ld_nonimp_108_82 : NotImpliesLD Law_108 Law_82 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_108 witRefutes_0_82
theorem ld_nonimp_108_83 : NotImpliesLD Law_108 Law_83 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_108 witRefutes_0_83
theorem ld_nonimp_108_84 : NotImpliesLD Law_108 Law_84 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_108 witRefutes_0_84
theorem ld_imp_108_85 : ImpliesLD Law_108 Law_85 := fun α op hld h => (direct_5_85 α op hld (direct_108_5 α op hld h))
theorem ld_imp_108_86 : ImpliesLD Law_108 Law_86 := fun α op hld h => (direct_5_86 α op hld (direct_108_5 α op hld h))
theorem ld_imp_108_87 : ImpliesLD Law_108 Law_87 := fun α op hld h => (direct_5_87 α op hld (direct_108_5 α op hld h))
theorem ld_imp_108_88 : ImpliesLD Law_108 Law_88 := fun α op hld h => (direct_5_88 α op hld (direct_108_5 α op hld h))
theorem ld_nonimp_108_89 : NotImpliesLD Law_108 Law_89 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_108 witRefutes_0_89
theorem ld_nonimp_108_90 : NotImpliesLD Law_108 Law_90 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_108 witRefutes_2_90
theorem ld_imp_108_91 : ImpliesLD Law_108 Law_91 := fun α op hld h => (direct_12_91 α op hld (direct_108_12 α op hld h))
theorem ld_nonimp_108_92 : NotImpliesLD Law_108 Law_92 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_108 witRefutes_0_92
theorem ld_nonimp_108_93 : NotImpliesLD Law_108 Law_93 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_108 witRefutes_0_93
theorem ld_nonimp_108_94 : NotImpliesLD Law_108 Law_94 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_108 witRefutes_2_94
theorem ld_nonimp_108_95 : NotImpliesLD Law_108 Law_95 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_108 witRefutes_2_95
theorem ld_nonimp_108_96 : NotImpliesLD Law_108 Law_96 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_108 witRefutes_0_96
theorem ld_nonimp_108_97 : NotImpliesLD Law_108 Law_97 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_108 witRefutes_0_97
theorem ld_nonimp_108_98 : NotImpliesLD Law_108 Law_98 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_108 witRefutes_0_98
theorem ld_imp_108_99 : ImpliesLD Law_108 Law_99 := fun α op hld h => (direct_12_99 α op hld (direct_108_12 α op hld h))
theorem ld_imp_108_100 : ImpliesLD Law_108 Law_100 := fun α op hld h => (direct_12_100 α op hld (direct_108_12 α op hld h))
theorem ld_nonimp_108_101 : NotImpliesLD Law_108 Law_101 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_108 witRefutes_0_101
theorem ld_nonimp_108_102 : NotImpliesLD Law_108 Law_102 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_108 witRefutes_0_102
theorem ld_imp_108_103 : ImpliesLD Law_108 Law_103 := fun α op hld h => (direct_12_103 α op hld (direct_108_12 α op hld h))
theorem ld_imp_108_104 : ImpliesLD Law_108 Law_104 := direct_108_104
theorem ld_nonimp_108_105 : NotImpliesLD Law_108 Law_105 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_108 witRefutes_2_105
theorem ld_nonimp_108_106 : NotImpliesLD Law_108 Law_106 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_108 witRefutes_0_106
theorem ld_nonimp_108_107 : NotImpliesLD Law_108 Law_107 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_108 witRefutes_2_107
theorem ld_nonimp_108_109 : NotImpliesLD Law_108 Law_109 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_108 witRefutes_2_109
theorem ld_imp_108_110 : ImpliesLD Law_108 Law_110 := fun α op hld h => (direct_5_110 α op hld (direct_108_5 α op hld h))
theorem ld_nonimp_108_111 : NotImpliesLD Law_108 Law_111 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_108 witRefutes_2_111
theorem ld_imp_108_112 : ImpliesLD Law_108 Law_112 := fun α op hld h => (direct_12_112 α op hld (direct_108_12 α op hld h))
theorem ld_nonimp_108_113 : NotImpliesLD Law_108 Law_113 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_108 witRefutes_2_113
theorem ld_nonimp_108_114 : NotImpliesLD Law_108 Law_114 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_108 witRefutes_0_114
theorem ld_nonimp_108_115 : NotImpliesLD Law_108 Law_115 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_108 witRefutes_0_115
theorem ld_nonimp_108_116 : NotImpliesLD Law_108 Law_116 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_108 witRefutes_2_116
theorem ld_nonimp_108_117 : NotImpliesLD Law_108 Law_117 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_108 witRefutes_0_117
theorem ld_nonimp_108_118 : NotImpliesLD Law_108 Law_118 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_108 witRefutes_0_118
theorem ld_nonimp_108_119 : NotImpliesLD Law_108 Law_119 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_108 witRefutes_0_119
theorem ld_imp_108_120 : ImpliesLD Law_108 Law_120 := fun α op hld h => (direct_12_120 α op hld (direct_108_12 α op hld h))
theorem ld_nonimp_108_121 : NotImpliesLD Law_108 Law_121 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_108 witRefutes_2_121
theorem ld_nonimp_108_122 : NotImpliesLD Law_108 Law_122 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_108 witRefutes_2_122
theorem ld_imp_108_123 : ImpliesLD Law_108 Law_123 := fun α op hld h => (direct_12_123 α op hld (direct_108_12 α op hld h))
theorem ld_nonimp_108_124 : NotImpliesLD Law_108 Law_124 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_108 witRefutes_2_124
theorem ld_nonimp_108_125 : NotImpliesLD Law_108 Law_125 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_108 witRefutes_2_125
theorem ld_imp_108_126 : ImpliesLD Law_108 Law_126 := fun α op hld h => (direct_12_126 α op hld (direct_108_12 α op hld h))
theorem ld_nonimp_108_127 : NotImpliesLD Law_108 Law_127 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_108 witRefutes_2_127
theorem ld_nonimp_108_128 : NotImpliesLD Law_108 Law_128 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_108 witRefutes_2_128
theorem ld_imp_108_129 : ImpliesLD Law_108 Law_129 := direct_108_129
theorem ld_nonimp_108_130 : NotImpliesLD Law_108 Law_130 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_108 witRefutes_2_130
theorem ld_nonimp_108_131 : NotImpliesLD Law_108 Law_131 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_108 witRefutes_2_131
theorem ld_imp_108_132 : ImpliesLD Law_108 Law_132 := fun α op hld h => (direct_12_132 α op hld (direct_108_12 α op hld h))
theorem ld_nonimp_108_133 : NotImpliesLD Law_108 Law_133 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_108 witRefutes_2_133
theorem ld_nonimp_108_134 : NotImpliesLD Law_108 Law_134 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_108 witRefutes_2_134
theorem ld_nonimp_108_135 : NotImpliesLD Law_108 Law_135 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_108 witRefutes_2_135
theorem ld_nonimp_108_136 : NotImpliesLD Law_108 Law_136 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_108 witRefutes_2_136
theorem ld_nonimp_108_137 : NotImpliesLD Law_108 Law_137 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_108 witRefutes_0_137
theorem ld_nonimp_108_138 : NotImpliesLD Law_108 Law_138 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_108 witRefutes_0_138
theorem ld_nonimp_108_139 : NotImpliesLD Law_108 Law_139 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_108 witRefutes_0_139
theorem ld_imp_108_140 : ImpliesLD Law_108 Law_140 := fun α op hld h => (direct_12_140 α op hld (direct_108_12 α op hld h))
theorem ld_imp_108_141 : ImpliesLD Law_108 Law_141 := fun α op hld h => (direct_12_141 α op hld (direct_108_12 α op hld h))
theorem ld_imp_108_142 : ImpliesLD Law_108 Law_142 := fun α op hld h => (direct_12_142 α op hld (direct_108_12 α op hld h))
theorem ld_nonimp_108_143 : NotImpliesLD Law_108 Law_143 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_108 witRefutes_0_143
theorem ld_imp_108_144 : ImpliesLD Law_108 Law_144 := fun α op hld h => (direct_12_144 α op hld (direct_108_12 α op hld h))
theorem ld_nonimp_108_145 : NotImpliesLD Law_108 Law_145 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_108 witRefutes_2_145
theorem ld_nonimp_108_146 : NotImpliesLD Law_108 Law_146 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_108 witRefutes_2_146
theorem ld_imp_108_147 : ImpliesLD Law_108 Law_147 := fun α op hld h => (direct_12_147 α op hld (direct_108_12 α op hld h))
theorem ld_imp_108_148 : ImpliesLD Law_108 Law_148 := fun α op hld h => (direct_12_148 α op hld (direct_108_12 α op hld h))
theorem ld_nonimp_108_149 : NotImpliesLD Law_108 Law_149 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_108 witRefutes_0_149
theorem ld_nonimp_108_150 : NotImpliesLD Law_108 Law_150 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_108 witRefutes_0_150
theorem ld_nonimp_108_151 : NotImpliesLD Law_108 Law_151 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_108 witRefutes_0_151
theorem ld_imp_108_152 : ImpliesLD Law_108 Law_152 := fun α op hld h => (direct_0_152 α op hld (direct_108_0 α op hld h))
theorem ld_imp_108_153 : ImpliesLD Law_108 Law_153 := fun α op hld h => (direct_12_153 α op hld (direct_108_12 α op hld h))
theorem ld_nonimp_108_154 : NotImpliesLD Law_108 Law_154 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_108 witRefutes_0_154
theorem ld_imp_108_155 : ImpliesLD Law_108 Law_155 := fun α op hld h => (direct_12_155 α op hld (direct_108_12 α op hld h))
theorem ld_imp_108_156 : ImpliesLD Law_108 Law_156 := fun α op hld h => (direct_12_156 α op hld (direct_108_12 α op hld h))
theorem ld_nonimp_108_157 : NotImpliesLD Law_108 Law_157 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_108 witRefutes_2_157
theorem ld_imp_109_0 : ImpliesLD Law_109 Law_0 := direct_109_0
theorem ld_nonimp_109_1 : NotImpliesLD Law_109 Law_1 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_109 witRefutes_0_1
theorem ld_nonimp_109_2 : NotImpliesLD Law_109 Law_2 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_109 witRefutes_0_2
theorem ld_nonimp_109_3 : NotImpliesLD Law_109 Law_3 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_109 witRefutes_0_3
theorem ld_nonimp_109_4 : NotImpliesLD Law_109 Law_4 := not_implies_of_model witOp_8 witIsLD_8 witHolds_8_109 witRefutes_8_4
theorem ld_nonimp_109_5 : NotImpliesLD Law_109 Law_5 := not_implies_of_model witOp_8 witIsLD_8 witHolds_8_109 witRefutes_8_5
theorem ld_nonimp_109_6 : NotImpliesLD Law_109 Law_6 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_109 witRefutes_4_6
theorem ld_nonimp_109_7 : NotImpliesLD Law_109 Law_7 := not_implies_of_model witOp_27 witIsLD_27 witHolds_27_109 witRefutes_27_7
theorem ld_nonimp_109_8 : NotImpliesLD Law_109 Law_8 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_109 witRefutes_0_8
theorem ld_nonimp_109_9 : NotImpliesLD Law_109 Law_9 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_109 witRefutes_0_9
theorem ld_nonimp_109_10 : NotImpliesLD Law_109 Law_10 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_109 witRefutes_4_10
theorem ld_nonimp_109_11 : NotImpliesLD Law_109 Law_11 := not_implies_of_model witOp_8 witIsLD_8 witHolds_8_109 witRefutes_8_11
theorem ld_nonimp_109_12 : NotImpliesLD Law_109 Law_12 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_109 witRefutes_4_12
theorem ld_nonimp_109_13 : NotImpliesLD Law_109 Law_13 := not_implies_of_model witOp_8 witIsLD_8 witHolds_8_109 witRefutes_8_13
theorem ld_nonimp_109_14 : NotImpliesLD Law_109 Law_14 := not_implies_of_model witOp_8 witIsLD_8 witHolds_8_109 witRefutes_8_14
theorem ld_nonimp_109_15 : NotImpliesLD Law_109 Law_15 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_109 witRefutes_0_15
theorem ld_nonimp_109_16 : NotImpliesLD Law_109 Law_16 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_109 witRefutes_0_16
theorem ld_nonimp_109_17 : NotImpliesLD Law_109 Law_17 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_109 witRefutes_0_17
theorem ld_nonimp_109_18 : NotImpliesLD Law_109 Law_18 := not_implies_of_model witOp_8 witIsLD_8 witHolds_8_109 witRefutes_8_18
theorem ld_nonimp_109_19 : NotImpliesLD Law_109 Law_19 := not_implies_of_model witOp_8 witIsLD_8 witHolds_8_109 witRefutes_8_19
theorem ld_nonimp_109_20 : NotImpliesLD Law_109 Law_20 := not_implies_of_model witOp_8 witIsLD_8 witHolds_8_109 witRefutes_8_20
theorem ld_nonimp_109_21 : NotImpliesLD Law_109 Law_21 := not_implies_of_model witOp_23 witIsLD_23 witHolds_23_109 witRefutes_23_21
theorem ld_imp_109_22 : ImpliesLD Law_109 Law_22 := direct_109_22
theorem ld_nonimp_109_23 : NotImpliesLD Law_109 Law_23 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_109 witRefutes_24_23
theorem ld_nonimp_109_24 : NotImpliesLD Law_109 Law_24 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_109 witRefutes_0_24
theorem ld_nonimp_109_25 : NotImpliesLD Law_109 Law_25 := not_implies_of_model witOp_8 witIsLD_8 witHolds_8_109 witRefutes_8_25
theorem ld_nonimp_109_26 : NotImpliesLD Law_109 Law_26 := not_implies_of_model witOp_8 witIsLD_8 witHolds_8_109 witRefutes_8_26
theorem ld_nonimp_109_27 : NotImpliesLD Law_109 Law_27 := not_implies_of_model witOp_8 witIsLD_8 witHolds_8_109 witRefutes_8_27
theorem ld_nonimp_109_28 : NotImpliesLD Law_109 Law_28 := not_implies_of_model witOp_8 witIsLD_8 witHolds_8_109 witRefutes_8_28
theorem ld_nonimp_109_29 : NotImpliesLD Law_109 Law_29 := not_implies_of_model witOp_8 witIsLD_8 witHolds_8_109 witRefutes_8_29
theorem ld_nonimp_109_30 : NotImpliesLD Law_109 Law_30 := not_implies_of_model witOp_23 witIsLD_23 witHolds_23_109 witRefutes_23_30
theorem ld_imp_109_31 : ImpliesLD Law_109 Law_31 := fun α op hld h => (direct_22_31 α op hld (direct_109_22 α op hld h))
theorem ld_nonimp_109_32 : NotImpliesLD Law_109 Law_32 := not_implies_of_model witOp_23 witIsLD_23 witHolds_23_109 witRefutes_23_32
theorem ld_imp_109_33 : ImpliesLD Law_109 Law_33 := fun α op hld h => (direct_22_33 α op hld (direct_109_22 α op hld h))
theorem ld_nonimp_109_34 : NotImpliesLD Law_109 Law_34 := not_implies_of_model witOp_23 witIsLD_23 witHolds_23_109 witRefutes_23_34
theorem ld_imp_109_35 : ImpliesLD Law_109 Law_35 := fun α op hld h => (direct_22_35 α op hld (direct_109_22 α op hld h))
theorem ld_nonimp_109_36 : NotImpliesLD Law_109 Law_36 := not_implies_of_model witOp_23 witIsLD_23 witHolds_23_109 witRefutes_23_36
theorem ld_imp_109_37 : ImpliesLD Law_109 Law_37 := fun α op hld h => (direct_22_37 α op hld (direct_109_22 α op hld h))
theorem ld_nonimp_109_38 : NotImpliesLD Law_109 Law_38 := not_implies_of_model witOp_23 witIsLD_23 witHolds_23_109 witRefutes_23_38
theorem ld_imp_109_39 : ImpliesLD Law_109 Law_39 := fun α op hld h => (direct_22_39 α op hld (direct_109_22 α op hld h))
theorem ld_nonimp_109_40 : NotImpliesLD Law_109 Law_40 := not_implies_of_model witOp_23 witIsLD_23 witHolds_23_109 witRefutes_23_40
theorem ld_imp_109_41 : ImpliesLD Law_109 Law_41 := fun α op hld h => (direct_22_41 α op hld (direct_109_22 α op hld h))
theorem ld_imp_109_42 : ImpliesLD Law_109 Law_42 := fun α op hld h => (direct_22_42 α op hld (direct_109_22 α op hld h))
theorem ld_nonimp_109_43 : NotImpliesLD Law_109 Law_43 := not_implies_of_model witOp_23 witIsLD_23 witHolds_23_109 witRefutes_23_43
theorem ld_imp_109_44 : ImpliesLD Law_109 Law_44 := fun α op hld h => (direct_22_44 α op hld (direct_109_22 α op hld h))
theorem ld_nonimp_109_45 : NotImpliesLD Law_109 Law_45 := not_implies_of_model witOp_23 witIsLD_23 witHolds_23_109 witRefutes_23_45
theorem ld_imp_109_46 : ImpliesLD Law_109 Law_46 := fun α op hld h => (direct_22_46 α op hld (direct_109_22 α op hld h))
theorem ld_nonimp_109_47 : NotImpliesLD Law_109 Law_47 := not_implies_of_model witOp_23 witIsLD_23 witHolds_23_109 witRefutes_23_47
theorem ld_imp_109_48 : ImpliesLD Law_109 Law_48 := fun α op hld h => (direct_22_48 α op hld (direct_109_22 α op hld h))
theorem ld_nonimp_109_49 : NotImpliesLD Law_109 Law_49 := not_implies_of_model witOp_23 witIsLD_23 witHolds_23_109 witRefutes_23_49
theorem ld_imp_109_50 : ImpliesLD Law_109 Law_50 := fun α op hld h => (direct_22_50 α op hld (direct_109_22 α op hld h))
theorem ld_nonimp_109_51 : NotImpliesLD Law_109 Law_51 := not_implies_of_model witOp_23 witIsLD_23 witHolds_23_109 witRefutes_23_51
theorem ld_imp_109_52 : ImpliesLD Law_109 Law_52 := fun α op hld h => (direct_22_52 α op hld (direct_109_22 α op hld h))
theorem ld_imp_109_53 : ImpliesLD Law_109 Law_53 := fun α op hld h => (direct_22_53 α op hld (direct_109_22 α op hld h))
theorem ld_nonimp_109_54 : NotImpliesLD Law_109 Law_54 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_109 witRefutes_0_54
theorem ld_nonimp_109_55 : NotImpliesLD Law_109 Law_55 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_109 witRefutes_0_55
theorem ld_nonimp_109_56 : NotImpliesLD Law_109 Law_56 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_109 witRefutes_0_56
theorem ld_nonimp_109_57 : NotImpliesLD Law_109 Law_57 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_109 witRefutes_0_57
theorem ld_imp_109_58 : ImpliesLD Law_109 Law_58 := direct_109_58
theorem ld_imp_109_59 : ImpliesLD Law_109 Law_59 := fun α op hld h => (direct_58_59 α op hld (direct_109_58 α op hld h))
theorem ld_imp_109_60 : ImpliesLD Law_109 Law_60 := fun α op hld h => (direct_58_60 α op hld (direct_109_58 α op hld h))
theorem ld_imp_109_61 : ImpliesLD Law_109 Law_61 := fun α op hld h => (direct_59_61 α op hld (direct_58_59 α op hld (direct_109_58 α op hld h)))
theorem ld_imp_109_62 : ImpliesLD Law_109 Law_62 := fun α op hld h => (direct_58_62 α op hld (direct_109_58 α op hld h))
theorem ld_imp_109_63 : ImpliesLD Law_109 Law_63 := fun α op hld h => (direct_58_63 α op hld (direct_109_58 α op hld h))
theorem ld_imp_109_64 : ImpliesLD Law_109 Law_64 := fun α op hld h => (direct_22_64 α op hld (direct_109_22 α op hld h))
theorem ld_imp_109_65 : ImpliesLD Law_109 Law_65 := fun α op hld h => (direct_60_65 α op hld (direct_58_60 α op hld (direct_109_58 α op hld h)))
theorem ld_imp_109_66 : ImpliesLD Law_109 Law_66 := fun α op hld h => (direct_22_66 α op hld (direct_109_22 α op hld h))
theorem ld_imp_109_67 : ImpliesLD Law_109 Law_67 := fun α op hld h => (direct_63_67 α op hld (direct_58_63 α op hld (direct_109_58 α op hld h)))
theorem ld_imp_109_68 : ImpliesLD Law_109 Law_68 := fun α op hld h => (direct_22_68 α op hld (direct_109_22 α op hld h))
theorem ld_imp_109_69 : ImpliesLD Law_109 Law_69 := fun α op hld h => (direct_65_69 α op hld (direct_60_65 α op hld (direct_58_60 α op hld (direct_109_58 α op hld h))))
theorem ld_imp_109_70 : ImpliesLD Law_109 Law_70 := fun α op hld h => (direct_22_70 α op hld (direct_109_22 α op hld h))
theorem ld_imp_109_71 : ImpliesLD Law_109 Law_71 := fun α op hld h => (direct_67_71 α op hld (direct_63_67 α op hld (direct_58_63 α op hld (direct_109_58 α op hld h))))
theorem ld_imp_109_72 : ImpliesLD Law_109 Law_72 := fun α op hld h => (direct_22_72 α op hld (direct_109_22 α op hld h))
theorem ld_imp_109_73 : ImpliesLD Law_109 Law_73 := fun α op hld h => (direct_69_73 α op hld (direct_65_69 α op hld (direct_60_65 α op hld (direct_58_60 α op hld (direct_109_58 α op hld h)))))
theorem ld_imp_109_74 : ImpliesLD Law_109 Law_74 := fun α op hld h => (direct_22_74 α op hld (direct_109_22 α op hld h))
theorem ld_nonimp_109_75 : NotImpliesLD Law_109 Law_75 := not_implies_of_model witOp_15 witIsLD_15 witHolds_15_109 witRefutes_15_75
theorem ld_nonimp_109_76 : NotImpliesLD Law_109 Law_76 := not_implies_of_model witOp_17 witIsLD_17 witHolds_17_109 witRefutes_17_76
theorem ld_nonimp_109_77 : NotImpliesLD Law_109 Law_77 := not_implies_of_model witOp_15 witIsLD_15 witHolds_15_109 witRefutes_15_77
theorem ld_nonimp_109_78 : NotImpliesLD Law_109 Law_78 := not_implies_of_model witOp_17 witIsLD_17 witHolds_17_109 witRefutes_17_78
theorem ld_nonimp_109_79 : NotImpliesLD Law_109 Law_79 := not_implies_of_model witOp_15 witIsLD_15 witHolds_15_109 witRefutes_15_79
theorem ld_nonimp_109_80 : NotImpliesLD Law_109 Law_80 := not_implies_of_model witOp_15 witIsLD_15 witHolds_15_109 witRefutes_15_80
theorem ld_nonimp_109_81 : NotImpliesLD Law_109 Law_81 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_109 witRefutes_0_81
theorem ld_nonimp_109_82 : NotImpliesLD Law_109 Law_82 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_109 witRefutes_0_82
theorem ld_nonimp_109_83 : NotImpliesLD Law_109 Law_83 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_109 witRefutes_0_83
theorem ld_nonimp_109_84 : NotImpliesLD Law_109 Law_84 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_109 witRefutes_0_84
theorem ld_nonimp_109_85 : NotImpliesLD Law_109 Law_85 := not_implies_of_model witOp_8 witIsLD_8 witHolds_8_109 witRefutes_8_85
theorem ld_nonimp_109_86 : NotImpliesLD Law_109 Law_86 := not_implies_of_model witOp_8 witIsLD_8 witHolds_8_109 witRefutes_8_86
theorem ld_nonimp_109_87 : NotImpliesLD Law_109 Law_87 := not_implies_of_model witOp_8 witIsLD_8 witHolds_8_109 witRefutes_8_87
theorem ld_nonimp_109_88 : NotImpliesLD Law_109 Law_88 := not_implies_of_model witOp_8 witIsLD_8 witHolds_8_109 witRefutes_8_88
theorem ld_nonimp_109_89 : NotImpliesLD Law_109 Law_89 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_109 witRefutes_0_89
theorem ld_nonimp_109_90 : NotImpliesLD Law_109 Law_90 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_109 witRefutes_4_90
theorem ld_nonimp_109_91 : NotImpliesLD Law_109 Law_91 := not_implies_of_model witOp_8 witIsLD_8 witHolds_8_109 witRefutes_8_91
theorem ld_nonimp_109_92 : NotImpliesLD Law_109 Law_92 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_109 witRefutes_0_92
theorem ld_nonimp_109_93 : NotImpliesLD Law_109 Law_93 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_109 witRefutes_0_93
theorem ld_nonimp_109_94 : NotImpliesLD Law_109 Law_94 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_109 witRefutes_4_94
theorem ld_nonimp_109_95 : NotImpliesLD Law_109 Law_95 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_109 witRefutes_4_95
theorem ld_nonimp_109_96 : NotImpliesLD Law_109 Law_96 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_109 witRefutes_0_96
theorem ld_nonimp_109_97 : NotImpliesLD Law_109 Law_97 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_109 witRefutes_0_97
theorem ld_nonimp_109_98 : NotImpliesLD Law_109 Law_98 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_109 witRefutes_0_98
theorem ld_imp_109_99 : ImpliesLD Law_109 Law_99 := fun α op hld h => (direct_58_99 α op hld (direct_109_58 α op hld h))
theorem ld_nonimp_109_100 : NotImpliesLD Law_109 Law_100 := not_implies_of_model witOp_8 witIsLD_8 witHolds_8_109 witRefutes_8_100
theorem ld_nonimp_109_101 : NotImpliesLD Law_109 Law_101 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_109 witRefutes_0_101
theorem ld_nonimp_109_102 : NotImpliesLD Law_109 Law_102 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_109 witRefutes_0_102
theorem ld_nonimp_109_103 : NotImpliesLD Law_109 Law_103 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_109 witRefutes_4_103
theorem ld_nonimp_109_104 : NotImpliesLD Law_109 Law_104 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_109 witRefutes_4_104
theorem ld_nonimp_109_105 : NotImpliesLD Law_109 Law_105 := not_implies_of_model witOp_8 witIsLD_8 witHolds_8_109 witRefutes_8_105
theorem ld_nonimp_109_106 : NotImpliesLD Law_109 Law_106 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_109 witRefutes_0_106
theorem ld_nonimp_109_107 : NotImpliesLD Law_109 Law_107 := not_implies_of_model witOp_8 witIsLD_8 witHolds_8_109 witRefutes_8_107
theorem ld_nonimp_109_108 : NotImpliesLD Law_109 Law_108 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_109 witRefutes_4_108
theorem ld_nonimp_109_110 : NotImpliesLD Law_109 Law_110 := not_implies_of_model witOp_15 witIsLD_15 witHolds_15_109 witRefutes_15_110
theorem ld_nonimp_109_111 : NotImpliesLD Law_109 Law_111 := not_implies_of_model witOp_8 witIsLD_8 witHolds_8_109 witRefutes_8_111
theorem ld_nonimp_109_112 : NotImpliesLD Law_109 Law_112 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_109 witRefutes_4_112
theorem ld_nonimp_109_113 : NotImpliesLD Law_109 Law_113 := not_implies_of_model witOp_8 witIsLD_8 witHolds_8_109 witRefutes_8_113
theorem ld_nonimp_109_114 : NotImpliesLD Law_109 Law_114 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_109 witRefutes_0_114
theorem ld_nonimp_109_115 : NotImpliesLD Law_109 Law_115 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_109 witRefutes_0_115
theorem ld_nonimp_109_116 : NotImpliesLD Law_109 Law_116 := not_implies_of_model witOp_8 witIsLD_8 witHolds_8_109 witRefutes_8_116
theorem ld_nonimp_109_117 : NotImpliesLD Law_109 Law_117 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_109 witRefutes_0_117
theorem ld_nonimp_109_118 : NotImpliesLD Law_109 Law_118 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_109 witRefutes_0_118
theorem ld_nonimp_109_119 : NotImpliesLD Law_109 Law_119 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_109 witRefutes_0_119
theorem ld_nonimp_109_120 : NotImpliesLD Law_109 Law_120 := not_implies_of_model witOp_8 witIsLD_8 witHolds_8_109 witRefutes_8_120
theorem ld_nonimp_109_121 : NotImpliesLD Law_109 Law_121 := not_implies_of_model witOp_8 witIsLD_8 witHolds_8_109 witRefutes_8_121
theorem ld_nonimp_109_122 : NotImpliesLD Law_109 Law_122 := not_implies_of_model witOp_23 witIsLD_23 witHolds_23_109 witRefutes_23_122
theorem ld_nonimp_109_123 : NotImpliesLD Law_109 Law_123 := not_implies_of_model witOp_23 witIsLD_23 witHolds_23_109 witRefutes_23_123
theorem ld_nonimp_109_124 : NotImpliesLD Law_109 Law_124 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_109 witRefutes_24_124
theorem ld_nonimp_109_125 : NotImpliesLD Law_109 Law_125 := not_implies_of_model witOp_8 witIsLD_8 witHolds_8_109 witRefutes_8_125
theorem ld_nonimp_109_126 : NotImpliesLD Law_109 Law_126 := not_implies_of_model witOp_8 witIsLD_8 witHolds_8_109 witRefutes_8_126
theorem ld_nonimp_109_127 : NotImpliesLD Law_109 Law_127 := not_implies_of_model witOp_8 witIsLD_8 witHolds_8_109 witRefutes_8_127
theorem ld_nonimp_109_128 : NotImpliesLD Law_109 Law_128 := not_implies_of_model witOp_8 witIsLD_8 witHolds_8_109 witRefutes_8_128
theorem ld_nonimp_109_129 : NotImpliesLD Law_109 Law_129 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_109 witRefutes_4_129
theorem ld_nonimp_109_130 : NotImpliesLD Law_109 Law_130 := not_implies_of_model witOp_23 witIsLD_23 witHolds_23_109 witRefutes_23_130
theorem ld_nonimp_109_131 : NotImpliesLD Law_109 Law_131 := not_implies_of_model witOp_23 witIsLD_23 witHolds_23_109 witRefutes_23_131
theorem ld_nonimp_109_132 : NotImpliesLD Law_109 Law_132 := not_implies_of_model witOp_23 witIsLD_23 witHolds_23_109 witRefutes_23_132
theorem ld_nonimp_109_133 : NotImpliesLD Law_109 Law_133 := not_implies_of_model witOp_8 witIsLD_8 witHolds_8_109 witRefutes_8_133
theorem ld_nonimp_109_134 : NotImpliesLD Law_109 Law_134 := not_implies_of_model witOp_8 witIsLD_8 witHolds_8_109 witRefutes_8_134
theorem ld_nonimp_109_135 : NotImpliesLD Law_109 Law_135 := not_implies_of_model witOp_8 witIsLD_8 witHolds_8_109 witRefutes_8_135
theorem ld_nonimp_109_136 : NotImpliesLD Law_109 Law_136 := not_implies_of_model witOp_15 witIsLD_15 witHolds_15_109 witRefutes_15_136
theorem ld_nonimp_109_137 : NotImpliesLD Law_109 Law_137 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_109 witRefutes_0_137
theorem ld_nonimp_109_138 : NotImpliesLD Law_109 Law_138 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_109 witRefutes_0_138
theorem ld_nonimp_109_139 : NotImpliesLD Law_109 Law_139 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_109 witRefutes_0_139
theorem ld_nonimp_109_140 : NotImpliesLD Law_109 Law_140 := not_implies_of_model witOp_8 witIsLD_8 witHolds_8_109 witRefutes_8_140
theorem ld_nonimp_109_141 : NotImpliesLD Law_109 Law_141 := not_implies_of_model witOp_8 witIsLD_8 witHolds_8_109 witRefutes_8_141
theorem ld_nonimp_109_142 : NotImpliesLD Law_109 Law_142 := not_implies_of_model witOp_8 witIsLD_8 witHolds_8_109 witRefutes_8_142
theorem ld_nonimp_109_143 : NotImpliesLD Law_109 Law_143 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_109 witRefutes_0_143
theorem ld_nonimp_109_144 : NotImpliesLD Law_109 Law_144 := not_implies_of_model witOp_23 witIsLD_23 witHolds_23_109 witRefutes_23_144
theorem ld_nonimp_109_145 : NotImpliesLD Law_109 Law_145 := not_implies_of_model witOp_8 witIsLD_8 witHolds_8_109 witRefutes_8_145
theorem ld_nonimp_109_146 : NotImpliesLD Law_109 Law_146 := not_implies_of_model witOp_8 witIsLD_8 witHolds_8_109 witRefutes_8_146
theorem ld_nonimp_109_147 : NotImpliesLD Law_109 Law_147 := not_implies_of_model witOp_8 witIsLD_8 witHolds_8_109 witRefutes_8_147
theorem ld_nonimp_109_148 : NotImpliesLD Law_109 Law_148 := not_implies_of_model witOp_8 witIsLD_8 witHolds_8_109 witRefutes_8_148
theorem ld_nonimp_109_149 : NotImpliesLD Law_109 Law_149 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_109 witRefutes_0_149
theorem ld_nonimp_109_150 : NotImpliesLD Law_109 Law_150 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_109 witRefutes_0_150
theorem ld_nonimp_109_151 : NotImpliesLD Law_109 Law_151 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_109 witRefutes_0_151
theorem ld_imp_109_152 : ImpliesLD Law_109 Law_152 := fun α op hld h => (direct_0_152 α op hld (direct_109_0 α op hld h))
theorem ld_nonimp_109_153 : NotImpliesLD Law_109 Law_153 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_109 witRefutes_4_153
theorem ld_nonimp_109_154 : NotImpliesLD Law_109 Law_154 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_109 witRefutes_0_154
theorem ld_nonimp_109_155 : NotImpliesLD Law_109 Law_155 := not_implies_of_model witOp_8 witIsLD_8 witHolds_8_109 witRefutes_8_155
theorem ld_nonimp_109_156 : NotImpliesLD Law_109 Law_156 := not_implies_of_model witOp_23 witIsLD_23 witHolds_23_109 witRefutes_23_156
theorem ld_nonimp_109_157 : NotImpliesLD Law_109 Law_157 := not_implies_of_model witOp_23 witIsLD_23 witHolds_23_109 witRefutes_23_157
theorem ld_imp_110_0 : ImpliesLD Law_110 Law_0 := direct_110_0
theorem ld_nonimp_110_1 : NotImpliesLD Law_110 Law_1 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_110 witRefutes_0_1
theorem ld_nonimp_110_2 : NotImpliesLD Law_110 Law_2 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_110 witRefutes_0_2
theorem ld_nonimp_110_3 : NotImpliesLD Law_110 Law_3 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_110 witRefutes_0_3
theorem ld_nonimp_110_4 : NotImpliesLD Law_110 Law_4 := not_implies_of_model witOp_7 witIsLD_7 witHolds_7_110 witRefutes_7_4
theorem ld_nonimp_110_5 : NotImpliesLD Law_110 Law_5 := not_implies_of_model witOp_8 witIsLD_8 witHolds_8_110 witRefutes_8_5
theorem ld_nonimp_110_6 : NotImpliesLD Law_110 Law_6 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_110 witRefutes_2_6
theorem ld_nonimp_110_7 : NotImpliesLD Law_110 Law_7 := not_implies_of_model witOp_11 witIsLD_11 witHolds_11_110 witRefutes_11_7
theorem ld_nonimp_110_8 : NotImpliesLD Law_110 Law_8 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_110 witRefutes_0_8
theorem ld_nonimp_110_9 : NotImpliesLD Law_110 Law_9 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_110 witRefutes_0_9
theorem ld_nonimp_110_10 : NotImpliesLD Law_110 Law_10 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_110 witRefutes_1_10
theorem ld_nonimp_110_11 : NotImpliesLD Law_110 Law_11 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_110 witRefutes_1_11
theorem ld_nonimp_110_12 : NotImpliesLD Law_110 Law_12 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_110 witRefutes_1_12
theorem ld_nonimp_110_13 : NotImpliesLD Law_110 Law_13 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_110 witRefutes_1_13
theorem ld_nonimp_110_14 : NotImpliesLD Law_110 Law_14 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_110 witRefutes_1_14
theorem ld_nonimp_110_15 : NotImpliesLD Law_110 Law_15 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_110 witRefutes_0_15
theorem ld_nonimp_110_16 : NotImpliesLD Law_110 Law_16 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_110 witRefutes_0_16
theorem ld_nonimp_110_17 : NotImpliesLD Law_110 Law_17 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_110 witRefutes_0_17
theorem ld_nonimp_110_18 : NotImpliesLD Law_110 Law_18 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_110 witRefutes_6_18
theorem ld_nonimp_110_19 : NotImpliesLD Law_110 Law_19 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_110 witRefutes_6_19
theorem ld_nonimp_110_20 : NotImpliesLD Law_110 Law_20 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_110 witRefutes_6_20
theorem ld_imp_110_21 : ImpliesLD Law_110 Law_21 := direct_110_21
theorem ld_imp_110_22 : ImpliesLD Law_110 Law_22 := direct_110_22
theorem ld_nonimp_110_23 : NotImpliesLD Law_110 Law_23 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_110 witRefutes_2_23
theorem ld_nonimp_110_24 : NotImpliesLD Law_110 Law_24 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_110 witRefutes_0_24
theorem ld_nonimp_110_25 : NotImpliesLD Law_110 Law_25 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_110 witRefutes_6_25
theorem ld_nonimp_110_26 : NotImpliesLD Law_110 Law_26 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_110 witRefutes_6_26
theorem ld_nonimp_110_27 : NotImpliesLD Law_110 Law_27 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_110 witRefutes_6_27
theorem ld_nonimp_110_28 : NotImpliesLD Law_110 Law_28 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_110 witRefutes_6_28
theorem ld_nonimp_110_29 : NotImpliesLD Law_110 Law_29 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_110 witRefutes_6_29
theorem ld_imp_110_30 : ImpliesLD Law_110 Law_30 := fun α op hld h => (direct_21_30 α op hld (direct_110_21 α op hld h))
theorem ld_imp_110_31 : ImpliesLD Law_110 Law_31 := fun α op hld h => (direct_21_31 α op hld (direct_110_21 α op hld h))
theorem ld_imp_110_32 : ImpliesLD Law_110 Law_32 := fun α op hld h => (direct_21_32 α op hld (direct_110_21 α op hld h))
theorem ld_imp_110_33 : ImpliesLD Law_110 Law_33 := fun α op hld h => (direct_21_33 α op hld (direct_110_21 α op hld h))
theorem ld_imp_110_34 : ImpliesLD Law_110 Law_34 := fun α op hld h => (direct_21_34 α op hld (direct_110_21 α op hld h))
theorem ld_imp_110_35 : ImpliesLD Law_110 Law_35 := fun α op hld h => (direct_21_35 α op hld (direct_110_21 α op hld h))
theorem ld_imp_110_36 : ImpliesLD Law_110 Law_36 := fun α op hld h => (direct_21_36 α op hld (direct_110_21 α op hld h))
theorem ld_imp_110_37 : ImpliesLD Law_110 Law_37 := fun α op hld h => (direct_21_37 α op hld (direct_110_21 α op hld h))
theorem ld_imp_110_38 : ImpliesLD Law_110 Law_38 := fun α op hld h => (direct_21_38 α op hld (direct_110_21 α op hld h))
theorem ld_imp_110_39 : ImpliesLD Law_110 Law_39 := fun α op hld h => (direct_21_39 α op hld (direct_110_21 α op hld h))
theorem ld_imp_110_40 : ImpliesLD Law_110 Law_40 := fun α op hld h => (direct_21_40 α op hld (direct_110_21 α op hld h))
theorem ld_imp_110_41 : ImpliesLD Law_110 Law_41 := fun α op hld h => (direct_21_41 α op hld (direct_110_21 α op hld h))
theorem ld_imp_110_42 : ImpliesLD Law_110 Law_42 := fun α op hld h => (direct_21_42 α op hld (direct_110_21 α op hld h))
theorem ld_imp_110_43 : ImpliesLD Law_110 Law_43 := fun α op hld h => (direct_21_43 α op hld (direct_110_21 α op hld h))
theorem ld_imp_110_44 : ImpliesLD Law_110 Law_44 := fun α op hld h => (direct_21_44 α op hld (direct_110_21 α op hld h))
theorem ld_imp_110_45 : ImpliesLD Law_110 Law_45 := fun α op hld h => (direct_21_45 α op hld (direct_110_21 α op hld h))
theorem ld_imp_110_46 : ImpliesLD Law_110 Law_46 := fun α op hld h => (direct_21_46 α op hld (direct_110_21 α op hld h))
theorem ld_imp_110_47 : ImpliesLD Law_110 Law_47 := fun α op hld h => (direct_21_47 α op hld (direct_110_21 α op hld h))
theorem ld_imp_110_48 : ImpliesLD Law_110 Law_48 := fun α op hld h => (direct_21_48 α op hld (direct_110_21 α op hld h))
theorem ld_imp_110_49 : ImpliesLD Law_110 Law_49 := fun α op hld h => (direct_21_49 α op hld (direct_110_21 α op hld h))
theorem ld_imp_110_50 : ImpliesLD Law_110 Law_50 := fun α op hld h => (direct_21_50 α op hld (direct_110_21 α op hld h))
theorem ld_imp_110_51 : ImpliesLD Law_110 Law_51 := fun α op hld h => (direct_21_51 α op hld (direct_110_21 α op hld h))
theorem ld_imp_110_52 : ImpliesLD Law_110 Law_52 := fun α op hld h => (direct_21_52 α op hld (direct_110_21 α op hld h))
theorem ld_imp_110_53 : ImpliesLD Law_110 Law_53 := fun α op hld h => (direct_21_53 α op hld (direct_110_21 α op hld h))
theorem ld_nonimp_110_54 : NotImpliesLD Law_110 Law_54 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_110 witRefutes_0_54
theorem ld_nonimp_110_55 : NotImpliesLD Law_110 Law_55 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_110 witRefutes_0_55
theorem ld_nonimp_110_56 : NotImpliesLD Law_110 Law_56 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_110 witRefutes_0_56
theorem ld_nonimp_110_57 : NotImpliesLD Law_110 Law_57 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_110 witRefutes_0_57
theorem ld_nonimp_110_58 : NotImpliesLD Law_110 Law_58 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_110 witRefutes_6_58
theorem ld_nonimp_110_59 : NotImpliesLD Law_110 Law_59 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_110 witRefutes_6_59
theorem ld_nonimp_110_60 : NotImpliesLD Law_110 Law_60 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_110 witRefutes_6_60
theorem ld_nonimp_110_61 : NotImpliesLD Law_110 Law_61 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_110 witRefutes_6_61
theorem ld_nonimp_110_62 : NotImpliesLD Law_110 Law_62 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_110 witRefutes_6_62
theorem ld_imp_110_63 : ImpliesLD Law_110 Law_63 := fun α op hld h => (direct_21_63 α op hld (direct_110_21 α op hld h))
theorem ld_imp_110_64 : ImpliesLD Law_110 Law_64 := fun α op hld h => (direct_21_64 α op hld (direct_110_21 α op hld h))
theorem ld_imp_110_65 : ImpliesLD Law_110 Law_65 := fun α op hld h => (direct_21_65 α op hld (direct_110_21 α op hld h))
theorem ld_imp_110_66 : ImpliesLD Law_110 Law_66 := fun α op hld h => (direct_21_66 α op hld (direct_110_21 α op hld h))
theorem ld_imp_110_67 : ImpliesLD Law_110 Law_67 := fun α op hld h => (direct_21_67 α op hld (direct_110_21 α op hld h))
theorem ld_imp_110_68 : ImpliesLD Law_110 Law_68 := fun α op hld h => (direct_21_68 α op hld (direct_110_21 α op hld h))
theorem ld_imp_110_69 : ImpliesLD Law_110 Law_69 := fun α op hld h => (direct_21_69 α op hld (direct_110_21 α op hld h))
theorem ld_imp_110_70 : ImpliesLD Law_110 Law_70 := fun α op hld h => (direct_21_70 α op hld (direct_110_21 α op hld h))
theorem ld_imp_110_71 : ImpliesLD Law_110 Law_71 := fun α op hld h => (direct_21_71 α op hld (direct_110_21 α op hld h))
theorem ld_imp_110_72 : ImpliesLD Law_110 Law_72 := fun α op hld h => (direct_21_72 α op hld (direct_110_21 α op hld h))
theorem ld_imp_110_73 : ImpliesLD Law_110 Law_73 := fun α op hld h => (direct_21_73 α op hld (direct_110_21 α op hld h))
theorem ld_imp_110_74 : ImpliesLD Law_110 Law_74 := fun α op hld h => (direct_21_74 α op hld (direct_110_21 α op hld h))
theorem ld_nonimp_110_75 : NotImpliesLD Law_110 Law_75 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_110 witRefutes_6_75
theorem ld_nonimp_110_76 : NotImpliesLD Law_110 Law_76 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_110 witRefutes_6_76
theorem ld_nonimp_110_77 : NotImpliesLD Law_110 Law_77 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_110 witRefutes_6_77
theorem ld_nonimp_110_78 : NotImpliesLD Law_110 Law_78 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_110 witRefutes_6_78
theorem ld_nonimp_110_79 : NotImpliesLD Law_110 Law_79 := not_implies_of_model witOp_30 witIsLD_30 witHolds_30_110 witRefutes_30_79
theorem ld_nonimp_110_80 : NotImpliesLD Law_110 Law_80 := not_implies_of_model witOp_30 witIsLD_30 witHolds_30_110 witRefutes_30_80
theorem ld_nonimp_110_81 : NotImpliesLD Law_110 Law_81 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_110 witRefutes_0_81
theorem ld_nonimp_110_82 : NotImpliesLD Law_110 Law_82 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_110 witRefutes_0_82
theorem ld_nonimp_110_83 : NotImpliesLD Law_110 Law_83 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_110 witRefutes_0_83
theorem ld_nonimp_110_84 : NotImpliesLD Law_110 Law_84 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_110 witRefutes_0_84
theorem ld_nonimp_110_85 : NotImpliesLD Law_110 Law_85 := not_implies_of_model witOp_8 witIsLD_8 witHolds_8_110 witRefutes_8_85
theorem ld_nonimp_110_86 : NotImpliesLD Law_110 Law_86 := not_implies_of_model witOp_8 witIsLD_8 witHolds_8_110 witRefutes_8_86
theorem ld_nonimp_110_87 : NotImpliesLD Law_110 Law_87 := not_implies_of_model witOp_8 witIsLD_8 witHolds_8_110 witRefutes_8_87
theorem ld_nonimp_110_88 : NotImpliesLD Law_110 Law_88 := not_implies_of_model witOp_8 witIsLD_8 witHolds_8_110 witRefutes_8_88
theorem ld_nonimp_110_89 : NotImpliesLD Law_110 Law_89 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_110 witRefutes_0_89
theorem ld_nonimp_110_90 : NotImpliesLD Law_110 Law_90 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_110 witRefutes_2_90
theorem ld_nonimp_110_91 : NotImpliesLD Law_110 Law_91 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_110 witRefutes_6_91
theorem ld_nonimp_110_92 : NotImpliesLD Law_110 Law_92 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_110 witRefutes_0_92
theorem ld_nonimp_110_93 : NotImpliesLD Law_110 Law_93 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_110 witRefutes_0_93
theorem ld_nonimp_110_94 : NotImpliesLD Law_110 Law_94 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_110 witRefutes_2_94
theorem ld_nonimp_110_95 : NotImpliesLD Law_110 Law_95 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_110 witRefutes_2_95
theorem ld_nonimp_110_96 : NotImpliesLD Law_110 Law_96 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_110 witRefutes_0_96
theorem ld_nonimp_110_97 : NotImpliesLD Law_110 Law_97 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_110 witRefutes_0_97
theorem ld_nonimp_110_98 : NotImpliesLD Law_110 Law_98 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_110 witRefutes_0_98
theorem ld_nonimp_110_99 : NotImpliesLD Law_110 Law_99 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_110 witRefutes_6_99
theorem ld_nonimp_110_100 : NotImpliesLD Law_110 Law_100 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_110 witRefutes_6_100
theorem ld_nonimp_110_101 : NotImpliesLD Law_110 Law_101 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_110 witRefutes_0_101
theorem ld_nonimp_110_102 : NotImpliesLD Law_110 Law_102 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_110 witRefutes_0_102
theorem ld_nonimp_110_103 : NotImpliesLD Law_110 Law_103 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_110 witRefutes_4_103
theorem ld_nonimp_110_104 : NotImpliesLD Law_110 Law_104 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_110 witRefutes_1_104
theorem ld_nonimp_110_105 : NotImpliesLD Law_110 Law_105 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_110 witRefutes_1_105
theorem ld_nonimp_110_106 : NotImpliesLD Law_110 Law_106 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_110 witRefutes_0_106
theorem ld_nonimp_110_107 : NotImpliesLD Law_110 Law_107 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_110 witRefutes_1_107
theorem ld_nonimp_110_108 : NotImpliesLD Law_110 Law_108 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_110 witRefutes_1_108
theorem ld_nonimp_110_109 : NotImpliesLD Law_110 Law_109 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_110 witRefutes_1_109
theorem ld_nonimp_110_111 : NotImpliesLD Law_110 Law_111 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_110 witRefutes_2_111
theorem ld_nonimp_110_112 : NotImpliesLD Law_110 Law_112 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_110 witRefutes_4_112
theorem ld_nonimp_110_113 : NotImpliesLD Law_110 Law_113 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_110 witRefutes_2_113
theorem ld_nonimp_110_114 : NotImpliesLD Law_110 Law_114 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_110 witRefutes_0_114
theorem ld_nonimp_110_115 : NotImpliesLD Law_110 Law_115 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_110 witRefutes_0_115
theorem ld_nonimp_110_116 : NotImpliesLD Law_110 Law_116 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_110 witRefutes_1_116
theorem ld_nonimp_110_117 : NotImpliesLD Law_110 Law_117 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_110 witRefutes_0_117
theorem ld_nonimp_110_118 : NotImpliesLD Law_110 Law_118 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_110 witRefutes_0_118
theorem ld_nonimp_110_119 : NotImpliesLD Law_110 Law_119 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_110 witRefutes_0_119
theorem ld_nonimp_110_120 : NotImpliesLD Law_110 Law_120 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_110 witRefutes_1_120
theorem ld_nonimp_110_121 : NotImpliesLD Law_110 Law_121 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_110 witRefutes_1_121
theorem ld_nonimp_110_122 : NotImpliesLD Law_110 Law_122 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_110 witRefutes_1_122
theorem ld_nonimp_110_123 : NotImpliesLD Law_110 Law_123 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_110 witRefutes_1_123
theorem ld_nonimp_110_124 : NotImpliesLD Law_110 Law_124 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_110 witRefutes_1_124
theorem ld_nonimp_110_125 : NotImpliesLD Law_110 Law_125 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_110 witRefutes_1_125
theorem ld_nonimp_110_126 : NotImpliesLD Law_110 Law_126 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_110 witRefutes_1_126
theorem ld_nonimp_110_127 : NotImpliesLD Law_110 Law_127 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_110 witRefutes_1_127
theorem ld_nonimp_110_128 : NotImpliesLD Law_110 Law_128 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_110 witRefutes_1_128
theorem ld_nonimp_110_129 : NotImpliesLD Law_110 Law_129 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_110 witRefutes_1_129
theorem ld_nonimp_110_130 : NotImpliesLD Law_110 Law_130 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_110 witRefutes_2_130
theorem ld_nonimp_110_131 : NotImpliesLD Law_110 Law_131 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_110 witRefutes_2_131
theorem ld_nonimp_110_132 : NotImpliesLD Law_110 Law_132 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_110 witRefutes_1_132
theorem ld_nonimp_110_133 : NotImpliesLD Law_110 Law_133 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_110 witRefutes_1_133
theorem ld_nonimp_110_134 : NotImpliesLD Law_110 Law_134 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_110 witRefutes_1_134
theorem ld_nonimp_110_135 : NotImpliesLD Law_110 Law_135 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_110 witRefutes_2_135
theorem ld_nonimp_110_136 : NotImpliesLD Law_110 Law_136 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_110 witRefutes_1_136
theorem ld_nonimp_110_137 : NotImpliesLD Law_110 Law_137 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_110 witRefutes_0_137
theorem ld_nonimp_110_138 : NotImpliesLD Law_110 Law_138 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_110 witRefutes_0_138
theorem ld_nonimp_110_139 : NotImpliesLD Law_110 Law_139 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_110 witRefutes_0_139
theorem ld_nonimp_110_140 : NotImpliesLD Law_110 Law_140 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_110 witRefutes_1_140
theorem ld_nonimp_110_141 : NotImpliesLD Law_110 Law_141 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_110 witRefutes_1_141
theorem ld_nonimp_110_142 : NotImpliesLD Law_110 Law_142 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_110 witRefutes_1_142
theorem ld_nonimp_110_143 : NotImpliesLD Law_110 Law_143 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_110 witRefutes_0_143
theorem ld_nonimp_110_144 : NotImpliesLD Law_110 Law_144 := not_implies_of_model witOp_7 witIsLD_7 witHolds_7_110 witRefutes_7_144
theorem ld_nonimp_110_145 : NotImpliesLD Law_110 Law_145 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_110 witRefutes_2_145
theorem ld_nonimp_110_146 : NotImpliesLD Law_110 Law_146 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_110 witRefutes_2_146
theorem ld_nonimp_110_147 : NotImpliesLD Law_110 Law_147 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_110 witRefutes_1_147
theorem ld_nonimp_110_148 : NotImpliesLD Law_110 Law_148 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_110 witRefutes_1_148
theorem ld_nonimp_110_149 : NotImpliesLD Law_110 Law_149 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_110 witRefutes_0_149
theorem ld_nonimp_110_150 : NotImpliesLD Law_110 Law_150 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_110 witRefutes_0_150
theorem ld_nonimp_110_151 : NotImpliesLD Law_110 Law_151 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_110 witRefutes_0_151
theorem ld_imp_110_152 : ImpliesLD Law_110 Law_152 := fun α op hld h => (direct_0_152 α op hld (direct_110_0 α op hld h))
theorem ld_nonimp_110_153 : NotImpliesLD Law_110 Law_153 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_110 witRefutes_4_153
theorem ld_nonimp_110_154 : NotImpliesLD Law_110 Law_154 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_110 witRefutes_0_154
theorem ld_nonimp_110_155 : NotImpliesLD Law_110 Law_155 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_110 witRefutes_1_155
theorem ld_nonimp_110_156 : NotImpliesLD Law_110 Law_156 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_110 witRefutes_1_156
theorem ld_nonimp_110_157 : NotImpliesLD Law_110 Law_157 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_110 witRefutes_1_157
theorem ld_imp_111_0 : ImpliesLD Law_111 Law_0 := direct_111_0
theorem ld_nonimp_111_1 : NotImpliesLD Law_111 Law_1 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_111 witRefutes_0_1
theorem ld_nonimp_111_2 : NotImpliesLD Law_111 Law_2 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_111 witRefutes_0_2
theorem ld_nonimp_111_3 : NotImpliesLD Law_111 Law_3 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_111 witRefutes_0_3
theorem ld_nonimp_111_4 : NotImpliesLD Law_111 Law_4 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_111 witRefutes_5_4
theorem ld_nonimp_111_5 : NotImpliesLD Law_111 Law_5 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_111 witRefutes_5_5
theorem ld_nonimp_111_6 : NotImpliesLD Law_111 Law_6 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_111 witRefutes_4_6
theorem ld_nonimp_111_7 : NotImpliesLD Law_111 Law_7 := not_implies_of_model hall81Op hall81_isLD hall81_holds_111 hall81_refutes_7
theorem ld_nonimp_111_8 : NotImpliesLD Law_111 Law_8 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_111 witRefutes_0_8
theorem ld_nonimp_111_9 : NotImpliesLD Law_111 Law_9 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_111 witRefutes_0_9
theorem ld_nonimp_111_10 : NotImpliesLD Law_111 Law_10 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_111 witRefutes_1_10
theorem ld_nonimp_111_11 : NotImpliesLD Law_111 Law_11 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_111 witRefutes_1_11
theorem ld_nonimp_111_12 : NotImpliesLD Law_111 Law_12 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_111 witRefutes_1_12
theorem ld_nonimp_111_13 : NotImpliesLD Law_111 Law_13 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_111 witRefutes_1_13
theorem ld_nonimp_111_14 : NotImpliesLD Law_111 Law_14 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_111 witRefutes_1_14
theorem ld_nonimp_111_15 : NotImpliesLD Law_111 Law_15 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_111 witRefutes_0_15
theorem ld_nonimp_111_16 : NotImpliesLD Law_111 Law_16 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_111 witRefutes_0_16
theorem ld_nonimp_111_17 : NotImpliesLD Law_111 Law_17 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_111 witRefutes_0_17
theorem ld_nonimp_111_18 : NotImpliesLD Law_111 Law_18 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_111 witRefutes_5_18
theorem ld_nonimp_111_19 : NotImpliesLD Law_111 Law_19 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_111 witRefutes_6_19
theorem ld_nonimp_111_20 : NotImpliesLD Law_111 Law_20 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_111 witRefutes_6_20
theorem ld_nonimp_111_21 : NotImpliesLD Law_111 Law_21 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_111 witRefutes_5_21
theorem ld_nonimp_111_22 : NotImpliesLD Law_111 Law_22 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_111 witRefutes_25_22
theorem ld_nonimp_111_23 : NotImpliesLD Law_111 Law_23 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_111 witRefutes_24_23
theorem ld_nonimp_111_24 : NotImpliesLD Law_111 Law_24 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_111 witRefutes_0_24
theorem ld_nonimp_111_25 : NotImpliesLD Law_111 Law_25 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_111 witRefutes_5_25
theorem ld_nonimp_111_26 : NotImpliesLD Law_111 Law_26 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_111 witRefutes_5_26
theorem ld_nonimp_111_27 : NotImpliesLD Law_111 Law_27 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_111 witRefutes_6_27
theorem ld_nonimp_111_28 : NotImpliesLD Law_111 Law_28 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_111 witRefutes_5_28
theorem ld_nonimp_111_29 : NotImpliesLD Law_111 Law_29 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_111 witRefutes_6_29
theorem ld_nonimp_111_30 : NotImpliesLD Law_111 Law_30 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_111 witRefutes_5_30
theorem ld_nonimp_111_31 : NotImpliesLD Law_111 Law_31 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_111 witRefutes_25_31
theorem ld_nonimp_111_32 : NotImpliesLD Law_111 Law_32 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_111 witRefutes_5_32
theorem ld_nonimp_111_33 : NotImpliesLD Law_111 Law_33 := not_implies_of_model witOp_29 witIsLD_29 witHolds_29_111 witRefutes_29_33
theorem ld_nonimp_111_34 : NotImpliesLD Law_111 Law_34 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_111 witRefutes_5_34
theorem ld_nonimp_111_35 : NotImpliesLD Law_111 Law_35 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_111 witRefutes_25_35
theorem ld_nonimp_111_36 : NotImpliesLD Law_111 Law_36 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_111 witRefutes_5_36
theorem ld_nonimp_111_37 : NotImpliesLD Law_111 Law_37 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_111 witRefutes_25_37
theorem ld_nonimp_111_38 : NotImpliesLD Law_111 Law_38 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_111 witRefutes_5_38
theorem ld_nonimp_111_39 : NotImpliesLD Law_111 Law_39 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_111 witRefutes_25_39
theorem ld_nonimp_111_40 : NotImpliesLD Law_111 Law_40 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_111 witRefutes_5_40
theorem ld_nonimp_111_41 : NotImpliesLD Law_111 Law_41 := not_implies_of_model witOp_29 witIsLD_29 witHolds_29_111 witRefutes_29_41
theorem ld_nonimp_111_42 : NotImpliesLD Law_111 Law_42 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_111 witRefutes_25_42
theorem ld_nonimp_111_43 : NotImpliesLD Law_111 Law_43 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_111 witRefutes_5_43
theorem ld_nonimp_111_44 : NotImpliesLD Law_111 Law_44 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_111 witRefutes_25_44
theorem ld_nonimp_111_45 : NotImpliesLD Law_111 Law_45 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_111 witRefutes_5_45
theorem ld_nonimp_111_46 : NotImpliesLD Law_111 Law_46 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_111 witRefutes_25_46
theorem ld_nonimp_111_47 : NotImpliesLD Law_111 Law_47 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_111 witRefutes_5_47
theorem ld_nonimp_111_48 : NotImpliesLD Law_111 Law_48 := not_implies_of_model witOp_29 witIsLD_29 witHolds_29_111 witRefutes_29_48
theorem ld_nonimp_111_49 : NotImpliesLD Law_111 Law_49 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_111 witRefutes_5_49
theorem ld_nonimp_111_50 : NotImpliesLD Law_111 Law_50 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_111 witRefutes_25_50
theorem ld_nonimp_111_51 : NotImpliesLD Law_111 Law_51 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_111 witRefutes_5_51
theorem ld_nonimp_111_52 : NotImpliesLD Law_111 Law_52 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_111 witRefutes_25_52
theorem ld_nonimp_111_53 : NotImpliesLD Law_111 Law_53 := not_implies_of_model witOp_29 witIsLD_29 witHolds_29_111 witRefutes_29_53
theorem ld_nonimp_111_54 : NotImpliesLD Law_111 Law_54 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_111 witRefutes_0_54
theorem ld_nonimp_111_55 : NotImpliesLD Law_111 Law_55 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_111 witRefutes_0_55
theorem ld_nonimp_111_56 : NotImpliesLD Law_111 Law_56 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_111 witRefutes_0_56
theorem ld_nonimp_111_57 : NotImpliesLD Law_111 Law_57 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_111 witRefutes_0_57
theorem ld_nonimp_111_58 : NotImpliesLD Law_111 Law_58 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_111 witRefutes_5_58
theorem ld_nonimp_111_59 : NotImpliesLD Law_111 Law_59 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_111 witRefutes_6_59
theorem ld_nonimp_111_60 : NotImpliesLD Law_111 Law_60 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_111 witRefutes_5_60
theorem ld_nonimp_111_61 : NotImpliesLD Law_111 Law_61 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_111 witRefutes_6_61
theorem ld_nonimp_111_62 : NotImpliesLD Law_111 Law_62 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_111 witRefutes_5_62
theorem ld_nonimp_111_63 : NotImpliesLD Law_111 Law_63 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_111 witRefutes_5_63
theorem ld_nonimp_111_64 : NotImpliesLD Law_111 Law_64 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_111 witRefutes_25_64
theorem ld_nonimp_111_65 : NotImpliesLD Law_111 Law_65 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_111 witRefutes_5_65
theorem ld_nonimp_111_66 : NotImpliesLD Law_111 Law_66 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_111 witRefutes_25_66
theorem ld_nonimp_111_67 : NotImpliesLD Law_111 Law_67 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_111 witRefutes_5_67
theorem ld_nonimp_111_68 : NotImpliesLD Law_111 Law_68 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_111 witRefutes_25_68
theorem ld_nonimp_111_69 : NotImpliesLD Law_111 Law_69 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_111 witRefutes_5_69
theorem ld_nonimp_111_70 : NotImpliesLD Law_111 Law_70 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_111 witRefutes_25_70
theorem ld_nonimp_111_71 : NotImpliesLD Law_111 Law_71 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_111 witRefutes_5_71
theorem ld_nonimp_111_72 : NotImpliesLD Law_111 Law_72 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_111 witRefutes_25_72
theorem ld_nonimp_111_73 : NotImpliesLD Law_111 Law_73 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_111 witRefutes_5_73
theorem ld_nonimp_111_74 : NotImpliesLD Law_111 Law_74 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_111 witRefutes_25_74
theorem ld_nonimp_111_75 : NotImpliesLD Law_111 Law_75 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_111 witRefutes_6_75
theorem ld_nonimp_111_76 : NotImpliesLD Law_111 Law_76 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_111 witRefutes_6_76
theorem ld_nonimp_111_77 : NotImpliesLD Law_111 Law_77 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_111 witRefutes_6_77
theorem ld_nonimp_111_78 : NotImpliesLD Law_111 Law_78 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_111 witRefutes_6_78
theorem ld_nonimp_111_79 : NotImpliesLD Law_111 Law_79 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_111 witRefutes_24_79
theorem ld_nonimp_111_80 : NotImpliesLD Law_111 Law_80 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_111 witRefutes_24_80
theorem ld_nonimp_111_81 : NotImpliesLD Law_111 Law_81 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_111 witRefutes_0_81
theorem ld_nonimp_111_82 : NotImpliesLD Law_111 Law_82 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_111 witRefutes_0_82
theorem ld_nonimp_111_83 : NotImpliesLD Law_111 Law_83 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_111 witRefutes_0_83
theorem ld_nonimp_111_84 : NotImpliesLD Law_111 Law_84 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_111 witRefutes_0_84
theorem ld_nonimp_111_85 : NotImpliesLD Law_111 Law_85 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_111 witRefutes_5_85
theorem ld_nonimp_111_86 : NotImpliesLD Law_111 Law_86 := not_implies_of_model witOp_17 witIsLD_17 witHolds_17_111 witRefutes_17_86
theorem ld_nonimp_111_87 : NotImpliesLD Law_111 Law_87 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_111 witRefutes_5_87
theorem ld_nonimp_111_88 : NotImpliesLD Law_111 Law_88 := not_implies_of_model witOp_17 witIsLD_17 witHolds_17_111 witRefutes_17_88
theorem ld_nonimp_111_89 : NotImpliesLD Law_111 Law_89 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_111 witRefutes_0_89
theorem ld_nonimp_111_90 : NotImpliesLD Law_111 Law_90 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_111 witRefutes_4_90
theorem ld_nonimp_111_91 : NotImpliesLD Law_111 Law_91 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_111 witRefutes_5_91
theorem ld_nonimp_111_92 : NotImpliesLD Law_111 Law_92 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_111 witRefutes_0_92
theorem ld_nonimp_111_93 : NotImpliesLD Law_111 Law_93 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_111 witRefutes_0_93
theorem ld_nonimp_111_94 : NotImpliesLD Law_111 Law_94 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_111 witRefutes_4_94
theorem ld_nonimp_111_95 : NotImpliesLD Law_111 Law_95 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_111 witRefutes_4_95
theorem ld_nonimp_111_96 : NotImpliesLD Law_111 Law_96 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_111 witRefutes_0_96
theorem ld_nonimp_111_97 : NotImpliesLD Law_111 Law_97 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_111 witRefutes_0_97
theorem ld_nonimp_111_98 : NotImpliesLD Law_111 Law_98 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_111 witRefutes_0_98
theorem ld_nonimp_111_99 : NotImpliesLD Law_111 Law_99 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_111 witRefutes_5_99
theorem ld_nonimp_111_100 : NotImpliesLD Law_111 Law_100 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_111 witRefutes_5_100
theorem ld_nonimp_111_101 : NotImpliesLD Law_111 Law_101 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_111 witRefutes_0_101
theorem ld_nonimp_111_102 : NotImpliesLD Law_111 Law_102 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_111 witRefutes_0_102
theorem ld_nonimp_111_103 : NotImpliesLD Law_111 Law_103 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_111 witRefutes_4_103
theorem ld_nonimp_111_104 : NotImpliesLD Law_111 Law_104 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_111 witRefutes_1_104
theorem ld_nonimp_111_105 : NotImpliesLD Law_111 Law_105 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_111 witRefutes_1_105
theorem ld_nonimp_111_106 : NotImpliesLD Law_111 Law_106 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_111 witRefutes_0_106
theorem ld_nonimp_111_107 : NotImpliesLD Law_111 Law_107 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_111 witRefutes_1_107
theorem ld_nonimp_111_108 : NotImpliesLD Law_111 Law_108 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_111 witRefutes_1_108
theorem ld_nonimp_111_109 : NotImpliesLD Law_111 Law_109 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_111 witRefutes_1_109
theorem ld_nonimp_111_110 : NotImpliesLD Law_111 Law_110 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_111 witRefutes_5_110
theorem ld_nonimp_111_112 : NotImpliesLD Law_111 Law_112 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_111 witRefutes_4_112
theorem ld_nonimp_111_113 : NotImpliesLD Law_111 Law_113 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_111 witRefutes_5_113
theorem ld_nonimp_111_114 : NotImpliesLD Law_111 Law_114 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_111 witRefutes_0_114
theorem ld_nonimp_111_115 : NotImpliesLD Law_111 Law_115 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_111 witRefutes_0_115
theorem ld_nonimp_111_116 : NotImpliesLD Law_111 Law_116 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_111 witRefutes_1_116
theorem ld_nonimp_111_117 : NotImpliesLD Law_111 Law_117 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_111 witRefutes_0_117
theorem ld_nonimp_111_118 : NotImpliesLD Law_111 Law_118 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_111 witRefutes_0_118
theorem ld_nonimp_111_119 : NotImpliesLD Law_111 Law_119 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_111 witRefutes_0_119
theorem ld_nonimp_111_120 : NotImpliesLD Law_111 Law_120 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_111 witRefutes_1_120
theorem ld_nonimp_111_121 : NotImpliesLD Law_111 Law_121 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_111 witRefutes_1_121
theorem ld_nonimp_111_122 : NotImpliesLD Law_111 Law_122 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_111 witRefutes_1_122
theorem ld_nonimp_111_123 : NotImpliesLD Law_111 Law_123 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_111 witRefutes_1_123
theorem ld_nonimp_111_124 : NotImpliesLD Law_111 Law_124 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_111 witRefutes_1_124
theorem ld_nonimp_111_125 : NotImpliesLD Law_111 Law_125 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_111 witRefutes_1_125
theorem ld_nonimp_111_126 : NotImpliesLD Law_111 Law_126 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_111 witRefutes_1_126
theorem ld_nonimp_111_127 : NotImpliesLD Law_111 Law_127 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_111 witRefutes_1_127
theorem ld_nonimp_111_128 : NotImpliesLD Law_111 Law_128 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_111 witRefutes_1_128
theorem ld_nonimp_111_129 : NotImpliesLD Law_111 Law_129 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_111 witRefutes_1_129
theorem ld_nonimp_111_130 : NotImpliesLD Law_111 Law_130 := not_implies_of_model hall81Op hall81_isLD hall81_holds_111 hall81_refutes_130
theorem ld_imp_111_131 : ImpliesLD Law_111 Law_131 := direct_111_131
theorem ld_nonimp_111_132 : NotImpliesLD Law_111 Law_132 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_111 witRefutes_1_132
theorem ld_nonimp_111_133 : NotImpliesLD Law_111 Law_133 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_111 witRefutes_1_133
theorem ld_nonimp_111_134 : NotImpliesLD Law_111 Law_134 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_111 witRefutes_1_134
theorem ld_nonimp_111_135 : NotImpliesLD Law_111 Law_135 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_111 witRefutes_6_135
theorem ld_nonimp_111_136 : NotImpliesLD Law_111 Law_136 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_111 witRefutes_1_136
theorem ld_nonimp_111_137 : NotImpliesLD Law_111 Law_137 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_111 witRefutes_0_137
theorem ld_nonimp_111_138 : NotImpliesLD Law_111 Law_138 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_111 witRefutes_0_138
theorem ld_nonimp_111_139 : NotImpliesLD Law_111 Law_139 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_111 witRefutes_0_139
theorem ld_nonimp_111_140 : NotImpliesLD Law_111 Law_140 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_111 witRefutes_1_140
theorem ld_nonimp_111_141 : NotImpliesLD Law_111 Law_141 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_111 witRefutes_1_141
theorem ld_nonimp_111_142 : NotImpliesLD Law_111 Law_142 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_111 witRefutes_1_142
theorem ld_nonimp_111_143 : NotImpliesLD Law_111 Law_143 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_111 witRefutes_0_143
theorem ld_nonimp_111_144 : NotImpliesLD Law_111 Law_144 := not_implies_of_model witOp_7 witIsLD_7 witHolds_7_111 witRefutes_7_144
theorem ld_nonimp_111_145 : NotImpliesLD Law_111 Law_145 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_111 witRefutes_5_145
theorem ld_nonimp_111_146 : NotImpliesLD Law_111 Law_146 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_111 witRefutes_5_146
theorem ld_nonimp_111_147 : NotImpliesLD Law_111 Law_147 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_111 witRefutes_1_147
theorem ld_nonimp_111_148 : NotImpliesLD Law_111 Law_148 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_111 witRefutes_1_148
theorem ld_nonimp_111_149 : NotImpliesLD Law_111 Law_149 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_111 witRefutes_0_149
theorem ld_nonimp_111_150 : NotImpliesLD Law_111 Law_150 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_111 witRefutes_0_150
theorem ld_nonimp_111_151 : NotImpliesLD Law_111 Law_151 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_111 witRefutes_0_151
theorem ld_imp_111_152 : ImpliesLD Law_111 Law_152 := fun α op hld h => (direct_0_152 α op hld (direct_111_0 α op hld h))
theorem ld_nonimp_111_153 : NotImpliesLD Law_111 Law_153 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_111 witRefutes_4_153
theorem ld_nonimp_111_154 : NotImpliesLD Law_111 Law_154 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_111 witRefutes_0_154
theorem ld_nonimp_111_155 : NotImpliesLD Law_111 Law_155 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_111 witRefutes_1_155
theorem ld_nonimp_111_156 : NotImpliesLD Law_111 Law_156 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_111 witRefutes_1_156
theorem ld_nonimp_111_157 : NotImpliesLD Law_111 Law_157 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_111 witRefutes_1_157
theorem ld_imp_112_0 : ImpliesLD Law_112 Law_0 := direct_112_0
theorem ld_nonimp_112_1 : NotImpliesLD Law_112 Law_1 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_112 witRefutes_0_1
theorem ld_nonimp_112_2 : NotImpliesLD Law_112 Law_2 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_112 witRefutes_0_2
theorem ld_nonimp_112_3 : NotImpliesLD Law_112 Law_3 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_112 witRefutes_0_3
theorem ld_imp_112_4 : ImpliesLD Law_112 Law_4 := direct_112_4
theorem ld_imp_112_5 : ImpliesLD Law_112 Law_5 := direct_112_5
theorem ld_nonimp_112_6 : NotImpliesLD Law_112 Law_6 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_112 witRefutes_2_6
theorem ld_imp_112_7 : ImpliesLD Law_112 Law_7 := direct_112_7
theorem ld_nonimp_112_8 : NotImpliesLD Law_112 Law_8 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_112 witRefutes_0_8
theorem ld_nonimp_112_9 : NotImpliesLD Law_112 Law_9 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_112 witRefutes_0_9
theorem ld_nonimp_112_10 : NotImpliesLD Law_112 Law_10 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_112 witRefutes_1_10
theorem ld_nonimp_112_11 : NotImpliesLD Law_112 Law_11 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_112 witRefutes_1_11
theorem ld_nonimp_112_12 : NotImpliesLD Law_112 Law_12 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_112 witRefutes_1_12
theorem ld_nonimp_112_13 : NotImpliesLD Law_112 Law_13 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_112 witRefutes_1_13
theorem ld_nonimp_112_14 : NotImpliesLD Law_112 Law_14 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_112 witRefutes_1_14
theorem ld_nonimp_112_15 : NotImpliesLD Law_112 Law_15 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_112 witRefutes_0_15
theorem ld_nonimp_112_16 : NotImpliesLD Law_112 Law_16 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_112 witRefutes_0_16
theorem ld_nonimp_112_17 : NotImpliesLD Law_112 Law_17 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_112 witRefutes_0_17
theorem ld_nonimp_112_18 : NotImpliesLD Law_112 Law_18 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_112 witRefutes_6_18
theorem ld_nonimp_112_19 : NotImpliesLD Law_112 Law_19 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_112 witRefutes_6_19
theorem ld_nonimp_112_20 : NotImpliesLD Law_112 Law_20 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_112 witRefutes_6_20
theorem ld_imp_112_21 : ImpliesLD Law_112 Law_21 := direct_112_21
theorem ld_imp_112_22 : ImpliesLD Law_112 Law_22 := direct_112_22
theorem ld_nonimp_112_23 : NotImpliesLD Law_112 Law_23 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_112 witRefutes_2_23
theorem ld_nonimp_112_24 : NotImpliesLD Law_112 Law_24 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_112 witRefutes_0_24
theorem ld_nonimp_112_25 : NotImpliesLD Law_112 Law_25 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_112 witRefutes_6_25
theorem ld_nonimp_112_26 : NotImpliesLD Law_112 Law_26 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_112 witRefutes_6_26
theorem ld_nonimp_112_27 : NotImpliesLD Law_112 Law_27 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_112 witRefutes_6_27
theorem ld_nonimp_112_28 : NotImpliesLD Law_112 Law_28 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_112 witRefutes_6_28
theorem ld_nonimp_112_29 : NotImpliesLD Law_112 Law_29 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_112 witRefutes_6_29
theorem ld_imp_112_30 : ImpliesLD Law_112 Law_30 := fun α op hld h => (direct_5_30 α op hld (direct_112_5 α op hld h))
theorem ld_imp_112_31 : ImpliesLD Law_112 Law_31 := fun α op hld h => (direct_5_31 α op hld (direct_112_5 α op hld h))
theorem ld_imp_112_32 : ImpliesLD Law_112 Law_32 := fun α op hld h => (direct_5_32 α op hld (direct_112_5 α op hld h))
theorem ld_imp_112_33 : ImpliesLD Law_112 Law_33 := fun α op hld h => (direct_5_33 α op hld (direct_112_5 α op hld h))
theorem ld_imp_112_34 : ImpliesLD Law_112 Law_34 := fun α op hld h => (direct_5_34 α op hld (direct_112_5 α op hld h))
theorem ld_imp_112_35 : ImpliesLD Law_112 Law_35 := fun α op hld h => (direct_5_35 α op hld (direct_112_5 α op hld h))
theorem ld_imp_112_36 : ImpliesLD Law_112 Law_36 := fun α op hld h => (direct_5_36 α op hld (direct_112_5 α op hld h))
theorem ld_imp_112_37 : ImpliesLD Law_112 Law_37 := fun α op hld h => (direct_5_37 α op hld (direct_112_5 α op hld h))
theorem ld_imp_112_38 : ImpliesLD Law_112 Law_38 := fun α op hld h => (direct_5_38 α op hld (direct_112_5 α op hld h))
theorem ld_imp_112_39 : ImpliesLD Law_112 Law_39 := fun α op hld h => (direct_5_39 α op hld (direct_112_5 α op hld h))
theorem ld_imp_112_40 : ImpliesLD Law_112 Law_40 := fun α op hld h => (direct_5_40 α op hld (direct_112_5 α op hld h))
theorem ld_imp_112_41 : ImpliesLD Law_112 Law_41 := fun α op hld h => (direct_5_41 α op hld (direct_112_5 α op hld h))
theorem ld_imp_112_42 : ImpliesLD Law_112 Law_42 := fun α op hld h => (direct_21_42 α op hld (direct_112_21 α op hld h))
theorem ld_imp_112_43 : ImpliesLD Law_112 Law_43 := fun α op hld h => (direct_5_43 α op hld (direct_112_5 α op hld h))
theorem ld_imp_112_44 : ImpliesLD Law_112 Law_44 := fun α op hld h => (direct_5_44 α op hld (direct_112_5 α op hld h))
theorem ld_imp_112_45 : ImpliesLD Law_112 Law_45 := fun α op hld h => (direct_5_45 α op hld (direct_112_5 α op hld h))
theorem ld_imp_112_46 : ImpliesLD Law_112 Law_46 := fun α op hld h => (direct_5_46 α op hld (direct_112_5 α op hld h))
theorem ld_imp_112_47 : ImpliesLD Law_112 Law_47 := fun α op hld h => (direct_5_47 α op hld (direct_112_5 α op hld h))
theorem ld_imp_112_48 : ImpliesLD Law_112 Law_48 := fun α op hld h => (direct_5_48 α op hld (direct_112_5 α op hld h))
theorem ld_imp_112_49 : ImpliesLD Law_112 Law_49 := fun α op hld h => (direct_5_49 α op hld (direct_112_5 α op hld h))
theorem ld_imp_112_50 : ImpliesLD Law_112 Law_50 := fun α op hld h => (direct_5_50 α op hld (direct_112_5 α op hld h))
theorem ld_imp_112_51 : ImpliesLD Law_112 Law_51 := fun α op hld h => (direct_5_51 α op hld (direct_112_5 α op hld h))
theorem ld_imp_112_52 : ImpliesLD Law_112 Law_52 := fun α op hld h => (direct_5_52 α op hld (direct_112_5 α op hld h))
theorem ld_imp_112_53 : ImpliesLD Law_112 Law_53 := fun α op hld h => (direct_5_53 α op hld (direct_112_5 α op hld h))
theorem ld_nonimp_112_54 : NotImpliesLD Law_112 Law_54 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_112 witRefutes_0_54
theorem ld_nonimp_112_55 : NotImpliesLD Law_112 Law_55 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_112 witRefutes_0_55
theorem ld_nonimp_112_56 : NotImpliesLD Law_112 Law_56 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_112 witRefutes_0_56
theorem ld_nonimp_112_57 : NotImpliesLD Law_112 Law_57 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_112 witRefutes_0_57
theorem ld_nonimp_112_58 : NotImpliesLD Law_112 Law_58 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_112 witRefutes_6_58
theorem ld_nonimp_112_59 : NotImpliesLD Law_112 Law_59 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_112 witRefutes_6_59
theorem ld_nonimp_112_60 : NotImpliesLD Law_112 Law_60 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_112 witRefutes_6_60
theorem ld_nonimp_112_61 : NotImpliesLD Law_112 Law_61 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_112 witRefutes_6_61
theorem ld_nonimp_112_62 : NotImpliesLD Law_112 Law_62 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_112 witRefutes_6_62
theorem ld_imp_112_63 : ImpliesLD Law_112 Law_63 := fun α op hld h => (direct_4_63 α op hld (direct_112_4 α op hld h))
theorem ld_imp_112_64 : ImpliesLD Law_112 Law_64 := fun α op hld h => (direct_4_64 α op hld (direct_112_4 α op hld h))
theorem ld_imp_112_65 : ImpliesLD Law_112 Law_65 := fun α op hld h => (direct_4_65 α op hld (direct_112_4 α op hld h))
theorem ld_imp_112_66 : ImpliesLD Law_112 Law_66 := fun α op hld h => (direct_4_66 α op hld (direct_112_4 α op hld h))
theorem ld_imp_112_67 : ImpliesLD Law_112 Law_67 := fun α op hld h => (direct_4_67 α op hld (direct_112_4 α op hld h))
theorem ld_imp_112_68 : ImpliesLD Law_112 Law_68 := fun α op hld h => (direct_4_68 α op hld (direct_112_4 α op hld h))
theorem ld_imp_112_69 : ImpliesLD Law_112 Law_69 := fun α op hld h => (direct_4_69 α op hld (direct_112_4 α op hld h))
theorem ld_imp_112_70 : ImpliesLD Law_112 Law_70 := fun α op hld h => (direct_4_70 α op hld (direct_112_4 α op hld h))
theorem ld_imp_112_71 : ImpliesLD Law_112 Law_71 := fun α op hld h => (direct_4_71 α op hld (direct_112_4 α op hld h))
theorem ld_imp_112_72 : ImpliesLD Law_112 Law_72 := fun α op hld h => (direct_4_72 α op hld (direct_112_4 α op hld h))
theorem ld_imp_112_73 : ImpliesLD Law_112 Law_73 := fun α op hld h => (direct_4_73 α op hld (direct_112_4 α op hld h))
theorem ld_imp_112_74 : ImpliesLD Law_112 Law_74 := fun α op hld h => (direct_4_74 α op hld (direct_112_4 α op hld h))
theorem ld_nonimp_112_75 : NotImpliesLD Law_112 Law_75 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_112 witRefutes_6_75
theorem ld_nonimp_112_76 : NotImpliesLD Law_112 Law_76 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_112 witRefutes_6_76
theorem ld_nonimp_112_77 : NotImpliesLD Law_112 Law_77 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_112 witRefutes_6_77
theorem ld_nonimp_112_78 : NotImpliesLD Law_112 Law_78 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_112 witRefutes_6_78
theorem ld_imp_112_79 : ImpliesLD Law_112 Law_79 := fun α op hld h => (direct_5_79 α op hld (direct_112_5 α op hld h))
theorem ld_imp_112_80 : ImpliesLD Law_112 Law_80 := fun α op hld h => (direct_5_80 α op hld (direct_112_5 α op hld h))
theorem ld_nonimp_112_81 : NotImpliesLD Law_112 Law_81 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_112 witRefutes_0_81
theorem ld_nonimp_112_82 : NotImpliesLD Law_112 Law_82 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_112 witRefutes_0_82
theorem ld_nonimp_112_83 : NotImpliesLD Law_112 Law_83 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_112 witRefutes_0_83
theorem ld_nonimp_112_84 : NotImpliesLD Law_112 Law_84 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_112 witRefutes_0_84
theorem ld_imp_112_85 : ImpliesLD Law_112 Law_85 := fun α op hld h => (direct_5_85 α op hld (direct_112_5 α op hld h))
theorem ld_imp_112_86 : ImpliesLD Law_112 Law_86 := fun α op hld h => (direct_5_86 α op hld (direct_112_5 α op hld h))
theorem ld_imp_112_87 : ImpliesLD Law_112 Law_87 := fun α op hld h => (direct_5_87 α op hld (direct_112_5 α op hld h))
theorem ld_imp_112_88 : ImpliesLD Law_112 Law_88 := fun α op hld h => (direct_5_88 α op hld (direct_112_5 α op hld h))
theorem ld_nonimp_112_89 : NotImpliesLD Law_112 Law_89 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_112 witRefutes_0_89
theorem ld_nonimp_112_90 : NotImpliesLD Law_112 Law_90 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_112 witRefutes_2_90
theorem ld_nonimp_112_91 : NotImpliesLD Law_112 Law_91 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_112 witRefutes_6_91
theorem ld_nonimp_112_92 : NotImpliesLD Law_112 Law_92 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_112 witRefutes_0_92
theorem ld_nonimp_112_93 : NotImpliesLD Law_112 Law_93 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_112 witRefutes_0_93
theorem ld_nonimp_112_94 : NotImpliesLD Law_112 Law_94 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_112 witRefutes_2_94
theorem ld_nonimp_112_95 : NotImpliesLD Law_112 Law_95 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_112 witRefutes_2_95
theorem ld_nonimp_112_96 : NotImpliesLD Law_112 Law_96 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_112 witRefutes_0_96
theorem ld_nonimp_112_97 : NotImpliesLD Law_112 Law_97 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_112 witRefutes_0_97
theorem ld_nonimp_112_98 : NotImpliesLD Law_112 Law_98 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_112 witRefutes_0_98
theorem ld_nonimp_112_99 : NotImpliesLD Law_112 Law_99 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_112 witRefutes_6_99
theorem ld_nonimp_112_100 : NotImpliesLD Law_112 Law_100 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_112 witRefutes_6_100
theorem ld_nonimp_112_101 : NotImpliesLD Law_112 Law_101 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_112 witRefutes_0_101
theorem ld_nonimp_112_102 : NotImpliesLD Law_112 Law_102 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_112 witRefutes_0_102
theorem ld_nonimp_112_103 : NotImpliesLD Law_112 Law_103 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_112 witRefutes_6_103
theorem ld_nonimp_112_104 : NotImpliesLD Law_112 Law_104 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_112 witRefutes_1_104
theorem ld_nonimp_112_105 : NotImpliesLD Law_112 Law_105 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_112 witRefutes_1_105
theorem ld_nonimp_112_106 : NotImpliesLD Law_112 Law_106 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_112 witRefutes_0_106
theorem ld_nonimp_112_107 : NotImpliesLD Law_112 Law_107 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_112 witRefutes_1_107
theorem ld_nonimp_112_108 : NotImpliesLD Law_112 Law_108 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_112 witRefutes_1_108
theorem ld_nonimp_112_109 : NotImpliesLD Law_112 Law_109 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_112 witRefutes_1_109
theorem ld_imp_112_110 : ImpliesLD Law_112 Law_110 := fun α op hld h => (direct_5_110 α op hld (direct_112_5 α op hld h))
theorem ld_nonimp_112_111 : NotImpliesLD Law_112 Law_111 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_112 witRefutes_2_111
theorem ld_nonimp_112_113 : NotImpliesLD Law_112 Law_113 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_112 witRefutes_2_113
theorem ld_nonimp_112_114 : NotImpliesLD Law_112 Law_114 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_112 witRefutes_0_114
theorem ld_nonimp_112_115 : NotImpliesLD Law_112 Law_115 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_112 witRefutes_0_115
theorem ld_nonimp_112_116 : NotImpliesLD Law_112 Law_116 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_112 witRefutes_1_116
theorem ld_nonimp_112_117 : NotImpliesLD Law_112 Law_117 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_112 witRefutes_0_117
theorem ld_nonimp_112_118 : NotImpliesLD Law_112 Law_118 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_112 witRefutes_0_118
theorem ld_nonimp_112_119 : NotImpliesLD Law_112 Law_119 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_112 witRefutes_0_119
theorem ld_nonimp_112_120 : NotImpliesLD Law_112 Law_120 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_112 witRefutes_1_120
theorem ld_nonimp_112_121 : NotImpliesLD Law_112 Law_121 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_112 witRefutes_1_121
theorem ld_nonimp_112_122 : NotImpliesLD Law_112 Law_122 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_112 witRefutes_1_122
theorem ld_nonimp_112_123 : NotImpliesLD Law_112 Law_123 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_112 witRefutes_1_123
theorem ld_nonimp_112_124 : NotImpliesLD Law_112 Law_124 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_112 witRefutes_1_124
theorem ld_nonimp_112_125 : NotImpliesLD Law_112 Law_125 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_112 witRefutes_1_125
theorem ld_nonimp_112_126 : NotImpliesLD Law_112 Law_126 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_112 witRefutes_1_126
theorem ld_nonimp_112_127 : NotImpliesLD Law_112 Law_127 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_112 witRefutes_1_127
theorem ld_nonimp_112_128 : NotImpliesLD Law_112 Law_128 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_112 witRefutes_1_128
theorem ld_nonimp_112_129 : NotImpliesLD Law_112 Law_129 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_112 witRefutes_1_129
theorem ld_nonimp_112_130 : NotImpliesLD Law_112 Law_130 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_112 witRefutes_2_130
theorem ld_nonimp_112_131 : NotImpliesLD Law_112 Law_131 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_112 witRefutes_2_131
theorem ld_nonimp_112_132 : NotImpliesLD Law_112 Law_132 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_112 witRefutes_1_132
theorem ld_nonimp_112_133 : NotImpliesLD Law_112 Law_133 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_112 witRefutes_1_133
theorem ld_nonimp_112_134 : NotImpliesLD Law_112 Law_134 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_112 witRefutes_1_134
theorem ld_nonimp_112_135 : NotImpliesLD Law_112 Law_135 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_112 witRefutes_2_135
theorem ld_nonimp_112_136 : NotImpliesLD Law_112 Law_136 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_112 witRefutes_1_136
theorem ld_nonimp_112_137 : NotImpliesLD Law_112 Law_137 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_112 witRefutes_0_137
theorem ld_nonimp_112_138 : NotImpliesLD Law_112 Law_138 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_112 witRefutes_0_138
theorem ld_nonimp_112_139 : NotImpliesLD Law_112 Law_139 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_112 witRefutes_0_139
theorem ld_nonimp_112_140 : NotImpliesLD Law_112 Law_140 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_112 witRefutes_1_140
theorem ld_nonimp_112_141 : NotImpliesLD Law_112 Law_141 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_112 witRefutes_1_141
theorem ld_nonimp_112_142 : NotImpliesLD Law_112 Law_142 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_112 witRefutes_1_142
theorem ld_nonimp_112_143 : NotImpliesLD Law_112 Law_143 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_112 witRefutes_0_143
theorem ld_imp_112_144 : ImpliesLD Law_112 Law_144 := direct_112_144
theorem ld_nonimp_112_145 : NotImpliesLD Law_112 Law_145 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_112 witRefutes_2_145
theorem ld_nonimp_112_146 : NotImpliesLD Law_112 Law_146 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_112 witRefutes_2_146
theorem ld_nonimp_112_147 : NotImpliesLD Law_112 Law_147 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_112 witRefutes_1_147
theorem ld_nonimp_112_148 : NotImpliesLD Law_112 Law_148 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_112 witRefutes_1_148
theorem ld_nonimp_112_149 : NotImpliesLD Law_112 Law_149 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_112 witRefutes_0_149
theorem ld_nonimp_112_150 : NotImpliesLD Law_112 Law_150 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_112 witRefutes_0_150
theorem ld_nonimp_112_151 : NotImpliesLD Law_112 Law_151 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_112 witRefutes_0_151
theorem ld_imp_112_152 : ImpliesLD Law_112 Law_152 := fun α op hld h => (direct_0_152 α op hld (direct_112_0 α op hld h))
theorem ld_imp_112_153 : ImpliesLD Law_112 Law_153 := direct_112_153
theorem ld_nonimp_112_154 : NotImpliesLD Law_112 Law_154 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_112 witRefutes_0_154
theorem ld_nonimp_112_155 : NotImpliesLD Law_112 Law_155 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_112 witRefutes_1_155
theorem ld_nonimp_112_156 : NotImpliesLD Law_112 Law_156 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_112 witRefutes_1_156
theorem ld_nonimp_112_157 : NotImpliesLD Law_112 Law_157 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_112 witRefutes_1_157
theorem ld_imp_113_0 : ImpliesLD Law_113 Law_0 := direct_113_0
theorem ld_nonimp_113_1 : NotImpliesLD Law_113 Law_1 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_113 witRefutes_0_1
theorem ld_nonimp_113_2 : NotImpliesLD Law_113 Law_2 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_113 witRefutes_0_2
theorem ld_nonimp_113_3 : NotImpliesLD Law_113 Law_3 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_113 witRefutes_0_3
theorem ld_nonimp_113_4 : NotImpliesLD Law_113 Law_4 := not_implies_of_model witOp_7 witIsLD_7 witHolds_7_113 witRefutes_7_4
theorem ld_imp_113_5 : ImpliesLD Law_113 Law_5 := direct_113_5
theorem ld_nonimp_113_6 : NotImpliesLD Law_113 Law_6 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_113 witRefutes_4_6
theorem ld_imp_113_7 : ImpliesLD Law_113 Law_7 := direct_113_7
theorem ld_nonimp_113_8 : NotImpliesLD Law_113 Law_8 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_113 witRefutes_0_8
theorem ld_nonimp_113_9 : NotImpliesLD Law_113 Law_9 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_113 witRefutes_0_9
theorem ld_nonimp_113_10 : NotImpliesLD Law_113 Law_10 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_113 witRefutes_1_10
theorem ld_nonimp_113_11 : NotImpliesLD Law_113 Law_11 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_113 witRefutes_1_11
theorem ld_nonimp_113_12 : NotImpliesLD Law_113 Law_12 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_113 witRefutes_1_12
theorem ld_nonimp_113_13 : NotImpliesLD Law_113 Law_13 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_113 witRefutes_1_13
theorem ld_nonimp_113_14 : NotImpliesLD Law_113 Law_14 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_113 witRefutes_1_14
theorem ld_nonimp_113_15 : NotImpliesLD Law_113 Law_15 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_113 witRefutes_0_15
theorem ld_nonimp_113_16 : NotImpliesLD Law_113 Law_16 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_113 witRefutes_0_16
theorem ld_nonimp_113_17 : NotImpliesLD Law_113 Law_17 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_113 witRefutes_0_17
theorem ld_nonimp_113_18 : NotImpliesLD Law_113 Law_18 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_113 witRefutes_6_18
theorem ld_nonimp_113_19 : NotImpliesLD Law_113 Law_19 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_113 witRefutes_6_19
theorem ld_nonimp_113_20 : NotImpliesLD Law_113 Law_20 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_113 witRefutes_6_20
theorem ld_imp_113_21 : ImpliesLD Law_113 Law_21 := direct_113_21
theorem ld_imp_113_22 : ImpliesLD Law_113 Law_22 := direct_113_22
theorem ld_imp_113_23 : ImpliesLD Law_113 Law_23 := direct_113_23
theorem ld_nonimp_113_24 : NotImpliesLD Law_113 Law_24 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_113 witRefutes_0_24
theorem ld_nonimp_113_25 : NotImpliesLD Law_113 Law_25 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_113 witRefutes_6_25
theorem ld_nonimp_113_26 : NotImpliesLD Law_113 Law_26 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_113 witRefutes_6_26
theorem ld_nonimp_113_27 : NotImpliesLD Law_113 Law_27 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_113 witRefutes_6_27
theorem ld_nonimp_113_28 : NotImpliesLD Law_113 Law_28 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_113 witRefutes_6_28
theorem ld_nonimp_113_29 : NotImpliesLD Law_113 Law_29 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_113 witRefutes_6_29
theorem ld_imp_113_30 : ImpliesLD Law_113 Law_30 := fun α op hld h => (direct_5_30 α op hld (direct_113_5 α op hld h))
theorem ld_imp_113_31 : ImpliesLD Law_113 Law_31 := fun α op hld h => (direct_5_31 α op hld (direct_113_5 α op hld h))
theorem ld_imp_113_32 : ImpliesLD Law_113 Law_32 := fun α op hld h => (direct_5_32 α op hld (direct_113_5 α op hld h))
theorem ld_imp_113_33 : ImpliesLD Law_113 Law_33 := fun α op hld h => (direct_5_33 α op hld (direct_113_5 α op hld h))
theorem ld_imp_113_34 : ImpliesLD Law_113 Law_34 := fun α op hld h => (direct_5_34 α op hld (direct_113_5 α op hld h))
theorem ld_imp_113_35 : ImpliesLD Law_113 Law_35 := fun α op hld h => (direct_5_35 α op hld (direct_113_5 α op hld h))
theorem ld_imp_113_36 : ImpliesLD Law_113 Law_36 := fun α op hld h => (direct_5_36 α op hld (direct_113_5 α op hld h))
theorem ld_imp_113_37 : ImpliesLD Law_113 Law_37 := fun α op hld h => (direct_5_37 α op hld (direct_113_5 α op hld h))
theorem ld_imp_113_38 : ImpliesLD Law_113 Law_38 := fun α op hld h => (direct_5_38 α op hld (direct_113_5 α op hld h))
theorem ld_imp_113_39 : ImpliesLD Law_113 Law_39 := fun α op hld h => (direct_5_39 α op hld (direct_113_5 α op hld h))
theorem ld_imp_113_40 : ImpliesLD Law_113 Law_40 := fun α op hld h => (direct_5_40 α op hld (direct_113_5 α op hld h))
theorem ld_imp_113_41 : ImpliesLD Law_113 Law_41 := fun α op hld h => (direct_5_41 α op hld (direct_113_5 α op hld h))
theorem ld_imp_113_42 : ImpliesLD Law_113 Law_42 := fun α op hld h => (direct_21_42 α op hld (direct_113_21 α op hld h))
theorem ld_imp_113_43 : ImpliesLD Law_113 Law_43 := fun α op hld h => (direct_5_43 α op hld (direct_113_5 α op hld h))
theorem ld_imp_113_44 : ImpliesLD Law_113 Law_44 := fun α op hld h => (direct_5_44 α op hld (direct_113_5 α op hld h))
theorem ld_imp_113_45 : ImpliesLD Law_113 Law_45 := fun α op hld h => (direct_5_45 α op hld (direct_113_5 α op hld h))
theorem ld_imp_113_46 : ImpliesLD Law_113 Law_46 := fun α op hld h => (direct_5_46 α op hld (direct_113_5 α op hld h))
theorem ld_imp_113_47 : ImpliesLD Law_113 Law_47 := fun α op hld h => (direct_5_47 α op hld (direct_113_5 α op hld h))
theorem ld_imp_113_48 : ImpliesLD Law_113 Law_48 := fun α op hld h => (direct_5_48 α op hld (direct_113_5 α op hld h))
theorem ld_imp_113_49 : ImpliesLD Law_113 Law_49 := fun α op hld h => (direct_5_49 α op hld (direct_113_5 α op hld h))
theorem ld_imp_113_50 : ImpliesLD Law_113 Law_50 := fun α op hld h => (direct_5_50 α op hld (direct_113_5 α op hld h))
theorem ld_imp_113_51 : ImpliesLD Law_113 Law_51 := fun α op hld h => (direct_5_51 α op hld (direct_113_5 α op hld h))
theorem ld_imp_113_52 : ImpliesLD Law_113 Law_52 := fun α op hld h => (direct_5_52 α op hld (direct_113_5 α op hld h))
theorem ld_imp_113_53 : ImpliesLD Law_113 Law_53 := fun α op hld h => (direct_5_53 α op hld (direct_113_5 α op hld h))
theorem ld_nonimp_113_54 : NotImpliesLD Law_113 Law_54 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_113 witRefutes_0_54
theorem ld_nonimp_113_55 : NotImpliesLD Law_113 Law_55 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_113 witRefutes_0_55
theorem ld_nonimp_113_56 : NotImpliesLD Law_113 Law_56 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_113 witRefutes_0_56
theorem ld_nonimp_113_57 : NotImpliesLD Law_113 Law_57 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_113 witRefutes_0_57
theorem ld_nonimp_113_58 : NotImpliesLD Law_113 Law_58 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_113 witRefutes_6_58
theorem ld_nonimp_113_59 : NotImpliesLD Law_113 Law_59 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_113 witRefutes_6_59
theorem ld_nonimp_113_60 : NotImpliesLD Law_113 Law_60 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_113 witRefutes_6_60
theorem ld_nonimp_113_61 : NotImpliesLD Law_113 Law_61 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_113 witRefutes_6_61
theorem ld_nonimp_113_62 : NotImpliesLD Law_113 Law_62 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_113 witRefutes_6_62
theorem ld_imp_113_63 : ImpliesLD Law_113 Law_63 := fun α op hld h => (direct_5_63 α op hld (direct_113_5 α op hld h))
theorem ld_imp_113_64 : ImpliesLD Law_113 Law_64 := fun α op hld h => (direct_5_64 α op hld (direct_113_5 α op hld h))
theorem ld_imp_113_65 : ImpliesLD Law_113 Law_65 := fun α op hld h => (direct_5_65 α op hld (direct_113_5 α op hld h))
theorem ld_imp_113_66 : ImpliesLD Law_113 Law_66 := fun α op hld h => (direct_5_66 α op hld (direct_113_5 α op hld h))
theorem ld_imp_113_67 : ImpliesLD Law_113 Law_67 := fun α op hld h => (direct_5_67 α op hld (direct_113_5 α op hld h))
theorem ld_imp_113_68 : ImpliesLD Law_113 Law_68 := fun α op hld h => (direct_5_68 α op hld (direct_113_5 α op hld h))
theorem ld_imp_113_69 : ImpliesLD Law_113 Law_69 := fun α op hld h => (direct_5_69 α op hld (direct_113_5 α op hld h))
theorem ld_imp_113_70 : ImpliesLD Law_113 Law_70 := fun α op hld h => (direct_5_70 α op hld (direct_113_5 α op hld h))
theorem ld_imp_113_71 : ImpliesLD Law_113 Law_71 := fun α op hld h => (direct_5_71 α op hld (direct_113_5 α op hld h))
theorem ld_imp_113_72 : ImpliesLD Law_113 Law_72 := fun α op hld h => (direct_5_72 α op hld (direct_113_5 α op hld h))
theorem ld_imp_113_73 : ImpliesLD Law_113 Law_73 := fun α op hld h => (direct_5_73 α op hld (direct_113_5 α op hld h))
theorem ld_imp_113_74 : ImpliesLD Law_113 Law_74 := fun α op hld h => (direct_5_74 α op hld (direct_113_5 α op hld h))
theorem ld_nonimp_113_75 : NotImpliesLD Law_113 Law_75 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_113 witRefutes_6_75
theorem ld_nonimp_113_76 : NotImpliesLD Law_113 Law_76 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_113 witRefutes_6_76
theorem ld_nonimp_113_77 : NotImpliesLD Law_113 Law_77 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_113 witRefutes_6_77
theorem ld_nonimp_113_78 : NotImpliesLD Law_113 Law_78 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_113 witRefutes_6_78
theorem ld_imp_113_79 : ImpliesLD Law_113 Law_79 := fun α op hld h => (direct_5_79 α op hld (direct_113_5 α op hld h))
theorem ld_imp_113_80 : ImpliesLD Law_113 Law_80 := fun α op hld h => (direct_5_80 α op hld (direct_113_5 α op hld h))
theorem ld_nonimp_113_81 : NotImpliesLD Law_113 Law_81 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_113 witRefutes_0_81
theorem ld_nonimp_113_82 : NotImpliesLD Law_113 Law_82 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_113 witRefutes_0_82
theorem ld_nonimp_113_83 : NotImpliesLD Law_113 Law_83 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_113 witRefutes_0_83
theorem ld_nonimp_113_84 : NotImpliesLD Law_113 Law_84 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_113 witRefutes_0_84
theorem ld_imp_113_85 : ImpliesLD Law_113 Law_85 := fun α op hld h => (direct_5_85 α op hld (direct_113_5 α op hld h))
theorem ld_imp_113_86 : ImpliesLD Law_113 Law_86 := fun α op hld h => (direct_5_86 α op hld (direct_113_5 α op hld h))
theorem ld_imp_113_87 : ImpliesLD Law_113 Law_87 := fun α op hld h => (direct_5_87 α op hld (direct_113_5 α op hld h))
theorem ld_imp_113_88 : ImpliesLD Law_113 Law_88 := fun α op hld h => (direct_5_88 α op hld (direct_113_5 α op hld h))
theorem ld_nonimp_113_89 : NotImpliesLD Law_113 Law_89 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_113 witRefutes_0_89
theorem ld_nonimp_113_90 : NotImpliesLD Law_113 Law_90 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_113 witRefutes_4_90
theorem ld_nonimp_113_91 : NotImpliesLD Law_113 Law_91 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_113 witRefutes_6_91
theorem ld_nonimp_113_92 : NotImpliesLD Law_113 Law_92 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_113 witRefutes_0_92
theorem ld_nonimp_113_93 : NotImpliesLD Law_113 Law_93 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_113 witRefutes_0_93
theorem ld_nonimp_113_94 : NotImpliesLD Law_113 Law_94 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_113 witRefutes_4_94
theorem ld_nonimp_113_95 : NotImpliesLD Law_113 Law_95 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_113 witRefutes_4_95
theorem ld_nonimp_113_96 : NotImpliesLD Law_113 Law_96 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_113 witRefutes_0_96
theorem ld_nonimp_113_97 : NotImpliesLD Law_113 Law_97 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_113 witRefutes_0_97
theorem ld_nonimp_113_98 : NotImpliesLD Law_113 Law_98 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_113 witRefutes_0_98
theorem ld_nonimp_113_99 : NotImpliesLD Law_113 Law_99 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_113 witRefutes_6_99
theorem ld_nonimp_113_100 : NotImpliesLD Law_113 Law_100 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_113 witRefutes_6_100
theorem ld_nonimp_113_101 : NotImpliesLD Law_113 Law_101 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_113 witRefutes_0_101
theorem ld_nonimp_113_102 : NotImpliesLD Law_113 Law_102 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_113 witRefutes_0_102
theorem ld_nonimp_113_103 : NotImpliesLD Law_113 Law_103 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_113 witRefutes_4_103
theorem ld_nonimp_113_104 : NotImpliesLD Law_113 Law_104 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_113 witRefutes_1_104
theorem ld_nonimp_113_105 : NotImpliesLD Law_113 Law_105 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_113 witRefutes_1_105
theorem ld_nonimp_113_106 : NotImpliesLD Law_113 Law_106 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_113 witRefutes_0_106
theorem ld_nonimp_113_107 : NotImpliesLD Law_113 Law_107 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_113 witRefutes_1_107
theorem ld_nonimp_113_108 : NotImpliesLD Law_113 Law_108 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_113 witRefutes_1_108
theorem ld_nonimp_113_109 : NotImpliesLD Law_113 Law_109 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_113 witRefutes_1_109
theorem ld_imp_113_110 : ImpliesLD Law_113 Law_110 := fun α op hld h => (direct_5_110 α op hld (direct_113_5 α op hld h))
theorem ld_imp_113_111 : ImpliesLD Law_113 Law_111 := direct_113_111
theorem ld_nonimp_113_112 : NotImpliesLD Law_113 Law_112 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_113 witRefutes_4_112
theorem ld_nonimp_113_114 : NotImpliesLD Law_113 Law_114 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_113 witRefutes_0_114
theorem ld_nonimp_113_115 : NotImpliesLD Law_113 Law_115 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_113 witRefutes_0_115
theorem ld_nonimp_113_116 : NotImpliesLD Law_113 Law_116 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_113 witRefutes_1_116
theorem ld_nonimp_113_117 : NotImpliesLD Law_113 Law_117 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_113 witRefutes_0_117
theorem ld_nonimp_113_118 : NotImpliesLD Law_113 Law_118 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_113 witRefutes_0_118
theorem ld_nonimp_113_119 : NotImpliesLD Law_113 Law_119 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_113 witRefutes_0_119
theorem ld_nonimp_113_120 : NotImpliesLD Law_113 Law_120 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_113 witRefutes_1_120
theorem ld_nonimp_113_121 : NotImpliesLD Law_113 Law_121 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_113 witRefutes_1_121
theorem ld_nonimp_113_122 : NotImpliesLD Law_113 Law_122 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_113 witRefutes_1_122
theorem ld_nonimp_113_123 : NotImpliesLD Law_113 Law_123 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_113 witRefutes_1_123
theorem ld_nonimp_113_124 : NotImpliesLD Law_113 Law_124 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_113 witRefutes_1_124
theorem ld_nonimp_113_125 : NotImpliesLD Law_113 Law_125 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_113 witRefutes_1_125
theorem ld_nonimp_113_126 : NotImpliesLD Law_113 Law_126 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_113 witRefutes_1_126
theorem ld_nonimp_113_127 : NotImpliesLD Law_113 Law_127 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_113 witRefutes_1_127
theorem ld_nonimp_113_128 : NotImpliesLD Law_113 Law_128 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_113 witRefutes_1_128
theorem ld_nonimp_113_129 : NotImpliesLD Law_113 Law_129 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_113 witRefutes_1_129
theorem ld_imp_113_130 : ImpliesLD Law_113 Law_130 := direct_113_130
theorem ld_imp_113_131 : ImpliesLD Law_113 Law_131 := fun α op hld h => (direct_111_131 α op hld (direct_113_111 α op hld h))
theorem ld_nonimp_113_132 : NotImpliesLD Law_113 Law_132 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_113 witRefutes_1_132
theorem ld_nonimp_113_133 : NotImpliesLD Law_113 Law_133 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_113 witRefutes_1_133
theorem ld_nonimp_113_134 : NotImpliesLD Law_113 Law_134 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_113 witRefutes_1_134
theorem ld_nonimp_113_135 : NotImpliesLD Law_113 Law_135 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_113 witRefutes_6_135
theorem ld_nonimp_113_136 : NotImpliesLD Law_113 Law_136 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_113 witRefutes_1_136
theorem ld_nonimp_113_137 : NotImpliesLD Law_113 Law_137 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_113 witRefutes_0_137
theorem ld_nonimp_113_138 : NotImpliesLD Law_113 Law_138 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_113 witRefutes_0_138
theorem ld_nonimp_113_139 : NotImpliesLD Law_113 Law_139 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_113 witRefutes_0_139
theorem ld_nonimp_113_140 : NotImpliesLD Law_113 Law_140 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_113 witRefutes_1_140
theorem ld_nonimp_113_141 : NotImpliesLD Law_113 Law_141 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_113 witRefutes_1_141
theorem ld_nonimp_113_142 : NotImpliesLD Law_113 Law_142 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_113 witRefutes_1_142
theorem ld_nonimp_113_143 : NotImpliesLD Law_113 Law_143 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_113 witRefutes_0_143
theorem ld_nonimp_113_144 : NotImpliesLD Law_113 Law_144 := not_implies_of_model witOp_7 witIsLD_7 witHolds_7_113 witRefutes_7_144
theorem ld_imp_113_145 : ImpliesLD Law_113 Law_145 := direct_113_145
theorem ld_imp_113_146 : ImpliesLD Law_113 Law_146 := fun α op hld h => (direct_145_146 α op hld (direct_113_145 α op hld h))
theorem ld_nonimp_113_147 : NotImpliesLD Law_113 Law_147 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_113 witRefutes_1_147
theorem ld_nonimp_113_148 : NotImpliesLD Law_113 Law_148 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_113 witRefutes_1_148
theorem ld_nonimp_113_149 : NotImpliesLD Law_113 Law_149 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_113 witRefutes_0_149
theorem ld_nonimp_113_150 : NotImpliesLD Law_113 Law_150 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_113 witRefutes_0_150
theorem ld_nonimp_113_151 : NotImpliesLD Law_113 Law_151 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_113 witRefutes_0_151
theorem ld_imp_113_152 : ImpliesLD Law_113 Law_152 := fun α op hld h => (direct_0_152 α op hld (direct_113_0 α op hld h))
theorem ld_nonimp_113_153 : NotImpliesLD Law_113 Law_153 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_113 witRefutes_4_153
theorem ld_nonimp_113_154 : NotImpliesLD Law_113 Law_154 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_113 witRefutes_0_154
theorem ld_nonimp_113_155 : NotImpliesLD Law_113 Law_155 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_113 witRefutes_1_155
theorem ld_nonimp_113_156 : NotImpliesLD Law_113 Law_156 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_113 witRefutes_1_156
theorem ld_nonimp_113_157 : NotImpliesLD Law_113 Law_157 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_113 witRefutes_1_157

end SimplexLaver.LDAtlas
