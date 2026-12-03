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
# LD-ETP Pairwise Resolution Shard 16 (Source Laws `96 .. 101`)
-/

@[expose] public section
namespace SimplexLaver.LDAtlas

theorem ld_imp_96_0 : ImpliesLD Law_96 Law_0 := direct_96_0
theorem ld_nonimp_96_1 : NotImpliesLD Law_96 Law_1 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_96 witRefutes_2_1
theorem ld_imp_96_2 : ImpliesLD Law_96 Law_2 := direct_96_2
theorem ld_nonimp_96_3 : NotImpliesLD Law_96 Law_3 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_96 witRefutes_2_3
theorem ld_imp_96_4 : ImpliesLD Law_96 Law_4 := fun α op hld h => (direct_8_4 α op hld (direct_96_8 α op hld h))
theorem ld_imp_96_5 : ImpliesLD Law_96 Law_5 := fun α op hld h => (direct_8_5 α op hld (direct_96_8 α op hld h))
theorem ld_nonimp_96_6 : NotImpliesLD Law_96 Law_6 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_96 witRefutes_2_6
theorem ld_imp_96_7 : ImpliesLD Law_96 Law_7 := fun α op hld h => (direct_8_7 α op hld (direct_96_8 α op hld h))
theorem ld_imp_96_8 : ImpliesLD Law_96 Law_8 := direct_96_8
theorem ld_nonimp_96_9 : NotImpliesLD Law_96 Law_9 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_96 witRefutes_2_9
theorem ld_nonimp_96_10 : NotImpliesLD Law_96 Law_10 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_96 witRefutes_2_10
theorem ld_nonimp_96_11 : NotImpliesLD Law_96 Law_11 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_96 witRefutes_2_11
theorem ld_imp_96_12 : ImpliesLD Law_96 Law_12 := direct_96_12
theorem ld_nonimp_96_13 : NotImpliesLD Law_96 Law_13 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_96 witRefutes_2_13
theorem ld_imp_96_14 : ImpliesLD Law_96 Law_14 := direct_96_14
theorem ld_nonimp_96_15 : NotImpliesLD Law_96 Law_15 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_96 witRefutes_2_15
theorem ld_nonimp_96_16 : NotImpliesLD Law_96 Law_16 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_96 witRefutes_2_16
theorem ld_nonimp_96_17 : NotImpliesLD Law_96 Law_17 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_96 witRefutes_2_17
theorem ld_imp_96_18 : ImpliesLD Law_96 Law_18 := direct_96_18
theorem ld_imp_96_19 : ImpliesLD Law_96 Law_19 := direct_96_19
theorem ld_imp_96_20 : ImpliesLD Law_96 Law_20 := fun α op hld h => (direct_8_20 α op hld (direct_96_8 α op hld h))
theorem ld_imp_96_21 : ImpliesLD Law_96 Law_21 := direct_96_21
theorem ld_imp_96_22 : ImpliesLD Law_96 Law_22 := direct_96_22
theorem ld_nonimp_96_23 : NotImpliesLD Law_96 Law_23 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_96 witRefutes_2_23
theorem ld_nonimp_96_24 : NotImpliesLD Law_96 Law_24 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_96 witRefutes_2_24
theorem ld_imp_96_25 : ImpliesLD Law_96 Law_25 := fun α op hld h => (direct_8_25 α op hld (direct_96_8 α op hld h))
theorem ld_imp_96_26 : ImpliesLD Law_96 Law_26 := fun α op hld h => (direct_8_26 α op hld (direct_96_8 α op hld h))
theorem ld_imp_96_27 : ImpliesLD Law_96 Law_27 := fun α op hld h => (direct_8_27 α op hld (direct_96_8 α op hld h))
theorem ld_imp_96_28 : ImpliesLD Law_96 Law_28 := fun α op hld h => (direct_8_28 α op hld (direct_96_8 α op hld h))
theorem ld_imp_96_29 : ImpliesLD Law_96 Law_29 := fun α op hld h => (direct_8_29 α op hld (direct_96_8 α op hld h))
theorem ld_imp_96_30 : ImpliesLD Law_96 Law_30 := fun α op hld h => (direct_8_30 α op hld (direct_96_8 α op hld h))
theorem ld_imp_96_31 : ImpliesLD Law_96 Law_31 := fun α op hld h => (direct_8_31 α op hld (direct_96_8 α op hld h))
theorem ld_imp_96_32 : ImpliesLD Law_96 Law_32 := fun α op hld h => (direct_8_32 α op hld (direct_96_8 α op hld h))
theorem ld_imp_96_33 : ImpliesLD Law_96 Law_33 := fun α op hld h => (direct_8_33 α op hld (direct_96_8 α op hld h))
theorem ld_imp_96_34 : ImpliesLD Law_96 Law_34 := fun α op hld h => (direct_8_34 α op hld (direct_96_8 α op hld h))
theorem ld_imp_96_35 : ImpliesLD Law_96 Law_35 := fun α op hld h => (direct_8_35 α op hld (direct_96_8 α op hld h))
theorem ld_imp_96_36 : ImpliesLD Law_96 Law_36 := fun α op hld h => (direct_8_36 α op hld (direct_96_8 α op hld h))
theorem ld_imp_96_37 : ImpliesLD Law_96 Law_37 := fun α op hld h => (direct_8_37 α op hld (direct_96_8 α op hld h))
theorem ld_imp_96_38 : ImpliesLD Law_96 Law_38 := fun α op hld h => (direct_8_38 α op hld (direct_96_8 α op hld h))
theorem ld_imp_96_39 : ImpliesLD Law_96 Law_39 := fun α op hld h => (direct_8_39 α op hld (direct_96_8 α op hld h))
theorem ld_imp_96_40 : ImpliesLD Law_96 Law_40 := fun α op hld h => (direct_8_40 α op hld (direct_96_8 α op hld h))
theorem ld_imp_96_41 : ImpliesLD Law_96 Law_41 := fun α op hld h => (direct_8_41 α op hld (direct_96_8 α op hld h))
theorem ld_imp_96_42 : ImpliesLD Law_96 Law_42 := fun α op hld h => (direct_8_42 α op hld (direct_96_8 α op hld h))
theorem ld_imp_96_43 : ImpliesLD Law_96 Law_43 := fun α op hld h => (direct_8_43 α op hld (direct_96_8 α op hld h))
theorem ld_imp_96_44 : ImpliesLD Law_96 Law_44 := fun α op hld h => (direct_8_44 α op hld (direct_96_8 α op hld h))
theorem ld_imp_96_45 : ImpliesLD Law_96 Law_45 := fun α op hld h => (direct_8_45 α op hld (direct_96_8 α op hld h))
theorem ld_imp_96_46 : ImpliesLD Law_96 Law_46 := fun α op hld h => (direct_8_46 α op hld (direct_96_8 α op hld h))
theorem ld_imp_96_47 : ImpliesLD Law_96 Law_47 := fun α op hld h => (direct_8_47 α op hld (direct_96_8 α op hld h))
theorem ld_imp_96_48 : ImpliesLD Law_96 Law_48 := fun α op hld h => (direct_8_48 α op hld (direct_96_8 α op hld h))
theorem ld_imp_96_49 : ImpliesLD Law_96 Law_49 := fun α op hld h => (direct_8_49 α op hld (direct_96_8 α op hld h))
theorem ld_imp_96_50 : ImpliesLD Law_96 Law_50 := fun α op hld h => (direct_8_50 α op hld (direct_96_8 α op hld h))
theorem ld_imp_96_51 : ImpliesLD Law_96 Law_51 := fun α op hld h => (direct_8_51 α op hld (direct_96_8 α op hld h))
theorem ld_imp_96_52 : ImpliesLD Law_96 Law_52 := fun α op hld h => (direct_8_52 α op hld (direct_96_8 α op hld h))
theorem ld_imp_96_53 : ImpliesLD Law_96 Law_53 := fun α op hld h => (direct_8_53 α op hld (direct_96_8 α op hld h))
theorem ld_imp_96_54 : ImpliesLD Law_96 Law_54 := fun α op hld h => (direct_2_54 α op hld (direct_96_2 α op hld h))
theorem ld_imp_96_55 : ImpliesLD Law_96 Law_55 := fun α op hld h => (direct_2_55 α op hld (direct_96_2 α op hld h))
theorem ld_imp_96_56 : ImpliesLD Law_96 Law_56 := fun α op hld h => (direct_2_56 α op hld (direct_96_2 α op hld h))
theorem ld_imp_96_57 : ImpliesLD Law_96 Law_57 := fun α op hld h => (direct_2_57 α op hld (direct_96_2 α op hld h))
theorem ld_imp_96_58 : ImpliesLD Law_96 Law_58 := fun α op hld h => (direct_2_58 α op hld (direct_96_2 α op hld h))
theorem ld_imp_96_59 : ImpliesLD Law_96 Law_59 := fun α op hld h => (direct_2_59 α op hld (direct_96_2 α op hld h))
theorem ld_imp_96_60 : ImpliesLD Law_96 Law_60 := fun α op hld h => (direct_2_60 α op hld (direct_96_2 α op hld h))
theorem ld_imp_96_61 : ImpliesLD Law_96 Law_61 := fun α op hld h => (direct_2_61 α op hld (direct_96_2 α op hld h))
theorem ld_imp_96_62 : ImpliesLD Law_96 Law_62 := fun α op hld h => (direct_2_62 α op hld (direct_96_2 α op hld h))
theorem ld_imp_96_63 : ImpliesLD Law_96 Law_63 := fun α op hld h => (direct_2_63 α op hld (direct_96_2 α op hld h))
theorem ld_imp_96_64 : ImpliesLD Law_96 Law_64 := fun α op hld h => (direct_2_64 α op hld (direct_96_2 α op hld h))
theorem ld_imp_96_65 : ImpliesLD Law_96 Law_65 := fun α op hld h => (direct_2_65 α op hld (direct_96_2 α op hld h))
theorem ld_imp_96_66 : ImpliesLD Law_96 Law_66 := fun α op hld h => (direct_2_66 α op hld (direct_96_2 α op hld h))
theorem ld_imp_96_67 : ImpliesLD Law_96 Law_67 := fun α op hld h => (direct_2_67 α op hld (direct_96_2 α op hld h))
theorem ld_imp_96_68 : ImpliesLD Law_96 Law_68 := fun α op hld h => (direct_2_68 α op hld (direct_96_2 α op hld h))
theorem ld_imp_96_69 : ImpliesLD Law_96 Law_69 := fun α op hld h => (direct_2_69 α op hld (direct_96_2 α op hld h))
theorem ld_imp_96_70 : ImpliesLD Law_96 Law_70 := fun α op hld h => (direct_2_70 α op hld (direct_96_2 α op hld h))
theorem ld_imp_96_71 : ImpliesLD Law_96 Law_71 := fun α op hld h => (direct_2_71 α op hld (direct_96_2 α op hld h))
theorem ld_imp_96_72 : ImpliesLD Law_96 Law_72 := fun α op hld h => (direct_2_72 α op hld (direct_96_2 α op hld h))
theorem ld_imp_96_73 : ImpliesLD Law_96 Law_73 := fun α op hld h => (direct_2_73 α op hld (direct_96_2 α op hld h))
theorem ld_imp_96_74 : ImpliesLD Law_96 Law_74 := fun α op hld h => (direct_2_74 α op hld (direct_96_2 α op hld h))
theorem ld_imp_96_75 : ImpliesLD Law_96 Law_75 := fun α op hld h => (direct_8_75 α op hld (direct_96_8 α op hld h))
theorem ld_imp_96_76 : ImpliesLD Law_96 Law_76 := fun α op hld h => (direct_8_76 α op hld (direct_96_8 α op hld h))
theorem ld_imp_96_77 : ImpliesLD Law_96 Law_77 := fun α op hld h => (direct_8_77 α op hld (direct_96_8 α op hld h))
theorem ld_imp_96_78 : ImpliesLD Law_96 Law_78 := fun α op hld h => (direct_76_78 α op hld (direct_8_76 α op hld (direct_96_8 α op hld h)))
theorem ld_imp_96_79 : ImpliesLD Law_96 Law_79 := fun α op hld h => (direct_8_79 α op hld (direct_96_8 α op hld h))
theorem ld_imp_96_80 : ImpliesLD Law_96 Law_80 := fun α op hld h => (direct_8_80 α op hld (direct_96_8 α op hld h))
theorem ld_imp_96_81 : ImpliesLD Law_96 Law_81 := fun α op hld h => (direct_2_81 α op hld (direct_96_2 α op hld h))
theorem ld_nonimp_96_82 : NotImpliesLD Law_96 Law_82 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_96 witRefutes_2_82
theorem ld_nonimp_96_83 : NotImpliesLD Law_96 Law_83 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_96 witRefutes_2_83
theorem ld_nonimp_96_84 : NotImpliesLD Law_96 Law_84 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_96 witRefutes_2_84
theorem ld_imp_96_85 : ImpliesLD Law_96 Law_85 := fun α op hld h => (direct_8_85 α op hld (direct_96_8 α op hld h))
theorem ld_imp_96_86 : ImpliesLD Law_96 Law_86 := fun α op hld h => (direct_8_86 α op hld (direct_96_8 α op hld h))
theorem ld_imp_96_87 : ImpliesLD Law_96 Law_87 := fun α op hld h => (direct_8_87 α op hld (direct_96_8 α op hld h))
theorem ld_imp_96_88 : ImpliesLD Law_96 Law_88 := fun α op hld h => (direct_8_88 α op hld (direct_96_8 α op hld h))
theorem ld_imp_96_89 : ImpliesLD Law_96 Law_89 := fun α op hld h => (direct_8_89 α op hld (direct_96_8 α op hld h))
theorem ld_nonimp_96_90 : NotImpliesLD Law_96 Law_90 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_96 witRefutes_2_90
theorem ld_imp_96_91 : ImpliesLD Law_96 Law_91 := fun α op hld h => (direct_2_91 α op hld (direct_96_2 α op hld h))
theorem ld_nonimp_96_92 : NotImpliesLD Law_96 Law_92 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_96 witRefutes_2_92
theorem ld_imp_96_93 : ImpliesLD Law_96 Law_93 := direct_96_93
theorem ld_nonimp_96_94 : NotImpliesLD Law_96 Law_94 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_96 witRefutes_2_94
theorem ld_nonimp_96_95 : NotImpliesLD Law_96 Law_95 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_96 witRefutes_2_95
theorem ld_nonimp_96_97 : NotImpliesLD Law_96 Law_97 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_96 witRefutes_2_97
theorem ld_imp_96_98 : ImpliesLD Law_96 Law_98 := fun α op hld h => (direct_2_98 α op hld (direct_96_2 α op hld h))
theorem ld_imp_96_99 : ImpliesLD Law_96 Law_99 := fun α op hld h => (direct_2_99 α op hld (direct_96_2 α op hld h))
theorem ld_imp_96_100 : ImpliesLD Law_96 Law_100 := fun α op hld h => (direct_2_100 α op hld (direct_96_2 α op hld h))
theorem ld_imp_96_101 : ImpliesLD Law_96 Law_101 := direct_96_101
theorem ld_nonimp_96_102 : NotImpliesLD Law_96 Law_102 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_96 witRefutes_2_102
theorem ld_imp_96_103 : ImpliesLD Law_96 Law_103 := fun α op hld h => (direct_8_103 α op hld (direct_96_8 α op hld h))
theorem ld_imp_96_104 : ImpliesLD Law_96 Law_104 := fun α op hld h => (direct_8_104 α op hld (direct_96_8 α op hld h))
theorem ld_nonimp_96_105 : NotImpliesLD Law_96 Law_105 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_96 witRefutes_2_105
theorem ld_nonimp_96_106 : NotImpliesLD Law_96 Law_106 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_96 witRefutes_2_106
theorem ld_nonimp_96_107 : NotImpliesLD Law_96 Law_107 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_96 witRefutes_2_107
theorem ld_imp_96_108 : ImpliesLD Law_96 Law_108 := fun α op hld h => (direct_8_108 α op hld (direct_96_8 α op hld h))
theorem ld_nonimp_96_109 : NotImpliesLD Law_96 Law_109 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_96 witRefutes_2_109
theorem ld_imp_96_110 : ImpliesLD Law_96 Law_110 := fun α op hld h => (direct_8_110 α op hld (direct_96_8 α op hld h))
theorem ld_nonimp_96_111 : NotImpliesLD Law_96 Law_111 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_96 witRefutes_2_111
theorem ld_imp_96_112 : ImpliesLD Law_96 Law_112 := fun α op hld h => (direct_8_112 α op hld (direct_96_8 α op hld h))
theorem ld_nonimp_96_113 : NotImpliesLD Law_96 Law_113 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_96 witRefutes_2_113
theorem ld_imp_96_114 : ImpliesLD Law_96 Law_114 := fun α op hld h => (direct_8_114 α op hld (direct_96_8 α op hld h))
theorem ld_nonimp_96_115 : NotImpliesLD Law_96 Law_115 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_96 witRefutes_2_115
theorem ld_nonimp_96_116 : NotImpliesLD Law_96 Law_116 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_96 witRefutes_2_116
theorem ld_imp_96_117 : ImpliesLD Law_96 Law_117 := fun α op hld h => (direct_8_117 α op hld (direct_96_8 α op hld h))
theorem ld_nonimp_96_118 : NotImpliesLD Law_96 Law_118 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_96 witRefutes_2_118
theorem ld_nonimp_96_119 : NotImpliesLD Law_96 Law_119 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_96 witRefutes_2_119
theorem ld_imp_96_120 : ImpliesLD Law_96 Law_120 := fun α op hld h => (direct_8_120 α op hld (direct_96_8 α op hld h))
theorem ld_nonimp_96_121 : NotImpliesLD Law_96 Law_121 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_96 witRefutes_2_121
theorem ld_nonimp_96_122 : NotImpliesLD Law_96 Law_122 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_96 witRefutes_2_122
theorem ld_imp_96_123 : ImpliesLD Law_96 Law_123 := fun α op hld h => (direct_8_123 α op hld (direct_96_8 α op hld h))
theorem ld_nonimp_96_124 : NotImpliesLD Law_96 Law_124 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_96 witRefutes_2_124
theorem ld_nonimp_96_125 : NotImpliesLD Law_96 Law_125 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_96 witRefutes_2_125
theorem ld_imp_96_126 : ImpliesLD Law_96 Law_126 := fun α op hld h => (direct_8_126 α op hld (direct_96_8 α op hld h))
theorem ld_nonimp_96_127 : NotImpliesLD Law_96 Law_127 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_96 witRefutes_2_127
theorem ld_nonimp_96_128 : NotImpliesLD Law_96 Law_128 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_96 witRefutes_2_128
theorem ld_imp_96_129 : ImpliesLD Law_96 Law_129 := fun α op hld h => (direct_8_129 α op hld (direct_96_8 α op hld h))
theorem ld_nonimp_96_130 : NotImpliesLD Law_96 Law_130 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_96 witRefutes_2_130
theorem ld_nonimp_96_131 : NotImpliesLD Law_96 Law_131 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_96 witRefutes_2_131
theorem ld_imp_96_132 : ImpliesLD Law_96 Law_132 := fun α op hld h => (direct_8_132 α op hld (direct_96_8 α op hld h))
theorem ld_nonimp_96_133 : NotImpliesLD Law_96 Law_133 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_96 witRefutes_2_133
theorem ld_nonimp_96_134 : NotImpliesLD Law_96 Law_134 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_96 witRefutes_2_134
theorem ld_nonimp_96_135 : NotImpliesLD Law_96 Law_135 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_96 witRefutes_2_135
theorem ld_nonimp_96_136 : NotImpliesLD Law_96 Law_136 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_96 witRefutes_2_136
theorem ld_nonimp_96_137 : NotImpliesLD Law_96 Law_137 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_96 witRefutes_2_137
theorem ld_nonimp_96_138 : NotImpliesLD Law_96 Law_138 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_96 witRefutes_2_138
theorem ld_imp_96_139 : ImpliesLD Law_96 Law_139 := fun α op hld h => (direct_8_139 α op hld (direct_96_8 α op hld h))
theorem ld_imp_96_140 : ImpliesLD Law_96 Law_140 := fun α op hld h => (direct_8_140 α op hld (direct_96_8 α op hld h))
theorem ld_imp_96_141 : ImpliesLD Law_96 Law_141 := fun α op hld h => (direct_8_141 α op hld (direct_96_8 α op hld h))
theorem ld_imp_96_142 : ImpliesLD Law_96 Law_142 := fun α op hld h => (direct_8_142 α op hld (direct_96_8 α op hld h))
theorem ld_nonimp_96_143 : NotImpliesLD Law_96 Law_143 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_96 witRefutes_2_143
theorem ld_imp_96_144 : ImpliesLD Law_96 Law_144 := fun α op hld h => (direct_8_144 α op hld (direct_96_8 α op hld h))
theorem ld_nonimp_96_145 : NotImpliesLD Law_96 Law_145 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_96 witRefutes_2_145
theorem ld_nonimp_96_146 : NotImpliesLD Law_96 Law_146 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_96 witRefutes_2_146
theorem ld_imp_96_147 : ImpliesLD Law_96 Law_147 := fun α op hld h => (direct_8_147 α op hld (direct_96_8 α op hld h))
theorem ld_imp_96_148 : ImpliesLD Law_96 Law_148 := fun α op hld h => (direct_8_148 α op hld (direct_96_8 α op hld h))
theorem ld_imp_96_149 : ImpliesLD Law_96 Law_149 := fun α op hld h => (direct_8_149 α op hld (direct_96_8 α op hld h))
theorem ld_nonimp_96_150 : NotImpliesLD Law_96 Law_150 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_96 witRefutes_2_150
theorem ld_nonimp_96_151 : NotImpliesLD Law_96 Law_151 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_96 witRefutes_2_151
theorem ld_imp_96_152 : ImpliesLD Law_96 Law_152 := fun α op hld h => (direct_0_152 α op hld (direct_96_0 α op hld h))
theorem ld_imp_96_153 : ImpliesLD Law_96 Law_153 := fun α op hld h => (direct_8_153 α op hld (direct_96_8 α op hld h))
theorem ld_nonimp_96_154 : NotImpliesLD Law_96 Law_154 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_96 witRefutes_2_154
theorem ld_imp_96_155 : ImpliesLD Law_96 Law_155 := fun α op hld h => (direct_8_155 α op hld (direct_96_8 α op hld h))
theorem ld_imp_96_156 : ImpliesLD Law_96 Law_156 := fun α op hld h => (direct_8_156 α op hld (direct_96_8 α op hld h))
theorem ld_nonimp_96_157 : NotImpliesLD Law_96 Law_157 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_96 witRefutes_2_157
theorem ld_imp_97_0 : ImpliesLD Law_97 Law_0 := direct_97_0
theorem ld_nonimp_97_1 : NotImpliesLD Law_97 Law_1 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_97 witRefutes_4_1
theorem ld_nonimp_97_2 : NotImpliesLD Law_97 Law_2 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_97 witRefutes_5_2
theorem ld_imp_97_3 : ImpliesLD Law_97 Law_3 := direct_97_3
theorem ld_nonimp_97_4 : NotImpliesLD Law_97 Law_4 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_97 witRefutes_5_4
theorem ld_nonimp_97_5 : NotImpliesLD Law_97 Law_5 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_97 witRefutes_5_5
theorem ld_nonimp_97_6 : NotImpliesLD Law_97 Law_6 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_97 witRefutes_4_6
theorem ld_imp_97_7 : ImpliesLD Law_97 Law_7 := fun α op hld h => (direct_11_7 α op hld (direct_97_11 α op hld h))
theorem ld_nonimp_97_8 : NotImpliesLD Law_97 Law_8 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_97 witRefutes_4_8
theorem ld_nonimp_97_9 : NotImpliesLD Law_97 Law_9 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_97 witRefutes_5_9
theorem ld_nonimp_97_10 : NotImpliesLD Law_97 Law_10 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_97 witRefutes_4_10
theorem ld_imp_97_11 : ImpliesLD Law_97 Law_11 := direct_97_11
theorem ld_nonimp_97_12 : NotImpliesLD Law_97 Law_12 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_97 witRefutes_4_12
theorem ld_imp_97_13 : ImpliesLD Law_97 Law_13 := direct_97_13
theorem ld_nonimp_97_14 : NotImpliesLD Law_97 Law_14 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_97 witRefutes_5_14
theorem ld_nonimp_97_15 : NotImpliesLD Law_97 Law_15 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_97 witRefutes_5_15
theorem ld_imp_97_16 : ImpliesLD Law_97 Law_16 := fun α op hld h => (direct_3_16 α op hld (direct_97_3 α op hld h))
theorem ld_imp_97_17 : ImpliesLD Law_97 Law_17 := fun α op hld h => (direct_3_17 α op hld (direct_97_3 α op hld h))
theorem ld_nonimp_97_18 : NotImpliesLD Law_97 Law_18 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_97 witRefutes_5_18
theorem ld_imp_97_19 : ImpliesLD Law_97 Law_19 := direct_97_19
theorem ld_imp_97_20 : ImpliesLD Law_97 Law_20 := fun α op hld h => (direct_3_20 α op hld (direct_97_3 α op hld h))
theorem ld_nonimp_97_21 : NotImpliesLD Law_97 Law_21 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_97 witRefutes_5_21
theorem ld_imp_97_22 : ImpliesLD Law_97 Law_22 := direct_97_22
theorem ld_imp_97_23 : ImpliesLD Law_97 Law_23 := fun α op hld h => (direct_11_23 α op hld (direct_97_11 α op hld h))
theorem ld_imp_97_24 : ImpliesLD Law_97 Law_24 := fun α op hld h => (direct_3_24 α op hld (direct_97_3 α op hld h))
theorem ld_nonimp_97_25 : NotImpliesLD Law_97 Law_25 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_97 witRefutes_5_25
theorem ld_nonimp_97_26 : NotImpliesLD Law_97 Law_26 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_97 witRefutes_5_26
theorem ld_imp_97_27 : ImpliesLD Law_97 Law_27 := fun α op hld h => (direct_3_27 α op hld (direct_97_3 α op hld h))
theorem ld_nonimp_97_28 : NotImpliesLD Law_97 Law_28 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_97 witRefutes_5_28
theorem ld_imp_97_29 : ImpliesLD Law_97 Law_29 := fun α op hld h => (direct_3_29 α op hld (direct_97_3 α op hld h))
theorem ld_nonimp_97_30 : NotImpliesLD Law_97 Law_30 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_97 witRefutes_5_30
theorem ld_imp_97_31 : ImpliesLD Law_97 Law_31 := fun α op hld h => (direct_3_31 α op hld (direct_97_3 α op hld h))
theorem ld_nonimp_97_32 : NotImpliesLD Law_97 Law_32 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_97 witRefutes_5_32
theorem ld_imp_97_33 : ImpliesLD Law_97 Law_33 := fun α op hld h => (direct_3_33 α op hld (direct_97_3 α op hld h))
theorem ld_nonimp_97_34 : NotImpliesLD Law_97 Law_34 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_97 witRefutes_5_34
theorem ld_imp_97_35 : ImpliesLD Law_97 Law_35 := fun α op hld h => (direct_3_35 α op hld (direct_97_3 α op hld h))
theorem ld_nonimp_97_36 : NotImpliesLD Law_97 Law_36 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_97 witRefutes_5_36
theorem ld_imp_97_37 : ImpliesLD Law_97 Law_37 := fun α op hld h => (direct_3_37 α op hld (direct_97_3 α op hld h))
theorem ld_nonimp_97_38 : NotImpliesLD Law_97 Law_38 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_97 witRefutes_5_38
theorem ld_imp_97_39 : ImpliesLD Law_97 Law_39 := fun α op hld h => (direct_3_39 α op hld (direct_97_3 α op hld h))
theorem ld_nonimp_97_40 : NotImpliesLD Law_97 Law_40 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_97 witRefutes_5_40
theorem ld_imp_97_41 : ImpliesLD Law_97 Law_41 := fun α op hld h => (direct_3_41 α op hld (direct_97_3 α op hld h))
theorem ld_imp_97_42 : ImpliesLD Law_97 Law_42 := fun α op hld h => (direct_3_42 α op hld (direct_97_3 α op hld h))
theorem ld_nonimp_97_43 : NotImpliesLD Law_97 Law_43 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_97 witRefutes_5_43
theorem ld_imp_97_44 : ImpliesLD Law_97 Law_44 := fun α op hld h => (direct_3_44 α op hld (direct_97_3 α op hld h))
theorem ld_nonimp_97_45 : NotImpliesLD Law_97 Law_45 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_97 witRefutes_5_45
theorem ld_imp_97_46 : ImpliesLD Law_97 Law_46 := fun α op hld h => (direct_3_46 α op hld (direct_97_3 α op hld h))
theorem ld_nonimp_97_47 : NotImpliesLD Law_97 Law_47 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_97 witRefutes_5_47
theorem ld_imp_97_48 : ImpliesLD Law_97 Law_48 := fun α op hld h => (direct_3_48 α op hld (direct_97_3 α op hld h))
theorem ld_nonimp_97_49 : NotImpliesLD Law_97 Law_49 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_97 witRefutes_5_49
theorem ld_imp_97_50 : ImpliesLD Law_97 Law_50 := fun α op hld h => (direct_3_50 α op hld (direct_97_3 α op hld h))
theorem ld_nonimp_97_51 : NotImpliesLD Law_97 Law_51 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_97 witRefutes_5_51
theorem ld_imp_97_52 : ImpliesLD Law_97 Law_52 := fun α op hld h => (direct_3_52 α op hld (direct_97_3 α op hld h))
theorem ld_imp_97_53 : ImpliesLD Law_97 Law_53 := fun α op hld h => (direct_3_53 α op hld (direct_97_3 α op hld h))
theorem ld_imp_97_54 : ImpliesLD Law_97 Law_54 := fun α op hld h => (direct_3_54 α op hld (direct_97_3 α op hld h))
theorem ld_nonimp_97_55 : NotImpliesLD Law_97 Law_55 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_97 witRefutes_5_55
theorem ld_imp_97_56 : ImpliesLD Law_97 Law_56 := fun α op hld h => (direct_3_56 α op hld (direct_97_3 α op hld h))
theorem ld_nonimp_97_57 : NotImpliesLD Law_97 Law_57 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_97 witRefutes_5_57
theorem ld_nonimp_97_58 : NotImpliesLD Law_97 Law_58 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_97 witRefutes_5_58
theorem ld_imp_97_59 : ImpliesLD Law_97 Law_59 := fun α op hld h => (direct_3_59 α op hld (direct_97_3 α op hld h))
theorem ld_nonimp_97_60 : NotImpliesLD Law_97 Law_60 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_97 witRefutes_5_60
theorem ld_imp_97_61 : ImpliesLD Law_97 Law_61 := fun α op hld h => (direct_3_61 α op hld (direct_97_3 α op hld h))
theorem ld_nonimp_97_62 : NotImpliesLD Law_97 Law_62 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_97 witRefutes_5_62
theorem ld_nonimp_97_63 : NotImpliesLD Law_97 Law_63 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_97 witRefutes_5_63
theorem ld_imp_97_64 : ImpliesLD Law_97 Law_64 := fun α op hld h => (direct_3_64 α op hld (direct_97_3 α op hld h))
theorem ld_nonimp_97_65 : NotImpliesLD Law_97 Law_65 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_97 witRefutes_5_65
theorem ld_imp_97_66 : ImpliesLD Law_97 Law_66 := fun α op hld h => (direct_3_66 α op hld (direct_97_3 α op hld h))
theorem ld_nonimp_97_67 : NotImpliesLD Law_97 Law_67 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_97 witRefutes_5_67
theorem ld_imp_97_68 : ImpliesLD Law_97 Law_68 := fun α op hld h => (direct_3_68 α op hld (direct_97_3 α op hld h))
theorem ld_nonimp_97_69 : NotImpliesLD Law_97 Law_69 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_97 witRefutes_5_69
theorem ld_imp_97_70 : ImpliesLD Law_97 Law_70 := fun α op hld h => (direct_3_70 α op hld (direct_97_3 α op hld h))
theorem ld_nonimp_97_71 : NotImpliesLD Law_97 Law_71 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_97 witRefutes_5_71
theorem ld_imp_97_72 : ImpliesLD Law_97 Law_72 := fun α op hld h => (direct_3_72 α op hld (direct_97_3 α op hld h))
theorem ld_nonimp_97_73 : NotImpliesLD Law_97 Law_73 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_97 witRefutes_5_73
theorem ld_imp_97_74 : ImpliesLD Law_97 Law_74 := fun α op hld h => (direct_3_74 α op hld (direct_97_3 α op hld h))
theorem ld_imp_97_75 : ImpliesLD Law_97 Law_75 := fun α op hld h => (direct_11_75 α op hld (direct_97_11 α op hld h))
theorem ld_imp_97_76 : ImpliesLD Law_97 Law_76 := fun α op hld h => (direct_11_76 α op hld (direct_97_11 α op hld h))
theorem ld_imp_97_77 : ImpliesLD Law_97 Law_77 := fun α op hld h => (direct_11_77 α op hld (direct_97_11 α op hld h))
theorem ld_imp_97_78 : ImpliesLD Law_97 Law_78 := fun α op hld h => (direct_11_78 α op hld (direct_97_11 α op hld h))
theorem ld_imp_97_79 : ImpliesLD Law_97 Law_79 := fun α op hld h => (direct_11_79 α op hld (direct_97_11 α op hld h))
theorem ld_imp_97_80 : ImpliesLD Law_97 Law_80 := fun α op hld h => (direct_11_80 α op hld (direct_97_11 α op hld h))
theorem ld_nonimp_97_81 : NotImpliesLD Law_97 Law_81 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_97 witRefutes_5_81
theorem ld_nonimp_97_82 : NotImpliesLD Law_97 Law_82 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_97 witRefutes_5_82
theorem ld_imp_97_83 : ImpliesLD Law_97 Law_83 := fun α op hld h => (direct_3_83 α op hld (direct_97_3 α op hld h))
theorem ld_nonimp_97_84 : NotImpliesLD Law_97 Law_84 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_97 witRefutes_5_84
theorem ld_nonimp_97_85 : NotImpliesLD Law_97 Law_85 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_97 witRefutes_5_85
theorem ld_imp_97_86 : ImpliesLD Law_97 Law_86 := fun α op hld h => (direct_3_86 α op hld (direct_97_3 α op hld h))
theorem ld_nonimp_97_87 : NotImpliesLD Law_97 Law_87 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_97 witRefutes_5_87
theorem ld_imp_97_88 : ImpliesLD Law_97 Law_88 := fun α op hld h => (direct_3_88 α op hld (direct_97_3 α op hld h))
theorem ld_nonimp_97_89 : NotImpliesLD Law_97 Law_89 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_97 witRefutes_4_89
theorem ld_nonimp_97_90 : NotImpliesLD Law_97 Law_90 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_97 witRefutes_4_90
theorem ld_nonimp_97_91 : NotImpliesLD Law_97 Law_91 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_97 witRefutes_5_91
theorem ld_imp_97_92 : ImpliesLD Law_97 Law_92 := direct_97_92
theorem ld_nonimp_97_93 : NotImpliesLD Law_97 Law_93 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_97 witRefutes_4_93
theorem ld_nonimp_97_94 : NotImpliesLD Law_97 Law_94 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_97 witRefutes_4_94
theorem ld_nonimp_97_95 : NotImpliesLD Law_97 Law_95 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_97 witRefutes_4_95
theorem ld_nonimp_97_96 : NotImpliesLD Law_97 Law_96 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_97 witRefutes_4_96
theorem ld_imp_97_98 : ImpliesLD Law_97 Law_98 := fun α op hld h => (direct_3_98 α op hld (direct_97_3 α op hld h))
theorem ld_nonimp_97_99 : NotImpliesLD Law_97 Law_99 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_97 witRefutes_5_99
theorem ld_nonimp_97_100 : NotImpliesLD Law_97 Law_100 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_97 witRefutes_5_100
theorem ld_nonimp_97_101 : NotImpliesLD Law_97 Law_101 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_97 witRefutes_4_101
theorem ld_imp_97_102 : ImpliesLD Law_97 Law_102 := direct_97_102
theorem ld_nonimp_97_103 : NotImpliesLD Law_97 Law_103 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_97 witRefutes_4_103
theorem ld_nonimp_97_104 : NotImpliesLD Law_97 Law_104 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_97 witRefutes_4_104
theorem ld_imp_97_105 : ImpliesLD Law_97 Law_105 := fun α op hld h => (direct_11_105 α op hld (direct_97_11 α op hld h))
theorem ld_nonimp_97_106 : NotImpliesLD Law_97 Law_106 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_97 witRefutes_4_106
theorem ld_imp_97_107 : ImpliesLD Law_97 Law_107 := fun α op hld h => (direct_11_107 α op hld (direct_97_11 α op hld h))
theorem ld_nonimp_97_108 : NotImpliesLD Law_97 Law_108 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_97 witRefutes_4_108
theorem ld_nonimp_97_109 : NotImpliesLD Law_97 Law_109 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_97 witRefutes_5_109
theorem ld_nonimp_97_110 : NotImpliesLD Law_97 Law_110 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_97 witRefutes_5_110
theorem ld_imp_97_111 : ImpliesLD Law_97 Law_111 := fun α op hld h => (direct_11_111 α op hld (direct_97_11 α op hld h))
theorem ld_nonimp_97_112 : NotImpliesLD Law_97 Law_112 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_97 witRefutes_4_112
theorem ld_nonimp_97_113 : NotImpliesLD Law_97 Law_113 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_97 witRefutes_5_113
theorem ld_nonimp_97_114 : NotImpliesLD Law_97 Law_114 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_97 witRefutes_4_114
theorem ld_nonimp_97_115 : NotImpliesLD Law_97 Law_115 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_97 witRefutes_4_115
theorem ld_nonimp_97_116 : NotImpliesLD Law_97 Law_116 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_97 witRefutes_5_116
theorem ld_nonimp_97_117 : NotImpliesLD Law_97 Law_117 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_97 witRefutes_4_117
theorem ld_nonimp_97_118 : NotImpliesLD Law_97 Law_118 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_97 witRefutes_4_118
theorem ld_imp_97_119 : ImpliesLD Law_97 Law_119 := fun α op hld h => (direct_92_119 α op hld (direct_97_92 α op hld h))
theorem ld_imp_97_120 : ImpliesLD Law_97 Law_120 := fun α op hld h => (direct_11_120 α op hld (direct_97_11 α op hld h))
theorem ld_imp_97_121 : ImpliesLD Law_97 Law_121 := fun α op hld h => (direct_11_121 α op hld (direct_97_11 α op hld h))
theorem ld_nonimp_97_122 : NotImpliesLD Law_97 Law_122 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_97 witRefutes_5_122
theorem ld_nonimp_97_123 : NotImpliesLD Law_97 Law_123 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_97 witRefutes_5_123
theorem ld_imp_97_124 : ImpliesLD Law_97 Law_124 := fun α op hld h => (direct_11_124 α op hld (direct_97_11 α op hld h))
theorem ld_nonimp_97_125 : NotImpliesLD Law_97 Law_125 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_97 witRefutes_5_125
theorem ld_nonimp_97_126 : NotImpliesLD Law_97 Law_126 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_97 witRefutes_5_126
theorem ld_nonimp_97_127 : NotImpliesLD Law_97 Law_127 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_97 witRefutes_5_127
theorem ld_nonimp_97_128 : NotImpliesLD Law_97 Law_128 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_97 witRefutes_5_128
theorem ld_nonimp_97_129 : NotImpliesLD Law_97 Law_129 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_97 witRefutes_4_129
theorem ld_imp_97_130 : ImpliesLD Law_97 Law_130 := fun α op hld h => (direct_11_130 α op hld (direct_97_11 α op hld h))
theorem ld_imp_97_131 : ImpliesLD Law_97 Law_131 := fun α op hld h => (direct_11_131 α op hld (direct_97_11 α op hld h))
theorem ld_imp_97_132 : ImpliesLD Law_97 Law_132 := fun α op hld h => (direct_11_132 α op hld (direct_97_11 α op hld h))
theorem ld_imp_97_133 : ImpliesLD Law_97 Law_133 := fun α op hld h => (direct_3_133 α op hld (direct_97_3 α op hld h))
theorem ld_imp_97_134 : ImpliesLD Law_97 Law_134 := fun α op hld h => (direct_3_134 α op hld (direct_97_3 α op hld h))
theorem ld_imp_97_135 : ImpliesLD Law_97 Law_135 := fun α op hld h => (direct_3_135 α op hld (direct_97_3 α op hld h))
theorem ld_imp_97_136 : ImpliesLD Law_97 Law_136 := fun α op hld h => (direct_3_136 α op hld (direct_97_3 α op hld h))
theorem ld_imp_97_137 : ImpliesLD Law_97 Law_137 := fun α op hld h => (direct_92_137 α op hld (direct_97_92 α op hld h))
theorem ld_nonimp_97_138 : NotImpliesLD Law_97 Law_138 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_97 witRefutes_4_138
theorem ld_nonimp_97_139 : NotImpliesLD Law_97 Law_139 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_97 witRefutes_4_139
theorem ld_nonimp_97_140 : NotImpliesLD Law_97 Law_140 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_97 witRefutes_5_140
theorem ld_nonimp_97_141 : NotImpliesLD Law_97 Law_141 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_97 witRefutes_5_141
theorem ld_nonimp_97_142 : NotImpliesLD Law_97 Law_142 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_97 witRefutes_5_142
theorem ld_imp_97_143 : ImpliesLD Law_97 Law_143 := fun α op hld h => (direct_92_143 α op hld (direct_97_92 α op hld h))
theorem ld_imp_97_144 : ImpliesLD Law_97 Law_144 := fun α op hld h => (direct_11_144 α op hld (direct_97_11 α op hld h))
theorem ld_nonimp_97_145 : NotImpliesLD Law_97 Law_145 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_97 witRefutes_5_145
theorem ld_nonimp_97_146 : NotImpliesLD Law_97 Law_146 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_97 witRefutes_5_146
theorem ld_nonimp_97_147 : NotImpliesLD Law_97 Law_147 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_97 witRefutes_5_147
theorem ld_imp_97_148 : ImpliesLD Law_97 Law_148 := fun α op hld h => (direct_3_148 α op hld (direct_97_3 α op hld h))
theorem ld_nonimp_97_149 : NotImpliesLD Law_97 Law_149 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_97 witRefutes_4_149
theorem ld_nonimp_97_150 : NotImpliesLD Law_97 Law_150 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_97 witRefutes_4_150
theorem ld_imp_97_151 : ImpliesLD Law_97 Law_151 := fun α op hld h => (direct_92_151 α op hld (direct_97_92 α op hld h))
theorem ld_imp_97_152 : ImpliesLD Law_97 Law_152 := fun α op hld h => (direct_0_152 α op hld (direct_97_0 α op hld h))
theorem ld_nonimp_97_153 : NotImpliesLD Law_97 Law_153 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_97 witRefutes_4_153
theorem ld_imp_97_154 : ImpliesLD Law_97 Law_154 := fun α op hld h => (direct_92_154 α op hld (direct_97_92 α op hld h))
theorem ld_imp_97_155 : ImpliesLD Law_97 Law_155 := fun α op hld h => (direct_11_155 α op hld (direct_97_11 α op hld h))
theorem ld_imp_97_156 : ImpliesLD Law_97 Law_156 := fun α op hld h => (direct_11_156 α op hld (direct_97_11 α op hld h))
theorem ld_imp_97_157 : ImpliesLD Law_97 Law_157 := fun α op hld h => (direct_11_157 α op hld (direct_97_11 α op hld h))
theorem ld_imp_98_0 : ImpliesLD Law_98 Law_0 := direct_98_0
theorem ld_nonimp_98_1 : NotImpliesLD Law_98 Law_1 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_98 witRefutes_1_1
theorem ld_nonimp_98_2 : NotImpliesLD Law_98 Law_2 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_98 witRefutes_5_2
theorem ld_nonimp_98_3 : NotImpliesLD Law_98 Law_3 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_98 witRefutes_1_3
theorem ld_nonimp_98_4 : NotImpliesLD Law_98 Law_4 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_98 witRefutes_5_4
theorem ld_nonimp_98_5 : NotImpliesLD Law_98 Law_5 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_98 witRefutes_5_5
theorem ld_nonimp_98_6 : NotImpliesLD Law_98 Law_6 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_98 witRefutes_2_6
theorem ld_nonimp_98_7 : NotImpliesLD Law_98 Law_7 := not_implies_of_model witOp_11 witIsLD_11 witHolds_11_98 witRefutes_11_7
theorem ld_nonimp_98_8 : NotImpliesLD Law_98 Law_8 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_98 witRefutes_1_8
theorem ld_nonimp_98_9 : NotImpliesLD Law_98 Law_9 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_98 witRefutes_1_9
theorem ld_nonimp_98_10 : NotImpliesLD Law_98 Law_10 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_98 witRefutes_1_10
theorem ld_nonimp_98_11 : NotImpliesLD Law_98 Law_11 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_98 witRefutes_1_11
theorem ld_nonimp_98_12 : NotImpliesLD Law_98 Law_12 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_98 witRefutes_1_12
theorem ld_nonimp_98_13 : NotImpliesLD Law_98 Law_13 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_98 witRefutes_1_13
theorem ld_nonimp_98_14 : NotImpliesLD Law_98 Law_14 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_98 witRefutes_1_14
theorem ld_nonimp_98_15 : NotImpliesLD Law_98 Law_15 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_98 witRefutes_1_15
theorem ld_nonimp_98_16 : NotImpliesLD Law_98 Law_16 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_98 witRefutes_1_16
theorem ld_nonimp_98_17 : NotImpliesLD Law_98 Law_17 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_98 witRefutes_1_17
theorem ld_nonimp_98_18 : NotImpliesLD Law_98 Law_18 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_98 witRefutes_5_18
theorem ld_nonimp_98_19 : NotImpliesLD Law_98 Law_19 := not_implies_of_model witOp_12 witIsLD_12 witHolds_12_98 witRefutes_12_19
theorem ld_nonimp_98_20 : NotImpliesLD Law_98 Law_20 := not_implies_of_model witOp_12 witIsLD_12 witHolds_12_98 witRefutes_12_20
theorem ld_nonimp_98_21 : NotImpliesLD Law_98 Law_21 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_98 witRefutes_5_21
theorem ld_nonimp_98_22 : NotImpliesLD Law_98 Law_22 := not_implies_of_model witOp_26 witIsLD_26 witHolds_26_98 witRefutes_26_22
theorem ld_nonimp_98_23 : NotImpliesLD Law_98 Law_23 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_98 witRefutes_2_23
theorem ld_nonimp_98_24 : NotImpliesLD Law_98 Law_24 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_98 witRefutes_1_24
theorem ld_nonimp_98_25 : NotImpliesLD Law_98 Law_25 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_98 witRefutes_5_25
theorem ld_nonimp_98_26 : NotImpliesLD Law_98 Law_26 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_98 witRefutes_5_26
theorem ld_nonimp_98_27 : NotImpliesLD Law_98 Law_27 := not_implies_of_model witOp_12 witIsLD_12 witHolds_12_98 witRefutes_12_27
theorem ld_nonimp_98_28 : NotImpliesLD Law_98 Law_28 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_98 witRefutes_5_28
theorem ld_nonimp_98_29 : NotImpliesLD Law_98 Law_29 := not_implies_of_model witOp_12 witIsLD_12 witHolds_12_98 witRefutes_12_29
theorem ld_nonimp_98_30 : NotImpliesLD Law_98 Law_30 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_98 witRefutes_5_30
theorem ld_nonimp_98_31 : NotImpliesLD Law_98 Law_31 := not_implies_of_model witOp_26 witIsLD_26 witHolds_26_98 witRefutes_26_31
theorem ld_nonimp_98_32 : NotImpliesLD Law_98 Law_32 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_98 witRefutes_5_32
theorem ld_nonimp_98_33 : NotImpliesLD Law_98 Law_33 := not_implies_of_model witOp_32 witIsLD_32 witHolds_32_98 witRefutes_32_33
theorem ld_nonimp_98_34 : NotImpliesLD Law_98 Law_34 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_98 witRefutes_5_34
theorem ld_nonimp_98_35 : NotImpliesLD Law_98 Law_35 := not_implies_of_model witOp_26 witIsLD_26 witHolds_26_98 witRefutes_26_35
theorem ld_nonimp_98_36 : NotImpliesLD Law_98 Law_36 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_98 witRefutes_5_36
theorem ld_nonimp_98_37 : NotImpliesLD Law_98 Law_37 := not_implies_of_model witOp_26 witIsLD_26 witHolds_26_98 witRefutes_26_37
theorem ld_nonimp_98_38 : NotImpliesLD Law_98 Law_38 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_98 witRefutes_5_38
theorem ld_nonimp_98_39 : NotImpliesLD Law_98 Law_39 := not_implies_of_model witOp_26 witIsLD_26 witHolds_26_98 witRefutes_26_39
theorem ld_nonimp_98_40 : NotImpliesLD Law_98 Law_40 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_98 witRefutes_5_40
theorem ld_nonimp_98_41 : NotImpliesLD Law_98 Law_41 := not_implies_of_model witOp_32 witIsLD_32 witHolds_32_98 witRefutes_32_41
theorem ld_nonimp_98_42 : NotImpliesLD Law_98 Law_42 := not_implies_of_model witOp_26 witIsLD_26 witHolds_26_98 witRefutes_26_42
theorem ld_nonimp_98_43 : NotImpliesLD Law_98 Law_43 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_98 witRefutes_5_43
theorem ld_nonimp_98_44 : NotImpliesLD Law_98 Law_44 := not_implies_of_model witOp_26 witIsLD_26 witHolds_26_98 witRefutes_26_44
theorem ld_nonimp_98_45 : NotImpliesLD Law_98 Law_45 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_98 witRefutes_5_45
theorem ld_nonimp_98_46 : NotImpliesLD Law_98 Law_46 := not_implies_of_model witOp_26 witIsLD_26 witHolds_26_98 witRefutes_26_46
theorem ld_nonimp_98_47 : NotImpliesLD Law_98 Law_47 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_98 witRefutes_5_47
theorem ld_nonimp_98_48 : NotImpliesLD Law_98 Law_48 := not_implies_of_model witOp_32 witIsLD_32 witHolds_32_98 witRefutes_32_48
theorem ld_nonimp_98_49 : NotImpliesLD Law_98 Law_49 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_98 witRefutes_5_49
theorem ld_nonimp_98_50 : NotImpliesLD Law_98 Law_50 := not_implies_of_model witOp_26 witIsLD_26 witHolds_26_98 witRefutes_26_50
theorem ld_nonimp_98_51 : NotImpliesLD Law_98 Law_51 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_98 witRefutes_5_51
theorem ld_nonimp_98_52 : NotImpliesLD Law_98 Law_52 := not_implies_of_model witOp_26 witIsLD_26 witHolds_26_98 witRefutes_26_52
theorem ld_nonimp_98_53 : NotImpliesLD Law_98 Law_53 := not_implies_of_model witOp_32 witIsLD_32 witHolds_32_98 witRefutes_32_53
theorem ld_imp_98_54 : ImpliesLD Law_98 Law_54 := direct_98_54
theorem ld_nonimp_98_55 : NotImpliesLD Law_98 Law_55 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_98 witRefutes_5_55
theorem ld_imp_98_56 : ImpliesLD Law_98 Law_56 := fun α op hld h => (direct_54_56 α op hld (direct_98_54 α op hld h))
theorem ld_nonimp_98_57 : NotImpliesLD Law_98 Law_57 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_98 witRefutes_5_57
theorem ld_nonimp_98_58 : NotImpliesLD Law_98 Law_58 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_98 witRefutes_5_58
theorem ld_imp_98_59 : ImpliesLD Law_98 Law_59 := fun α op hld h => (direct_54_59 α op hld (direct_98_54 α op hld h))
theorem ld_nonimp_98_60 : NotImpliesLD Law_98 Law_60 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_98 witRefutes_5_60
theorem ld_imp_98_61 : ImpliesLD Law_98 Law_61 := fun α op hld h => (direct_56_61 α op hld (direct_54_56 α op hld (direct_98_54 α op hld h)))
theorem ld_nonimp_98_62 : NotImpliesLD Law_98 Law_62 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_98 witRefutes_5_62
theorem ld_nonimp_98_63 : NotImpliesLD Law_98 Law_63 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_98 witRefutes_5_63
theorem ld_imp_98_64 : ImpliesLD Law_98 Law_64 := fun α op hld h => (direct_59_64 α op hld (direct_54_59 α op hld (direct_98_54 α op hld h)))
theorem ld_nonimp_98_65 : NotImpliesLD Law_98 Law_65 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_98 witRefutes_5_65
theorem ld_imp_98_66 : ImpliesLD Law_98 Law_66 := fun α op hld h => (direct_61_66 α op hld (direct_56_61 α op hld (direct_54_56 α op hld (direct_98_54 α op hld h))))
theorem ld_nonimp_98_67 : NotImpliesLD Law_98 Law_67 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_98 witRefutes_5_67
theorem ld_imp_98_68 : ImpliesLD Law_98 Law_68 := fun α op hld h => (direct_64_68 α op hld (direct_59_64 α op hld (direct_54_59 α op hld (direct_98_54 α op hld h))))
theorem ld_nonimp_98_69 : NotImpliesLD Law_98 Law_69 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_98 witRefutes_5_69
theorem ld_imp_98_70 : ImpliesLD Law_98 Law_70 := fun α op hld h => (direct_66_70 α op hld (direct_61_66 α op hld (direct_56_61 α op hld (direct_54_56 α op hld (direct_98_54 α op hld h)))))
theorem ld_nonimp_98_71 : NotImpliesLD Law_98 Law_71 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_98 witRefutes_5_71
theorem ld_imp_98_72 : ImpliesLD Law_98 Law_72 := fun α op hld h => (direct_68_72 α op hld (direct_64_68 α op hld (direct_59_64 α op hld (direct_54_59 α op hld (direct_98_54 α op hld h)))))
theorem ld_nonimp_98_73 : NotImpliesLD Law_98 Law_73 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_98 witRefutes_5_73
theorem ld_imp_98_74 : ImpliesLD Law_98 Law_74 := fun α op hld h => (direct_70_74 α op hld (direct_66_70 α op hld (direct_61_66 α op hld (direct_56_61 α op hld (direct_54_56 α op hld (direct_98_54 α op hld h))))))
theorem ld_nonimp_98_75 : NotImpliesLD Law_98 Law_75 := not_implies_of_model witOp_14 witIsLD_14 witHolds_14_98 witRefutes_14_75
theorem ld_nonimp_98_76 : NotImpliesLD Law_98 Law_76 := not_implies_of_model witOp_21 witIsLD_21 witHolds_21_98 witRefutes_21_76
theorem ld_nonimp_98_77 : NotImpliesLD Law_98 Law_77 := not_implies_of_model witOp_14 witIsLD_14 witHolds_14_98 witRefutes_14_77
theorem ld_nonimp_98_78 : NotImpliesLD Law_98 Law_78 := not_implies_of_model witOp_21 witIsLD_21 witHolds_21_98 witRefutes_21_78
theorem ld_nonimp_98_79 : NotImpliesLD Law_98 Law_79 := not_implies_of_model witOp_14 witIsLD_14 witHolds_14_98 witRefutes_14_79
theorem ld_nonimp_98_80 : NotImpliesLD Law_98 Law_80 := not_implies_of_model witOp_14 witIsLD_14 witHolds_14_98 witRefutes_14_80
theorem ld_nonimp_98_81 : NotImpliesLD Law_98 Law_81 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_98 witRefutes_5_81
theorem ld_nonimp_98_82 : NotImpliesLD Law_98 Law_82 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_98 witRefutes_1_82
theorem ld_nonimp_98_83 : NotImpliesLD Law_98 Law_83 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_98 witRefutes_1_83
theorem ld_nonimp_98_84 : NotImpliesLD Law_98 Law_84 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_98 witRefutes_1_84
theorem ld_nonimp_98_85 : NotImpliesLD Law_98 Law_85 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_98 witRefutes_5_85
theorem ld_nonimp_98_86 : NotImpliesLD Law_98 Law_86 := not_implies_of_model witOp_12 witIsLD_12 witHolds_12_98 witRefutes_12_86
theorem ld_nonimp_98_87 : NotImpliesLD Law_98 Law_87 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_98 witRefutes_5_87
theorem ld_nonimp_98_88 : NotImpliesLD Law_98 Law_88 := not_implies_of_model witOp_12 witIsLD_12 witHolds_12_98 witRefutes_12_88
theorem ld_nonimp_98_89 : NotImpliesLD Law_98 Law_89 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_98 witRefutes_1_89
theorem ld_nonimp_98_90 : NotImpliesLD Law_98 Law_90 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_98 witRefutes_2_90
theorem ld_nonimp_98_91 : NotImpliesLD Law_98 Law_91 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_98 witRefutes_5_91
theorem ld_nonimp_98_92 : NotImpliesLD Law_98 Law_92 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_98 witRefutes_1_92
theorem ld_nonimp_98_93 : NotImpliesLD Law_98 Law_93 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_98 witRefutes_1_93
theorem ld_nonimp_98_94 : NotImpliesLD Law_98 Law_94 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_98 witRefutes_2_94
theorem ld_nonimp_98_95 : NotImpliesLD Law_98 Law_95 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_98 witRefutes_2_95
theorem ld_nonimp_98_96 : NotImpliesLD Law_98 Law_96 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_98 witRefutes_1_96
theorem ld_nonimp_98_97 : NotImpliesLD Law_98 Law_97 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_98 witRefutes_1_97
theorem ld_nonimp_98_99 : NotImpliesLD Law_98 Law_99 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_98 witRefutes_5_99
theorem ld_nonimp_98_100 : NotImpliesLD Law_98 Law_100 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_98 witRefutes_5_100
theorem ld_nonimp_98_101 : NotImpliesLD Law_98 Law_101 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_98 witRefutes_1_101
theorem ld_nonimp_98_102 : NotImpliesLD Law_98 Law_102 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_98 witRefutes_1_102
theorem ld_nonimp_98_103 : NotImpliesLD Law_98 Law_103 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_98 witRefutes_4_103
theorem ld_nonimp_98_104 : NotImpliesLD Law_98 Law_104 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_98 witRefutes_1_104
theorem ld_nonimp_98_105 : NotImpliesLD Law_98 Law_105 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_98 witRefutes_1_105
theorem ld_nonimp_98_106 : NotImpliesLD Law_98 Law_106 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_98 witRefutes_1_106
theorem ld_nonimp_98_107 : NotImpliesLD Law_98 Law_107 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_98 witRefutes_1_107
theorem ld_nonimp_98_108 : NotImpliesLD Law_98 Law_108 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_98 witRefutes_1_108
theorem ld_nonimp_98_109 : NotImpliesLD Law_98 Law_109 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_98 witRefutes_1_109
theorem ld_nonimp_98_110 : NotImpliesLD Law_98 Law_110 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_98 witRefutes_5_110
theorem ld_nonimp_98_111 : NotImpliesLD Law_98 Law_111 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_98 witRefutes_2_111
theorem ld_nonimp_98_112 : NotImpliesLD Law_98 Law_112 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_98 witRefutes_4_112
theorem ld_nonimp_98_113 : NotImpliesLD Law_98 Law_113 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_98 witRefutes_2_113
theorem ld_nonimp_98_114 : NotImpliesLD Law_98 Law_114 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_98 witRefutes_1_114
theorem ld_nonimp_98_115 : NotImpliesLD Law_98 Law_115 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_98 witRefutes_1_115
theorem ld_nonimp_98_116 : NotImpliesLD Law_98 Law_116 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_98 witRefutes_1_116
theorem ld_nonimp_98_117 : NotImpliesLD Law_98 Law_117 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_98 witRefutes_1_117
theorem ld_nonimp_98_118 : NotImpliesLD Law_98 Law_118 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_98 witRefutes_1_118
theorem ld_nonimp_98_119 : NotImpliesLD Law_98 Law_119 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_98 witRefutes_1_119
theorem ld_nonimp_98_120 : NotImpliesLD Law_98 Law_120 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_98 witRefutes_1_120
theorem ld_nonimp_98_121 : NotImpliesLD Law_98 Law_121 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_98 witRefutes_1_121
theorem ld_nonimp_98_122 : NotImpliesLD Law_98 Law_122 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_98 witRefutes_1_122
theorem ld_nonimp_98_123 : NotImpliesLD Law_98 Law_123 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_98 witRefutes_1_123
theorem ld_nonimp_98_124 : NotImpliesLD Law_98 Law_124 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_98 witRefutes_1_124
theorem ld_nonimp_98_125 : NotImpliesLD Law_98 Law_125 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_98 witRefutes_1_125
theorem ld_nonimp_98_126 : NotImpliesLD Law_98 Law_126 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_98 witRefutes_1_126
theorem ld_nonimp_98_127 : NotImpliesLD Law_98 Law_127 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_98 witRefutes_1_127
theorem ld_nonimp_98_128 : NotImpliesLD Law_98 Law_128 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_98 witRefutes_1_128
theorem ld_nonimp_98_129 : NotImpliesLD Law_98 Law_129 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_98 witRefutes_1_129
theorem ld_nonimp_98_130 : NotImpliesLD Law_98 Law_130 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_98 witRefutes_2_130
theorem ld_nonimp_98_131 : NotImpliesLD Law_98 Law_131 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_98 witRefutes_2_131
theorem ld_nonimp_98_132 : NotImpliesLD Law_98 Law_132 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_98 witRefutes_1_132
theorem ld_nonimp_98_133 : NotImpliesLD Law_98 Law_133 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_98 witRefutes_1_133
theorem ld_nonimp_98_134 : NotImpliesLD Law_98 Law_134 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_98 witRefutes_1_134
theorem ld_nonimp_98_135 : NotImpliesLD Law_98 Law_135 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_98 witRefutes_2_135
theorem ld_nonimp_98_136 : NotImpliesLD Law_98 Law_136 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_98 witRefutes_1_136
theorem ld_nonimp_98_137 : NotImpliesLD Law_98 Law_137 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_98 witRefutes_1_137
theorem ld_nonimp_98_138 : NotImpliesLD Law_98 Law_138 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_98 witRefutes_1_138
theorem ld_nonimp_98_139 : NotImpliesLD Law_98 Law_139 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_98 witRefutes_1_139
theorem ld_nonimp_98_140 : NotImpliesLD Law_98 Law_140 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_98 witRefutes_1_140
theorem ld_nonimp_98_141 : NotImpliesLD Law_98 Law_141 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_98 witRefutes_1_141
theorem ld_nonimp_98_142 : NotImpliesLD Law_98 Law_142 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_98 witRefutes_1_142
theorem ld_nonimp_98_143 : NotImpliesLD Law_98 Law_143 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_98 witRefutes_1_143
theorem ld_nonimp_98_144 : NotImpliesLD Law_98 Law_144 := not_implies_of_model witOp_12 witIsLD_12 witHolds_12_98 witRefutes_12_144
theorem ld_nonimp_98_145 : NotImpliesLD Law_98 Law_145 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_98 witRefutes_2_145
theorem ld_nonimp_98_146 : NotImpliesLD Law_98 Law_146 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_98 witRefutes_2_146
theorem ld_nonimp_98_147 : NotImpliesLD Law_98 Law_147 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_98 witRefutes_1_147
theorem ld_nonimp_98_148 : NotImpliesLD Law_98 Law_148 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_98 witRefutes_1_148
theorem ld_nonimp_98_149 : NotImpliesLD Law_98 Law_149 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_98 witRefutes_1_149
theorem ld_nonimp_98_150 : NotImpliesLD Law_98 Law_150 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_98 witRefutes_1_150
theorem ld_nonimp_98_151 : NotImpliesLD Law_98 Law_151 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_98 witRefutes_1_151
theorem ld_imp_98_152 : ImpliesLD Law_98 Law_152 := fun α op hld h => (direct_0_152 α op hld (direct_98_0 α op hld h))
theorem ld_nonimp_98_153 : NotImpliesLD Law_98 Law_153 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_98 witRefutes_4_153
theorem ld_nonimp_98_154 : NotImpliesLD Law_98 Law_154 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_98 witRefutes_1_154
theorem ld_nonimp_98_155 : NotImpliesLD Law_98 Law_155 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_98 witRefutes_1_155
theorem ld_nonimp_98_156 : NotImpliesLD Law_98 Law_156 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_98 witRefutes_1_156
theorem ld_nonimp_98_157 : NotImpliesLD Law_98 Law_157 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_98 witRefutes_1_157
theorem ld_imp_99_0 : ImpliesLD Law_99 Law_0 := direct_99_0
theorem ld_nonimp_99_1 : NotImpliesLD Law_99 Law_1 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_99 witRefutes_0_1
theorem ld_nonimp_99_2 : NotImpliesLD Law_99 Law_2 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_99 witRefutes_0_2
theorem ld_nonimp_99_3 : NotImpliesLD Law_99 Law_3 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_99 witRefutes_0_3
theorem ld_nonimp_99_4 : NotImpliesLD Law_99 Law_4 := not_implies_of_model witOp_3 witIsLD_3 witHolds_3_99 witRefutes_3_4
theorem ld_nonimp_99_5 : NotImpliesLD Law_99 Law_5 := not_implies_of_model witOp_3 witIsLD_3 witHolds_3_99 witRefutes_3_5
theorem ld_nonimp_99_6 : NotImpliesLD Law_99 Law_6 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_99 witRefutes_2_6
theorem ld_nonimp_99_7 : NotImpliesLD Law_99 Law_7 := not_implies_of_model witOp_3 witIsLD_3 witHolds_3_99 witRefutes_3_7
theorem ld_nonimp_99_8 : NotImpliesLD Law_99 Law_8 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_99 witRefutes_0_8
theorem ld_nonimp_99_9 : NotImpliesLD Law_99 Law_9 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_99 witRefutes_0_9
theorem ld_nonimp_99_10 : NotImpliesLD Law_99 Law_10 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_99 witRefutes_1_10
theorem ld_nonimp_99_11 : NotImpliesLD Law_99 Law_11 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_99 witRefutes_1_11
theorem ld_nonimp_99_12 : NotImpliesLD Law_99 Law_12 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_99 witRefutes_1_12
theorem ld_nonimp_99_13 : NotImpliesLD Law_99 Law_13 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_99 witRefutes_1_13
theorem ld_nonimp_99_14 : NotImpliesLD Law_99 Law_14 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_99 witRefutes_1_14
theorem ld_nonimp_99_15 : NotImpliesLD Law_99 Law_15 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_99 witRefutes_0_15
theorem ld_nonimp_99_16 : NotImpliesLD Law_99 Law_16 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_99 witRefutes_0_16
theorem ld_nonimp_99_17 : NotImpliesLD Law_99 Law_17 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_99 witRefutes_0_17
theorem ld_nonimp_99_18 : NotImpliesLD Law_99 Law_18 := not_implies_of_model witOp_8 witIsLD_8 witHolds_8_99 witRefutes_8_18
theorem ld_nonimp_99_19 : NotImpliesLD Law_99 Law_19 := not_implies_of_model witOp_8 witIsLD_8 witHolds_8_99 witRefutes_8_19
theorem ld_nonimp_99_20 : NotImpliesLD Law_99 Law_20 := not_implies_of_model witOp_8 witIsLD_8 witHolds_8_99 witRefutes_8_20
theorem ld_nonimp_99_21 : NotImpliesLD Law_99 Law_21 := not_implies_of_model witOp_13 witIsLD_13 witHolds_13_99 witRefutes_13_21
theorem ld_nonimp_99_22 : NotImpliesLD Law_99 Law_22 := not_implies_of_model witOp_26 witIsLD_26 witHolds_26_99 witRefutes_26_22
theorem ld_nonimp_99_23 : NotImpliesLD Law_99 Law_23 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_99 witRefutes_2_23
theorem ld_nonimp_99_24 : NotImpliesLD Law_99 Law_24 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_99 witRefutes_0_24
theorem ld_nonimp_99_25 : NotImpliesLD Law_99 Law_25 := not_implies_of_model witOp_8 witIsLD_8 witHolds_8_99 witRefutes_8_25
theorem ld_nonimp_99_26 : NotImpliesLD Law_99 Law_26 := not_implies_of_model witOp_8 witIsLD_8 witHolds_8_99 witRefutes_8_26
theorem ld_nonimp_99_27 : NotImpliesLD Law_99 Law_27 := not_implies_of_model witOp_8 witIsLD_8 witHolds_8_99 witRefutes_8_27
theorem ld_nonimp_99_28 : NotImpliesLD Law_99 Law_28 := not_implies_of_model witOp_8 witIsLD_8 witHolds_8_99 witRefutes_8_28
theorem ld_nonimp_99_29 : NotImpliesLD Law_99 Law_29 := not_implies_of_model witOp_8 witIsLD_8 witHolds_8_99 witRefutes_8_29
theorem ld_nonimp_99_30 : NotImpliesLD Law_99 Law_30 := not_implies_of_model witOp_13 witIsLD_13 witHolds_13_99 witRefutes_13_30
theorem ld_nonimp_99_31 : NotImpliesLD Law_99 Law_31 := not_implies_of_model witOp_26 witIsLD_26 witHolds_26_99 witRefutes_26_31
theorem ld_nonimp_99_32 : NotImpliesLD Law_99 Law_32 := not_implies_of_model witOp_13 witIsLD_13 witHolds_13_99 witRefutes_13_32
theorem ld_nonimp_99_33 : NotImpliesLD Law_99 Law_33 := not_implies_of_model witOp_32 witIsLD_32 witHolds_32_99 witRefutes_32_33
theorem ld_nonimp_99_34 : NotImpliesLD Law_99 Law_34 := not_implies_of_model witOp_13 witIsLD_13 witHolds_13_99 witRefutes_13_34
theorem ld_nonimp_99_35 : NotImpliesLD Law_99 Law_35 := not_implies_of_model witOp_26 witIsLD_26 witHolds_26_99 witRefutes_26_35
theorem ld_nonimp_99_36 : NotImpliesLD Law_99 Law_36 := not_implies_of_model witOp_13 witIsLD_13 witHolds_13_99 witRefutes_13_36
theorem ld_nonimp_99_37 : NotImpliesLD Law_99 Law_37 := not_implies_of_model witOp_26 witIsLD_26 witHolds_26_99 witRefutes_26_37
theorem ld_nonimp_99_38 : NotImpliesLD Law_99 Law_38 := not_implies_of_model witOp_13 witIsLD_13 witHolds_13_99 witRefutes_13_38
theorem ld_nonimp_99_39 : NotImpliesLD Law_99 Law_39 := not_implies_of_model witOp_26 witIsLD_26 witHolds_26_99 witRefutes_26_39
theorem ld_nonimp_99_40 : NotImpliesLD Law_99 Law_40 := not_implies_of_model witOp_13 witIsLD_13 witHolds_13_99 witRefutes_13_40
theorem ld_nonimp_99_41 : NotImpliesLD Law_99 Law_41 := not_implies_of_model witOp_32 witIsLD_32 witHolds_32_99 witRefutes_32_41
theorem ld_nonimp_99_42 : NotImpliesLD Law_99 Law_42 := not_implies_of_model witOp_26 witIsLD_26 witHolds_26_99 witRefutes_26_42
theorem ld_nonimp_99_43 : NotImpliesLD Law_99 Law_43 := not_implies_of_model witOp_13 witIsLD_13 witHolds_13_99 witRefutes_13_43
theorem ld_nonimp_99_44 : NotImpliesLD Law_99 Law_44 := not_implies_of_model witOp_26 witIsLD_26 witHolds_26_99 witRefutes_26_44
theorem ld_nonimp_99_45 : NotImpliesLD Law_99 Law_45 := not_implies_of_model witOp_13 witIsLD_13 witHolds_13_99 witRefutes_13_45
theorem ld_nonimp_99_46 : NotImpliesLD Law_99 Law_46 := not_implies_of_model witOp_26 witIsLD_26 witHolds_26_99 witRefutes_26_46
theorem ld_nonimp_99_47 : NotImpliesLD Law_99 Law_47 := not_implies_of_model witOp_13 witIsLD_13 witHolds_13_99 witRefutes_13_47
theorem ld_nonimp_99_48 : NotImpliesLD Law_99 Law_48 := not_implies_of_model witOp_32 witIsLD_32 witHolds_32_99 witRefutes_32_48
theorem ld_nonimp_99_49 : NotImpliesLD Law_99 Law_49 := not_implies_of_model witOp_13 witIsLD_13 witHolds_13_99 witRefutes_13_49
theorem ld_nonimp_99_50 : NotImpliesLD Law_99 Law_50 := not_implies_of_model witOp_26 witIsLD_26 witHolds_26_99 witRefutes_26_50
theorem ld_nonimp_99_51 : NotImpliesLD Law_99 Law_51 := not_implies_of_model witOp_13 witIsLD_13 witHolds_13_99 witRefutes_13_51
theorem ld_nonimp_99_52 : NotImpliesLD Law_99 Law_52 := not_implies_of_model witOp_26 witIsLD_26 witHolds_26_99 witRefutes_26_52
theorem ld_nonimp_99_53 : NotImpliesLD Law_99 Law_53 := not_implies_of_model witOp_32 witIsLD_32 witHolds_32_99 witRefutes_32_53
theorem ld_nonimp_99_54 : NotImpliesLD Law_99 Law_54 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_99 witRefutes_0_54
theorem ld_nonimp_99_55 : NotImpliesLD Law_99 Law_55 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_99 witRefutes_0_55
theorem ld_nonimp_99_56 : NotImpliesLD Law_99 Law_56 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_99 witRefutes_0_56
theorem ld_nonimp_99_57 : NotImpliesLD Law_99 Law_57 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_99 witRefutes_0_57
theorem ld_imp_99_58 : ImpliesLD Law_99 Law_58 := direct_99_58
theorem ld_imp_99_59 : ImpliesLD Law_99 Law_59 := fun α op hld h => (direct_58_59 α op hld (direct_99_58 α op hld h))
theorem ld_imp_99_60 : ImpliesLD Law_99 Law_60 := fun α op hld h => (direct_58_60 α op hld (direct_99_58 α op hld h))
theorem ld_imp_99_61 : ImpliesLD Law_99 Law_61 := fun α op hld h => (direct_59_61 α op hld (direct_58_59 α op hld (direct_99_58 α op hld h)))
theorem ld_imp_99_62 : ImpliesLD Law_99 Law_62 := fun α op hld h => (direct_58_62 α op hld (direct_99_58 α op hld h))
theorem ld_imp_99_63 : ImpliesLD Law_99 Law_63 := fun α op hld h => (direct_58_63 α op hld (direct_99_58 α op hld h))
theorem ld_imp_99_64 : ImpliesLD Law_99 Law_64 := fun α op hld h => (direct_59_64 α op hld (direct_58_59 α op hld (direct_99_58 α op hld h)))
theorem ld_imp_99_65 : ImpliesLD Law_99 Law_65 := fun α op hld h => (direct_60_65 α op hld (direct_58_60 α op hld (direct_99_58 α op hld h)))
theorem ld_imp_99_66 : ImpliesLD Law_99 Law_66 := fun α op hld h => (direct_61_66 α op hld (direct_59_61 α op hld (direct_58_59 α op hld (direct_99_58 α op hld h))))
theorem ld_imp_99_67 : ImpliesLD Law_99 Law_67 := fun α op hld h => (direct_63_67 α op hld (direct_58_63 α op hld (direct_99_58 α op hld h)))
theorem ld_imp_99_68 : ImpliesLD Law_99 Law_68 := fun α op hld h => (direct_64_68 α op hld (direct_59_64 α op hld (direct_58_59 α op hld (direct_99_58 α op hld h))))
theorem ld_imp_99_69 : ImpliesLD Law_99 Law_69 := fun α op hld h => (direct_65_69 α op hld (direct_60_65 α op hld (direct_58_60 α op hld (direct_99_58 α op hld h))))
theorem ld_imp_99_70 : ImpliesLD Law_99 Law_70 := fun α op hld h => (direct_66_70 α op hld (direct_61_66 α op hld (direct_59_61 α op hld (direct_58_59 α op hld (direct_99_58 α op hld h)))))
theorem ld_imp_99_71 : ImpliesLD Law_99 Law_71 := fun α op hld h => (direct_67_71 α op hld (direct_63_67 α op hld (direct_58_63 α op hld (direct_99_58 α op hld h))))
theorem ld_imp_99_72 : ImpliesLD Law_99 Law_72 := fun α op hld h => (direct_68_72 α op hld (direct_64_68 α op hld (direct_59_64 α op hld (direct_58_59 α op hld (direct_99_58 α op hld h)))))
theorem ld_imp_99_73 : ImpliesLD Law_99 Law_73 := fun α op hld h => (direct_69_73 α op hld (direct_65_69 α op hld (direct_60_65 α op hld (direct_58_60 α op hld (direct_99_58 α op hld h)))))
theorem ld_imp_99_74 : ImpliesLD Law_99 Law_74 := fun α op hld h => (direct_70_74 α op hld (direct_66_70 α op hld (direct_61_66 α op hld (direct_59_61 α op hld (direct_58_59 α op hld (direct_99_58 α op hld h))))))
theorem ld_nonimp_99_75 : NotImpliesLD Law_99 Law_75 := not_implies_of_model witOp_3 witIsLD_3 witHolds_3_99 witRefutes_3_75
theorem ld_nonimp_99_76 : NotImpliesLD Law_99 Law_76 := not_implies_of_model witOp_7 witIsLD_7 witHolds_7_99 witRefutes_7_76
theorem ld_nonimp_99_77 : NotImpliesLD Law_99 Law_77 := not_implies_of_model witOp_3 witIsLD_3 witHolds_3_99 witRefutes_3_77
theorem ld_nonimp_99_78 : NotImpliesLD Law_99 Law_78 := not_implies_of_model witOp_7 witIsLD_7 witHolds_7_99 witRefutes_7_78
theorem ld_nonimp_99_79 : NotImpliesLD Law_99 Law_79 := not_implies_of_model witOp_3 witIsLD_3 witHolds_3_99 witRefutes_3_79
theorem ld_nonimp_99_80 : NotImpliesLD Law_99 Law_80 := not_implies_of_model witOp_3 witIsLD_3 witHolds_3_99 witRefutes_3_80
theorem ld_nonimp_99_81 : NotImpliesLD Law_99 Law_81 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_99 witRefutes_0_81
theorem ld_nonimp_99_82 : NotImpliesLD Law_99 Law_82 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_99 witRefutes_0_82
theorem ld_nonimp_99_83 : NotImpliesLD Law_99 Law_83 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_99 witRefutes_0_83
theorem ld_nonimp_99_84 : NotImpliesLD Law_99 Law_84 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_99 witRefutes_0_84
theorem ld_nonimp_99_85 : NotImpliesLD Law_99 Law_85 := not_implies_of_model witOp_8 witIsLD_8 witHolds_8_99 witRefutes_8_85
theorem ld_nonimp_99_86 : NotImpliesLD Law_99 Law_86 := not_implies_of_model witOp_8 witIsLD_8 witHolds_8_99 witRefutes_8_86
theorem ld_nonimp_99_87 : NotImpliesLD Law_99 Law_87 := not_implies_of_model witOp_8 witIsLD_8 witHolds_8_99 witRefutes_8_87
theorem ld_nonimp_99_88 : NotImpliesLD Law_99 Law_88 := not_implies_of_model witOp_8 witIsLD_8 witHolds_8_99 witRefutes_8_88
theorem ld_nonimp_99_89 : NotImpliesLD Law_99 Law_89 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_99 witRefutes_0_89
theorem ld_nonimp_99_90 : NotImpliesLD Law_99 Law_90 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_99 witRefutes_2_90
theorem ld_nonimp_99_91 : NotImpliesLD Law_99 Law_91 := not_implies_of_model witOp_3 witIsLD_3 witHolds_3_99 witRefutes_3_91
theorem ld_nonimp_99_92 : NotImpliesLD Law_99 Law_92 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_99 witRefutes_0_92
theorem ld_nonimp_99_93 : NotImpliesLD Law_99 Law_93 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_99 witRefutes_0_93
theorem ld_nonimp_99_94 : NotImpliesLD Law_99 Law_94 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_99 witRefutes_2_94
theorem ld_nonimp_99_95 : NotImpliesLD Law_99 Law_95 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_99 witRefutes_2_95
theorem ld_nonimp_99_96 : NotImpliesLD Law_99 Law_96 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_99 witRefutes_0_96
theorem ld_nonimp_99_97 : NotImpliesLD Law_99 Law_97 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_99 witRefutes_0_97
theorem ld_nonimp_99_98 : NotImpliesLD Law_99 Law_98 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_99 witRefutes_0_98
theorem ld_nonimp_99_100 : NotImpliesLD Law_99 Law_100 := not_implies_of_model witOp_3 witIsLD_3 witHolds_3_99 witRefutes_3_100
theorem ld_nonimp_99_101 : NotImpliesLD Law_99 Law_101 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_99 witRefutes_0_101
theorem ld_nonimp_99_102 : NotImpliesLD Law_99 Law_102 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_99 witRefutes_0_102
theorem ld_nonimp_99_103 : NotImpliesLD Law_99 Law_103 := not_implies_of_model witOp_3 witIsLD_3 witHolds_3_99 witRefutes_3_103
theorem ld_nonimp_99_104 : NotImpliesLD Law_99 Law_104 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_99 witRefutes_1_104
theorem ld_nonimp_99_105 : NotImpliesLD Law_99 Law_105 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_99 witRefutes_1_105
theorem ld_nonimp_99_106 : NotImpliesLD Law_99 Law_106 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_99 witRefutes_0_106
theorem ld_nonimp_99_107 : NotImpliesLD Law_99 Law_107 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_99 witRefutes_1_107
theorem ld_nonimp_99_108 : NotImpliesLD Law_99 Law_108 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_99 witRefutes_1_108
theorem ld_nonimp_99_109 : NotImpliesLD Law_99 Law_109 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_99 witRefutes_1_109
theorem ld_nonimp_99_110 : NotImpliesLD Law_99 Law_110 := not_implies_of_model witOp_3 witIsLD_3 witHolds_3_99 witRefutes_3_110
theorem ld_nonimp_99_111 : NotImpliesLD Law_99 Law_111 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_99 witRefutes_2_111
theorem ld_nonimp_99_112 : NotImpliesLD Law_99 Law_112 := not_implies_of_model witOp_3 witIsLD_3 witHolds_3_99 witRefutes_3_112
theorem ld_nonimp_99_113 : NotImpliesLD Law_99 Law_113 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_99 witRefutes_2_113
theorem ld_nonimp_99_114 : NotImpliesLD Law_99 Law_114 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_99 witRefutes_0_114
theorem ld_nonimp_99_115 : NotImpliesLD Law_99 Law_115 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_99 witRefutes_0_115
theorem ld_nonimp_99_116 : NotImpliesLD Law_99 Law_116 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_99 witRefutes_1_116
theorem ld_nonimp_99_117 : NotImpliesLD Law_99 Law_117 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_99 witRefutes_0_117
theorem ld_nonimp_99_118 : NotImpliesLD Law_99 Law_118 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_99 witRefutes_0_118
theorem ld_nonimp_99_119 : NotImpliesLD Law_99 Law_119 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_99 witRefutes_0_119
theorem ld_nonimp_99_120 : NotImpliesLD Law_99 Law_120 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_99 witRefutes_1_120
theorem ld_nonimp_99_121 : NotImpliesLD Law_99 Law_121 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_99 witRefutes_1_121
theorem ld_nonimp_99_122 : NotImpliesLD Law_99 Law_122 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_99 witRefutes_1_122
theorem ld_nonimp_99_123 : NotImpliesLD Law_99 Law_123 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_99 witRefutes_1_123
theorem ld_nonimp_99_124 : NotImpliesLD Law_99 Law_124 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_99 witRefutes_1_124
theorem ld_nonimp_99_125 : NotImpliesLD Law_99 Law_125 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_99 witRefutes_1_125
theorem ld_nonimp_99_126 : NotImpliesLD Law_99 Law_126 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_99 witRefutes_1_126
theorem ld_nonimp_99_127 : NotImpliesLD Law_99 Law_127 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_99 witRefutes_1_127
theorem ld_nonimp_99_128 : NotImpliesLD Law_99 Law_128 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_99 witRefutes_1_128
theorem ld_nonimp_99_129 : NotImpliesLD Law_99 Law_129 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_99 witRefutes_1_129
theorem ld_nonimp_99_130 : NotImpliesLD Law_99 Law_130 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_99 witRefutes_2_130
theorem ld_nonimp_99_131 : NotImpliesLD Law_99 Law_131 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_99 witRefutes_2_131
theorem ld_nonimp_99_132 : NotImpliesLD Law_99 Law_132 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_99 witRefutes_1_132
theorem ld_nonimp_99_133 : NotImpliesLD Law_99 Law_133 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_99 witRefutes_1_133
theorem ld_nonimp_99_134 : NotImpliesLD Law_99 Law_134 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_99 witRefutes_1_134
theorem ld_nonimp_99_135 : NotImpliesLD Law_99 Law_135 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_99 witRefutes_2_135
theorem ld_nonimp_99_136 : NotImpliesLD Law_99 Law_136 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_99 witRefutes_1_136
theorem ld_nonimp_99_137 : NotImpliesLD Law_99 Law_137 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_99 witRefutes_0_137
theorem ld_nonimp_99_138 : NotImpliesLD Law_99 Law_138 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_99 witRefutes_0_138
theorem ld_nonimp_99_139 : NotImpliesLD Law_99 Law_139 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_99 witRefutes_0_139
theorem ld_nonimp_99_140 : NotImpliesLD Law_99 Law_140 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_99 witRefutes_1_140
theorem ld_nonimp_99_141 : NotImpliesLD Law_99 Law_141 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_99 witRefutes_1_141
theorem ld_nonimp_99_142 : NotImpliesLD Law_99 Law_142 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_99 witRefutes_1_142
theorem ld_nonimp_99_143 : NotImpliesLD Law_99 Law_143 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_99 witRefutes_0_143
theorem ld_nonimp_99_144 : NotImpliesLD Law_99 Law_144 := not_implies_of_model witOp_3 witIsLD_3 witHolds_3_99 witRefutes_3_144
theorem ld_nonimp_99_145 : NotImpliesLD Law_99 Law_145 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_99 witRefutes_2_145
theorem ld_nonimp_99_146 : NotImpliesLD Law_99 Law_146 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_99 witRefutes_2_146
theorem ld_nonimp_99_147 : NotImpliesLD Law_99 Law_147 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_99 witRefutes_1_147
theorem ld_nonimp_99_148 : NotImpliesLD Law_99 Law_148 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_99 witRefutes_1_148
theorem ld_nonimp_99_149 : NotImpliesLD Law_99 Law_149 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_99 witRefutes_0_149
theorem ld_nonimp_99_150 : NotImpliesLD Law_99 Law_150 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_99 witRefutes_0_150
theorem ld_nonimp_99_151 : NotImpliesLD Law_99 Law_151 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_99 witRefutes_0_151
theorem ld_imp_99_152 : ImpliesLD Law_99 Law_152 := fun α op hld h => (direct_0_152 α op hld (direct_99_0 α op hld h))
theorem ld_nonimp_99_153 : NotImpliesLD Law_99 Law_153 := not_implies_of_model witOp_3 witIsLD_3 witHolds_3_99 witRefutes_3_153
theorem ld_nonimp_99_154 : NotImpliesLD Law_99 Law_154 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_99 witRefutes_0_154
theorem ld_nonimp_99_155 : NotImpliesLD Law_99 Law_155 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_99 witRefutes_1_155
theorem ld_nonimp_99_156 : NotImpliesLD Law_99 Law_156 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_99 witRefutes_1_156
theorem ld_nonimp_99_157 : NotImpliesLD Law_99 Law_157 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_99 witRefutes_1_157
theorem ld_imp_100_0 : ImpliesLD Law_100 Law_0 := direct_100_0
theorem ld_nonimp_100_1 : NotImpliesLD Law_100 Law_1 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_100 witRefutes_0_1
theorem ld_nonimp_100_2 : NotImpliesLD Law_100 Law_2 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_100 witRefutes_0_2
theorem ld_nonimp_100_3 : NotImpliesLD Law_100 Law_3 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_100 witRefutes_0_3
theorem ld_nonimp_100_4 : NotImpliesLD Law_100 Law_4 := not_implies_of_model witOp_11 witIsLD_11 witHolds_11_100 witRefutes_11_4
theorem ld_nonimp_100_5 : NotImpliesLD Law_100 Law_5 := not_implies_of_model witOp_12 witIsLD_12 witHolds_12_100 witRefutes_12_5
theorem ld_nonimp_100_6 : NotImpliesLD Law_100 Law_6 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_100 witRefutes_2_6
theorem ld_nonimp_100_7 : NotImpliesLD Law_100 Law_7 := not_implies_of_model witOp_11 witIsLD_11 witHolds_11_100 witRefutes_11_7
theorem ld_nonimp_100_8 : NotImpliesLD Law_100 Law_8 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_100 witRefutes_0_8
theorem ld_nonimp_100_9 : NotImpliesLD Law_100 Law_9 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_100 witRefutes_0_9
theorem ld_nonimp_100_10 : NotImpliesLD Law_100 Law_10 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_100 witRefutes_1_10
theorem ld_nonimp_100_11 : NotImpliesLD Law_100 Law_11 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_100 witRefutes_1_11
theorem ld_nonimp_100_12 : NotImpliesLD Law_100 Law_12 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_100 witRefutes_1_12
theorem ld_nonimp_100_13 : NotImpliesLD Law_100 Law_13 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_100 witRefutes_1_13
theorem ld_nonimp_100_14 : NotImpliesLD Law_100 Law_14 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_100 witRefutes_1_14
theorem ld_nonimp_100_15 : NotImpliesLD Law_100 Law_15 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_100 witRefutes_0_15
theorem ld_nonimp_100_16 : NotImpliesLD Law_100 Law_16 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_100 witRefutes_0_16
theorem ld_nonimp_100_17 : NotImpliesLD Law_100 Law_17 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_100 witRefutes_0_17
theorem ld_nonimp_100_18 : NotImpliesLD Law_100 Law_18 := not_implies_of_model witOp_12 witIsLD_12 witHolds_12_100 witRefutes_12_18
theorem ld_nonimp_100_19 : NotImpliesLD Law_100 Law_19 := not_implies_of_model witOp_12 witIsLD_12 witHolds_12_100 witRefutes_12_19
theorem ld_nonimp_100_20 : NotImpliesLD Law_100 Law_20 := not_implies_of_model witOp_12 witIsLD_12 witHolds_12_100 witRefutes_12_20
theorem ld_nonimp_100_21 : NotImpliesLD Law_100 Law_21 := not_implies_of_model witOp_13 witIsLD_13 witHolds_13_100 witRefutes_13_21
theorem ld_nonimp_100_22 : NotImpliesLD Law_100 Law_22 := not_implies_of_model witOp_26 witIsLD_26 witHolds_26_100 witRefutes_26_22
theorem ld_nonimp_100_23 : NotImpliesLD Law_100 Law_23 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_100 witRefutes_2_23
theorem ld_nonimp_100_24 : NotImpliesLD Law_100 Law_24 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_100 witRefutes_0_24
theorem ld_nonimp_100_25 : NotImpliesLD Law_100 Law_25 := not_implies_of_model witOp_12 witIsLD_12 witHolds_12_100 witRefutes_12_25
theorem ld_nonimp_100_26 : NotImpliesLD Law_100 Law_26 := not_implies_of_model witOp_12 witIsLD_12 witHolds_12_100 witRefutes_12_26
theorem ld_nonimp_100_27 : NotImpliesLD Law_100 Law_27 := not_implies_of_model witOp_12 witIsLD_12 witHolds_12_100 witRefutes_12_27
theorem ld_nonimp_100_28 : NotImpliesLD Law_100 Law_28 := not_implies_of_model witOp_12 witIsLD_12 witHolds_12_100 witRefutes_12_28
theorem ld_nonimp_100_29 : NotImpliesLD Law_100 Law_29 := not_implies_of_model witOp_12 witIsLD_12 witHolds_12_100 witRefutes_12_29
theorem ld_nonimp_100_30 : NotImpliesLD Law_100 Law_30 := not_implies_of_model witOp_13 witIsLD_13 witHolds_13_100 witRefutes_13_30
theorem ld_nonimp_100_31 : NotImpliesLD Law_100 Law_31 := not_implies_of_model witOp_26 witIsLD_26 witHolds_26_100 witRefutes_26_31
theorem ld_nonimp_100_32 : NotImpliesLD Law_100 Law_32 := not_implies_of_model witOp_13 witIsLD_13 witHolds_13_100 witRefutes_13_32
theorem ld_nonimp_100_33 : NotImpliesLD Law_100 Law_33 := not_implies_of_model witOp_32 witIsLD_32 witHolds_32_100 witRefutes_32_33
theorem ld_nonimp_100_34 : NotImpliesLD Law_100 Law_34 := not_implies_of_model witOp_13 witIsLD_13 witHolds_13_100 witRefutes_13_34
theorem ld_nonimp_100_35 : NotImpliesLD Law_100 Law_35 := not_implies_of_model witOp_26 witIsLD_26 witHolds_26_100 witRefutes_26_35
theorem ld_nonimp_100_36 : NotImpliesLD Law_100 Law_36 := not_implies_of_model witOp_13 witIsLD_13 witHolds_13_100 witRefutes_13_36
theorem ld_nonimp_100_37 : NotImpliesLD Law_100 Law_37 := not_implies_of_model witOp_26 witIsLD_26 witHolds_26_100 witRefutes_26_37
theorem ld_nonimp_100_38 : NotImpliesLD Law_100 Law_38 := not_implies_of_model witOp_13 witIsLD_13 witHolds_13_100 witRefutes_13_38
theorem ld_nonimp_100_39 : NotImpliesLD Law_100 Law_39 := not_implies_of_model witOp_26 witIsLD_26 witHolds_26_100 witRefutes_26_39
theorem ld_nonimp_100_40 : NotImpliesLD Law_100 Law_40 := not_implies_of_model witOp_13 witIsLD_13 witHolds_13_100 witRefutes_13_40
theorem ld_nonimp_100_41 : NotImpliesLD Law_100 Law_41 := not_implies_of_model witOp_32 witIsLD_32 witHolds_32_100 witRefutes_32_41
theorem ld_nonimp_100_42 : NotImpliesLD Law_100 Law_42 := not_implies_of_model witOp_26 witIsLD_26 witHolds_26_100 witRefutes_26_42
theorem ld_nonimp_100_43 : NotImpliesLD Law_100 Law_43 := not_implies_of_model witOp_13 witIsLD_13 witHolds_13_100 witRefutes_13_43
theorem ld_nonimp_100_44 : NotImpliesLD Law_100 Law_44 := not_implies_of_model witOp_26 witIsLD_26 witHolds_26_100 witRefutes_26_44
theorem ld_nonimp_100_45 : NotImpliesLD Law_100 Law_45 := not_implies_of_model witOp_13 witIsLD_13 witHolds_13_100 witRefutes_13_45
theorem ld_nonimp_100_46 : NotImpliesLD Law_100 Law_46 := not_implies_of_model witOp_26 witIsLD_26 witHolds_26_100 witRefutes_26_46
theorem ld_nonimp_100_47 : NotImpliesLD Law_100 Law_47 := not_implies_of_model witOp_13 witIsLD_13 witHolds_13_100 witRefutes_13_47
theorem ld_nonimp_100_48 : NotImpliesLD Law_100 Law_48 := not_implies_of_model witOp_32 witIsLD_32 witHolds_32_100 witRefutes_32_48
theorem ld_nonimp_100_49 : NotImpliesLD Law_100 Law_49 := not_implies_of_model witOp_13 witIsLD_13 witHolds_13_100 witRefutes_13_49
theorem ld_nonimp_100_50 : NotImpliesLD Law_100 Law_50 := not_implies_of_model witOp_26 witIsLD_26 witHolds_26_100 witRefutes_26_50
theorem ld_nonimp_100_51 : NotImpliesLD Law_100 Law_51 := not_implies_of_model witOp_13 witIsLD_13 witHolds_13_100 witRefutes_13_51
theorem ld_nonimp_100_52 : NotImpliesLD Law_100 Law_52 := not_implies_of_model witOp_26 witIsLD_26 witHolds_26_100 witRefutes_26_52
theorem ld_nonimp_100_53 : NotImpliesLD Law_100 Law_53 := not_implies_of_model witOp_32 witIsLD_32 witHolds_32_100 witRefutes_32_53
theorem ld_nonimp_100_54 : NotImpliesLD Law_100 Law_54 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_100 witRefutes_0_54
theorem ld_nonimp_100_55 : NotImpliesLD Law_100 Law_55 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_100 witRefutes_0_55
theorem ld_nonimp_100_56 : NotImpliesLD Law_100 Law_56 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_100 witRefutes_0_56
theorem ld_nonimp_100_57 : NotImpliesLD Law_100 Law_57 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_100 witRefutes_0_57
theorem ld_imp_100_58 : ImpliesLD Law_100 Law_58 := fun α op hld h => (direct_91_58 α op hld (direct_100_91 α op hld h))
theorem ld_imp_100_59 : ImpliesLD Law_100 Law_59 := fun α op hld h => (direct_58_59 α op hld (direct_91_58 α op hld (direct_100_91 α op hld h)))
theorem ld_imp_100_60 : ImpliesLD Law_100 Law_60 := fun α op hld h => (direct_58_60 α op hld (direct_91_58 α op hld (direct_100_91 α op hld h)))
theorem ld_imp_100_61 : ImpliesLD Law_100 Law_61 := fun α op hld h => (direct_59_61 α op hld (direct_58_59 α op hld (direct_91_58 α op hld (direct_100_91 α op hld h))))
theorem ld_imp_100_62 : ImpliesLD Law_100 Law_62 := fun α op hld h => (direct_58_62 α op hld (direct_91_58 α op hld (direct_100_91 α op hld h)))
theorem ld_imp_100_63 : ImpliesLD Law_100 Law_63 := fun α op hld h => (direct_58_63 α op hld (direct_91_58 α op hld (direct_100_91 α op hld h)))
theorem ld_imp_100_64 : ImpliesLD Law_100 Law_64 := fun α op hld h => (direct_59_64 α op hld (direct_58_59 α op hld (direct_91_58 α op hld (direct_100_91 α op hld h))))
theorem ld_imp_100_65 : ImpliesLD Law_100 Law_65 := fun α op hld h => (direct_60_65 α op hld (direct_58_60 α op hld (direct_91_58 α op hld (direct_100_91 α op hld h))))
theorem ld_imp_100_66 : ImpliesLD Law_100 Law_66 := fun α op hld h => (direct_61_66 α op hld (direct_59_61 α op hld (direct_58_59 α op hld (direct_91_58 α op hld (direct_100_91 α op hld h)))))
theorem ld_imp_100_67 : ImpliesLD Law_100 Law_67 := fun α op hld h => (direct_63_67 α op hld (direct_58_63 α op hld (direct_91_58 α op hld (direct_100_91 α op hld h))))
theorem ld_imp_100_68 : ImpliesLD Law_100 Law_68 := fun α op hld h => (direct_64_68 α op hld (direct_59_64 α op hld (direct_58_59 α op hld (direct_91_58 α op hld (direct_100_91 α op hld h)))))
theorem ld_imp_100_69 : ImpliesLD Law_100 Law_69 := fun α op hld h => (direct_65_69 α op hld (direct_60_65 α op hld (direct_58_60 α op hld (direct_91_58 α op hld (direct_100_91 α op hld h)))))
theorem ld_imp_100_70 : ImpliesLD Law_100 Law_70 := fun α op hld h => (direct_66_70 α op hld (direct_61_66 α op hld (direct_59_61 α op hld (direct_58_59 α op hld (direct_91_58 α op hld (direct_100_91 α op hld h))))))
theorem ld_imp_100_71 : ImpliesLD Law_100 Law_71 := fun α op hld h => (direct_67_71 α op hld (direct_63_67 α op hld (direct_58_63 α op hld (direct_91_58 α op hld (direct_100_91 α op hld h)))))
theorem ld_imp_100_72 : ImpliesLD Law_100 Law_72 := fun α op hld h => (direct_68_72 α op hld (direct_64_68 α op hld (direct_59_64 α op hld (direct_58_59 α op hld (direct_91_58 α op hld (direct_100_91 α op hld h))))))
theorem ld_imp_100_73 : ImpliesLD Law_100 Law_73 := fun α op hld h => (direct_69_73 α op hld (direct_65_69 α op hld (direct_60_65 α op hld (direct_58_60 α op hld (direct_91_58 α op hld (direct_100_91 α op hld h))))))
theorem ld_imp_100_74 : ImpliesLD Law_100 Law_74 := fun α op hld h => (direct_70_74 α op hld (direct_66_70 α op hld (direct_61_66 α op hld (direct_59_61 α op hld (direct_58_59 α op hld (direct_91_58 α op hld (direct_100_91 α op hld h)))))))
theorem ld_nonimp_100_75 : NotImpliesLD Law_100 Law_75 := not_implies_of_model witOp_14 witIsLD_14 witHolds_14_100 witRefutes_14_75
theorem ld_nonimp_100_76 : NotImpliesLD Law_100 Law_76 := not_implies_of_model witOp_21 witIsLD_21 witHolds_21_100 witRefutes_21_76
theorem ld_nonimp_100_77 : NotImpliesLD Law_100 Law_77 := not_implies_of_model witOp_14 witIsLD_14 witHolds_14_100 witRefutes_14_77
theorem ld_nonimp_100_78 : NotImpliesLD Law_100 Law_78 := not_implies_of_model witOp_21 witIsLD_21 witHolds_21_100 witRefutes_21_78
theorem ld_nonimp_100_79 : NotImpliesLD Law_100 Law_79 := not_implies_of_model witOp_14 witIsLD_14 witHolds_14_100 witRefutes_14_79
theorem ld_nonimp_100_80 : NotImpliesLD Law_100 Law_80 := not_implies_of_model witOp_14 witIsLD_14 witHolds_14_100 witRefutes_14_80
theorem ld_nonimp_100_81 : NotImpliesLD Law_100 Law_81 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_100 witRefutes_0_81
theorem ld_nonimp_100_82 : NotImpliesLD Law_100 Law_82 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_100 witRefutes_0_82
theorem ld_nonimp_100_83 : NotImpliesLD Law_100 Law_83 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_100 witRefutes_0_83
theorem ld_nonimp_100_84 : NotImpliesLD Law_100 Law_84 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_100 witRefutes_0_84
theorem ld_nonimp_100_85 : NotImpliesLD Law_100 Law_85 := not_implies_of_model witOp_12 witIsLD_12 witHolds_12_100 witRefutes_12_85
theorem ld_nonimp_100_86 : NotImpliesLD Law_100 Law_86 := not_implies_of_model witOp_12 witIsLD_12 witHolds_12_100 witRefutes_12_86
theorem ld_nonimp_100_87 : NotImpliesLD Law_100 Law_87 := not_implies_of_model witOp_12 witIsLD_12 witHolds_12_100 witRefutes_12_87
theorem ld_nonimp_100_88 : NotImpliesLD Law_100 Law_88 := not_implies_of_model witOp_12 witIsLD_12 witHolds_12_100 witRefutes_12_88
theorem ld_nonimp_100_89 : NotImpliesLD Law_100 Law_89 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_100 witRefutes_0_89
theorem ld_nonimp_100_90 : NotImpliesLD Law_100 Law_90 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_100 witRefutes_2_90
theorem ld_imp_100_91 : ImpliesLD Law_100 Law_91 := direct_100_91
theorem ld_nonimp_100_92 : NotImpliesLD Law_100 Law_92 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_100 witRefutes_0_92
theorem ld_nonimp_100_93 : NotImpliesLD Law_100 Law_93 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_100 witRefutes_0_93
theorem ld_nonimp_100_94 : NotImpliesLD Law_100 Law_94 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_100 witRefutes_2_94
theorem ld_nonimp_100_95 : NotImpliesLD Law_100 Law_95 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_100 witRefutes_2_95
theorem ld_nonimp_100_96 : NotImpliesLD Law_100 Law_96 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_100 witRefutes_0_96
theorem ld_nonimp_100_97 : NotImpliesLD Law_100 Law_97 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_100 witRefutes_0_97
theorem ld_nonimp_100_98 : NotImpliesLD Law_100 Law_98 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_100 witRefutes_0_98
theorem ld_imp_100_99 : ImpliesLD Law_100 Law_99 := fun α op hld h => (direct_58_99 α op hld (direct_91_58 α op hld (direct_100_91 α op hld h)))
theorem ld_nonimp_100_101 : NotImpliesLD Law_100 Law_101 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_100 witRefutes_0_101
theorem ld_nonimp_100_102 : NotImpliesLD Law_100 Law_102 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_100 witRefutes_0_102
theorem ld_nonimp_100_103 : NotImpliesLD Law_100 Law_103 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_100 witRefutes_4_103
theorem ld_nonimp_100_104 : NotImpliesLD Law_100 Law_104 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_100 witRefutes_1_104
theorem ld_nonimp_100_105 : NotImpliesLD Law_100 Law_105 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_100 witRefutes_1_105
theorem ld_nonimp_100_106 : NotImpliesLD Law_100 Law_106 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_100 witRefutes_0_106
theorem ld_nonimp_100_107 : NotImpliesLD Law_100 Law_107 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_100 witRefutes_1_107
theorem ld_nonimp_100_108 : NotImpliesLD Law_100 Law_108 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_100 witRefutes_1_108
theorem ld_nonimp_100_109 : NotImpliesLD Law_100 Law_109 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_100 witRefutes_1_109
theorem ld_nonimp_100_110 : NotImpliesLD Law_100 Law_110 := not_implies_of_model witOp_12 witIsLD_12 witHolds_12_100 witRefutes_12_110
theorem ld_nonimp_100_111 : NotImpliesLD Law_100 Law_111 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_100 witRefutes_2_111
theorem ld_nonimp_100_112 : NotImpliesLD Law_100 Law_112 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_100 witRefutes_4_112
theorem ld_nonimp_100_113 : NotImpliesLD Law_100 Law_113 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_100 witRefutes_2_113
theorem ld_nonimp_100_114 : NotImpliesLD Law_100 Law_114 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_100 witRefutes_0_114
theorem ld_nonimp_100_115 : NotImpliesLD Law_100 Law_115 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_100 witRefutes_0_115
theorem ld_nonimp_100_116 : NotImpliesLD Law_100 Law_116 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_100 witRefutes_1_116
theorem ld_nonimp_100_117 : NotImpliesLD Law_100 Law_117 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_100 witRefutes_0_117
theorem ld_nonimp_100_118 : NotImpliesLD Law_100 Law_118 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_100 witRefutes_0_118
theorem ld_nonimp_100_119 : NotImpliesLD Law_100 Law_119 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_100 witRefutes_0_119
theorem ld_nonimp_100_120 : NotImpliesLD Law_100 Law_120 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_100 witRefutes_1_120
theorem ld_nonimp_100_121 : NotImpliesLD Law_100 Law_121 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_100 witRefutes_1_121
theorem ld_nonimp_100_122 : NotImpliesLD Law_100 Law_122 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_100 witRefutes_1_122
theorem ld_nonimp_100_123 : NotImpliesLD Law_100 Law_123 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_100 witRefutes_1_123
theorem ld_nonimp_100_124 : NotImpliesLD Law_100 Law_124 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_100 witRefutes_1_124
theorem ld_nonimp_100_125 : NotImpliesLD Law_100 Law_125 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_100 witRefutes_1_125
theorem ld_nonimp_100_126 : NotImpliesLD Law_100 Law_126 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_100 witRefutes_1_126
theorem ld_nonimp_100_127 : NotImpliesLD Law_100 Law_127 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_100 witRefutes_1_127
theorem ld_nonimp_100_128 : NotImpliesLD Law_100 Law_128 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_100 witRefutes_1_128
theorem ld_nonimp_100_129 : NotImpliesLD Law_100 Law_129 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_100 witRefutes_1_129
theorem ld_nonimp_100_130 : NotImpliesLD Law_100 Law_130 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_100 witRefutes_2_130
theorem ld_nonimp_100_131 : NotImpliesLD Law_100 Law_131 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_100 witRefutes_2_131
theorem ld_nonimp_100_132 : NotImpliesLD Law_100 Law_132 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_100 witRefutes_1_132
theorem ld_nonimp_100_133 : NotImpliesLD Law_100 Law_133 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_100 witRefutes_1_133
theorem ld_nonimp_100_134 : NotImpliesLD Law_100 Law_134 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_100 witRefutes_1_134
theorem ld_nonimp_100_135 : NotImpliesLD Law_100 Law_135 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_100 witRefutes_2_135
theorem ld_nonimp_100_136 : NotImpliesLD Law_100 Law_136 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_100 witRefutes_1_136
theorem ld_nonimp_100_137 : NotImpliesLD Law_100 Law_137 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_100 witRefutes_0_137
theorem ld_nonimp_100_138 : NotImpliesLD Law_100 Law_138 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_100 witRefutes_0_138
theorem ld_nonimp_100_139 : NotImpliesLD Law_100 Law_139 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_100 witRefutes_0_139
theorem ld_nonimp_100_140 : NotImpliesLD Law_100 Law_140 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_100 witRefutes_1_140
theorem ld_nonimp_100_141 : NotImpliesLD Law_100 Law_141 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_100 witRefutes_1_141
theorem ld_nonimp_100_142 : NotImpliesLD Law_100 Law_142 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_100 witRefutes_1_142
theorem ld_nonimp_100_143 : NotImpliesLD Law_100 Law_143 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_100 witRefutes_0_143
theorem ld_nonimp_100_144 : NotImpliesLD Law_100 Law_144 := not_implies_of_model witOp_12 witIsLD_12 witHolds_12_100 witRefutes_12_144
theorem ld_nonimp_100_145 : NotImpliesLD Law_100 Law_145 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_100 witRefutes_2_145
theorem ld_nonimp_100_146 : NotImpliesLD Law_100 Law_146 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_100 witRefutes_2_146
theorem ld_nonimp_100_147 : NotImpliesLD Law_100 Law_147 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_100 witRefutes_1_147
theorem ld_nonimp_100_148 : NotImpliesLD Law_100 Law_148 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_100 witRefutes_1_148
theorem ld_nonimp_100_149 : NotImpliesLD Law_100 Law_149 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_100 witRefutes_0_149
theorem ld_nonimp_100_150 : NotImpliesLD Law_100 Law_150 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_100 witRefutes_0_150
theorem ld_nonimp_100_151 : NotImpliesLD Law_100 Law_151 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_100 witRefutes_0_151
theorem ld_imp_100_152 : ImpliesLD Law_100 Law_152 := fun α op hld h => (direct_0_152 α op hld (direct_100_0 α op hld h))
theorem ld_nonimp_100_153 : NotImpliesLD Law_100 Law_153 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_100 witRefutes_4_153
theorem ld_nonimp_100_154 : NotImpliesLD Law_100 Law_154 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_100 witRefutes_0_154
theorem ld_nonimp_100_155 : NotImpliesLD Law_100 Law_155 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_100 witRefutes_1_155
theorem ld_nonimp_100_156 : NotImpliesLD Law_100 Law_156 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_100 witRefutes_1_156
theorem ld_nonimp_100_157 : NotImpliesLD Law_100 Law_157 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_100 witRefutes_1_157
theorem ld_imp_101_0 : ImpliesLD Law_101 Law_0 := direct_101_0
theorem ld_nonimp_101_1 : NotImpliesLD Law_101 Law_1 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_101 witRefutes_2_1
theorem ld_imp_101_2 : ImpliesLD Law_101 Law_2 := direct_101_2
theorem ld_nonimp_101_3 : NotImpliesLD Law_101 Law_3 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_101 witRefutes_2_3
theorem ld_imp_101_4 : ImpliesLD Law_101 Law_4 := direct_101_4
theorem ld_imp_101_5 : ImpliesLD Law_101 Law_5 := fun α op hld h => (direct_8_5 α op hld (direct_101_8 α op hld h))
theorem ld_nonimp_101_6 : NotImpliesLD Law_101 Law_6 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_101 witRefutes_2_6
theorem ld_imp_101_7 : ImpliesLD Law_101 Law_7 := fun α op hld h => (direct_8_7 α op hld (direct_101_8 α op hld h))
theorem ld_imp_101_8 : ImpliesLD Law_101 Law_8 := direct_101_8
theorem ld_nonimp_101_9 : NotImpliesLD Law_101 Law_9 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_101 witRefutes_2_9
theorem ld_nonimp_101_10 : NotImpliesLD Law_101 Law_10 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_101 witRefutes_2_10
theorem ld_nonimp_101_11 : NotImpliesLD Law_101 Law_11 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_101 witRefutes_2_11
theorem ld_imp_101_12 : ImpliesLD Law_101 Law_12 := direct_101_12
theorem ld_nonimp_101_13 : NotImpliesLD Law_101 Law_13 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_101 witRefutes_2_13
theorem ld_imp_101_14 : ImpliesLD Law_101 Law_14 := direct_101_14
theorem ld_nonimp_101_15 : NotImpliesLD Law_101 Law_15 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_101 witRefutes_2_15
theorem ld_nonimp_101_16 : NotImpliesLD Law_101 Law_16 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_101 witRefutes_2_16
theorem ld_nonimp_101_17 : NotImpliesLD Law_101 Law_17 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_101 witRefutes_2_17
theorem ld_imp_101_18 : ImpliesLD Law_101 Law_18 := direct_101_18
theorem ld_imp_101_19 : ImpliesLD Law_101 Law_19 := direct_101_19
theorem ld_imp_101_20 : ImpliesLD Law_101 Law_20 := direct_101_20
theorem ld_imp_101_21 : ImpliesLD Law_101 Law_21 := direct_101_21
theorem ld_imp_101_22 : ImpliesLD Law_101 Law_22 := direct_101_22
theorem ld_nonimp_101_23 : NotImpliesLD Law_101 Law_23 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_101 witRefutes_2_23
theorem ld_nonimp_101_24 : NotImpliesLD Law_101 Law_24 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_101 witRefutes_2_24
theorem ld_imp_101_25 : ImpliesLD Law_101 Law_25 := fun α op hld h => (direct_8_25 α op hld (direct_101_8 α op hld h))
theorem ld_imp_101_26 : ImpliesLD Law_101 Law_26 := fun α op hld h => (direct_8_26 α op hld (direct_101_8 α op hld h))
theorem ld_imp_101_27 : ImpliesLD Law_101 Law_27 := fun α op hld h => (direct_8_27 α op hld (direct_101_8 α op hld h))
theorem ld_imp_101_28 : ImpliesLD Law_101 Law_28 := fun α op hld h => (direct_8_28 α op hld (direct_101_8 α op hld h))
theorem ld_imp_101_29 : ImpliesLD Law_101 Law_29 := fun α op hld h => (direct_8_29 α op hld (direct_101_8 α op hld h))
theorem ld_imp_101_30 : ImpliesLD Law_101 Law_30 := fun α op hld h => (direct_8_30 α op hld (direct_101_8 α op hld h))
theorem ld_imp_101_31 : ImpliesLD Law_101 Law_31 := fun α op hld h => (direct_8_31 α op hld (direct_101_8 α op hld h))
theorem ld_imp_101_32 : ImpliesLD Law_101 Law_32 := fun α op hld h => (direct_8_32 α op hld (direct_101_8 α op hld h))
theorem ld_imp_101_33 : ImpliesLD Law_101 Law_33 := fun α op hld h => (direct_8_33 α op hld (direct_101_8 α op hld h))
theorem ld_imp_101_34 : ImpliesLD Law_101 Law_34 := fun α op hld h => (direct_8_34 α op hld (direct_101_8 α op hld h))
theorem ld_imp_101_35 : ImpliesLD Law_101 Law_35 := fun α op hld h => (direct_8_35 α op hld (direct_101_8 α op hld h))
theorem ld_imp_101_36 : ImpliesLD Law_101 Law_36 := fun α op hld h => (direct_8_36 α op hld (direct_101_8 α op hld h))
theorem ld_imp_101_37 : ImpliesLD Law_101 Law_37 := fun α op hld h => (direct_8_37 α op hld (direct_101_8 α op hld h))
theorem ld_imp_101_38 : ImpliesLD Law_101 Law_38 := fun α op hld h => (direct_8_38 α op hld (direct_101_8 α op hld h))
theorem ld_imp_101_39 : ImpliesLD Law_101 Law_39 := fun α op hld h => (direct_8_39 α op hld (direct_101_8 α op hld h))
theorem ld_imp_101_40 : ImpliesLD Law_101 Law_40 := fun α op hld h => (direct_8_40 α op hld (direct_101_8 α op hld h))
theorem ld_imp_101_41 : ImpliesLD Law_101 Law_41 := fun α op hld h => (direct_8_41 α op hld (direct_101_8 α op hld h))
theorem ld_imp_101_42 : ImpliesLD Law_101 Law_42 := fun α op hld h => (direct_8_42 α op hld (direct_101_8 α op hld h))
theorem ld_imp_101_43 : ImpliesLD Law_101 Law_43 := fun α op hld h => (direct_8_43 α op hld (direct_101_8 α op hld h))
theorem ld_imp_101_44 : ImpliesLD Law_101 Law_44 := fun α op hld h => (direct_8_44 α op hld (direct_101_8 α op hld h))
theorem ld_imp_101_45 : ImpliesLD Law_101 Law_45 := fun α op hld h => (direct_8_45 α op hld (direct_101_8 α op hld h))
theorem ld_imp_101_46 : ImpliesLD Law_101 Law_46 := fun α op hld h => (direct_8_46 α op hld (direct_101_8 α op hld h))
theorem ld_imp_101_47 : ImpliesLD Law_101 Law_47 := fun α op hld h => (direct_8_47 α op hld (direct_101_8 α op hld h))
theorem ld_imp_101_48 : ImpliesLD Law_101 Law_48 := fun α op hld h => (direct_8_48 α op hld (direct_101_8 α op hld h))
theorem ld_imp_101_49 : ImpliesLD Law_101 Law_49 := fun α op hld h => (direct_8_49 α op hld (direct_101_8 α op hld h))
theorem ld_imp_101_50 : ImpliesLD Law_101 Law_50 := fun α op hld h => (direct_8_50 α op hld (direct_101_8 α op hld h))
theorem ld_imp_101_51 : ImpliesLD Law_101 Law_51 := fun α op hld h => (direct_8_51 α op hld (direct_101_8 α op hld h))
theorem ld_imp_101_52 : ImpliesLD Law_101 Law_52 := fun α op hld h => (direct_8_52 α op hld (direct_101_8 α op hld h))
theorem ld_imp_101_53 : ImpliesLD Law_101 Law_53 := fun α op hld h => (direct_8_53 α op hld (direct_101_8 α op hld h))
theorem ld_imp_101_54 : ImpliesLD Law_101 Law_54 := fun α op hld h => (direct_2_54 α op hld (direct_101_2 α op hld h))
theorem ld_imp_101_55 : ImpliesLD Law_101 Law_55 := fun α op hld h => (direct_2_55 α op hld (direct_101_2 α op hld h))
theorem ld_imp_101_56 : ImpliesLD Law_101 Law_56 := fun α op hld h => (direct_2_56 α op hld (direct_101_2 α op hld h))
theorem ld_imp_101_57 : ImpliesLD Law_101 Law_57 := fun α op hld h => (direct_2_57 α op hld (direct_101_2 α op hld h))
theorem ld_imp_101_58 : ImpliesLD Law_101 Law_58 := fun α op hld h => (direct_2_58 α op hld (direct_101_2 α op hld h))
theorem ld_imp_101_59 : ImpliesLD Law_101 Law_59 := fun α op hld h => (direct_2_59 α op hld (direct_101_2 α op hld h))
theorem ld_imp_101_60 : ImpliesLD Law_101 Law_60 := fun α op hld h => (direct_2_60 α op hld (direct_101_2 α op hld h))
theorem ld_imp_101_61 : ImpliesLD Law_101 Law_61 := fun α op hld h => (direct_2_61 α op hld (direct_101_2 α op hld h))
theorem ld_imp_101_62 : ImpliesLD Law_101 Law_62 := fun α op hld h => (direct_2_62 α op hld (direct_101_2 α op hld h))
theorem ld_imp_101_63 : ImpliesLD Law_101 Law_63 := fun α op hld h => (direct_2_63 α op hld (direct_101_2 α op hld h))
theorem ld_imp_101_64 : ImpliesLD Law_101 Law_64 := fun α op hld h => (direct_2_64 α op hld (direct_101_2 α op hld h))
theorem ld_imp_101_65 : ImpliesLD Law_101 Law_65 := fun α op hld h => (direct_2_65 α op hld (direct_101_2 α op hld h))
theorem ld_imp_101_66 : ImpliesLD Law_101 Law_66 := fun α op hld h => (direct_2_66 α op hld (direct_101_2 α op hld h))
theorem ld_imp_101_67 : ImpliesLD Law_101 Law_67 := fun α op hld h => (direct_2_67 α op hld (direct_101_2 α op hld h))
theorem ld_imp_101_68 : ImpliesLD Law_101 Law_68 := fun α op hld h => (direct_2_68 α op hld (direct_101_2 α op hld h))
theorem ld_imp_101_69 : ImpliesLD Law_101 Law_69 := fun α op hld h => (direct_2_69 α op hld (direct_101_2 α op hld h))
theorem ld_imp_101_70 : ImpliesLD Law_101 Law_70 := fun α op hld h => (direct_2_70 α op hld (direct_101_2 α op hld h))
theorem ld_imp_101_71 : ImpliesLD Law_101 Law_71 := fun α op hld h => (direct_2_71 α op hld (direct_101_2 α op hld h))
theorem ld_imp_101_72 : ImpliesLD Law_101 Law_72 := fun α op hld h => (direct_2_72 α op hld (direct_101_2 α op hld h))
theorem ld_imp_101_73 : ImpliesLD Law_101 Law_73 := fun α op hld h => (direct_2_73 α op hld (direct_101_2 α op hld h))
theorem ld_imp_101_74 : ImpliesLD Law_101 Law_74 := fun α op hld h => (direct_2_74 α op hld (direct_101_2 α op hld h))
theorem ld_imp_101_75 : ImpliesLD Law_101 Law_75 := fun α op hld h => (direct_8_75 α op hld (direct_101_8 α op hld h))
theorem ld_imp_101_76 : ImpliesLD Law_101 Law_76 := fun α op hld h => (direct_8_76 α op hld (direct_101_8 α op hld h))
theorem ld_imp_101_77 : ImpliesLD Law_101 Law_77 := fun α op hld h => (direct_8_77 α op hld (direct_101_8 α op hld h))
theorem ld_imp_101_78 : ImpliesLD Law_101 Law_78 := fun α op hld h => (direct_76_78 α op hld (direct_8_76 α op hld (direct_101_8 α op hld h)))
theorem ld_imp_101_79 : ImpliesLD Law_101 Law_79 := fun α op hld h => (direct_8_79 α op hld (direct_101_8 α op hld h))
theorem ld_imp_101_80 : ImpliesLD Law_101 Law_80 := fun α op hld h => (direct_8_80 α op hld (direct_101_8 α op hld h))
theorem ld_imp_101_81 : ImpliesLD Law_101 Law_81 := fun α op hld h => (direct_2_81 α op hld (direct_101_2 α op hld h))
theorem ld_nonimp_101_82 : NotImpliesLD Law_101 Law_82 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_101 witRefutes_2_82
theorem ld_nonimp_101_83 : NotImpliesLD Law_101 Law_83 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_101 witRefutes_2_83
theorem ld_nonimp_101_84 : NotImpliesLD Law_101 Law_84 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_101 witRefutes_2_84
theorem ld_imp_101_85 : ImpliesLD Law_101 Law_85 := fun α op hld h => (direct_8_85 α op hld (direct_101_8 α op hld h))
theorem ld_imp_101_86 : ImpliesLD Law_101 Law_86 := fun α op hld h => (direct_8_86 α op hld (direct_101_8 α op hld h))
theorem ld_imp_101_87 : ImpliesLD Law_101 Law_87 := fun α op hld h => (direct_8_87 α op hld (direct_101_8 α op hld h))
theorem ld_imp_101_88 : ImpliesLD Law_101 Law_88 := fun α op hld h => (direct_8_88 α op hld (direct_101_8 α op hld h))
theorem ld_imp_101_89 : ImpliesLD Law_101 Law_89 := fun α op hld h => (direct_8_89 α op hld (direct_101_8 α op hld h))
theorem ld_nonimp_101_90 : NotImpliesLD Law_101 Law_90 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_101 witRefutes_2_90
theorem ld_imp_101_91 : ImpliesLD Law_101 Law_91 := fun α op hld h => (direct_2_91 α op hld (direct_101_2 α op hld h))
theorem ld_nonimp_101_92 : NotImpliesLD Law_101 Law_92 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_101 witRefutes_2_92
theorem ld_imp_101_93 : ImpliesLD Law_101 Law_93 := fun α op hld h => (direct_8_93 α op hld (direct_101_8 α op hld h))
theorem ld_nonimp_101_94 : NotImpliesLD Law_101 Law_94 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_101 witRefutes_2_94
theorem ld_nonimp_101_95 : NotImpliesLD Law_101 Law_95 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_101 witRefutes_2_95
theorem ld_imp_101_96 : ImpliesLD Law_101 Law_96 := direct_101_96
theorem ld_nonimp_101_97 : NotImpliesLD Law_101 Law_97 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_101 witRefutes_2_97
theorem ld_imp_101_98 : ImpliesLD Law_101 Law_98 := fun α op hld h => (direct_2_98 α op hld (direct_101_2 α op hld h))
theorem ld_imp_101_99 : ImpliesLD Law_101 Law_99 := fun α op hld h => (direct_2_99 α op hld (direct_101_2 α op hld h))
theorem ld_imp_101_100 : ImpliesLD Law_101 Law_100 := fun α op hld h => (direct_2_100 α op hld (direct_101_2 α op hld h))
theorem ld_nonimp_101_102 : NotImpliesLD Law_101 Law_102 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_101 witRefutes_2_102
theorem ld_imp_101_103 : ImpliesLD Law_101 Law_103 := fun α op hld h => (direct_8_103 α op hld (direct_101_8 α op hld h))
theorem ld_imp_101_104 : ImpliesLD Law_101 Law_104 := fun α op hld h => (direct_8_104 α op hld (direct_101_8 α op hld h))
theorem ld_nonimp_101_105 : NotImpliesLD Law_101 Law_105 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_101 witRefutes_2_105
theorem ld_nonimp_101_106 : NotImpliesLD Law_101 Law_106 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_101 witRefutes_2_106
theorem ld_nonimp_101_107 : NotImpliesLD Law_101 Law_107 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_101 witRefutes_2_107
theorem ld_imp_101_108 : ImpliesLD Law_101 Law_108 := fun α op hld h => (direct_8_108 α op hld (direct_101_8 α op hld h))
theorem ld_nonimp_101_109 : NotImpliesLD Law_101 Law_109 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_101 witRefutes_2_109
theorem ld_imp_101_110 : ImpliesLD Law_101 Law_110 := fun α op hld h => (direct_8_110 α op hld (direct_101_8 α op hld h))
theorem ld_nonimp_101_111 : NotImpliesLD Law_101 Law_111 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_101 witRefutes_2_111
theorem ld_imp_101_112 : ImpliesLD Law_101 Law_112 := fun α op hld h => (direct_8_112 α op hld (direct_101_8 α op hld h))
theorem ld_nonimp_101_113 : NotImpliesLD Law_101 Law_113 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_101 witRefutes_2_113
theorem ld_imp_101_114 : ImpliesLD Law_101 Law_114 := direct_101_114
theorem ld_nonimp_101_115 : NotImpliesLD Law_101 Law_115 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_101 witRefutes_2_115
theorem ld_nonimp_101_116 : NotImpliesLD Law_101 Law_116 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_101 witRefutes_2_116
theorem ld_imp_101_117 : ImpliesLD Law_101 Law_117 := fun α op hld h => (direct_8_117 α op hld (direct_101_8 α op hld h))
theorem ld_nonimp_101_118 : NotImpliesLD Law_101 Law_118 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_101 witRefutes_2_118
theorem ld_nonimp_101_119 : NotImpliesLD Law_101 Law_119 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_101 witRefutes_2_119
theorem ld_imp_101_120 : ImpliesLD Law_101 Law_120 := fun α op hld h => (direct_8_120 α op hld (direct_101_8 α op hld h))
theorem ld_nonimp_101_121 : NotImpliesLD Law_101 Law_121 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_101 witRefutes_2_121
theorem ld_nonimp_101_122 : NotImpliesLD Law_101 Law_122 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_101 witRefutes_2_122
theorem ld_imp_101_123 : ImpliesLD Law_101 Law_123 := fun α op hld h => (direct_8_123 α op hld (direct_101_8 α op hld h))
theorem ld_nonimp_101_124 : NotImpliesLD Law_101 Law_124 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_101 witRefutes_2_124
theorem ld_nonimp_101_125 : NotImpliesLD Law_101 Law_125 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_101 witRefutes_2_125
theorem ld_imp_101_126 : ImpliesLD Law_101 Law_126 := fun α op hld h => (direct_8_126 α op hld (direct_101_8 α op hld h))
theorem ld_nonimp_101_127 : NotImpliesLD Law_101 Law_127 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_101 witRefutes_2_127
theorem ld_nonimp_101_128 : NotImpliesLD Law_101 Law_128 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_101 witRefutes_2_128
theorem ld_imp_101_129 : ImpliesLD Law_101 Law_129 := fun α op hld h => (direct_8_129 α op hld (direct_101_8 α op hld h))
theorem ld_nonimp_101_130 : NotImpliesLD Law_101 Law_130 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_101 witRefutes_2_130
theorem ld_nonimp_101_131 : NotImpliesLD Law_101 Law_131 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_101 witRefutes_2_131
theorem ld_imp_101_132 : ImpliesLD Law_101 Law_132 := fun α op hld h => (direct_8_132 α op hld (direct_101_8 α op hld h))
theorem ld_nonimp_101_133 : NotImpliesLD Law_101 Law_133 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_101 witRefutes_2_133
theorem ld_nonimp_101_134 : NotImpliesLD Law_101 Law_134 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_101 witRefutes_2_134
theorem ld_nonimp_101_135 : NotImpliesLD Law_101 Law_135 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_101 witRefutes_2_135
theorem ld_nonimp_101_136 : NotImpliesLD Law_101 Law_136 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_101 witRefutes_2_136
theorem ld_nonimp_101_137 : NotImpliesLD Law_101 Law_137 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_101 witRefutes_2_137
theorem ld_nonimp_101_138 : NotImpliesLD Law_101 Law_138 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_101 witRefutes_2_138
theorem ld_imp_101_139 : ImpliesLD Law_101 Law_139 := fun α op hld h => (direct_8_139 α op hld (direct_101_8 α op hld h))
theorem ld_imp_101_140 : ImpliesLD Law_101 Law_140 := fun α op hld h => (direct_8_140 α op hld (direct_101_8 α op hld h))
theorem ld_imp_101_141 : ImpliesLD Law_101 Law_141 := fun α op hld h => (direct_8_141 α op hld (direct_101_8 α op hld h))
theorem ld_imp_101_142 : ImpliesLD Law_101 Law_142 := fun α op hld h => (direct_8_142 α op hld (direct_101_8 α op hld h))
theorem ld_nonimp_101_143 : NotImpliesLD Law_101 Law_143 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_101 witRefutes_2_143
theorem ld_imp_101_144 : ImpliesLD Law_101 Law_144 := fun α op hld h => (direct_8_144 α op hld (direct_101_8 α op hld h))
theorem ld_nonimp_101_145 : NotImpliesLD Law_101 Law_145 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_101 witRefutes_2_145
theorem ld_nonimp_101_146 : NotImpliesLD Law_101 Law_146 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_101 witRefutes_2_146
theorem ld_imp_101_147 : ImpliesLD Law_101 Law_147 := fun α op hld h => (direct_8_147 α op hld (direct_101_8 α op hld h))
theorem ld_imp_101_148 : ImpliesLD Law_101 Law_148 := fun α op hld h => (direct_8_148 α op hld (direct_101_8 α op hld h))
theorem ld_imp_101_149 : ImpliesLD Law_101 Law_149 := fun α op hld h => (direct_8_149 α op hld (direct_101_8 α op hld h))
theorem ld_nonimp_101_150 : NotImpliesLD Law_101 Law_150 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_101 witRefutes_2_150
theorem ld_nonimp_101_151 : NotImpliesLD Law_101 Law_151 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_101 witRefutes_2_151
theorem ld_imp_101_152 : ImpliesLD Law_101 Law_152 := fun α op hld h => (direct_0_152 α op hld (direct_101_0 α op hld h))
theorem ld_imp_101_153 : ImpliesLD Law_101 Law_153 := fun α op hld h => (direct_8_153 α op hld (direct_101_8 α op hld h))
theorem ld_nonimp_101_154 : NotImpliesLD Law_101 Law_154 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_101 witRefutes_2_154
theorem ld_imp_101_155 : ImpliesLD Law_101 Law_155 := fun α op hld h => (direct_8_155 α op hld (direct_101_8 α op hld h))
theorem ld_imp_101_156 : ImpliesLD Law_101 Law_156 := fun α op hld h => (direct_8_156 α op hld (direct_101_8 α op hld h))
theorem ld_nonimp_101_157 : NotImpliesLD Law_101 Law_157 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_101 witRefutes_2_157

end SimplexLaver.LDAtlas
