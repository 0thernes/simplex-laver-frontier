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
# LD-ETP Pairwise Resolution Shard 17 (Source Laws `102 .. 107`)
-/

@[expose] public section
namespace SimplexLaver.LDAtlas

theorem ld_imp_102_0 : ImpliesLD Law_102 Law_0 := direct_102_0
theorem ld_nonimp_102_1 : NotImpliesLD Law_102 Law_1 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_102 witRefutes_4_1
theorem ld_nonimp_102_2 : NotImpliesLD Law_102 Law_2 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_102 witRefutes_5_2
theorem ld_imp_102_3 : ImpliesLD Law_102 Law_3 := direct_102_3
theorem ld_nonimp_102_4 : NotImpliesLD Law_102 Law_4 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_102 witRefutes_5_4
theorem ld_nonimp_102_5 : NotImpliesLD Law_102 Law_5 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_102 witRefutes_5_5
theorem ld_nonimp_102_6 : NotImpliesLD Law_102 Law_6 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_102 witRefutes_4_6
theorem ld_imp_102_7 : ImpliesLD Law_102 Law_7 := fun α op hld h => (direct_11_7 α op hld (direct_102_11 α op hld h))
theorem ld_nonimp_102_8 : NotImpliesLD Law_102 Law_8 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_102 witRefutes_4_8
theorem ld_nonimp_102_9 : NotImpliesLD Law_102 Law_9 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_102 witRefutes_5_9
theorem ld_nonimp_102_10 : NotImpliesLD Law_102 Law_10 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_102 witRefutes_4_10
theorem ld_imp_102_11 : ImpliesLD Law_102 Law_11 := direct_102_11
theorem ld_nonimp_102_12 : NotImpliesLD Law_102 Law_12 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_102 witRefutes_4_12
theorem ld_imp_102_13 : ImpliesLD Law_102 Law_13 := direct_102_13
theorem ld_nonimp_102_14 : NotImpliesLD Law_102 Law_14 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_102 witRefutes_5_14
theorem ld_nonimp_102_15 : NotImpliesLD Law_102 Law_15 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_102 witRefutes_5_15
theorem ld_imp_102_16 : ImpliesLD Law_102 Law_16 := fun α op hld h => (direct_3_16 α op hld (direct_102_3 α op hld h))
theorem ld_imp_102_17 : ImpliesLD Law_102 Law_17 := fun α op hld h => (direct_3_17 α op hld (direct_102_3 α op hld h))
theorem ld_nonimp_102_18 : NotImpliesLD Law_102 Law_18 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_102 witRefutes_5_18
theorem ld_imp_102_19 : ImpliesLD Law_102 Law_19 := direct_102_19
theorem ld_imp_102_20 : ImpliesLD Law_102 Law_20 := fun α op hld h => (direct_3_20 α op hld (direct_102_3 α op hld h))
theorem ld_nonimp_102_21 : NotImpliesLD Law_102 Law_21 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_102 witRefutes_5_21
theorem ld_imp_102_22 : ImpliesLD Law_102 Law_22 := direct_102_22
theorem ld_imp_102_23 : ImpliesLD Law_102 Law_23 := direct_102_23
theorem ld_imp_102_24 : ImpliesLD Law_102 Law_24 := fun α op hld h => (direct_3_24 α op hld (direct_102_3 α op hld h))
theorem ld_nonimp_102_25 : NotImpliesLD Law_102 Law_25 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_102 witRefutes_5_25
theorem ld_nonimp_102_26 : NotImpliesLD Law_102 Law_26 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_102 witRefutes_5_26
theorem ld_imp_102_27 : ImpliesLD Law_102 Law_27 := fun α op hld h => (direct_3_27 α op hld (direct_102_3 α op hld h))
theorem ld_nonimp_102_28 : NotImpliesLD Law_102 Law_28 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_102 witRefutes_5_28
theorem ld_imp_102_29 : ImpliesLD Law_102 Law_29 := fun α op hld h => (direct_3_29 α op hld (direct_102_3 α op hld h))
theorem ld_nonimp_102_30 : NotImpliesLD Law_102 Law_30 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_102 witRefutes_5_30
theorem ld_imp_102_31 : ImpliesLD Law_102 Law_31 := fun α op hld h => (direct_3_31 α op hld (direct_102_3 α op hld h))
theorem ld_nonimp_102_32 : NotImpliesLD Law_102 Law_32 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_102 witRefutes_5_32
theorem ld_imp_102_33 : ImpliesLD Law_102 Law_33 := fun α op hld h => (direct_3_33 α op hld (direct_102_3 α op hld h))
theorem ld_nonimp_102_34 : NotImpliesLD Law_102 Law_34 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_102 witRefutes_5_34
theorem ld_imp_102_35 : ImpliesLD Law_102 Law_35 := fun α op hld h => (direct_3_35 α op hld (direct_102_3 α op hld h))
theorem ld_nonimp_102_36 : NotImpliesLD Law_102 Law_36 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_102 witRefutes_5_36
theorem ld_imp_102_37 : ImpliesLD Law_102 Law_37 := fun α op hld h => (direct_3_37 α op hld (direct_102_3 α op hld h))
theorem ld_nonimp_102_38 : NotImpliesLD Law_102 Law_38 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_102 witRefutes_5_38
theorem ld_imp_102_39 : ImpliesLD Law_102 Law_39 := fun α op hld h => (direct_3_39 α op hld (direct_102_3 α op hld h))
theorem ld_nonimp_102_40 : NotImpliesLD Law_102 Law_40 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_102 witRefutes_5_40
theorem ld_imp_102_41 : ImpliesLD Law_102 Law_41 := fun α op hld h => (direct_3_41 α op hld (direct_102_3 α op hld h))
theorem ld_imp_102_42 : ImpliesLD Law_102 Law_42 := fun α op hld h => (direct_3_42 α op hld (direct_102_3 α op hld h))
theorem ld_nonimp_102_43 : NotImpliesLD Law_102 Law_43 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_102 witRefutes_5_43
theorem ld_imp_102_44 : ImpliesLD Law_102 Law_44 := fun α op hld h => (direct_3_44 α op hld (direct_102_3 α op hld h))
theorem ld_nonimp_102_45 : NotImpliesLD Law_102 Law_45 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_102 witRefutes_5_45
theorem ld_imp_102_46 : ImpliesLD Law_102 Law_46 := fun α op hld h => (direct_3_46 α op hld (direct_102_3 α op hld h))
theorem ld_nonimp_102_47 : NotImpliesLD Law_102 Law_47 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_102 witRefutes_5_47
theorem ld_imp_102_48 : ImpliesLD Law_102 Law_48 := fun α op hld h => (direct_3_48 α op hld (direct_102_3 α op hld h))
theorem ld_nonimp_102_49 : NotImpliesLD Law_102 Law_49 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_102 witRefutes_5_49
theorem ld_imp_102_50 : ImpliesLD Law_102 Law_50 := fun α op hld h => (direct_3_50 α op hld (direct_102_3 α op hld h))
theorem ld_nonimp_102_51 : NotImpliesLD Law_102 Law_51 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_102 witRefutes_5_51
theorem ld_imp_102_52 : ImpliesLD Law_102 Law_52 := fun α op hld h => (direct_3_52 α op hld (direct_102_3 α op hld h))
theorem ld_imp_102_53 : ImpliesLD Law_102 Law_53 := fun α op hld h => (direct_3_53 α op hld (direct_102_3 α op hld h))
theorem ld_imp_102_54 : ImpliesLD Law_102 Law_54 := fun α op hld h => (direct_3_54 α op hld (direct_102_3 α op hld h))
theorem ld_nonimp_102_55 : NotImpliesLD Law_102 Law_55 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_102 witRefutes_5_55
theorem ld_imp_102_56 : ImpliesLD Law_102 Law_56 := fun α op hld h => (direct_3_56 α op hld (direct_102_3 α op hld h))
theorem ld_nonimp_102_57 : NotImpliesLD Law_102 Law_57 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_102 witRefutes_5_57
theorem ld_nonimp_102_58 : NotImpliesLD Law_102 Law_58 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_102 witRefutes_5_58
theorem ld_imp_102_59 : ImpliesLD Law_102 Law_59 := fun α op hld h => (direct_3_59 α op hld (direct_102_3 α op hld h))
theorem ld_nonimp_102_60 : NotImpliesLD Law_102 Law_60 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_102 witRefutes_5_60
theorem ld_imp_102_61 : ImpliesLD Law_102 Law_61 := fun α op hld h => (direct_3_61 α op hld (direct_102_3 α op hld h))
theorem ld_nonimp_102_62 : NotImpliesLD Law_102 Law_62 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_102 witRefutes_5_62
theorem ld_nonimp_102_63 : NotImpliesLD Law_102 Law_63 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_102 witRefutes_5_63
theorem ld_imp_102_64 : ImpliesLD Law_102 Law_64 := fun α op hld h => (direct_3_64 α op hld (direct_102_3 α op hld h))
theorem ld_nonimp_102_65 : NotImpliesLD Law_102 Law_65 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_102 witRefutes_5_65
theorem ld_imp_102_66 : ImpliesLD Law_102 Law_66 := fun α op hld h => (direct_3_66 α op hld (direct_102_3 α op hld h))
theorem ld_nonimp_102_67 : NotImpliesLD Law_102 Law_67 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_102 witRefutes_5_67
theorem ld_imp_102_68 : ImpliesLD Law_102 Law_68 := fun α op hld h => (direct_3_68 α op hld (direct_102_3 α op hld h))
theorem ld_nonimp_102_69 : NotImpliesLD Law_102 Law_69 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_102 witRefutes_5_69
theorem ld_imp_102_70 : ImpliesLD Law_102 Law_70 := fun α op hld h => (direct_3_70 α op hld (direct_102_3 α op hld h))
theorem ld_nonimp_102_71 : NotImpliesLD Law_102 Law_71 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_102 witRefutes_5_71
theorem ld_imp_102_72 : ImpliesLD Law_102 Law_72 := fun α op hld h => (direct_3_72 α op hld (direct_102_3 α op hld h))
theorem ld_nonimp_102_73 : NotImpliesLD Law_102 Law_73 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_102 witRefutes_5_73
theorem ld_imp_102_74 : ImpliesLD Law_102 Law_74 := fun α op hld h => (direct_3_74 α op hld (direct_102_3 α op hld h))
theorem ld_imp_102_75 : ImpliesLD Law_102 Law_75 := fun α op hld h => (direct_11_75 α op hld (direct_102_11 α op hld h))
theorem ld_imp_102_76 : ImpliesLD Law_102 Law_76 := fun α op hld h => (direct_11_76 α op hld (direct_102_11 α op hld h))
theorem ld_imp_102_77 : ImpliesLD Law_102 Law_77 := fun α op hld h => (direct_11_77 α op hld (direct_102_11 α op hld h))
theorem ld_imp_102_78 : ImpliesLD Law_102 Law_78 := fun α op hld h => (direct_11_78 α op hld (direct_102_11 α op hld h))
theorem ld_imp_102_79 : ImpliesLD Law_102 Law_79 := fun α op hld h => (direct_11_79 α op hld (direct_102_11 α op hld h))
theorem ld_imp_102_80 : ImpliesLD Law_102 Law_80 := fun α op hld h => (direct_11_80 α op hld (direct_102_11 α op hld h))
theorem ld_nonimp_102_81 : NotImpliesLD Law_102 Law_81 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_102 witRefutes_5_81
theorem ld_nonimp_102_82 : NotImpliesLD Law_102 Law_82 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_102 witRefutes_5_82
theorem ld_imp_102_83 : ImpliesLD Law_102 Law_83 := fun α op hld h => (direct_3_83 α op hld (direct_102_3 α op hld h))
theorem ld_nonimp_102_84 : NotImpliesLD Law_102 Law_84 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_102 witRefutes_5_84
theorem ld_nonimp_102_85 : NotImpliesLD Law_102 Law_85 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_102 witRefutes_5_85
theorem ld_imp_102_86 : ImpliesLD Law_102 Law_86 := fun α op hld h => (direct_3_86 α op hld (direct_102_3 α op hld h))
theorem ld_nonimp_102_87 : NotImpliesLD Law_102 Law_87 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_102 witRefutes_5_87
theorem ld_imp_102_88 : ImpliesLD Law_102 Law_88 := fun α op hld h => (direct_3_88 α op hld (direct_102_3 α op hld h))
theorem ld_nonimp_102_89 : NotImpliesLD Law_102 Law_89 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_102 witRefutes_4_89
theorem ld_nonimp_102_90 : NotImpliesLD Law_102 Law_90 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_102 witRefutes_4_90
theorem ld_nonimp_102_91 : NotImpliesLD Law_102 Law_91 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_102 witRefutes_5_91
theorem ld_imp_102_92 : ImpliesLD Law_102 Law_92 := direct_102_92
theorem ld_nonimp_102_93 : NotImpliesLD Law_102 Law_93 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_102 witRefutes_4_93
theorem ld_nonimp_102_94 : NotImpliesLD Law_102 Law_94 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_102 witRefutes_4_94
theorem ld_nonimp_102_95 : NotImpliesLD Law_102 Law_95 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_102 witRefutes_4_95
theorem ld_nonimp_102_96 : NotImpliesLD Law_102 Law_96 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_102 witRefutes_4_96
theorem ld_imp_102_97 : ImpliesLD Law_102 Law_97 := direct_102_97
theorem ld_imp_102_98 : ImpliesLD Law_102 Law_98 := fun α op hld h => (direct_3_98 α op hld (direct_102_3 α op hld h))
theorem ld_nonimp_102_99 : NotImpliesLD Law_102 Law_99 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_102 witRefutes_5_99
theorem ld_nonimp_102_100 : NotImpliesLD Law_102 Law_100 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_102 witRefutes_5_100
theorem ld_nonimp_102_101 : NotImpliesLD Law_102 Law_101 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_102 witRefutes_4_101
theorem ld_nonimp_102_103 : NotImpliesLD Law_102 Law_103 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_102 witRefutes_4_103
theorem ld_nonimp_102_104 : NotImpliesLD Law_102 Law_104 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_102 witRefutes_4_104
theorem ld_imp_102_105 : ImpliesLD Law_102 Law_105 := fun α op hld h => (direct_11_105 α op hld (direct_102_11 α op hld h))
theorem ld_nonimp_102_106 : NotImpliesLD Law_102 Law_106 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_102 witRefutes_4_106
theorem ld_imp_102_107 : ImpliesLD Law_102 Law_107 := fun α op hld h => (direct_11_107 α op hld (direct_102_11 α op hld h))
theorem ld_nonimp_102_108 : NotImpliesLD Law_102 Law_108 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_102 witRefutes_4_108
theorem ld_nonimp_102_109 : NotImpliesLD Law_102 Law_109 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_102 witRefutes_5_109
theorem ld_nonimp_102_110 : NotImpliesLD Law_102 Law_110 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_102 witRefutes_5_110
theorem ld_imp_102_111 : ImpliesLD Law_102 Law_111 := fun α op hld h => (direct_11_111 α op hld (direct_102_11 α op hld h))
theorem ld_nonimp_102_112 : NotImpliesLD Law_102 Law_112 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_102 witRefutes_4_112
theorem ld_nonimp_102_113 : NotImpliesLD Law_102 Law_113 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_102 witRefutes_5_113
theorem ld_nonimp_102_114 : NotImpliesLD Law_102 Law_114 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_102 witRefutes_4_114
theorem ld_nonimp_102_115 : NotImpliesLD Law_102 Law_115 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_102 witRefutes_4_115
theorem ld_nonimp_102_116 : NotImpliesLD Law_102 Law_116 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_102 witRefutes_5_116
theorem ld_nonimp_102_117 : NotImpliesLD Law_102 Law_117 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_102 witRefutes_4_117
theorem ld_nonimp_102_118 : NotImpliesLD Law_102 Law_118 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_102 witRefutes_4_118
theorem ld_imp_102_119 : ImpliesLD Law_102 Law_119 := direct_102_119
theorem ld_imp_102_120 : ImpliesLD Law_102 Law_120 := fun α op hld h => (direct_11_120 α op hld (direct_102_11 α op hld h))
theorem ld_imp_102_121 : ImpliesLD Law_102 Law_121 := fun α op hld h => (direct_11_121 α op hld (direct_102_11 α op hld h))
theorem ld_nonimp_102_122 : NotImpliesLD Law_102 Law_122 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_102 witRefutes_5_122
theorem ld_nonimp_102_123 : NotImpliesLD Law_102 Law_123 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_102 witRefutes_5_123
theorem ld_imp_102_124 : ImpliesLD Law_102 Law_124 := fun α op hld h => (direct_11_124 α op hld (direct_102_11 α op hld h))
theorem ld_nonimp_102_125 : NotImpliesLD Law_102 Law_125 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_102 witRefutes_5_125
theorem ld_nonimp_102_126 : NotImpliesLD Law_102 Law_126 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_102 witRefutes_5_126
theorem ld_nonimp_102_127 : NotImpliesLD Law_102 Law_127 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_102 witRefutes_5_127
theorem ld_nonimp_102_128 : NotImpliesLD Law_102 Law_128 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_102 witRefutes_5_128
theorem ld_nonimp_102_129 : NotImpliesLD Law_102 Law_129 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_102 witRefutes_4_129
theorem ld_imp_102_130 : ImpliesLD Law_102 Law_130 := fun α op hld h => (direct_11_130 α op hld (direct_102_11 α op hld h))
theorem ld_imp_102_131 : ImpliesLD Law_102 Law_131 := fun α op hld h => (direct_11_131 α op hld (direct_102_11 α op hld h))
theorem ld_imp_102_132 : ImpliesLD Law_102 Law_132 := fun α op hld h => (direct_11_132 α op hld (direct_102_11 α op hld h))
theorem ld_imp_102_133 : ImpliesLD Law_102 Law_133 := fun α op hld h => (direct_3_133 α op hld (direct_102_3 α op hld h))
theorem ld_imp_102_134 : ImpliesLD Law_102 Law_134 := fun α op hld h => (direct_3_134 α op hld (direct_102_3 α op hld h))
theorem ld_imp_102_135 : ImpliesLD Law_102 Law_135 := fun α op hld h => (direct_3_135 α op hld (direct_102_3 α op hld h))
theorem ld_imp_102_136 : ImpliesLD Law_102 Law_136 := fun α op hld h => (direct_3_136 α op hld (direct_102_3 α op hld h))
theorem ld_imp_102_137 : ImpliesLD Law_102 Law_137 := fun α op hld h => (direct_92_137 α op hld (direct_102_92 α op hld h))
theorem ld_nonimp_102_138 : NotImpliesLD Law_102 Law_138 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_102 witRefutes_4_138
theorem ld_nonimp_102_139 : NotImpliesLD Law_102 Law_139 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_102 witRefutes_4_139
theorem ld_nonimp_102_140 : NotImpliesLD Law_102 Law_140 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_102 witRefutes_5_140
theorem ld_nonimp_102_141 : NotImpliesLD Law_102 Law_141 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_102 witRefutes_5_141
theorem ld_nonimp_102_142 : NotImpliesLD Law_102 Law_142 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_102 witRefutes_5_142
theorem ld_imp_102_143 : ImpliesLD Law_102 Law_143 := fun α op hld h => (direct_92_143 α op hld (direct_102_92 α op hld h))
theorem ld_imp_102_144 : ImpliesLD Law_102 Law_144 := fun α op hld h => (direct_11_144 α op hld (direct_102_11 α op hld h))
theorem ld_nonimp_102_145 : NotImpliesLD Law_102 Law_145 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_102 witRefutes_5_145
theorem ld_nonimp_102_146 : NotImpliesLD Law_102 Law_146 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_102 witRefutes_5_146
theorem ld_nonimp_102_147 : NotImpliesLD Law_102 Law_147 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_102 witRefutes_5_147
theorem ld_imp_102_148 : ImpliesLD Law_102 Law_148 := fun α op hld h => (direct_3_148 α op hld (direct_102_3 α op hld h))
theorem ld_nonimp_102_149 : NotImpliesLD Law_102 Law_149 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_102 witRefutes_4_149
theorem ld_nonimp_102_150 : NotImpliesLD Law_102 Law_150 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_102 witRefutes_4_150
theorem ld_imp_102_151 : ImpliesLD Law_102 Law_151 := fun α op hld h => (direct_92_151 α op hld (direct_102_92 α op hld h))
theorem ld_imp_102_152 : ImpliesLD Law_102 Law_152 := fun α op hld h => (direct_0_152 α op hld (direct_102_0 α op hld h))
theorem ld_nonimp_102_153 : NotImpliesLD Law_102 Law_153 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_102 witRefutes_4_153
theorem ld_imp_102_154 : ImpliesLD Law_102 Law_154 := fun α op hld h => (direct_92_154 α op hld (direct_102_92 α op hld h))
theorem ld_imp_102_155 : ImpliesLD Law_102 Law_155 := fun α op hld h => (direct_11_155 α op hld (direct_102_11 α op hld h))
theorem ld_imp_102_156 : ImpliesLD Law_102 Law_156 := fun α op hld h => (direct_11_156 α op hld (direct_102_11 α op hld h))
theorem ld_imp_102_157 : ImpliesLD Law_102 Law_157 := fun α op hld h => (direct_11_157 α op hld (direct_102_11 α op hld h))
theorem ld_imp_103_0 : ImpliesLD Law_103 Law_0 := direct_103_0
theorem ld_nonimp_103_1 : NotImpliesLD Law_103 Law_1 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_103 witRefutes_0_1
theorem ld_nonimp_103_2 : NotImpliesLD Law_103 Law_2 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_103 witRefutes_0_2
theorem ld_nonimp_103_3 : NotImpliesLD Law_103 Law_3 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_103 witRefutes_0_3
theorem ld_nonimp_103_4 : NotImpliesLD Law_103 Law_4 := not_implies_of_model witOp_11 witIsLD_11 witHolds_11_103 witRefutes_11_4
theorem ld_nonimp_103_5 : NotImpliesLD Law_103 Law_5 := not_implies_of_model witOp_12 witIsLD_12 witHolds_12_103 witRefutes_12_5
theorem ld_nonimp_103_6 : NotImpliesLD Law_103 Law_6 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_103 witRefutes_2_6
theorem ld_nonimp_103_7 : NotImpliesLD Law_103 Law_7 := not_implies_of_model witOp_11 witIsLD_11 witHolds_11_103 witRefutes_11_7
theorem ld_nonimp_103_8 : NotImpliesLD Law_103 Law_8 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_103 witRefutes_0_8
theorem ld_nonimp_103_9 : NotImpliesLD Law_103 Law_9 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_103 witRefutes_0_9
theorem ld_nonimp_103_10 : NotImpliesLD Law_103 Law_10 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_103 witRefutes_1_10
theorem ld_nonimp_103_11 : NotImpliesLD Law_103 Law_11 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_103 witRefutes_1_11
theorem ld_nonimp_103_12 : NotImpliesLD Law_103 Law_12 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_103 witRefutes_1_12
theorem ld_nonimp_103_13 : NotImpliesLD Law_103 Law_13 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_103 witRefutes_1_13
theorem ld_nonimp_103_14 : NotImpliesLD Law_103 Law_14 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_103 witRefutes_1_14
theorem ld_nonimp_103_15 : NotImpliesLD Law_103 Law_15 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_103 witRefutes_0_15
theorem ld_nonimp_103_16 : NotImpliesLD Law_103 Law_16 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_103 witRefutes_0_16
theorem ld_nonimp_103_17 : NotImpliesLD Law_103 Law_17 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_103 witRefutes_0_17
theorem ld_nonimp_103_18 : NotImpliesLD Law_103 Law_18 := not_implies_of_model witOp_12 witIsLD_12 witHolds_12_103 witRefutes_12_18
theorem ld_nonimp_103_19 : NotImpliesLD Law_103 Law_19 := not_implies_of_model witOp_12 witIsLD_12 witHolds_12_103 witRefutes_12_19
theorem ld_nonimp_103_20 : NotImpliesLD Law_103 Law_20 := not_implies_of_model witOp_12 witIsLD_12 witHolds_12_103 witRefutes_12_20
theorem ld_nonimp_103_21 : NotImpliesLD Law_103 Law_21 := not_implies_of_model witOp_13 witIsLD_13 witHolds_13_103 witRefutes_13_21
theorem ld_nonimp_103_22 : NotImpliesLD Law_103 Law_22 := not_implies_of_model witOp_33 witIsLD_33 witHolds_33_103 witRefutes_33_22
theorem ld_nonimp_103_23 : NotImpliesLD Law_103 Law_23 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_103 witRefutes_2_23
theorem ld_nonimp_103_24 : NotImpliesLD Law_103 Law_24 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_103 witRefutes_0_24
theorem ld_nonimp_103_25 : NotImpliesLD Law_103 Law_25 := not_implies_of_model witOp_12 witIsLD_12 witHolds_12_103 witRefutes_12_25
theorem ld_nonimp_103_26 : NotImpliesLD Law_103 Law_26 := not_implies_of_model witOp_12 witIsLD_12 witHolds_12_103 witRefutes_12_26
theorem ld_nonimp_103_27 : NotImpliesLD Law_103 Law_27 := not_implies_of_model witOp_12 witIsLD_12 witHolds_12_103 witRefutes_12_27
theorem ld_nonimp_103_28 : NotImpliesLD Law_103 Law_28 := not_implies_of_model witOp_12 witIsLD_12 witHolds_12_103 witRefutes_12_28
theorem ld_nonimp_103_29 : NotImpliesLD Law_103 Law_29 := not_implies_of_model witOp_12 witIsLD_12 witHolds_12_103 witRefutes_12_29
theorem ld_nonimp_103_30 : NotImpliesLD Law_103 Law_30 := not_implies_of_model witOp_13 witIsLD_13 witHolds_13_103 witRefutes_13_30
theorem ld_nonimp_103_31 : NotImpliesLD Law_103 Law_31 := not_implies_of_model witOp_38 witIsLD_38 witHolds_38_103 witRefutes_38_31
theorem ld_nonimp_103_32 : NotImpliesLD Law_103 Law_32 := not_implies_of_model witOp_13 witIsLD_13 witHolds_13_103 witRefutes_13_32
theorem ld_nonimp_103_33 : NotImpliesLD Law_103 Law_33 := not_implies_of_model witOp_33 witIsLD_33 witHolds_33_103 witRefutes_33_33
theorem ld_nonimp_103_34 : NotImpliesLD Law_103 Law_34 := not_implies_of_model witOp_13 witIsLD_13 witHolds_13_103 witRefutes_13_34
theorem ld_nonimp_103_35 : NotImpliesLD Law_103 Law_35 := not_implies_of_model witOp_38 witIsLD_38 witHolds_38_103 witRefutes_38_35
theorem ld_nonimp_103_36 : NotImpliesLD Law_103 Law_36 := not_implies_of_model witOp_13 witIsLD_13 witHolds_13_103 witRefutes_13_36
theorem ld_nonimp_103_37 : NotImpliesLD Law_103 Law_37 := not_implies_of_model witOp_33 witIsLD_33 witHolds_33_103 witRefutes_33_37
theorem ld_nonimp_103_38 : NotImpliesLD Law_103 Law_38 := not_implies_of_model witOp_13 witIsLD_13 witHolds_13_103 witRefutes_13_38
theorem ld_nonimp_103_39 : NotImpliesLD Law_103 Law_39 := not_implies_of_model witOp_38 witIsLD_38 witHolds_38_103 witRefutes_38_39
theorem ld_nonimp_103_40 : NotImpliesLD Law_103 Law_40 := not_implies_of_model witOp_13 witIsLD_13 witHolds_13_103 witRefutes_13_40
theorem ld_nonimp_103_41 : NotImpliesLD Law_103 Law_41 := not_implies_of_model witOp_33 witIsLD_33 witHolds_33_103 witRefutes_33_41
theorem ld_nonimp_103_42 : NotImpliesLD Law_103 Law_42 := not_implies_of_model witOp_38 witIsLD_38 witHolds_38_103 witRefutes_38_42
theorem ld_nonimp_103_43 : NotImpliesLD Law_103 Law_43 := not_implies_of_model witOp_13 witIsLD_13 witHolds_13_103 witRefutes_13_43
theorem ld_nonimp_103_44 : NotImpliesLD Law_103 Law_44 := not_implies_of_model witOp_33 witIsLD_33 witHolds_33_103 witRefutes_33_44
theorem ld_nonimp_103_45 : NotImpliesLD Law_103 Law_45 := not_implies_of_model witOp_13 witIsLD_13 witHolds_13_103 witRefutes_13_45
theorem ld_nonimp_103_46 : NotImpliesLD Law_103 Law_46 := not_implies_of_model witOp_38 witIsLD_38 witHolds_38_103 witRefutes_38_46
theorem ld_nonimp_103_47 : NotImpliesLD Law_103 Law_47 := not_implies_of_model witOp_13 witIsLD_13 witHolds_13_103 witRefutes_13_47
theorem ld_nonimp_103_48 : NotImpliesLD Law_103 Law_48 := not_implies_of_model witOp_33 witIsLD_33 witHolds_33_103 witRefutes_33_48
theorem ld_nonimp_103_49 : NotImpliesLD Law_103 Law_49 := not_implies_of_model witOp_13 witIsLD_13 witHolds_13_103 witRefutes_13_49
theorem ld_nonimp_103_50 : NotImpliesLD Law_103 Law_50 := not_implies_of_model witOp_33 witIsLD_33 witHolds_33_103 witRefutes_33_50
theorem ld_nonimp_103_51 : NotImpliesLD Law_103 Law_51 := not_implies_of_model witOp_13 witIsLD_13 witHolds_13_103 witRefutes_13_51
theorem ld_nonimp_103_52 : NotImpliesLD Law_103 Law_52 := not_implies_of_model witOp_38 witIsLD_38 witHolds_38_103 witRefutes_38_52
theorem ld_nonimp_103_53 : NotImpliesLD Law_103 Law_53 := not_implies_of_model witOp_33 witIsLD_33 witHolds_33_103 witRefutes_33_53
theorem ld_nonimp_103_54 : NotImpliesLD Law_103 Law_54 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_103 witRefutes_0_54
theorem ld_nonimp_103_55 : NotImpliesLD Law_103 Law_55 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_103 witRefutes_0_55
theorem ld_nonimp_103_56 : NotImpliesLD Law_103 Law_56 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_103 witRefutes_0_56
theorem ld_nonimp_103_57 : NotImpliesLD Law_103 Law_57 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_103 witRefutes_0_57
theorem ld_imp_103_58 : ImpliesLD Law_103 Law_58 := fun α op hld h => (direct_91_58 α op hld (direct_103_91 α op hld h))
theorem ld_imp_103_59 : ImpliesLD Law_103 Law_59 := fun α op hld h => (direct_58_59 α op hld (direct_91_58 α op hld (direct_103_91 α op hld h)))
theorem ld_imp_103_60 : ImpliesLD Law_103 Law_60 := fun α op hld h => (direct_58_60 α op hld (direct_91_58 α op hld (direct_103_91 α op hld h)))
theorem ld_imp_103_61 : ImpliesLD Law_103 Law_61 := fun α op hld h => (direct_59_61 α op hld (direct_58_59 α op hld (direct_91_58 α op hld (direct_103_91 α op hld h))))
theorem ld_imp_103_62 : ImpliesLD Law_103 Law_62 := fun α op hld h => (direct_58_62 α op hld (direct_91_58 α op hld (direct_103_91 α op hld h)))
theorem ld_imp_103_63 : ImpliesLD Law_103 Law_63 := fun α op hld h => (direct_58_63 α op hld (direct_91_58 α op hld (direct_103_91 α op hld h)))
theorem ld_imp_103_64 : ImpliesLD Law_103 Law_64 := fun α op hld h => (direct_59_64 α op hld (direct_58_59 α op hld (direct_91_58 α op hld (direct_103_91 α op hld h))))
theorem ld_imp_103_65 : ImpliesLD Law_103 Law_65 := fun α op hld h => (direct_60_65 α op hld (direct_58_60 α op hld (direct_91_58 α op hld (direct_103_91 α op hld h))))
theorem ld_imp_103_66 : ImpliesLD Law_103 Law_66 := fun α op hld h => (direct_61_66 α op hld (direct_59_61 α op hld (direct_58_59 α op hld (direct_91_58 α op hld (direct_103_91 α op hld h)))))
theorem ld_imp_103_67 : ImpliesLD Law_103 Law_67 := fun α op hld h => (direct_63_67 α op hld (direct_58_63 α op hld (direct_91_58 α op hld (direct_103_91 α op hld h))))
theorem ld_imp_103_68 : ImpliesLD Law_103 Law_68 := fun α op hld h => (direct_64_68 α op hld (direct_59_64 α op hld (direct_58_59 α op hld (direct_91_58 α op hld (direct_103_91 α op hld h)))))
theorem ld_imp_103_69 : ImpliesLD Law_103 Law_69 := fun α op hld h => (direct_65_69 α op hld (direct_60_65 α op hld (direct_58_60 α op hld (direct_91_58 α op hld (direct_103_91 α op hld h)))))
theorem ld_imp_103_70 : ImpliesLD Law_103 Law_70 := fun α op hld h => (direct_66_70 α op hld (direct_61_66 α op hld (direct_59_61 α op hld (direct_58_59 α op hld (direct_91_58 α op hld (direct_103_91 α op hld h))))))
theorem ld_imp_103_71 : ImpliesLD Law_103 Law_71 := fun α op hld h => (direct_67_71 α op hld (direct_63_67 α op hld (direct_58_63 α op hld (direct_91_58 α op hld (direct_103_91 α op hld h)))))
theorem ld_imp_103_72 : ImpliesLD Law_103 Law_72 := fun α op hld h => (direct_68_72 α op hld (direct_64_68 α op hld (direct_59_64 α op hld (direct_58_59 α op hld (direct_91_58 α op hld (direct_103_91 α op hld h))))))
theorem ld_imp_103_73 : ImpliesLD Law_103 Law_73 := fun α op hld h => (direct_69_73 α op hld (direct_65_69 α op hld (direct_60_65 α op hld (direct_58_60 α op hld (direct_91_58 α op hld (direct_103_91 α op hld h))))))
theorem ld_imp_103_74 : ImpliesLD Law_103 Law_74 := fun α op hld h => (direct_70_74 α op hld (direct_66_70 α op hld (direct_61_66 α op hld (direct_59_61 α op hld (direct_58_59 α op hld (direct_91_58 α op hld (direct_103_91 α op hld h)))))))
theorem ld_nonimp_103_75 : NotImpliesLD Law_103 Law_75 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_103 witRefutes_24_75
theorem ld_nonimp_103_76 : NotImpliesLD Law_103 Law_76 := not_implies_of_model witOp_33 witIsLD_33 witHolds_33_103 witRefutes_33_76
theorem ld_nonimp_103_77 : NotImpliesLD Law_103 Law_77 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_103 witRefutes_24_77
theorem ld_nonimp_103_78 : NotImpliesLD Law_103 Law_78 := not_implies_of_model witOp_38 witIsLD_38 witHolds_38_103 witRefutes_38_78
theorem ld_nonimp_103_79 : NotImpliesLD Law_103 Law_79 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_103 witRefutes_24_79
theorem ld_nonimp_103_80 : NotImpliesLD Law_103 Law_80 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_103 witRefutes_24_80
theorem ld_nonimp_103_81 : NotImpliesLD Law_103 Law_81 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_103 witRefutes_0_81
theorem ld_nonimp_103_82 : NotImpliesLD Law_103 Law_82 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_103 witRefutes_0_82
theorem ld_nonimp_103_83 : NotImpliesLD Law_103 Law_83 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_103 witRefutes_0_83
theorem ld_nonimp_103_84 : NotImpliesLD Law_103 Law_84 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_103 witRefutes_0_84
theorem ld_nonimp_103_85 : NotImpliesLD Law_103 Law_85 := not_implies_of_model witOp_12 witIsLD_12 witHolds_12_103 witRefutes_12_85
theorem ld_nonimp_103_86 : NotImpliesLD Law_103 Law_86 := not_implies_of_model witOp_12 witIsLD_12 witHolds_12_103 witRefutes_12_86
theorem ld_nonimp_103_87 : NotImpliesLD Law_103 Law_87 := not_implies_of_model witOp_12 witIsLD_12 witHolds_12_103 witRefutes_12_87
theorem ld_nonimp_103_88 : NotImpliesLD Law_103 Law_88 := not_implies_of_model witOp_12 witIsLD_12 witHolds_12_103 witRefutes_12_88
theorem ld_nonimp_103_89 : NotImpliesLD Law_103 Law_89 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_103 witRefutes_0_89
theorem ld_nonimp_103_90 : NotImpliesLD Law_103 Law_90 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_103 witRefutes_2_90
theorem ld_imp_103_91 : ImpliesLD Law_103 Law_91 := direct_103_91
theorem ld_nonimp_103_92 : NotImpliesLD Law_103 Law_92 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_103 witRefutes_0_92
theorem ld_nonimp_103_93 : NotImpliesLD Law_103 Law_93 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_103 witRefutes_0_93
theorem ld_nonimp_103_94 : NotImpliesLD Law_103 Law_94 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_103 witRefutes_2_94
theorem ld_nonimp_103_95 : NotImpliesLD Law_103 Law_95 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_103 witRefutes_2_95
theorem ld_nonimp_103_96 : NotImpliesLD Law_103 Law_96 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_103 witRefutes_0_96
theorem ld_nonimp_103_97 : NotImpliesLD Law_103 Law_97 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_103 witRefutes_0_97
theorem ld_nonimp_103_98 : NotImpliesLD Law_103 Law_98 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_103 witRefutes_0_98
theorem ld_imp_103_99 : ImpliesLD Law_103 Law_99 := fun α op hld h => (direct_58_99 α op hld (direct_91_58 α op hld (direct_103_91 α op hld h)))
theorem ld_imp_103_100 : ImpliesLD Law_103 Law_100 := fun α op hld h => (direct_91_100 α op hld (direct_103_91 α op hld h))
theorem ld_nonimp_103_101 : NotImpliesLD Law_103 Law_101 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_103 witRefutes_0_101
theorem ld_nonimp_103_102 : NotImpliesLD Law_103 Law_102 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_103 witRefutes_0_102
theorem ld_nonimp_103_104 : NotImpliesLD Law_103 Law_104 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_103 witRefutes_1_104
theorem ld_nonimp_103_105 : NotImpliesLD Law_103 Law_105 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_103 witRefutes_1_105
theorem ld_nonimp_103_106 : NotImpliesLD Law_103 Law_106 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_103 witRefutes_0_106
theorem ld_nonimp_103_107 : NotImpliesLD Law_103 Law_107 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_103 witRefutes_1_107
theorem ld_nonimp_103_108 : NotImpliesLD Law_103 Law_108 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_103 witRefutes_1_108
theorem ld_nonimp_103_109 : NotImpliesLD Law_103 Law_109 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_103 witRefutes_1_109
theorem ld_nonimp_103_110 : NotImpliesLD Law_103 Law_110 := not_implies_of_model witOp_12 witIsLD_12 witHolds_12_103 witRefutes_12_110
theorem ld_nonimp_103_111 : NotImpliesLD Law_103 Law_111 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_103 witRefutes_2_111
theorem ld_nonimp_103_112 : NotImpliesLD Law_103 Law_112 := not_implies_of_model witOp_11 witIsLD_11 witHolds_11_103 witRefutes_11_112
theorem ld_nonimp_103_113 : NotImpliesLD Law_103 Law_113 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_103 witRefutes_2_113
theorem ld_nonimp_103_114 : NotImpliesLD Law_103 Law_114 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_103 witRefutes_0_114
theorem ld_nonimp_103_115 : NotImpliesLD Law_103 Law_115 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_103 witRefutes_0_115
theorem ld_nonimp_103_116 : NotImpliesLD Law_103 Law_116 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_103 witRefutes_1_116
theorem ld_nonimp_103_117 : NotImpliesLD Law_103 Law_117 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_103 witRefutes_0_117
theorem ld_nonimp_103_118 : NotImpliesLD Law_103 Law_118 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_103 witRefutes_0_118
theorem ld_nonimp_103_119 : NotImpliesLD Law_103 Law_119 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_103 witRefutes_0_119
theorem ld_nonimp_103_120 : NotImpliesLD Law_103 Law_120 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_103 witRefutes_1_120
theorem ld_nonimp_103_121 : NotImpliesLD Law_103 Law_121 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_103 witRefutes_1_121
theorem ld_nonimp_103_122 : NotImpliesLD Law_103 Law_122 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_103 witRefutes_1_122
theorem ld_nonimp_103_123 : NotImpliesLD Law_103 Law_123 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_103 witRefutes_1_123
theorem ld_nonimp_103_124 : NotImpliesLD Law_103 Law_124 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_103 witRefutes_1_124
theorem ld_nonimp_103_125 : NotImpliesLD Law_103 Law_125 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_103 witRefutes_1_125
theorem ld_nonimp_103_126 : NotImpliesLD Law_103 Law_126 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_103 witRefutes_1_126
theorem ld_nonimp_103_127 : NotImpliesLD Law_103 Law_127 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_103 witRefutes_1_127
theorem ld_nonimp_103_128 : NotImpliesLD Law_103 Law_128 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_103 witRefutes_1_128
theorem ld_nonimp_103_129 : NotImpliesLD Law_103 Law_129 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_103 witRefutes_1_129
theorem ld_nonimp_103_130 : NotImpliesLD Law_103 Law_130 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_103 witRefutes_2_130
theorem ld_nonimp_103_131 : NotImpliesLD Law_103 Law_131 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_103 witRefutes_2_131
theorem ld_nonimp_103_132 : NotImpliesLD Law_103 Law_132 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_103 witRefutes_1_132
theorem ld_nonimp_103_133 : NotImpliesLD Law_103 Law_133 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_103 witRefutes_1_133
theorem ld_nonimp_103_134 : NotImpliesLD Law_103 Law_134 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_103 witRefutes_1_134
theorem ld_nonimp_103_135 : NotImpliesLD Law_103 Law_135 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_103 witRefutes_2_135
theorem ld_nonimp_103_136 : NotImpliesLD Law_103 Law_136 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_103 witRefutes_1_136
theorem ld_nonimp_103_137 : NotImpliesLD Law_103 Law_137 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_103 witRefutes_0_137
theorem ld_nonimp_103_138 : NotImpliesLD Law_103 Law_138 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_103 witRefutes_0_138
theorem ld_nonimp_103_139 : NotImpliesLD Law_103 Law_139 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_103 witRefutes_0_139
theorem ld_nonimp_103_140 : NotImpliesLD Law_103 Law_140 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_103 witRefutes_1_140
theorem ld_nonimp_103_141 : NotImpliesLD Law_103 Law_141 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_103 witRefutes_1_141
theorem ld_nonimp_103_142 : NotImpliesLD Law_103 Law_142 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_103 witRefutes_1_142
theorem ld_nonimp_103_143 : NotImpliesLD Law_103 Law_143 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_103 witRefutes_0_143
theorem ld_nonimp_103_144 : NotImpliesLD Law_103 Law_144 := not_implies_of_model witOp_12 witIsLD_12 witHolds_12_103 witRefutes_12_144
theorem ld_nonimp_103_145 : NotImpliesLD Law_103 Law_145 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_103 witRefutes_2_145
theorem ld_nonimp_103_146 : NotImpliesLD Law_103 Law_146 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_103 witRefutes_2_146
theorem ld_nonimp_103_147 : NotImpliesLD Law_103 Law_147 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_103 witRefutes_1_147
theorem ld_nonimp_103_148 : NotImpliesLD Law_103 Law_148 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_103 witRefutes_1_148
theorem ld_nonimp_103_149 : NotImpliesLD Law_103 Law_149 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_103 witRefutes_0_149
theorem ld_nonimp_103_150 : NotImpliesLD Law_103 Law_150 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_103 witRefutes_0_150
theorem ld_nonimp_103_151 : NotImpliesLD Law_103 Law_151 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_103 witRefutes_0_151
theorem ld_imp_103_152 : ImpliesLD Law_103 Law_152 := fun α op hld h => (direct_0_152 α op hld (direct_103_0 α op hld h))
theorem ld_nonimp_103_153 : NotImpliesLD Law_103 Law_153 := not_implies_of_model witOp_11 witIsLD_11 witHolds_11_103 witRefutes_11_153
theorem ld_nonimp_103_154 : NotImpliesLD Law_103 Law_154 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_103 witRefutes_0_154
theorem ld_nonimp_103_155 : NotImpliesLD Law_103 Law_155 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_103 witRefutes_1_155
theorem ld_nonimp_103_156 : NotImpliesLD Law_103 Law_156 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_103 witRefutes_1_156
theorem ld_nonimp_103_157 : NotImpliesLD Law_103 Law_157 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_103 witRefutes_1_157
theorem ld_imp_104_0 : ImpliesLD Law_104 Law_0 := direct_104_0
theorem ld_nonimp_104_1 : NotImpliesLD Law_104 Law_1 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_104 witRefutes_0_1
theorem ld_nonimp_104_2 : NotImpliesLD Law_104 Law_2 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_104 witRefutes_0_2
theorem ld_nonimp_104_3 : NotImpliesLD Law_104 Law_3 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_104 witRefutes_0_3
theorem ld_imp_104_4 : ImpliesLD Law_104 Law_4 := direct_104_4
theorem ld_imp_104_5 : ImpliesLD Law_104 Law_5 := direct_104_5
theorem ld_nonimp_104_6 : NotImpliesLD Law_104 Law_6 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_104 witRefutes_2_6
theorem ld_imp_104_7 : ImpliesLD Law_104 Law_7 := direct_104_7
theorem ld_nonimp_104_8 : NotImpliesLD Law_104 Law_8 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_104 witRefutes_0_8
theorem ld_nonimp_104_9 : NotImpliesLD Law_104 Law_9 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_104 witRefutes_0_9
theorem ld_nonimp_104_10 : NotImpliesLD Law_104 Law_10 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_104 witRefutes_2_10
theorem ld_nonimp_104_11 : NotImpliesLD Law_104 Law_11 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_104 witRefutes_2_11
theorem ld_imp_104_12 : ImpliesLD Law_104 Law_12 := direct_104_12
theorem ld_nonimp_104_13 : NotImpliesLD Law_104 Law_13 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_104 witRefutes_2_13
theorem ld_imp_104_14 : ImpliesLD Law_104 Law_14 := direct_104_14
theorem ld_nonimp_104_15 : NotImpliesLD Law_104 Law_15 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_104 witRefutes_0_15
theorem ld_nonimp_104_16 : NotImpliesLD Law_104 Law_16 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_104 witRefutes_0_16
theorem ld_nonimp_104_17 : NotImpliesLD Law_104 Law_17 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_104 witRefutes_0_17
theorem ld_imp_104_18 : ImpliesLD Law_104 Law_18 := direct_104_18
theorem ld_imp_104_19 : ImpliesLD Law_104 Law_19 := direct_104_19
theorem ld_imp_104_20 : ImpliesLD Law_104 Law_20 := direct_104_20
theorem ld_imp_104_21 : ImpliesLD Law_104 Law_21 := direct_104_21
theorem ld_imp_104_22 : ImpliesLD Law_104 Law_22 := direct_104_22
theorem ld_nonimp_104_23 : NotImpliesLD Law_104 Law_23 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_104 witRefutes_2_23
theorem ld_nonimp_104_24 : NotImpliesLD Law_104 Law_24 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_104 witRefutes_0_24
theorem ld_imp_104_25 : ImpliesLD Law_104 Law_25 := fun α op hld h => (direct_12_25 α op hld (direct_104_12 α op hld h))
theorem ld_imp_104_26 : ImpliesLD Law_104 Law_26 := fun α op hld h => (direct_12_26 α op hld (direct_104_12 α op hld h))
theorem ld_imp_104_27 : ImpliesLD Law_104 Law_27 := fun α op hld h => (direct_12_27 α op hld (direct_104_12 α op hld h))
theorem ld_imp_104_28 : ImpliesLD Law_104 Law_28 := fun α op hld h => (direct_12_28 α op hld (direct_104_12 α op hld h))
theorem ld_imp_104_29 : ImpliesLD Law_104 Law_29 := fun α op hld h => (direct_12_29 α op hld (direct_104_12 α op hld h))
theorem ld_imp_104_30 : ImpliesLD Law_104 Law_30 := fun α op hld h => (direct_5_30 α op hld (direct_104_5 α op hld h))
theorem ld_imp_104_31 : ImpliesLD Law_104 Law_31 := fun α op hld h => (direct_5_31 α op hld (direct_104_5 α op hld h))
theorem ld_imp_104_32 : ImpliesLD Law_104 Law_32 := fun α op hld h => (direct_5_32 α op hld (direct_104_5 α op hld h))
theorem ld_imp_104_33 : ImpliesLD Law_104 Law_33 := fun α op hld h => (direct_5_33 α op hld (direct_104_5 α op hld h))
theorem ld_imp_104_34 : ImpliesLD Law_104 Law_34 := fun α op hld h => (direct_5_34 α op hld (direct_104_5 α op hld h))
theorem ld_imp_104_35 : ImpliesLD Law_104 Law_35 := fun α op hld h => (direct_5_35 α op hld (direct_104_5 α op hld h))
theorem ld_imp_104_36 : ImpliesLD Law_104 Law_36 := fun α op hld h => (direct_5_36 α op hld (direct_104_5 α op hld h))
theorem ld_imp_104_37 : ImpliesLD Law_104 Law_37 := fun α op hld h => (direct_5_37 α op hld (direct_104_5 α op hld h))
theorem ld_imp_104_38 : ImpliesLD Law_104 Law_38 := fun α op hld h => (direct_5_38 α op hld (direct_104_5 α op hld h))
theorem ld_imp_104_39 : ImpliesLD Law_104 Law_39 := fun α op hld h => (direct_5_39 α op hld (direct_104_5 α op hld h))
theorem ld_imp_104_40 : ImpliesLD Law_104 Law_40 := fun α op hld h => (direct_5_40 α op hld (direct_104_5 α op hld h))
theorem ld_imp_104_41 : ImpliesLD Law_104 Law_41 := fun α op hld h => (direct_5_41 α op hld (direct_104_5 α op hld h))
theorem ld_imp_104_42 : ImpliesLD Law_104 Law_42 := fun α op hld h => (direct_12_42 α op hld (direct_104_12 α op hld h))
theorem ld_imp_104_43 : ImpliesLD Law_104 Law_43 := fun α op hld h => (direct_5_43 α op hld (direct_104_5 α op hld h))
theorem ld_imp_104_44 : ImpliesLD Law_104 Law_44 := fun α op hld h => (direct_5_44 α op hld (direct_104_5 α op hld h))
theorem ld_imp_104_45 : ImpliesLD Law_104 Law_45 := fun α op hld h => (direct_5_45 α op hld (direct_104_5 α op hld h))
theorem ld_imp_104_46 : ImpliesLD Law_104 Law_46 := fun α op hld h => (direct_5_46 α op hld (direct_104_5 α op hld h))
theorem ld_imp_104_47 : ImpliesLD Law_104 Law_47 := fun α op hld h => (direct_5_47 α op hld (direct_104_5 α op hld h))
theorem ld_imp_104_48 : ImpliesLD Law_104 Law_48 := fun α op hld h => (direct_5_48 α op hld (direct_104_5 α op hld h))
theorem ld_imp_104_49 : ImpliesLD Law_104 Law_49 := fun α op hld h => (direct_5_49 α op hld (direct_104_5 α op hld h))
theorem ld_imp_104_50 : ImpliesLD Law_104 Law_50 := fun α op hld h => (direct_5_50 α op hld (direct_104_5 α op hld h))
theorem ld_imp_104_51 : ImpliesLD Law_104 Law_51 := fun α op hld h => (direct_5_51 α op hld (direct_104_5 α op hld h))
theorem ld_imp_104_52 : ImpliesLD Law_104 Law_52 := fun α op hld h => (direct_5_52 α op hld (direct_104_5 α op hld h))
theorem ld_imp_104_53 : ImpliesLD Law_104 Law_53 := fun α op hld h => (direct_5_53 α op hld (direct_104_5 α op hld h))
theorem ld_nonimp_104_54 : NotImpliesLD Law_104 Law_54 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_104 witRefutes_0_54
theorem ld_nonimp_104_55 : NotImpliesLD Law_104 Law_55 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_104 witRefutes_0_55
theorem ld_nonimp_104_56 : NotImpliesLD Law_104 Law_56 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_104 witRefutes_0_56
theorem ld_nonimp_104_57 : NotImpliesLD Law_104 Law_57 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_104 witRefutes_0_57
theorem ld_imp_104_58 : ImpliesLD Law_104 Law_58 := fun α op hld h => (direct_12_58 α op hld (direct_104_12 α op hld h))
theorem ld_imp_104_59 : ImpliesLD Law_104 Law_59 := fun α op hld h => (direct_12_59 α op hld (direct_104_12 α op hld h))
theorem ld_imp_104_60 : ImpliesLD Law_104 Law_60 := fun α op hld h => (direct_12_60 α op hld (direct_104_12 α op hld h))
theorem ld_imp_104_61 : ImpliesLD Law_104 Law_61 := fun α op hld h => (direct_12_61 α op hld (direct_104_12 α op hld h))
theorem ld_imp_104_62 : ImpliesLD Law_104 Law_62 := fun α op hld h => (direct_12_62 α op hld (direct_104_12 α op hld h))
theorem ld_imp_104_63 : ImpliesLD Law_104 Law_63 := fun α op hld h => (direct_4_63 α op hld (direct_104_4 α op hld h))
theorem ld_imp_104_64 : ImpliesLD Law_104 Law_64 := fun α op hld h => (direct_4_64 α op hld (direct_104_4 α op hld h))
theorem ld_imp_104_65 : ImpliesLD Law_104 Law_65 := fun α op hld h => (direct_4_65 α op hld (direct_104_4 α op hld h))
theorem ld_imp_104_66 : ImpliesLD Law_104 Law_66 := fun α op hld h => (direct_4_66 α op hld (direct_104_4 α op hld h))
theorem ld_imp_104_67 : ImpliesLD Law_104 Law_67 := fun α op hld h => (direct_4_67 α op hld (direct_104_4 α op hld h))
theorem ld_imp_104_68 : ImpliesLD Law_104 Law_68 := fun α op hld h => (direct_4_68 α op hld (direct_104_4 α op hld h))
theorem ld_imp_104_69 : ImpliesLD Law_104 Law_69 := fun α op hld h => (direct_4_69 α op hld (direct_104_4 α op hld h))
theorem ld_imp_104_70 : ImpliesLD Law_104 Law_70 := fun α op hld h => (direct_4_70 α op hld (direct_104_4 α op hld h))
theorem ld_imp_104_71 : ImpliesLD Law_104 Law_71 := fun α op hld h => (direct_4_71 α op hld (direct_104_4 α op hld h))
theorem ld_imp_104_72 : ImpliesLD Law_104 Law_72 := fun α op hld h => (direct_4_72 α op hld (direct_104_4 α op hld h))
theorem ld_imp_104_73 : ImpliesLD Law_104 Law_73 := fun α op hld h => (direct_4_73 α op hld (direct_104_4 α op hld h))
theorem ld_imp_104_74 : ImpliesLD Law_104 Law_74 := fun α op hld h => (direct_4_74 α op hld (direct_104_4 α op hld h))
theorem ld_imp_104_75 : ImpliesLD Law_104 Law_75 := fun α op hld h => (direct_12_75 α op hld (direct_104_12 α op hld h))
theorem ld_imp_104_76 : ImpliesLD Law_104 Law_76 := fun α op hld h => (direct_12_76 α op hld (direct_104_12 α op hld h))
theorem ld_imp_104_77 : ImpliesLD Law_104 Law_77 := fun α op hld h => (direct_12_77 α op hld (direct_104_12 α op hld h))
theorem ld_imp_104_78 : ImpliesLD Law_104 Law_78 := fun α op hld h => (direct_76_78 α op hld (direct_12_76 α op hld (direct_104_12 α op hld h)))
theorem ld_imp_104_79 : ImpliesLD Law_104 Law_79 := fun α op hld h => (direct_5_79 α op hld (direct_104_5 α op hld h))
theorem ld_imp_104_80 : ImpliesLD Law_104 Law_80 := fun α op hld h => (direct_5_80 α op hld (direct_104_5 α op hld h))
theorem ld_nonimp_104_81 : NotImpliesLD Law_104 Law_81 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_104 witRefutes_0_81
theorem ld_nonimp_104_82 : NotImpliesLD Law_104 Law_82 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_104 witRefutes_0_82
theorem ld_nonimp_104_83 : NotImpliesLD Law_104 Law_83 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_104 witRefutes_0_83
theorem ld_nonimp_104_84 : NotImpliesLD Law_104 Law_84 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_104 witRefutes_0_84
theorem ld_imp_104_85 : ImpliesLD Law_104 Law_85 := fun α op hld h => (direct_5_85 α op hld (direct_104_5 α op hld h))
theorem ld_imp_104_86 : ImpliesLD Law_104 Law_86 := fun α op hld h => (direct_5_86 α op hld (direct_104_5 α op hld h))
theorem ld_imp_104_87 : ImpliesLD Law_104 Law_87 := fun α op hld h => (direct_5_87 α op hld (direct_104_5 α op hld h))
theorem ld_imp_104_88 : ImpliesLD Law_104 Law_88 := fun α op hld h => (direct_5_88 α op hld (direct_104_5 α op hld h))
theorem ld_nonimp_104_89 : NotImpliesLD Law_104 Law_89 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_104 witRefutes_0_89
theorem ld_nonimp_104_90 : NotImpliesLD Law_104 Law_90 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_104 witRefutes_2_90
theorem ld_imp_104_91 : ImpliesLD Law_104 Law_91 := fun α op hld h => (direct_12_91 α op hld (direct_104_12 α op hld h))
theorem ld_nonimp_104_92 : NotImpliesLD Law_104 Law_92 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_104 witRefutes_0_92
theorem ld_nonimp_104_93 : NotImpliesLD Law_104 Law_93 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_104 witRefutes_0_93
theorem ld_nonimp_104_94 : NotImpliesLD Law_104 Law_94 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_104 witRefutes_2_94
theorem ld_nonimp_104_95 : NotImpliesLD Law_104 Law_95 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_104 witRefutes_2_95
theorem ld_nonimp_104_96 : NotImpliesLD Law_104 Law_96 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_104 witRefutes_0_96
theorem ld_nonimp_104_97 : NotImpliesLD Law_104 Law_97 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_104 witRefutes_0_97
theorem ld_nonimp_104_98 : NotImpliesLD Law_104 Law_98 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_104 witRefutes_0_98
theorem ld_imp_104_99 : ImpliesLD Law_104 Law_99 := fun α op hld h => (direct_12_99 α op hld (direct_104_12 α op hld h))
theorem ld_imp_104_100 : ImpliesLD Law_104 Law_100 := fun α op hld h => (direct_12_100 α op hld (direct_104_12 α op hld h))
theorem ld_nonimp_104_101 : NotImpliesLD Law_104 Law_101 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_104 witRefutes_0_101
theorem ld_nonimp_104_102 : NotImpliesLD Law_104 Law_102 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_104 witRefutes_0_102
theorem ld_imp_104_103 : ImpliesLD Law_104 Law_103 := fun α op hld h => (direct_12_103 α op hld (direct_104_12 α op hld h))
theorem ld_nonimp_104_105 : NotImpliesLD Law_104 Law_105 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_104 witRefutes_2_105
theorem ld_nonimp_104_106 : NotImpliesLD Law_104 Law_106 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_104 witRefutes_0_106
theorem ld_nonimp_104_107 : NotImpliesLD Law_104 Law_107 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_104 witRefutes_2_107
theorem ld_imp_104_108 : ImpliesLD Law_104 Law_108 := direct_104_108
theorem ld_nonimp_104_109 : NotImpliesLD Law_104 Law_109 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_104 witRefutes_2_109
theorem ld_imp_104_110 : ImpliesLD Law_104 Law_110 := fun α op hld h => (direct_5_110 α op hld (direct_104_5 α op hld h))
theorem ld_nonimp_104_111 : NotImpliesLD Law_104 Law_111 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_104 witRefutes_2_111
theorem ld_imp_104_112 : ImpliesLD Law_104 Law_112 := fun α op hld h => (direct_12_112 α op hld (direct_104_12 α op hld h))
theorem ld_nonimp_104_113 : NotImpliesLD Law_104 Law_113 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_104 witRefutes_2_113
theorem ld_nonimp_104_114 : NotImpliesLD Law_104 Law_114 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_104 witRefutes_0_114
theorem ld_nonimp_104_115 : NotImpliesLD Law_104 Law_115 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_104 witRefutes_0_115
theorem ld_nonimp_104_116 : NotImpliesLD Law_104 Law_116 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_104 witRefutes_2_116
theorem ld_nonimp_104_117 : NotImpliesLD Law_104 Law_117 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_104 witRefutes_0_117
theorem ld_nonimp_104_118 : NotImpliesLD Law_104 Law_118 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_104 witRefutes_0_118
theorem ld_nonimp_104_119 : NotImpliesLD Law_104 Law_119 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_104 witRefutes_0_119
theorem ld_imp_104_120 : ImpliesLD Law_104 Law_120 := fun α op hld h => (direct_12_120 α op hld (direct_104_12 α op hld h))
theorem ld_nonimp_104_121 : NotImpliesLD Law_104 Law_121 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_104 witRefutes_2_121
theorem ld_nonimp_104_122 : NotImpliesLD Law_104 Law_122 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_104 witRefutes_2_122
theorem ld_imp_104_123 : ImpliesLD Law_104 Law_123 := fun α op hld h => (direct_12_123 α op hld (direct_104_12 α op hld h))
theorem ld_nonimp_104_124 : NotImpliesLD Law_104 Law_124 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_104 witRefutes_2_124
theorem ld_nonimp_104_125 : NotImpliesLD Law_104 Law_125 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_104 witRefutes_2_125
theorem ld_imp_104_126 : ImpliesLD Law_104 Law_126 := fun α op hld h => (direct_12_126 α op hld (direct_104_12 α op hld h))
theorem ld_nonimp_104_127 : NotImpliesLD Law_104 Law_127 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_104 witRefutes_2_127
theorem ld_nonimp_104_128 : NotImpliesLD Law_104 Law_128 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_104 witRefutes_2_128
theorem ld_imp_104_129 : ImpliesLD Law_104 Law_129 := fun α op hld h => (direct_12_129 α op hld (direct_104_12 α op hld h))
theorem ld_nonimp_104_130 : NotImpliesLD Law_104 Law_130 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_104 witRefutes_2_130
theorem ld_nonimp_104_131 : NotImpliesLD Law_104 Law_131 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_104 witRefutes_2_131
theorem ld_imp_104_132 : ImpliesLD Law_104 Law_132 := fun α op hld h => (direct_12_132 α op hld (direct_104_12 α op hld h))
theorem ld_nonimp_104_133 : NotImpliesLD Law_104 Law_133 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_104 witRefutes_2_133
theorem ld_nonimp_104_134 : NotImpliesLD Law_104 Law_134 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_104 witRefutes_2_134
theorem ld_nonimp_104_135 : NotImpliesLD Law_104 Law_135 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_104 witRefutes_2_135
theorem ld_nonimp_104_136 : NotImpliesLD Law_104 Law_136 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_104 witRefutes_2_136
theorem ld_nonimp_104_137 : NotImpliesLD Law_104 Law_137 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_104 witRefutes_0_137
theorem ld_nonimp_104_138 : NotImpliesLD Law_104 Law_138 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_104 witRefutes_0_138
theorem ld_nonimp_104_139 : NotImpliesLD Law_104 Law_139 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_104 witRefutes_0_139
theorem ld_imp_104_140 : ImpliesLD Law_104 Law_140 := fun α op hld h => (direct_12_140 α op hld (direct_104_12 α op hld h))
theorem ld_imp_104_141 : ImpliesLD Law_104 Law_141 := fun α op hld h => (direct_12_141 α op hld (direct_104_12 α op hld h))
theorem ld_imp_104_142 : ImpliesLD Law_104 Law_142 := fun α op hld h => (direct_12_142 α op hld (direct_104_12 α op hld h))
theorem ld_nonimp_104_143 : NotImpliesLD Law_104 Law_143 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_104 witRefutes_0_143
theorem ld_imp_104_144 : ImpliesLD Law_104 Law_144 := fun α op hld h => (direct_12_144 α op hld (direct_104_12 α op hld h))
theorem ld_nonimp_104_145 : NotImpliesLD Law_104 Law_145 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_104 witRefutes_2_145
theorem ld_nonimp_104_146 : NotImpliesLD Law_104 Law_146 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_104 witRefutes_2_146
theorem ld_imp_104_147 : ImpliesLD Law_104 Law_147 := fun α op hld h => (direct_12_147 α op hld (direct_104_12 α op hld h))
theorem ld_imp_104_148 : ImpliesLD Law_104 Law_148 := fun α op hld h => (direct_12_148 α op hld (direct_104_12 α op hld h))
theorem ld_nonimp_104_149 : NotImpliesLD Law_104 Law_149 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_104 witRefutes_0_149
theorem ld_nonimp_104_150 : NotImpliesLD Law_104 Law_150 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_104 witRefutes_0_150
theorem ld_nonimp_104_151 : NotImpliesLD Law_104 Law_151 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_104 witRefutes_0_151
theorem ld_imp_104_152 : ImpliesLD Law_104 Law_152 := fun α op hld h => (direct_0_152 α op hld (direct_104_0 α op hld h))
theorem ld_imp_104_153 : ImpliesLD Law_104 Law_153 := fun α op hld h => (direct_12_153 α op hld (direct_104_12 α op hld h))
theorem ld_nonimp_104_154 : NotImpliesLD Law_104 Law_154 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_104 witRefutes_0_154
theorem ld_imp_104_155 : ImpliesLD Law_104 Law_155 := fun α op hld h => (direct_12_155 α op hld (direct_104_12 α op hld h))
theorem ld_imp_104_156 : ImpliesLD Law_104 Law_156 := fun α op hld h => (direct_12_156 α op hld (direct_104_12 α op hld h))
theorem ld_nonimp_104_157 : NotImpliesLD Law_104 Law_157 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_104 witRefutes_2_157
theorem ld_imp_105_0 : ImpliesLD Law_105 Law_0 := direct_105_0
theorem ld_nonimp_105_1 : NotImpliesLD Law_105 Law_1 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_105 witRefutes_0_1
theorem ld_nonimp_105_2 : NotImpliesLD Law_105 Law_2 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_105 witRefutes_0_2
theorem ld_nonimp_105_3 : NotImpliesLD Law_105 Law_3 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_105 witRefutes_0_3
theorem ld_nonimp_105_4 : NotImpliesLD Law_105 Law_4 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_105 witRefutes_5_4
theorem ld_nonimp_105_5 : NotImpliesLD Law_105 Law_5 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_105 witRefutes_5_5
theorem ld_nonimp_105_6 : NotImpliesLD Law_105 Law_6 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_105 witRefutes_4_6
theorem ld_imp_105_7 : ImpliesLD Law_105 Law_7 := direct_105_7
theorem ld_nonimp_105_8 : NotImpliesLD Law_105 Law_8 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_105 witRefutes_0_8
theorem ld_nonimp_105_9 : NotImpliesLD Law_105 Law_9 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_105 witRefutes_0_9
theorem ld_nonimp_105_10 : NotImpliesLD Law_105 Law_10 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_105 witRefutes_4_10
theorem ld_imp_105_11 : ImpliesLD Law_105 Law_11 := direct_105_11
theorem ld_nonimp_105_12 : NotImpliesLD Law_105 Law_12 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_105 witRefutes_4_12
theorem ld_imp_105_13 : ImpliesLD Law_105 Law_13 := direct_105_13
theorem ld_nonimp_105_14 : NotImpliesLD Law_105 Law_14 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_105 witRefutes_5_14
theorem ld_nonimp_105_15 : NotImpliesLD Law_105 Law_15 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_105 witRefutes_0_15
theorem ld_nonimp_105_16 : NotImpliesLD Law_105 Law_16 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_105 witRefutes_0_16
theorem ld_nonimp_105_17 : NotImpliesLD Law_105 Law_17 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_105 witRefutes_0_17
theorem ld_nonimp_105_18 : NotImpliesLD Law_105 Law_18 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_105 witRefutes_5_18
theorem ld_nonimp_105_19 : NotImpliesLD Law_105 Law_19 := not_implies_of_model witOp_18 witIsLD_18 witHolds_18_105 witRefutes_18_19
theorem ld_nonimp_105_20 : NotImpliesLD Law_105 Law_20 := not_implies_of_model witOp_18 witIsLD_18 witHolds_18_105 witRefutes_18_20
theorem ld_nonimp_105_21 : NotImpliesLD Law_105 Law_21 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_105 witRefutes_5_21
theorem ld_nonimp_105_22 : NotImpliesLD Law_105 Law_22 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_105 witRefutes_25_22
theorem ld_imp_105_23 : ImpliesLD Law_105 Law_23 := direct_105_23
theorem ld_nonimp_105_24 : NotImpliesLD Law_105 Law_24 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_105 witRefutes_0_24
theorem ld_nonimp_105_25 : NotImpliesLD Law_105 Law_25 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_105 witRefutes_5_25
theorem ld_nonimp_105_26 : NotImpliesLD Law_105 Law_26 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_105 witRefutes_5_26
theorem ld_nonimp_105_27 : NotImpliesLD Law_105 Law_27 := not_implies_of_model witOp_18 witIsLD_18 witHolds_18_105 witRefutes_18_27
theorem ld_nonimp_105_28 : NotImpliesLD Law_105 Law_28 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_105 witRefutes_5_28
theorem ld_nonimp_105_29 : NotImpliesLD Law_105 Law_29 := not_implies_of_model witOp_18 witIsLD_18 witHolds_18_105 witRefutes_18_29
theorem ld_nonimp_105_30 : NotImpliesLD Law_105 Law_30 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_105 witRefutes_5_30
theorem ld_nonimp_105_31 : NotImpliesLD Law_105 Law_31 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_105 witRefutes_25_31
theorem ld_nonimp_105_32 : NotImpliesLD Law_105 Law_32 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_105 witRefutes_5_32
theorem ld_nonimp_105_33 : NotImpliesLD Law_105 Law_33 := not_implies_of_model witOp_29 witIsLD_29 witHolds_29_105 witRefutes_29_33
theorem ld_nonimp_105_34 : NotImpliesLD Law_105 Law_34 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_105 witRefutes_5_34
theorem ld_nonimp_105_35 : NotImpliesLD Law_105 Law_35 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_105 witRefutes_25_35
theorem ld_nonimp_105_36 : NotImpliesLD Law_105 Law_36 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_105 witRefutes_5_36
theorem ld_nonimp_105_37 : NotImpliesLD Law_105 Law_37 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_105 witRefutes_25_37
theorem ld_nonimp_105_38 : NotImpliesLD Law_105 Law_38 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_105 witRefutes_5_38
theorem ld_nonimp_105_39 : NotImpliesLD Law_105 Law_39 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_105 witRefutes_25_39
theorem ld_nonimp_105_40 : NotImpliesLD Law_105 Law_40 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_105 witRefutes_5_40
theorem ld_nonimp_105_41 : NotImpliesLD Law_105 Law_41 := not_implies_of_model witOp_29 witIsLD_29 witHolds_29_105 witRefutes_29_41
theorem ld_nonimp_105_42 : NotImpliesLD Law_105 Law_42 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_105 witRefutes_25_42
theorem ld_nonimp_105_43 : NotImpliesLD Law_105 Law_43 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_105 witRefutes_5_43
theorem ld_nonimp_105_44 : NotImpliesLD Law_105 Law_44 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_105 witRefutes_25_44
theorem ld_nonimp_105_45 : NotImpliesLD Law_105 Law_45 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_105 witRefutes_5_45
theorem ld_nonimp_105_46 : NotImpliesLD Law_105 Law_46 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_105 witRefutes_25_46
theorem ld_nonimp_105_47 : NotImpliesLD Law_105 Law_47 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_105 witRefutes_5_47
theorem ld_nonimp_105_48 : NotImpliesLD Law_105 Law_48 := not_implies_of_model witOp_29 witIsLD_29 witHolds_29_105 witRefutes_29_48
theorem ld_nonimp_105_49 : NotImpliesLD Law_105 Law_49 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_105 witRefutes_5_49
theorem ld_nonimp_105_50 : NotImpliesLD Law_105 Law_50 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_105 witRefutes_25_50
theorem ld_nonimp_105_51 : NotImpliesLD Law_105 Law_51 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_105 witRefutes_5_51
theorem ld_nonimp_105_52 : NotImpliesLD Law_105 Law_52 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_105 witRefutes_25_52
theorem ld_nonimp_105_53 : NotImpliesLD Law_105 Law_53 := not_implies_of_model witOp_29 witIsLD_29 witHolds_29_105 witRefutes_29_53
theorem ld_nonimp_105_54 : NotImpliesLD Law_105 Law_54 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_105 witRefutes_0_54
theorem ld_nonimp_105_55 : NotImpliesLD Law_105 Law_55 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_105 witRefutes_0_55
theorem ld_nonimp_105_56 : NotImpliesLD Law_105 Law_56 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_105 witRefutes_0_56
theorem ld_nonimp_105_57 : NotImpliesLD Law_105 Law_57 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_105 witRefutes_0_57
theorem ld_nonimp_105_58 : NotImpliesLD Law_105 Law_58 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_105 witRefutes_5_58
theorem ld_nonimp_105_59 : NotImpliesLD Law_105 Law_59 := not_implies_of_model witOp_18 witIsLD_18 witHolds_18_105 witRefutes_18_59
theorem ld_nonimp_105_60 : NotImpliesLD Law_105 Law_60 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_105 witRefutes_5_60
theorem ld_nonimp_105_61 : NotImpliesLD Law_105 Law_61 := not_implies_of_model witOp_18 witIsLD_18 witHolds_18_105 witRefutes_18_61
theorem ld_nonimp_105_62 : NotImpliesLD Law_105 Law_62 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_105 witRefutes_5_62
theorem ld_nonimp_105_63 : NotImpliesLD Law_105 Law_63 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_105 witRefutes_5_63
theorem ld_nonimp_105_64 : NotImpliesLD Law_105 Law_64 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_105 witRefutes_25_64
theorem ld_nonimp_105_65 : NotImpliesLD Law_105 Law_65 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_105 witRefutes_5_65
theorem ld_nonimp_105_66 : NotImpliesLD Law_105 Law_66 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_105 witRefutes_25_66
theorem ld_nonimp_105_67 : NotImpliesLD Law_105 Law_67 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_105 witRefutes_5_67
theorem ld_nonimp_105_68 : NotImpliesLD Law_105 Law_68 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_105 witRefutes_25_68
theorem ld_nonimp_105_69 : NotImpliesLD Law_105 Law_69 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_105 witRefutes_5_69
theorem ld_nonimp_105_70 : NotImpliesLD Law_105 Law_70 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_105 witRefutes_25_70
theorem ld_nonimp_105_71 : NotImpliesLD Law_105 Law_71 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_105 witRefutes_5_71
theorem ld_nonimp_105_72 : NotImpliesLD Law_105 Law_72 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_105 witRefutes_25_72
theorem ld_nonimp_105_73 : NotImpliesLD Law_105 Law_73 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_105 witRefutes_5_73
theorem ld_nonimp_105_74 : NotImpliesLD Law_105 Law_74 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_105 witRefutes_25_74
theorem ld_imp_105_75 : ImpliesLD Law_105 Law_75 := fun α op hld h => (direct_11_75 α op hld (direct_105_11 α op hld h))
theorem ld_imp_105_76 : ImpliesLD Law_105 Law_76 := fun α op hld h => (direct_11_76 α op hld (direct_105_11 α op hld h))
theorem ld_imp_105_77 : ImpliesLD Law_105 Law_77 := fun α op hld h => (direct_11_77 α op hld (direct_105_11 α op hld h))
theorem ld_imp_105_78 : ImpliesLD Law_105 Law_78 := fun α op hld h => (direct_11_78 α op hld (direct_105_11 α op hld h))
theorem ld_imp_105_79 : ImpliesLD Law_105 Law_79 := fun α op hld h => (direct_11_79 α op hld (direct_105_11 α op hld h))
theorem ld_imp_105_80 : ImpliesLD Law_105 Law_80 := fun α op hld h => (direct_11_80 α op hld (direct_105_11 α op hld h))
theorem ld_nonimp_105_81 : NotImpliesLD Law_105 Law_81 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_105 witRefutes_0_81
theorem ld_nonimp_105_82 : NotImpliesLD Law_105 Law_82 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_105 witRefutes_0_82
theorem ld_nonimp_105_83 : NotImpliesLD Law_105 Law_83 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_105 witRefutes_0_83
theorem ld_nonimp_105_84 : NotImpliesLD Law_105 Law_84 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_105 witRefutes_0_84
theorem ld_nonimp_105_85 : NotImpliesLD Law_105 Law_85 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_105 witRefutes_5_85
theorem ld_nonimp_105_86 : NotImpliesLD Law_105 Law_86 := not_implies_of_model witOp_18 witIsLD_18 witHolds_18_105 witRefutes_18_86
theorem ld_nonimp_105_87 : NotImpliesLD Law_105 Law_87 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_105 witRefutes_5_87
theorem ld_nonimp_105_88 : NotImpliesLD Law_105 Law_88 := not_implies_of_model witOp_18 witIsLD_18 witHolds_18_105 witRefutes_18_88
theorem ld_nonimp_105_89 : NotImpliesLD Law_105 Law_89 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_105 witRefutes_0_89
theorem ld_nonimp_105_90 : NotImpliesLD Law_105 Law_90 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_105 witRefutes_4_90
theorem ld_nonimp_105_91 : NotImpliesLD Law_105 Law_91 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_105 witRefutes_5_91
theorem ld_nonimp_105_92 : NotImpliesLD Law_105 Law_92 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_105 witRefutes_0_92
theorem ld_nonimp_105_93 : NotImpliesLD Law_105 Law_93 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_105 witRefutes_0_93
theorem ld_nonimp_105_94 : NotImpliesLD Law_105 Law_94 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_105 witRefutes_4_94
theorem ld_nonimp_105_95 : NotImpliesLD Law_105 Law_95 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_105 witRefutes_4_95
theorem ld_nonimp_105_96 : NotImpliesLD Law_105 Law_96 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_105 witRefutes_0_96
theorem ld_nonimp_105_97 : NotImpliesLD Law_105 Law_97 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_105 witRefutes_0_97
theorem ld_nonimp_105_98 : NotImpliesLD Law_105 Law_98 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_105 witRefutes_0_98
theorem ld_nonimp_105_99 : NotImpliesLD Law_105 Law_99 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_105 witRefutes_5_99
theorem ld_nonimp_105_100 : NotImpliesLD Law_105 Law_100 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_105 witRefutes_5_100
theorem ld_nonimp_105_101 : NotImpliesLD Law_105 Law_101 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_105 witRefutes_0_101
theorem ld_nonimp_105_102 : NotImpliesLD Law_105 Law_102 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_105 witRefutes_0_102
theorem ld_nonimp_105_103 : NotImpliesLD Law_105 Law_103 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_105 witRefutes_4_103
theorem ld_nonimp_105_104 : NotImpliesLD Law_105 Law_104 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_105 witRefutes_4_104
theorem ld_nonimp_105_106 : NotImpliesLD Law_105 Law_106 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_105 witRefutes_0_106
theorem ld_imp_105_107 : ImpliesLD Law_105 Law_107 := direct_105_107
theorem ld_nonimp_105_108 : NotImpliesLD Law_105 Law_108 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_105 witRefutes_4_108
theorem ld_nonimp_105_109 : NotImpliesLD Law_105 Law_109 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_105 witRefutes_5_109
theorem ld_nonimp_105_110 : NotImpliesLD Law_105 Law_110 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_105 witRefutes_5_110
theorem ld_imp_105_111 : ImpliesLD Law_105 Law_111 := fun α op hld h => (direct_11_111 α op hld (direct_105_11 α op hld h))
theorem ld_nonimp_105_112 : NotImpliesLD Law_105 Law_112 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_105 witRefutes_4_112
theorem ld_nonimp_105_113 : NotImpliesLD Law_105 Law_113 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_105 witRefutes_5_113
theorem ld_nonimp_105_114 : NotImpliesLD Law_105 Law_114 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_105 witRefutes_0_114
theorem ld_nonimp_105_115 : NotImpliesLD Law_105 Law_115 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_105 witRefutes_0_115
theorem ld_nonimp_105_116 : NotImpliesLD Law_105 Law_116 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_105 witRefutes_5_116
theorem ld_nonimp_105_117 : NotImpliesLD Law_105 Law_117 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_105 witRefutes_0_117
theorem ld_nonimp_105_118 : NotImpliesLD Law_105 Law_118 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_105 witRefutes_0_118
theorem ld_nonimp_105_119 : NotImpliesLD Law_105 Law_119 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_105 witRefutes_0_119
theorem ld_imp_105_120 : ImpliesLD Law_105 Law_120 := fun α op hld h => (direct_11_120 α op hld (direct_105_11 α op hld h))
theorem ld_imp_105_121 : ImpliesLD Law_105 Law_121 := fun α op hld h => (direct_11_121 α op hld (direct_105_11 α op hld h))
theorem ld_nonimp_105_122 : NotImpliesLD Law_105 Law_122 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_105 witRefutes_5_122
theorem ld_nonimp_105_123 : NotImpliesLD Law_105 Law_123 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_105 witRefutes_5_123
theorem ld_imp_105_124 : ImpliesLD Law_105 Law_124 := fun α op hld h => (direct_11_124 α op hld (direct_105_11 α op hld h))
theorem ld_nonimp_105_125 : NotImpliesLD Law_105 Law_125 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_105 witRefutes_5_125
theorem ld_nonimp_105_126 : NotImpliesLD Law_105 Law_126 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_105 witRefutes_5_126
theorem ld_nonimp_105_127 : NotImpliesLD Law_105 Law_127 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_105 witRefutes_5_127
theorem ld_nonimp_105_128 : NotImpliesLD Law_105 Law_128 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_105 witRefutes_5_128
theorem ld_nonimp_105_129 : NotImpliesLD Law_105 Law_129 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_105 witRefutes_4_129
theorem ld_imp_105_130 : ImpliesLD Law_105 Law_130 := fun α op hld h => (direct_11_130 α op hld (direct_105_11 α op hld h))
theorem ld_imp_105_131 : ImpliesLD Law_105 Law_131 := fun α op hld h => (direct_11_131 α op hld (direct_105_11 α op hld h))
theorem ld_imp_105_132 : ImpliesLD Law_105 Law_132 := fun α op hld h => (direct_11_132 α op hld (direct_105_11 α op hld h))
theorem ld_imp_105_133 : ImpliesLD Law_105 Law_133 := fun α op hld h => (direct_11_133 α op hld (direct_105_11 α op hld h))
theorem ld_nonimp_105_134 : NotImpliesLD Law_105 Law_134 := not_implies_of_model witOp_18 witIsLD_18 witHolds_18_105 witRefutes_18_134
theorem ld_imp_105_135 : ImpliesLD Law_105 Law_135 := fun α op hld h => (direct_11_135 α op hld (direct_105_11 α op hld h))
theorem ld_imp_105_136 : ImpliesLD Law_105 Law_136 := fun α op hld h => (direct_11_136 α op hld (direct_105_11 α op hld h))
theorem ld_nonimp_105_137 : NotImpliesLD Law_105 Law_137 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_105 witRefutes_0_137
theorem ld_nonimp_105_138 : NotImpliesLD Law_105 Law_138 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_105 witRefutes_0_138
theorem ld_nonimp_105_139 : NotImpliesLD Law_105 Law_139 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_105 witRefutes_0_139
theorem ld_nonimp_105_140 : NotImpliesLD Law_105 Law_140 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_105 witRefutes_5_140
theorem ld_nonimp_105_141 : NotImpliesLD Law_105 Law_141 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_105 witRefutes_5_141
theorem ld_nonimp_105_142 : NotImpliesLD Law_105 Law_142 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_105 witRefutes_5_142
theorem ld_nonimp_105_143 : NotImpliesLD Law_105 Law_143 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_105 witRefutes_0_143
theorem ld_imp_105_144 : ImpliesLD Law_105 Law_144 := fun α op hld h => (direct_11_144 α op hld (direct_105_11 α op hld h))
theorem ld_nonimp_105_145 : NotImpliesLD Law_105 Law_145 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_105 witRefutes_5_145
theorem ld_nonimp_105_146 : NotImpliesLD Law_105 Law_146 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_105 witRefutes_5_146
theorem ld_nonimp_105_147 : NotImpliesLD Law_105 Law_147 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_105 witRefutes_5_147
theorem ld_nonimp_105_148 : NotImpliesLD Law_105 Law_148 := not_implies_of_model witOp_18 witIsLD_18 witHolds_18_105 witRefutes_18_148
theorem ld_nonimp_105_149 : NotImpliesLD Law_105 Law_149 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_105 witRefutes_0_149
theorem ld_nonimp_105_150 : NotImpliesLD Law_105 Law_150 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_105 witRefutes_0_150
theorem ld_nonimp_105_151 : NotImpliesLD Law_105 Law_151 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_105 witRefutes_0_151
theorem ld_imp_105_152 : ImpliesLD Law_105 Law_152 := fun α op hld h => (direct_0_152 α op hld (direct_105_0 α op hld h))
theorem ld_nonimp_105_153 : NotImpliesLD Law_105 Law_153 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_105 witRefutes_4_153
theorem ld_nonimp_105_154 : NotImpliesLD Law_105 Law_154 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_105 witRefutes_0_154
theorem ld_imp_105_155 : ImpliesLD Law_105 Law_155 := fun α op hld h => (direct_11_155 α op hld (direct_105_11 α op hld h))
theorem ld_imp_105_156 : ImpliesLD Law_105 Law_156 := fun α op hld h => (direct_11_156 α op hld (direct_105_11 α op hld h))
theorem ld_imp_105_157 : ImpliesLD Law_105 Law_157 := fun α op hld h => (direct_11_157 α op hld (direct_105_11 α op hld h))
theorem ld_imp_106_0 : ImpliesLD Law_106 Law_0 := direct_106_0
theorem ld_imp_106_1 : ImpliesLD Law_106 Law_1 := direct_106_1
theorem ld_imp_106_2 : ImpliesLD Law_106 Law_2 := direct_106_2
theorem ld_imp_106_3 : ImpliesLD Law_106 Law_3 := direct_106_3
theorem ld_imp_106_4 : ImpliesLD Law_106 Law_4 := direct_106_4
theorem ld_imp_106_5 : ImpliesLD Law_106 Law_5 := direct_106_5
theorem ld_imp_106_6 : ImpliesLD Law_106 Law_6 := direct_106_6
theorem ld_imp_106_7 : ImpliesLD Law_106 Law_7 := direct_106_7
theorem ld_imp_106_8 : ImpliesLD Law_106 Law_8 := direct_106_8
theorem ld_imp_106_9 : ImpliesLD Law_106 Law_9 := direct_106_9
theorem ld_imp_106_10 : ImpliesLD Law_106 Law_10 := direct_106_10
theorem ld_imp_106_11 : ImpliesLD Law_106 Law_11 := direct_106_11
theorem ld_imp_106_12 : ImpliesLD Law_106 Law_12 := direct_106_12
theorem ld_imp_106_13 : ImpliesLD Law_106 Law_13 := direct_106_13
theorem ld_imp_106_14 : ImpliesLD Law_106 Law_14 := direct_106_14
theorem ld_imp_106_15 : ImpliesLD Law_106 Law_15 := direct_106_15
theorem ld_imp_106_16 : ImpliesLD Law_106 Law_16 := direct_106_16
theorem ld_imp_106_17 : ImpliesLD Law_106 Law_17 := direct_106_17
theorem ld_imp_106_18 : ImpliesLD Law_106 Law_18 := direct_106_18
theorem ld_imp_106_19 : ImpliesLD Law_106 Law_19 := direct_106_19
theorem ld_imp_106_20 : ImpliesLD Law_106 Law_20 := direct_106_20
theorem ld_imp_106_21 : ImpliesLD Law_106 Law_21 := direct_106_21
theorem ld_imp_106_22 : ImpliesLD Law_106 Law_22 := direct_106_22
theorem ld_imp_106_23 : ImpliesLD Law_106 Law_23 := direct_106_23
theorem ld_imp_106_24 : ImpliesLD Law_106 Law_24 := fun α op hld h => (direct_1_24 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_25 : ImpliesLD Law_106 Law_25 := fun α op hld h => (direct_1_25 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_26 : ImpliesLD Law_106 Law_26 := fun α op hld h => (direct_1_26 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_27 : ImpliesLD Law_106 Law_27 := fun α op hld h => (direct_1_27 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_28 : ImpliesLD Law_106 Law_28 := fun α op hld h => (direct_1_28 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_29 : ImpliesLD Law_106 Law_29 := fun α op hld h => (direct_1_29 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_30 : ImpliesLD Law_106 Law_30 := fun α op hld h => (direct_1_30 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_31 : ImpliesLD Law_106 Law_31 := fun α op hld h => (direct_1_31 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_32 : ImpliesLD Law_106 Law_32 := fun α op hld h => (direct_1_32 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_33 : ImpliesLD Law_106 Law_33 := fun α op hld h => (direct_1_33 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_34 : ImpliesLD Law_106 Law_34 := fun α op hld h => (direct_1_34 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_35 : ImpliesLD Law_106 Law_35 := fun α op hld h => (direct_1_35 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_36 : ImpliesLD Law_106 Law_36 := fun α op hld h => (direct_1_36 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_37 : ImpliesLD Law_106 Law_37 := fun α op hld h => (direct_1_37 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_38 : ImpliesLD Law_106 Law_38 := fun α op hld h => (direct_1_38 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_39 : ImpliesLD Law_106 Law_39 := fun α op hld h => (direct_1_39 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_40 : ImpliesLD Law_106 Law_40 := fun α op hld h => (direct_1_40 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_41 : ImpliesLD Law_106 Law_41 := fun α op hld h => (direct_1_41 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_42 : ImpliesLD Law_106 Law_42 := fun α op hld h => (direct_1_42 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_43 : ImpliesLD Law_106 Law_43 := fun α op hld h => (direct_1_43 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_44 : ImpliesLD Law_106 Law_44 := fun α op hld h => (direct_1_44 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_45 : ImpliesLD Law_106 Law_45 := fun α op hld h => (direct_1_45 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_46 : ImpliesLD Law_106 Law_46 := fun α op hld h => (direct_1_46 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_47 : ImpliesLD Law_106 Law_47 := fun α op hld h => (direct_1_47 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_48 : ImpliesLD Law_106 Law_48 := fun α op hld h => (direct_1_48 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_49 : ImpliesLD Law_106 Law_49 := fun α op hld h => (direct_1_49 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_50 : ImpliesLD Law_106 Law_50 := fun α op hld h => (direct_1_50 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_51 : ImpliesLD Law_106 Law_51 := fun α op hld h => (direct_1_51 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_52 : ImpliesLD Law_106 Law_52 := fun α op hld h => (direct_1_52 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_53 : ImpliesLD Law_106 Law_53 := fun α op hld h => (direct_1_53 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_54 : ImpliesLD Law_106 Law_54 := fun α op hld h => (direct_1_54 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_55 : ImpliesLD Law_106 Law_55 := fun α op hld h => (direct_1_55 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_56 : ImpliesLD Law_106 Law_56 := fun α op hld h => (direct_1_56 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_57 : ImpliesLD Law_106 Law_57 := fun α op hld h => (direct_1_57 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_58 : ImpliesLD Law_106 Law_58 := fun α op hld h => (direct_1_58 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_59 : ImpliesLD Law_106 Law_59 := fun α op hld h => (direct_1_59 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_60 : ImpliesLD Law_106 Law_60 := fun α op hld h => (direct_1_60 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_61 : ImpliesLD Law_106 Law_61 := fun α op hld h => (direct_1_61 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_62 : ImpliesLD Law_106 Law_62 := fun α op hld h => (direct_1_62 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_63 : ImpliesLD Law_106 Law_63 := fun α op hld h => (direct_1_63 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_64 : ImpliesLD Law_106 Law_64 := fun α op hld h => (direct_1_64 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_65 : ImpliesLD Law_106 Law_65 := fun α op hld h => (direct_1_65 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_66 : ImpliesLD Law_106 Law_66 := fun α op hld h => (direct_1_66 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_67 : ImpliesLD Law_106 Law_67 := fun α op hld h => (direct_1_67 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_68 : ImpliesLD Law_106 Law_68 := fun α op hld h => (direct_1_68 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_69 : ImpliesLD Law_106 Law_69 := fun α op hld h => (direct_1_69 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_70 : ImpliesLD Law_106 Law_70 := fun α op hld h => (direct_1_70 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_71 : ImpliesLD Law_106 Law_71 := fun α op hld h => (direct_1_71 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_72 : ImpliesLD Law_106 Law_72 := fun α op hld h => (direct_1_72 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_73 : ImpliesLD Law_106 Law_73 := fun α op hld h => (direct_1_73 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_74 : ImpliesLD Law_106 Law_74 := fun α op hld h => (direct_1_74 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_75 : ImpliesLD Law_106 Law_75 := fun α op hld h => (direct_1_75 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_76 : ImpliesLD Law_106 Law_76 := fun α op hld h => (direct_1_76 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_77 : ImpliesLD Law_106 Law_77 := fun α op hld h => (direct_1_77 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_78 : ImpliesLD Law_106 Law_78 := fun α op hld h => (direct_1_78 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_79 : ImpliesLD Law_106 Law_79 := fun α op hld h => (direct_1_79 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_80 : ImpliesLD Law_106 Law_80 := fun α op hld h => (direct_1_80 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_81 : ImpliesLD Law_106 Law_81 := fun α op hld h => (direct_1_81 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_82 : ImpliesLD Law_106 Law_82 := fun α op hld h => (direct_1_82 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_83 : ImpliesLD Law_106 Law_83 := fun α op hld h => (direct_1_83 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_84 : ImpliesLD Law_106 Law_84 := fun α op hld h => (direct_1_84 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_85 : ImpliesLD Law_106 Law_85 := fun α op hld h => (direct_1_85 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_86 : ImpliesLD Law_106 Law_86 := fun α op hld h => (direct_1_86 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_87 : ImpliesLD Law_106 Law_87 := fun α op hld h => (direct_1_87 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_88 : ImpliesLD Law_106 Law_88 := fun α op hld h => (direct_1_88 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_89 : ImpliesLD Law_106 Law_89 := fun α op hld h => (direct_1_89 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_90 : ImpliesLD Law_106 Law_90 := fun α op hld h => (direct_1_90 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_91 : ImpliesLD Law_106 Law_91 := fun α op hld h => (direct_1_91 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_92 : ImpliesLD Law_106 Law_92 := fun α op hld h => (direct_1_92 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_93 : ImpliesLD Law_106 Law_93 := fun α op hld h => (direct_1_93 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_94 : ImpliesLD Law_106 Law_94 := fun α op hld h => (direct_1_94 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_95 : ImpliesLD Law_106 Law_95 := fun α op hld h => (direct_1_95 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_96 : ImpliesLD Law_106 Law_96 := fun α op hld h => (direct_1_96 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_97 : ImpliesLD Law_106 Law_97 := fun α op hld h => (direct_1_97 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_98 : ImpliesLD Law_106 Law_98 := fun α op hld h => (direct_1_98 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_99 : ImpliesLD Law_106 Law_99 := fun α op hld h => (direct_1_99 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_100 : ImpliesLD Law_106 Law_100 := fun α op hld h => (direct_1_100 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_101 : ImpliesLD Law_106 Law_101 := fun α op hld h => (direct_1_101 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_102 : ImpliesLD Law_106 Law_102 := fun α op hld h => (direct_1_102 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_103 : ImpliesLD Law_106 Law_103 := fun α op hld h => (direct_1_103 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_104 : ImpliesLD Law_106 Law_104 := fun α op hld h => (direct_1_104 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_105 : ImpliesLD Law_106 Law_105 := fun α op hld h => (direct_1_105 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_107 : ImpliesLD Law_106 Law_107 := fun α op hld h => (direct_1_107 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_108 : ImpliesLD Law_106 Law_108 := fun α op hld h => (direct_1_108 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_109 : ImpliesLD Law_106 Law_109 := fun α op hld h => (direct_1_109 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_110 : ImpliesLD Law_106 Law_110 := fun α op hld h => (direct_1_110 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_111 : ImpliesLD Law_106 Law_111 := fun α op hld h => (direct_1_111 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_112 : ImpliesLD Law_106 Law_112 := fun α op hld h => (direct_1_112 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_113 : ImpliesLD Law_106 Law_113 := fun α op hld h => (direct_1_113 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_114 : ImpliesLD Law_106 Law_114 := fun α op hld h => (direct_1_114 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_115 : ImpliesLD Law_106 Law_115 := direct_106_115
theorem ld_imp_106_116 : ImpliesLD Law_106 Law_116 := fun α op hld h => (direct_1_116 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_117 : ImpliesLD Law_106 Law_117 := fun α op hld h => (direct_1_117 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_118 : ImpliesLD Law_106 Law_118 := fun α op hld h => (direct_1_118 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_119 : ImpliesLD Law_106 Law_119 := fun α op hld h => (direct_1_119 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_120 : ImpliesLD Law_106 Law_120 := fun α op hld h => (direct_1_120 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_121 : ImpliesLD Law_106 Law_121 := fun α op hld h => (direct_1_121 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_122 : ImpliesLD Law_106 Law_122 := fun α op hld h => (direct_1_122 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_123 : ImpliesLD Law_106 Law_123 := fun α op hld h => (direct_1_123 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_124 : ImpliesLD Law_106 Law_124 := fun α op hld h => (direct_1_124 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_125 : ImpliesLD Law_106 Law_125 := fun α op hld h => (direct_1_125 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_126 : ImpliesLD Law_106 Law_126 := fun α op hld h => (direct_1_126 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_127 : ImpliesLD Law_106 Law_127 := fun α op hld h => (direct_1_127 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_128 : ImpliesLD Law_106 Law_128 := fun α op hld h => (direct_1_128 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_129 : ImpliesLD Law_106 Law_129 := fun α op hld h => (direct_1_129 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_130 : ImpliesLD Law_106 Law_130 := fun α op hld h => (direct_1_130 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_131 : ImpliesLD Law_106 Law_131 := fun α op hld h => (direct_1_131 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_132 : ImpliesLD Law_106 Law_132 := fun α op hld h => (direct_1_132 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_133 : ImpliesLD Law_106 Law_133 := fun α op hld h => (direct_1_133 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_134 : ImpliesLD Law_106 Law_134 := fun α op hld h => (direct_1_134 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_135 : ImpliesLD Law_106 Law_135 := fun α op hld h => (direct_1_135 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_136 : ImpliesLD Law_106 Law_136 := fun α op hld h => (direct_1_136 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_137 : ImpliesLD Law_106 Law_137 := fun α op hld h => (direct_1_137 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_138 : ImpliesLD Law_106 Law_138 := fun α op hld h => (direct_1_138 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_139 : ImpliesLD Law_106 Law_139 := fun α op hld h => (direct_1_139 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_140 : ImpliesLD Law_106 Law_140 := fun α op hld h => (direct_1_140 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_141 : ImpliesLD Law_106 Law_141 := fun α op hld h => (direct_1_141 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_142 : ImpliesLD Law_106 Law_142 := fun α op hld h => (direct_1_142 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_143 : ImpliesLD Law_106 Law_143 := fun α op hld h => (direct_1_143 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_144 : ImpliesLD Law_106 Law_144 := fun α op hld h => (direct_1_144 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_145 : ImpliesLD Law_106 Law_145 := fun α op hld h => (direct_1_145 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_146 : ImpliesLD Law_106 Law_146 := fun α op hld h => (direct_1_146 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_147 : ImpliesLD Law_106 Law_147 := fun α op hld h => (direct_1_147 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_148 : ImpliesLD Law_106 Law_148 := fun α op hld h => (direct_1_148 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_149 : ImpliesLD Law_106 Law_149 := fun α op hld h => (direct_1_149 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_150 : ImpliesLD Law_106 Law_150 := fun α op hld h => (direct_1_150 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_151 : ImpliesLD Law_106 Law_151 := fun α op hld h => (direct_1_151 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_152 : ImpliesLD Law_106 Law_152 := fun α op hld h => (direct_0_152 α op hld (direct_106_0 α op hld h))
theorem ld_imp_106_153 : ImpliesLD Law_106 Law_153 := fun α op hld h => (direct_1_153 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_154 : ImpliesLD Law_106 Law_154 := fun α op hld h => (direct_1_154 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_155 : ImpliesLD Law_106 Law_155 := fun α op hld h => (direct_1_155 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_156 : ImpliesLD Law_106 Law_156 := fun α op hld h => (direct_1_156 α op hld (direct_106_1 α op hld h))
theorem ld_imp_106_157 : ImpliesLD Law_106 Law_157 := fun α op hld h => (direct_1_157 α op hld (direct_106_1 α op hld h))
theorem ld_imp_107_0 : ImpliesLD Law_107 Law_0 := direct_107_0
theorem ld_nonimp_107_1 : NotImpliesLD Law_107 Law_1 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_107 witRefutes_0_1
theorem ld_nonimp_107_2 : NotImpliesLD Law_107 Law_2 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_107 witRefutes_0_2
theorem ld_nonimp_107_3 : NotImpliesLD Law_107 Law_3 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_107 witRefutes_0_3
theorem ld_nonimp_107_4 : NotImpliesLD Law_107 Law_4 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_107 witRefutes_5_4
theorem ld_nonimp_107_5 : NotImpliesLD Law_107 Law_5 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_107 witRefutes_5_5
theorem ld_nonimp_107_6 : NotImpliesLD Law_107 Law_6 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_107 witRefutes_4_6
theorem ld_imp_107_7 : ImpliesLD Law_107 Law_7 := direct_107_7
theorem ld_nonimp_107_8 : NotImpliesLD Law_107 Law_8 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_107 witRefutes_0_8
theorem ld_nonimp_107_9 : NotImpliesLD Law_107 Law_9 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_107 witRefutes_0_9
theorem ld_nonimp_107_10 : NotImpliesLD Law_107 Law_10 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_107 witRefutes_4_10
theorem ld_imp_107_11 : ImpliesLD Law_107 Law_11 := direct_107_11
theorem ld_nonimp_107_12 : NotImpliesLD Law_107 Law_12 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_107 witRefutes_4_12
theorem ld_imp_107_13 : ImpliesLD Law_107 Law_13 := direct_107_13
theorem ld_nonimp_107_14 : NotImpliesLD Law_107 Law_14 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_107 witRefutes_5_14
theorem ld_nonimp_107_15 : NotImpliesLD Law_107 Law_15 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_107 witRefutes_0_15
theorem ld_nonimp_107_16 : NotImpliesLD Law_107 Law_16 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_107 witRefutes_0_16
theorem ld_nonimp_107_17 : NotImpliesLD Law_107 Law_17 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_107 witRefutes_0_17
theorem ld_nonimp_107_18 : NotImpliesLD Law_107 Law_18 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_107 witRefutes_5_18
theorem ld_nonimp_107_19 : NotImpliesLD Law_107 Law_19 := not_implies_of_model witOp_18 witIsLD_18 witHolds_18_107 witRefutes_18_19
theorem ld_nonimp_107_20 : NotImpliesLD Law_107 Law_20 := not_implies_of_model witOp_18 witIsLD_18 witHolds_18_107 witRefutes_18_20
theorem ld_nonimp_107_21 : NotImpliesLD Law_107 Law_21 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_107 witRefutes_5_21
theorem ld_nonimp_107_22 : NotImpliesLD Law_107 Law_22 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_107 witRefutes_25_22
theorem ld_imp_107_23 : ImpliesLD Law_107 Law_23 := direct_107_23
theorem ld_nonimp_107_24 : NotImpliesLD Law_107 Law_24 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_107 witRefutes_0_24
theorem ld_nonimp_107_25 : NotImpliesLD Law_107 Law_25 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_107 witRefutes_5_25
theorem ld_nonimp_107_26 : NotImpliesLD Law_107 Law_26 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_107 witRefutes_5_26
theorem ld_nonimp_107_27 : NotImpliesLD Law_107 Law_27 := not_implies_of_model witOp_18 witIsLD_18 witHolds_18_107 witRefutes_18_27
theorem ld_nonimp_107_28 : NotImpliesLD Law_107 Law_28 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_107 witRefutes_5_28
theorem ld_nonimp_107_29 : NotImpliesLD Law_107 Law_29 := not_implies_of_model witOp_18 witIsLD_18 witHolds_18_107 witRefutes_18_29
theorem ld_nonimp_107_30 : NotImpliesLD Law_107 Law_30 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_107 witRefutes_5_30
theorem ld_nonimp_107_31 : NotImpliesLD Law_107 Law_31 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_107 witRefutes_25_31
theorem ld_nonimp_107_32 : NotImpliesLD Law_107 Law_32 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_107 witRefutes_5_32
theorem ld_nonimp_107_33 : NotImpliesLD Law_107 Law_33 := not_implies_of_model witOp_29 witIsLD_29 witHolds_29_107 witRefutes_29_33
theorem ld_nonimp_107_34 : NotImpliesLD Law_107 Law_34 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_107 witRefutes_5_34
theorem ld_nonimp_107_35 : NotImpliesLD Law_107 Law_35 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_107 witRefutes_25_35
theorem ld_nonimp_107_36 : NotImpliesLD Law_107 Law_36 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_107 witRefutes_5_36
theorem ld_nonimp_107_37 : NotImpliesLD Law_107 Law_37 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_107 witRefutes_25_37
theorem ld_nonimp_107_38 : NotImpliesLD Law_107 Law_38 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_107 witRefutes_5_38
theorem ld_nonimp_107_39 : NotImpliesLD Law_107 Law_39 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_107 witRefutes_25_39
theorem ld_nonimp_107_40 : NotImpliesLD Law_107 Law_40 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_107 witRefutes_5_40
theorem ld_nonimp_107_41 : NotImpliesLD Law_107 Law_41 := not_implies_of_model witOp_29 witIsLD_29 witHolds_29_107 witRefutes_29_41
theorem ld_nonimp_107_42 : NotImpliesLD Law_107 Law_42 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_107 witRefutes_25_42
theorem ld_nonimp_107_43 : NotImpliesLD Law_107 Law_43 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_107 witRefutes_5_43
theorem ld_nonimp_107_44 : NotImpliesLD Law_107 Law_44 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_107 witRefutes_25_44
theorem ld_nonimp_107_45 : NotImpliesLD Law_107 Law_45 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_107 witRefutes_5_45
theorem ld_nonimp_107_46 : NotImpliesLD Law_107 Law_46 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_107 witRefutes_25_46
theorem ld_nonimp_107_47 : NotImpliesLD Law_107 Law_47 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_107 witRefutes_5_47
theorem ld_nonimp_107_48 : NotImpliesLD Law_107 Law_48 := not_implies_of_model witOp_29 witIsLD_29 witHolds_29_107 witRefutes_29_48
theorem ld_nonimp_107_49 : NotImpliesLD Law_107 Law_49 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_107 witRefutes_5_49
theorem ld_nonimp_107_50 : NotImpliesLD Law_107 Law_50 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_107 witRefutes_25_50
theorem ld_nonimp_107_51 : NotImpliesLD Law_107 Law_51 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_107 witRefutes_5_51
theorem ld_nonimp_107_52 : NotImpliesLD Law_107 Law_52 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_107 witRefutes_25_52
theorem ld_nonimp_107_53 : NotImpliesLD Law_107 Law_53 := not_implies_of_model witOp_29 witIsLD_29 witHolds_29_107 witRefutes_29_53
theorem ld_nonimp_107_54 : NotImpliesLD Law_107 Law_54 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_107 witRefutes_0_54
theorem ld_nonimp_107_55 : NotImpliesLD Law_107 Law_55 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_107 witRefutes_0_55
theorem ld_nonimp_107_56 : NotImpliesLD Law_107 Law_56 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_107 witRefutes_0_56
theorem ld_nonimp_107_57 : NotImpliesLD Law_107 Law_57 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_107 witRefutes_0_57
theorem ld_nonimp_107_58 : NotImpliesLD Law_107 Law_58 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_107 witRefutes_5_58
theorem ld_nonimp_107_59 : NotImpliesLD Law_107 Law_59 := not_implies_of_model witOp_18 witIsLD_18 witHolds_18_107 witRefutes_18_59
theorem ld_nonimp_107_60 : NotImpliesLD Law_107 Law_60 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_107 witRefutes_5_60
theorem ld_nonimp_107_61 : NotImpliesLD Law_107 Law_61 := not_implies_of_model witOp_18 witIsLD_18 witHolds_18_107 witRefutes_18_61
theorem ld_nonimp_107_62 : NotImpliesLD Law_107 Law_62 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_107 witRefutes_5_62
theorem ld_nonimp_107_63 : NotImpliesLD Law_107 Law_63 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_107 witRefutes_5_63
theorem ld_nonimp_107_64 : NotImpliesLD Law_107 Law_64 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_107 witRefutes_25_64
theorem ld_nonimp_107_65 : NotImpliesLD Law_107 Law_65 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_107 witRefutes_5_65
theorem ld_nonimp_107_66 : NotImpliesLD Law_107 Law_66 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_107 witRefutes_25_66
theorem ld_nonimp_107_67 : NotImpliesLD Law_107 Law_67 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_107 witRefutes_5_67
theorem ld_nonimp_107_68 : NotImpliesLD Law_107 Law_68 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_107 witRefutes_25_68
theorem ld_nonimp_107_69 : NotImpliesLD Law_107 Law_69 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_107 witRefutes_5_69
theorem ld_nonimp_107_70 : NotImpliesLD Law_107 Law_70 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_107 witRefutes_25_70
theorem ld_nonimp_107_71 : NotImpliesLD Law_107 Law_71 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_107 witRefutes_5_71
theorem ld_nonimp_107_72 : NotImpliesLD Law_107 Law_72 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_107 witRefutes_25_72
theorem ld_nonimp_107_73 : NotImpliesLD Law_107 Law_73 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_107 witRefutes_5_73
theorem ld_nonimp_107_74 : NotImpliesLD Law_107 Law_74 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_107 witRefutes_25_74
theorem ld_imp_107_75 : ImpliesLD Law_107 Law_75 := fun α op hld h => (direct_11_75 α op hld (direct_107_11 α op hld h))
theorem ld_imp_107_76 : ImpliesLD Law_107 Law_76 := fun α op hld h => (direct_11_76 α op hld (direct_107_11 α op hld h))
theorem ld_imp_107_77 : ImpliesLD Law_107 Law_77 := fun α op hld h => (direct_11_77 α op hld (direct_107_11 α op hld h))
theorem ld_imp_107_78 : ImpliesLD Law_107 Law_78 := fun α op hld h => (direct_11_78 α op hld (direct_107_11 α op hld h))
theorem ld_imp_107_79 : ImpliesLD Law_107 Law_79 := fun α op hld h => (direct_11_79 α op hld (direct_107_11 α op hld h))
theorem ld_imp_107_80 : ImpliesLD Law_107 Law_80 := fun α op hld h => (direct_11_80 α op hld (direct_107_11 α op hld h))
theorem ld_nonimp_107_81 : NotImpliesLD Law_107 Law_81 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_107 witRefutes_0_81
theorem ld_nonimp_107_82 : NotImpliesLD Law_107 Law_82 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_107 witRefutes_0_82
theorem ld_nonimp_107_83 : NotImpliesLD Law_107 Law_83 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_107 witRefutes_0_83
theorem ld_nonimp_107_84 : NotImpliesLD Law_107 Law_84 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_107 witRefutes_0_84
theorem ld_nonimp_107_85 : NotImpliesLD Law_107 Law_85 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_107 witRefutes_5_85
theorem ld_nonimp_107_86 : NotImpliesLD Law_107 Law_86 := not_implies_of_model witOp_18 witIsLD_18 witHolds_18_107 witRefutes_18_86
theorem ld_nonimp_107_87 : NotImpliesLD Law_107 Law_87 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_107 witRefutes_5_87
theorem ld_nonimp_107_88 : NotImpliesLD Law_107 Law_88 := not_implies_of_model witOp_18 witIsLD_18 witHolds_18_107 witRefutes_18_88
theorem ld_nonimp_107_89 : NotImpliesLD Law_107 Law_89 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_107 witRefutes_0_89
theorem ld_nonimp_107_90 : NotImpliesLD Law_107 Law_90 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_107 witRefutes_4_90
theorem ld_nonimp_107_91 : NotImpliesLD Law_107 Law_91 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_107 witRefutes_5_91
theorem ld_nonimp_107_92 : NotImpliesLD Law_107 Law_92 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_107 witRefutes_0_92
theorem ld_nonimp_107_93 : NotImpliesLD Law_107 Law_93 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_107 witRefutes_0_93
theorem ld_nonimp_107_94 : NotImpliesLD Law_107 Law_94 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_107 witRefutes_4_94
theorem ld_nonimp_107_95 : NotImpliesLD Law_107 Law_95 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_107 witRefutes_4_95
theorem ld_nonimp_107_96 : NotImpliesLD Law_107 Law_96 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_107 witRefutes_0_96
theorem ld_nonimp_107_97 : NotImpliesLD Law_107 Law_97 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_107 witRefutes_0_97
theorem ld_nonimp_107_98 : NotImpliesLD Law_107 Law_98 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_107 witRefutes_0_98
theorem ld_nonimp_107_99 : NotImpliesLD Law_107 Law_99 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_107 witRefutes_5_99
theorem ld_nonimp_107_100 : NotImpliesLD Law_107 Law_100 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_107 witRefutes_5_100
theorem ld_nonimp_107_101 : NotImpliesLD Law_107 Law_101 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_107 witRefutes_0_101
theorem ld_nonimp_107_102 : NotImpliesLD Law_107 Law_102 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_107 witRefutes_0_102
theorem ld_nonimp_107_103 : NotImpliesLD Law_107 Law_103 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_107 witRefutes_4_103
theorem ld_nonimp_107_104 : NotImpliesLD Law_107 Law_104 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_107 witRefutes_4_104
theorem ld_imp_107_105 : ImpliesLD Law_107 Law_105 := direct_107_105
theorem ld_nonimp_107_106 : NotImpliesLD Law_107 Law_106 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_107 witRefutes_0_106
theorem ld_nonimp_107_108 : NotImpliesLD Law_107 Law_108 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_107 witRefutes_4_108
theorem ld_nonimp_107_109 : NotImpliesLD Law_107 Law_109 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_107 witRefutes_5_109
theorem ld_nonimp_107_110 : NotImpliesLD Law_107 Law_110 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_107 witRefutes_5_110
theorem ld_imp_107_111 : ImpliesLD Law_107 Law_111 := fun α op hld h => (direct_11_111 α op hld (direct_107_11 α op hld h))
theorem ld_nonimp_107_112 : NotImpliesLD Law_107 Law_112 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_107 witRefutes_4_112
theorem ld_nonimp_107_113 : NotImpliesLD Law_107 Law_113 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_107 witRefutes_5_113
theorem ld_nonimp_107_114 : NotImpliesLD Law_107 Law_114 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_107 witRefutes_0_114
theorem ld_nonimp_107_115 : NotImpliesLD Law_107 Law_115 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_107 witRefutes_0_115
theorem ld_nonimp_107_116 : NotImpliesLD Law_107 Law_116 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_107 witRefutes_5_116
theorem ld_nonimp_107_117 : NotImpliesLD Law_107 Law_117 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_107 witRefutes_0_117
theorem ld_nonimp_107_118 : NotImpliesLD Law_107 Law_118 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_107 witRefutes_0_118
theorem ld_nonimp_107_119 : NotImpliesLD Law_107 Law_119 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_107 witRefutes_0_119
theorem ld_imp_107_120 : ImpliesLD Law_107 Law_120 := fun α op hld h => (direct_11_120 α op hld (direct_107_11 α op hld h))
theorem ld_imp_107_121 : ImpliesLD Law_107 Law_121 := fun α op hld h => (direct_11_121 α op hld (direct_107_11 α op hld h))
theorem ld_nonimp_107_122 : NotImpliesLD Law_107 Law_122 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_107 witRefutes_5_122
theorem ld_nonimp_107_123 : NotImpliesLD Law_107 Law_123 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_107 witRefutes_5_123
theorem ld_imp_107_124 : ImpliesLD Law_107 Law_124 := fun α op hld h => (direct_11_124 α op hld (direct_107_11 α op hld h))
theorem ld_nonimp_107_125 : NotImpliesLD Law_107 Law_125 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_107 witRefutes_5_125
theorem ld_nonimp_107_126 : NotImpliesLD Law_107 Law_126 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_107 witRefutes_5_126
theorem ld_nonimp_107_127 : NotImpliesLD Law_107 Law_127 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_107 witRefutes_5_127
theorem ld_nonimp_107_128 : NotImpliesLD Law_107 Law_128 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_107 witRefutes_5_128
theorem ld_nonimp_107_129 : NotImpliesLD Law_107 Law_129 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_107 witRefutes_4_129
theorem ld_imp_107_130 : ImpliesLD Law_107 Law_130 := fun α op hld h => (direct_11_130 α op hld (direct_107_11 α op hld h))
theorem ld_imp_107_131 : ImpliesLD Law_107 Law_131 := fun α op hld h => (direct_11_131 α op hld (direct_107_11 α op hld h))
theorem ld_imp_107_132 : ImpliesLD Law_107 Law_132 := fun α op hld h => (direct_11_132 α op hld (direct_107_11 α op hld h))
theorem ld_imp_107_133 : ImpliesLD Law_107 Law_133 := fun α op hld h => (direct_11_133 α op hld (direct_107_11 α op hld h))
theorem ld_nonimp_107_134 : NotImpliesLD Law_107 Law_134 := not_implies_of_model witOp_18 witIsLD_18 witHolds_18_107 witRefutes_18_134
theorem ld_imp_107_135 : ImpliesLD Law_107 Law_135 := fun α op hld h => (direct_11_135 α op hld (direct_107_11 α op hld h))
theorem ld_imp_107_136 : ImpliesLD Law_107 Law_136 := fun α op hld h => (direct_11_136 α op hld (direct_107_11 α op hld h))
theorem ld_nonimp_107_137 : NotImpliesLD Law_107 Law_137 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_107 witRefutes_0_137
theorem ld_nonimp_107_138 : NotImpliesLD Law_107 Law_138 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_107 witRefutes_0_138
theorem ld_nonimp_107_139 : NotImpliesLD Law_107 Law_139 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_107 witRefutes_0_139
theorem ld_nonimp_107_140 : NotImpliesLD Law_107 Law_140 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_107 witRefutes_5_140
theorem ld_nonimp_107_141 : NotImpliesLD Law_107 Law_141 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_107 witRefutes_5_141
theorem ld_nonimp_107_142 : NotImpliesLD Law_107 Law_142 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_107 witRefutes_5_142
theorem ld_nonimp_107_143 : NotImpliesLD Law_107 Law_143 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_107 witRefutes_0_143
theorem ld_imp_107_144 : ImpliesLD Law_107 Law_144 := fun α op hld h => (direct_11_144 α op hld (direct_107_11 α op hld h))
theorem ld_nonimp_107_145 : NotImpliesLD Law_107 Law_145 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_107 witRefutes_5_145
theorem ld_nonimp_107_146 : NotImpliesLD Law_107 Law_146 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_107 witRefutes_5_146
theorem ld_nonimp_107_147 : NotImpliesLD Law_107 Law_147 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_107 witRefutes_5_147
theorem ld_nonimp_107_148 : NotImpliesLD Law_107 Law_148 := not_implies_of_model witOp_18 witIsLD_18 witHolds_18_107 witRefutes_18_148
theorem ld_nonimp_107_149 : NotImpliesLD Law_107 Law_149 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_107 witRefutes_0_149
theorem ld_nonimp_107_150 : NotImpliesLD Law_107 Law_150 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_107 witRefutes_0_150
theorem ld_nonimp_107_151 : NotImpliesLD Law_107 Law_151 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_107 witRefutes_0_151
theorem ld_imp_107_152 : ImpliesLD Law_107 Law_152 := fun α op hld h => (direct_0_152 α op hld (direct_107_0 α op hld h))
theorem ld_nonimp_107_153 : NotImpliesLD Law_107 Law_153 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_107 witRefutes_4_153
theorem ld_nonimp_107_154 : NotImpliesLD Law_107 Law_154 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_107 witRefutes_0_154
theorem ld_imp_107_155 : ImpliesLD Law_107 Law_155 := fun α op hld h => (direct_11_155 α op hld (direct_107_11 α op hld h))
theorem ld_imp_107_156 : ImpliesLD Law_107 Law_156 := fun α op hld h => (direct_11_156 α op hld (direct_107_11 α op hld h))
theorem ld_imp_107_157 : ImpliesLD Law_107 Law_157 := fun α op hld h => (direct_11_157 α op hld (direct_107_11 α op hld h))

end SimplexLaver.LDAtlas
