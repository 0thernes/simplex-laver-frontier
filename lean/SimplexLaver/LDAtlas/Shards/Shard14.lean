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
# LD-ETP Pairwise Resolution Shard 14 (Source Laws `84 .. 89`)
-/

@[expose] public section
namespace SimplexLaver.LDAtlas

theorem ld_imp_84_0 : ImpliesLD Law_84 Law_0 := direct_84_0
theorem ld_nonimp_84_1 : NotImpliesLD Law_84 Law_1 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_84 witRefutes_4_1
theorem ld_nonimp_84_2 : NotImpliesLD Law_84 Law_2 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_84 witRefutes_25_2
theorem ld_nonimp_84_3 : NotImpliesLD Law_84 Law_3 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_84 witRefutes_25_3
theorem ld_nonimp_84_4 : NotImpliesLD Law_84 Law_4 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_84 witRefutes_25_4
theorem ld_nonimp_84_5 : NotImpliesLD Law_84 Law_5 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_84 witRefutes_25_5
theorem ld_nonimp_84_6 : NotImpliesLD Law_84 Law_6 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_84 witRefutes_4_6
theorem ld_nonimp_84_7 : NotImpliesLD Law_84 Law_7 := not_implies_of_model witOp_41 witIsLD_41 witHolds_41_84 witRefutes_41_7
theorem ld_nonimp_84_8 : NotImpliesLD Law_84 Law_8 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_84 witRefutes_4_8
theorem ld_nonimp_84_9 : NotImpliesLD Law_84 Law_9 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_84 witRefutes_25_9
theorem ld_nonimp_84_10 : NotImpliesLD Law_84 Law_10 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_84 witRefutes_4_10
theorem ld_nonimp_84_11 : NotImpliesLD Law_84 Law_11 := not_implies_of_model witOp_26 witIsLD_26 witHolds_26_84 witRefutes_26_11
theorem ld_nonimp_84_12 : NotImpliesLD Law_84 Law_12 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_84 witRefutes_4_12
theorem ld_nonimp_84_13 : NotImpliesLD Law_84 Law_13 := not_implies_of_model witOp_28 witIsLD_28 witHolds_28_84 witRefutes_28_13
theorem ld_nonimp_84_14 : NotImpliesLD Law_84 Law_14 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_84 witRefutes_25_14
theorem ld_imp_84_15 : ImpliesLD Law_84 Law_15 := direct_84_15
theorem ld_nonimp_84_16 : NotImpliesLD Law_84 Law_16 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_84 witRefutes_25_16
theorem ld_imp_84_17 : ImpliesLD Law_84 Law_17 := fun α op hld h => (direct_15_17 α op hld (direct_84_15 α op hld h))
theorem ld_nonimp_84_18 : NotImpliesLD Law_84 Law_18 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_84 witRefutes_25_18
theorem ld_nonimp_84_19 : NotImpliesLD Law_84 Law_19 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_84 witRefutes_25_19
theorem ld_nonimp_84_20 : NotImpliesLD Law_84 Law_20 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_84 witRefutes_25_20
theorem ld_nonimp_84_21 : NotImpliesLD Law_84 Law_21 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_84 witRefutes_25_21
theorem ld_nonimp_84_22 : NotImpliesLD Law_84 Law_22 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_84 witRefutes_25_22
theorem ld_nonimp_84_23 : NotImpliesLD Law_84 Law_23 := not_implies_of_model witOp_28 witIsLD_28 witHolds_28_84 witRefutes_28_23
theorem ld_nonimp_84_24 : NotImpliesLD Law_84 Law_24 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_84 witRefutes_25_24
theorem ld_imp_84_25 : ImpliesLD Law_84 Law_25 := fun α op hld h => (direct_15_25 α op hld (direct_84_15 α op hld h))
theorem ld_nonimp_84_26 : NotImpliesLD Law_84 Law_26 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_84 witRefutes_25_26
theorem ld_imp_84_27 : ImpliesLD Law_84 Law_27 := fun α op hld h => (direct_15_27 α op hld (direct_84_15 α op hld h))
theorem ld_nonimp_84_28 : NotImpliesLD Law_84 Law_28 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_84 witRefutes_25_28
theorem ld_nonimp_84_29 : NotImpliesLD Law_84 Law_29 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_84 witRefutes_25_29
theorem ld_imp_84_30 : ImpliesLD Law_84 Law_30 := fun α op hld h => (direct_15_30 α op hld (direct_84_15 α op hld h))
theorem ld_nonimp_84_31 : NotImpliesLD Law_84 Law_31 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_84 witRefutes_25_31
theorem ld_nonimp_84_32 : NotImpliesLD Law_84 Law_32 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_84 witRefutes_25_32
theorem ld_imp_84_33 : ImpliesLD Law_84 Law_33 := fun α op hld h => (direct_15_33 α op hld (direct_84_15 α op hld h))
theorem ld_nonimp_84_34 : NotImpliesLD Law_84 Law_34 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_84 witRefutes_25_34
theorem ld_nonimp_84_35 : NotImpliesLD Law_84 Law_35 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_84 witRefutes_25_35
theorem ld_nonimp_84_36 : NotImpliesLD Law_84 Law_36 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_84 witRefutes_25_36
theorem ld_nonimp_84_37 : NotImpliesLD Law_84 Law_37 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_84 witRefutes_25_37
theorem ld_imp_84_38 : ImpliesLD Law_84 Law_38 := fun α op hld h => (direct_15_38 α op hld (direct_84_15 α op hld h))
theorem ld_nonimp_84_39 : NotImpliesLD Law_84 Law_39 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_84 witRefutes_25_39
theorem ld_nonimp_84_40 : NotImpliesLD Law_84 Law_40 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_84 witRefutes_25_40
theorem ld_imp_84_41 : ImpliesLD Law_84 Law_41 := fun α op hld h => (direct_15_41 α op hld (direct_84_15 α op hld h))
theorem ld_nonimp_84_42 : NotImpliesLD Law_84 Law_42 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_84 witRefutes_25_42
theorem ld_nonimp_84_43 : NotImpliesLD Law_84 Law_43 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_84 witRefutes_25_43
theorem ld_nonimp_84_44 : NotImpliesLD Law_84 Law_44 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_84 witRefutes_25_44
theorem ld_imp_84_45 : ImpliesLD Law_84 Law_45 := fun α op hld h => (direct_15_45 α op hld (direct_84_15 α op hld h))
theorem ld_nonimp_84_46 : NotImpliesLD Law_84 Law_46 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_84 witRefutes_25_46
theorem ld_nonimp_84_47 : NotImpliesLD Law_84 Law_47 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_84 witRefutes_25_47
theorem ld_imp_84_48 : ImpliesLD Law_84 Law_48 := fun α op hld h => (direct_15_48 α op hld (direct_84_15 α op hld h))
theorem ld_nonimp_84_49 : NotImpliesLD Law_84 Law_49 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_84 witRefutes_25_49
theorem ld_nonimp_84_50 : NotImpliesLD Law_84 Law_50 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_84 witRefutes_25_50
theorem ld_imp_84_51 : ImpliesLD Law_84 Law_51 := fun α op hld h => (direct_15_51 α op hld (direct_84_15 α op hld h))
theorem ld_nonimp_84_52 : NotImpliesLD Law_84 Law_52 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_84 witRefutes_25_52
theorem ld_imp_84_53 : ImpliesLD Law_84 Law_53 := fun α op hld h => (direct_15_53 α op hld (direct_84_15 α op hld h))
theorem ld_nonimp_84_54 : NotImpliesLD Law_84 Law_54 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_84 witRefutes_25_54
theorem ld_imp_84_55 : ImpliesLD Law_84 Law_55 := fun α op hld h => (direct_15_55 α op hld (direct_84_15 α op hld h))
theorem ld_nonimp_84_56 : NotImpliesLD Law_84 Law_56 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_84 witRefutes_25_56
theorem ld_nonimp_84_57 : NotImpliesLD Law_84 Law_57 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_84 witRefutes_25_57
theorem ld_nonimp_84_58 : NotImpliesLD Law_84 Law_58 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_84 witRefutes_25_58
theorem ld_nonimp_84_59 : NotImpliesLD Law_84 Law_59 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_84 witRefutes_25_59
theorem ld_imp_84_60 : ImpliesLD Law_84 Law_60 := fun α op hld h => (direct_15_60 α op hld (direct_84_15 α op hld h))
theorem ld_nonimp_84_61 : NotImpliesLD Law_84 Law_61 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_84 witRefutes_25_61
theorem ld_nonimp_84_62 : NotImpliesLD Law_84 Law_62 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_84 witRefutes_25_62
theorem ld_nonimp_84_63 : NotImpliesLD Law_84 Law_63 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_84 witRefutes_25_63
theorem ld_nonimp_84_64 : NotImpliesLD Law_84 Law_64 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_84 witRefutes_25_64
theorem ld_imp_84_65 : ImpliesLD Law_84 Law_65 := fun α op hld h => (direct_15_65 α op hld (direct_84_15 α op hld h))
theorem ld_nonimp_84_66 : NotImpliesLD Law_84 Law_66 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_84 witRefutes_25_66
theorem ld_nonimp_84_67 : NotImpliesLD Law_84 Law_67 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_84 witRefutes_25_67
theorem ld_nonimp_84_68 : NotImpliesLD Law_84 Law_68 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_84 witRefutes_25_68
theorem ld_imp_84_69 : ImpliesLD Law_84 Law_69 := fun α op hld h => (direct_15_69 α op hld (direct_84_15 α op hld h))
theorem ld_nonimp_84_70 : NotImpliesLD Law_84 Law_70 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_84 witRefutes_25_70
theorem ld_nonimp_84_71 : NotImpliesLD Law_84 Law_71 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_84 witRefutes_25_71
theorem ld_nonimp_84_72 : NotImpliesLD Law_84 Law_72 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_84 witRefutes_25_72
theorem ld_imp_84_73 : ImpliesLD Law_84 Law_73 := fun α op hld h => (direct_15_73 α op hld (direct_84_15 α op hld h))
theorem ld_nonimp_84_74 : NotImpliesLD Law_84 Law_74 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_84 witRefutes_25_74
theorem ld_nonimp_84_75 : NotImpliesLD Law_84 Law_75 := not_implies_of_model witOp_26 witIsLD_26 witHolds_26_84 witRefutes_26_75
theorem ld_nonimp_84_76 : NotImpliesLD Law_84 Law_76 := not_implies_of_model witOp_26 witIsLD_26 witHolds_26_84 witRefutes_26_76
theorem ld_nonimp_84_77 : NotImpliesLD Law_84 Law_77 := not_implies_of_model witOp_26 witIsLD_26 witHolds_26_84 witRefutes_26_77
theorem ld_nonimp_84_78 : NotImpliesLD Law_84 Law_78 := not_implies_of_model witOp_26 witIsLD_26 witHolds_26_84 witRefutes_26_78
theorem ld_nonimp_84_79 : NotImpliesLD Law_84 Law_79 := not_implies_of_model witOp_28 witIsLD_28 witHolds_28_84 witRefutes_28_79
theorem ld_nonimp_84_80 : NotImpliesLD Law_84 Law_80 := not_implies_of_model witOp_37 witIsLD_37 witHolds_37_84 witRefutes_37_80
theorem ld_nonimp_84_81 : NotImpliesLD Law_84 Law_81 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_84 witRefutes_25_81
theorem ld_nonimp_84_82 : NotImpliesLD Law_84 Law_82 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_84 witRefutes_25_82
theorem ld_nonimp_84_83 : NotImpliesLD Law_84 Law_83 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_84 witRefutes_25_83
theorem ld_nonimp_84_85 : NotImpliesLD Law_84 Law_85 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_84 witRefutes_25_85
theorem ld_nonimp_84_86 : NotImpliesLD Law_84 Law_86 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_84 witRefutes_25_86
theorem ld_imp_84_87 : ImpliesLD Law_84 Law_87 := fun α op hld h => (direct_15_87 α op hld (direct_84_15 α op hld h))
theorem ld_nonimp_84_88 : NotImpliesLD Law_84 Law_88 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_84 witRefutes_25_88
theorem ld_nonimp_84_89 : NotImpliesLD Law_84 Law_89 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_84 witRefutes_4_89
theorem ld_nonimp_84_90 : NotImpliesLD Law_84 Law_90 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_84 witRefutes_4_90
theorem ld_nonimp_84_91 : NotImpliesLD Law_84 Law_91 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_84 witRefutes_25_91
theorem ld_nonimp_84_92 : NotImpliesLD Law_84 Law_92 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_84 witRefutes_25_92
theorem ld_nonimp_84_93 : NotImpliesLD Law_84 Law_93 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_84 witRefutes_4_93
theorem ld_nonimp_84_94 : NotImpliesLD Law_84 Law_94 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_84 witRefutes_4_94
theorem ld_nonimp_84_95 : NotImpliesLD Law_84 Law_95 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_84 witRefutes_4_95
theorem ld_nonimp_84_96 : NotImpliesLD Law_84 Law_96 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_84 witRefutes_4_96
theorem ld_nonimp_84_97 : NotImpliesLD Law_84 Law_97 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_84 witRefutes_25_97
theorem ld_nonimp_84_98 : NotImpliesLD Law_84 Law_98 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_84 witRefutes_25_98
theorem ld_nonimp_84_99 : NotImpliesLD Law_84 Law_99 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_84 witRefutes_25_99
theorem ld_nonimp_84_100 : NotImpliesLD Law_84 Law_100 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_84 witRefutes_25_100
theorem ld_nonimp_84_101 : NotImpliesLD Law_84 Law_101 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_84 witRefutes_4_101
theorem ld_nonimp_84_102 : NotImpliesLD Law_84 Law_102 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_84 witRefutes_25_102
theorem ld_nonimp_84_103 : NotImpliesLD Law_84 Law_103 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_84 witRefutes_4_103
theorem ld_nonimp_84_104 : NotImpliesLD Law_84 Law_104 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_84 witRefutes_4_104
theorem ld_nonimp_84_105 : NotImpliesLD Law_84 Law_105 := not_implies_of_model witOp_26 witIsLD_26 witHolds_26_84 witRefutes_26_105
theorem ld_nonimp_84_106 : NotImpliesLD Law_84 Law_106 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_84 witRefutes_4_106
theorem ld_nonimp_84_107 : NotImpliesLD Law_84 Law_107 := not_implies_of_model witOp_26 witIsLD_26 witHolds_26_84 witRefutes_26_107
theorem ld_nonimp_84_108 : NotImpliesLD Law_84 Law_108 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_84 witRefutes_4_108
theorem ld_nonimp_84_109 : NotImpliesLD Law_84 Law_109 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_84 witRefutes_25_109
theorem ld_nonimp_84_110 : NotImpliesLD Law_84 Law_110 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_84 witRefutes_25_110
theorem ld_nonimp_84_111 : NotImpliesLD Law_84 Law_111 := not_implies_of_model witOp_26 witIsLD_26 witHolds_26_84 witRefutes_26_111
theorem ld_nonimp_84_112 : NotImpliesLD Law_84 Law_112 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_84 witRefutes_4_112
theorem ld_nonimp_84_113 : NotImpliesLD Law_84 Law_113 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_84 witRefutes_25_113
theorem ld_nonimp_84_114 : NotImpliesLD Law_84 Law_114 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_84 witRefutes_4_114
theorem ld_nonimp_84_115 : NotImpliesLD Law_84 Law_115 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_84 witRefutes_4_115
theorem ld_nonimp_84_116 : NotImpliesLD Law_84 Law_116 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_84 witRefutes_25_116
theorem ld_nonimp_84_117 : NotImpliesLD Law_84 Law_117 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_84 witRefutes_4_117
theorem ld_nonimp_84_118 : NotImpliesLD Law_84 Law_118 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_84 witRefutes_4_118
theorem ld_nonimp_84_119 : NotImpliesLD Law_84 Law_119 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_84 witRefutes_25_119
theorem ld_nonimp_84_120 : NotImpliesLD Law_84 Law_120 := not_implies_of_model witOp_26 witIsLD_26 witHolds_26_84 witRefutes_26_120
theorem ld_nonimp_84_121 : NotImpliesLD Law_84 Law_121 := not_implies_of_model witOp_26 witIsLD_26 witHolds_26_84 witRefutes_26_121
theorem ld_nonimp_84_122 : NotImpliesLD Law_84 Law_122 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_84 witRefutes_25_122
theorem ld_nonimp_84_123 : NotImpliesLD Law_84 Law_123 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_84 witRefutes_25_123
theorem ld_nonimp_84_124 : NotImpliesLD Law_84 Law_124 := not_implies_of_model witOp_28 witIsLD_28 witHolds_28_84 witRefutes_28_124
theorem ld_nonimp_84_125 : NotImpliesLD Law_84 Law_125 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_84 witRefutes_25_125
theorem ld_nonimp_84_126 : NotImpliesLD Law_84 Law_126 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_84 witRefutes_25_126
theorem ld_nonimp_84_127 : NotImpliesLD Law_84 Law_127 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_84 witRefutes_25_127
theorem ld_nonimp_84_128 : NotImpliesLD Law_84 Law_128 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_84 witRefutes_25_128
theorem ld_nonimp_84_129 : NotImpliesLD Law_84 Law_129 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_84 witRefutes_4_129
theorem ld_nonimp_84_130 : NotImpliesLD Law_84 Law_130 := not_implies_of_model witOp_26 witIsLD_26 witHolds_26_84 witRefutes_26_130
theorem ld_nonimp_84_131 : NotImpliesLD Law_84 Law_131 := not_implies_of_model witOp_26 witIsLD_26 witHolds_26_84 witRefutes_26_131
theorem ld_nonimp_84_132 : NotImpliesLD Law_84 Law_132 := not_implies_of_model witOp_26 witIsLD_26 witHolds_26_84 witRefutes_26_132
theorem ld_nonimp_84_133 : NotImpliesLD Law_84 Law_133 := not_implies_of_model witOp_28 witIsLD_28 witHolds_28_84 witRefutes_28_133
theorem ld_nonimp_84_134 : NotImpliesLD Law_84 Law_134 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_84 witRefutes_25_134
theorem ld_nonimp_84_135 : NotImpliesLD Law_84 Law_135 := not_implies_of_model witOp_28 witIsLD_28 witHolds_28_84 witRefutes_28_135
theorem ld_nonimp_84_136 : NotImpliesLD Law_84 Law_136 := not_implies_of_model witOp_28 witIsLD_28 witHolds_28_84 witRefutes_28_136
theorem ld_nonimp_84_137 : NotImpliesLD Law_84 Law_137 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_84 witRefutes_25_137
theorem ld_nonimp_84_138 : NotImpliesLD Law_84 Law_138 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_84 witRefutes_4_138
theorem ld_nonimp_84_139 : NotImpliesLD Law_84 Law_139 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_84 witRefutes_4_139
theorem ld_nonimp_84_140 : NotImpliesLD Law_84 Law_140 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_84 witRefutes_25_140
theorem ld_nonimp_84_141 : NotImpliesLD Law_84 Law_141 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_84 witRefutes_25_141
theorem ld_nonimp_84_142 : NotImpliesLD Law_84 Law_142 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_84 witRefutes_25_142
theorem ld_nonimp_84_143 : NotImpliesLD Law_84 Law_143 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_84 witRefutes_25_143
theorem ld_nonimp_84_144 : NotImpliesLD Law_84 Law_144 := not_implies_of_model witOp_26 witIsLD_26 witHolds_26_84 witRefutes_26_144
theorem ld_nonimp_84_145 : NotImpliesLD Law_84 Law_145 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_84 witRefutes_25_145
theorem ld_nonimp_84_146 : NotImpliesLD Law_84 Law_146 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_84 witRefutes_25_146
theorem ld_nonimp_84_147 : NotImpliesLD Law_84 Law_147 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_84 witRefutes_25_147
theorem ld_nonimp_84_148 : NotImpliesLD Law_84 Law_148 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_84 witRefutes_25_148
theorem ld_nonimp_84_149 : NotImpliesLD Law_84 Law_149 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_84 witRefutes_4_149
theorem ld_nonimp_84_150 : NotImpliesLD Law_84 Law_150 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_84 witRefutes_4_150
theorem ld_nonimp_84_151 : NotImpliesLD Law_84 Law_151 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_84 witRefutes_25_151
theorem ld_imp_84_152 : ImpliesLD Law_84 Law_152 := fun α op hld h => (direct_0_152 α op hld (direct_84_0 α op hld h))
theorem ld_nonimp_84_153 : NotImpliesLD Law_84 Law_153 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_84 witRefutes_4_153
theorem ld_nonimp_84_154 : NotImpliesLD Law_84 Law_154 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_84 witRefutes_25_154
theorem ld_nonimp_84_155 : NotImpliesLD Law_84 Law_155 := not_implies_of_model witOp_26 witIsLD_26 witHolds_26_84 witRefutes_26_155
theorem ld_nonimp_84_156 : NotImpliesLD Law_84 Law_156 := not_implies_of_model witOp_26 witIsLD_26 witHolds_26_84 witRefutes_26_156
theorem ld_nonimp_84_157 : NotImpliesLD Law_84 Law_157 := not_implies_of_model witOp_26 witIsLD_26 witHolds_26_84 witRefutes_26_157
theorem ld_imp_85_0 : ImpliesLD Law_85 Law_0 := direct_85_0
theorem ld_nonimp_85_1 : NotImpliesLD Law_85 Law_1 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_85 witRefutes_0_1
theorem ld_nonimp_85_2 : NotImpliesLD Law_85 Law_2 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_85 witRefutes_0_2
theorem ld_nonimp_85_3 : NotImpliesLD Law_85 Law_3 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_85 witRefutes_0_3
theorem ld_nonimp_85_4 : NotImpliesLD Law_85 Law_4 := not_implies_of_model witOp_3 witIsLD_3 witHolds_3_85 witRefutes_3_4
theorem ld_nonimp_85_5 : NotImpliesLD Law_85 Law_5 := not_implies_of_model witOp_3 witIsLD_3 witHolds_3_85 witRefutes_3_5
theorem ld_nonimp_85_6 : NotImpliesLD Law_85 Law_6 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_85 witRefutes_2_6
theorem ld_nonimp_85_7 : NotImpliesLD Law_85 Law_7 := not_implies_of_model witOp_3 witIsLD_3 witHolds_3_85 witRefutes_3_7
theorem ld_nonimp_85_8 : NotImpliesLD Law_85 Law_8 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_85 witRefutes_0_8
theorem ld_nonimp_85_9 : NotImpliesLD Law_85 Law_9 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_85 witRefutes_0_9
theorem ld_nonimp_85_10 : NotImpliesLD Law_85 Law_10 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_85 witRefutes_1_10
theorem ld_nonimp_85_11 : NotImpliesLD Law_85 Law_11 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_85 witRefutes_1_11
theorem ld_nonimp_85_12 : NotImpliesLD Law_85 Law_12 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_85 witRefutes_1_12
theorem ld_nonimp_85_13 : NotImpliesLD Law_85 Law_13 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_85 witRefutes_1_13
theorem ld_nonimp_85_14 : NotImpliesLD Law_85 Law_14 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_85 witRefutes_1_14
theorem ld_nonimp_85_15 : NotImpliesLD Law_85 Law_15 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_85 witRefutes_0_15
theorem ld_nonimp_85_16 : NotImpliesLD Law_85 Law_16 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_85 witRefutes_0_16
theorem ld_nonimp_85_17 : NotImpliesLD Law_85 Law_17 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_85 witRefutes_0_17
theorem ld_nonimp_85_18 : NotImpliesLD Law_85 Law_18 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_85 witRefutes_6_18
theorem ld_nonimp_85_19 : NotImpliesLD Law_85 Law_19 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_85 witRefutes_6_19
theorem ld_nonimp_85_20 : NotImpliesLD Law_85 Law_20 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_85 witRefutes_6_20
theorem ld_imp_85_21 : ImpliesLD Law_85 Law_21 := direct_85_21
theorem ld_imp_85_22 : ImpliesLD Law_85 Law_22 := direct_85_22
theorem ld_nonimp_85_23 : NotImpliesLD Law_85 Law_23 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_85 witRefutes_2_23
theorem ld_nonimp_85_24 : NotImpliesLD Law_85 Law_24 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_85 witRefutes_0_24
theorem ld_nonimp_85_25 : NotImpliesLD Law_85 Law_25 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_85 witRefutes_6_25
theorem ld_nonimp_85_26 : NotImpliesLD Law_85 Law_26 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_85 witRefutes_6_26
theorem ld_nonimp_85_27 : NotImpliesLD Law_85 Law_27 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_85 witRefutes_6_27
theorem ld_nonimp_85_28 : NotImpliesLD Law_85 Law_28 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_85 witRefutes_6_28
theorem ld_nonimp_85_29 : NotImpliesLD Law_85 Law_29 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_85 witRefutes_6_29
theorem ld_imp_85_30 : ImpliesLD Law_85 Law_30 := fun α op hld h => (direct_21_30 α op hld (direct_85_21 α op hld h))
theorem ld_imp_85_31 : ImpliesLD Law_85 Law_31 := fun α op hld h => (direct_21_31 α op hld (direct_85_21 α op hld h))
theorem ld_imp_85_32 : ImpliesLD Law_85 Law_32 := fun α op hld h => (direct_21_32 α op hld (direct_85_21 α op hld h))
theorem ld_imp_85_33 : ImpliesLD Law_85 Law_33 := fun α op hld h => (direct_21_33 α op hld (direct_85_21 α op hld h))
theorem ld_imp_85_34 : ImpliesLD Law_85 Law_34 := fun α op hld h => (direct_21_34 α op hld (direct_85_21 α op hld h))
theorem ld_imp_85_35 : ImpliesLD Law_85 Law_35 := fun α op hld h => (direct_21_35 α op hld (direct_85_21 α op hld h))
theorem ld_imp_85_36 : ImpliesLD Law_85 Law_36 := fun α op hld h => (direct_21_36 α op hld (direct_85_21 α op hld h))
theorem ld_imp_85_37 : ImpliesLD Law_85 Law_37 := fun α op hld h => (direct_21_37 α op hld (direct_85_21 α op hld h))
theorem ld_imp_85_38 : ImpliesLD Law_85 Law_38 := fun α op hld h => (direct_21_38 α op hld (direct_85_21 α op hld h))
theorem ld_imp_85_39 : ImpliesLD Law_85 Law_39 := fun α op hld h => (direct_21_39 α op hld (direct_85_21 α op hld h))
theorem ld_imp_85_40 : ImpliesLD Law_85 Law_40 := fun α op hld h => (direct_21_40 α op hld (direct_85_21 α op hld h))
theorem ld_imp_85_41 : ImpliesLD Law_85 Law_41 := fun α op hld h => (direct_21_41 α op hld (direct_85_21 α op hld h))
theorem ld_imp_85_42 : ImpliesLD Law_85 Law_42 := fun α op hld h => (direct_21_42 α op hld (direct_85_21 α op hld h))
theorem ld_imp_85_43 : ImpliesLD Law_85 Law_43 := fun α op hld h => (direct_21_43 α op hld (direct_85_21 α op hld h))
theorem ld_imp_85_44 : ImpliesLD Law_85 Law_44 := fun α op hld h => (direct_21_44 α op hld (direct_85_21 α op hld h))
theorem ld_imp_85_45 : ImpliesLD Law_85 Law_45 := fun α op hld h => (direct_21_45 α op hld (direct_85_21 α op hld h))
theorem ld_imp_85_46 : ImpliesLD Law_85 Law_46 := fun α op hld h => (direct_21_46 α op hld (direct_85_21 α op hld h))
theorem ld_imp_85_47 : ImpliesLD Law_85 Law_47 := fun α op hld h => (direct_21_47 α op hld (direct_85_21 α op hld h))
theorem ld_imp_85_48 : ImpliesLD Law_85 Law_48 := fun α op hld h => (direct_21_48 α op hld (direct_85_21 α op hld h))
theorem ld_imp_85_49 : ImpliesLD Law_85 Law_49 := fun α op hld h => (direct_21_49 α op hld (direct_85_21 α op hld h))
theorem ld_imp_85_50 : ImpliesLD Law_85 Law_50 := fun α op hld h => (direct_21_50 α op hld (direct_85_21 α op hld h))
theorem ld_imp_85_51 : ImpliesLD Law_85 Law_51 := fun α op hld h => (direct_21_51 α op hld (direct_85_21 α op hld h))
theorem ld_imp_85_52 : ImpliesLD Law_85 Law_52 := fun α op hld h => (direct_21_52 α op hld (direct_85_21 α op hld h))
theorem ld_imp_85_53 : ImpliesLD Law_85 Law_53 := fun α op hld h => (direct_21_53 α op hld (direct_85_21 α op hld h))
theorem ld_nonimp_85_54 : NotImpliesLD Law_85 Law_54 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_85 witRefutes_0_54
theorem ld_nonimp_85_55 : NotImpliesLD Law_85 Law_55 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_85 witRefutes_0_55
theorem ld_nonimp_85_56 : NotImpliesLD Law_85 Law_56 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_85 witRefutes_0_56
theorem ld_nonimp_85_57 : NotImpliesLD Law_85 Law_57 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_85 witRefutes_0_57
theorem ld_nonimp_85_58 : NotImpliesLD Law_85 Law_58 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_85 witRefutes_6_58
theorem ld_nonimp_85_59 : NotImpliesLD Law_85 Law_59 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_85 witRefutes_6_59
theorem ld_nonimp_85_60 : NotImpliesLD Law_85 Law_60 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_85 witRefutes_6_60
theorem ld_nonimp_85_61 : NotImpliesLD Law_85 Law_61 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_85 witRefutes_6_61
theorem ld_nonimp_85_62 : NotImpliesLD Law_85 Law_62 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_85 witRefutes_6_62
theorem ld_imp_85_63 : ImpliesLD Law_85 Law_63 := fun α op hld h => (direct_21_63 α op hld (direct_85_21 α op hld h))
theorem ld_imp_85_64 : ImpliesLD Law_85 Law_64 := fun α op hld h => (direct_21_64 α op hld (direct_85_21 α op hld h))
theorem ld_imp_85_65 : ImpliesLD Law_85 Law_65 := fun α op hld h => (direct_21_65 α op hld (direct_85_21 α op hld h))
theorem ld_imp_85_66 : ImpliesLD Law_85 Law_66 := fun α op hld h => (direct_21_66 α op hld (direct_85_21 α op hld h))
theorem ld_imp_85_67 : ImpliesLD Law_85 Law_67 := fun α op hld h => (direct_21_67 α op hld (direct_85_21 α op hld h))
theorem ld_imp_85_68 : ImpliesLD Law_85 Law_68 := fun α op hld h => (direct_21_68 α op hld (direct_85_21 α op hld h))
theorem ld_imp_85_69 : ImpliesLD Law_85 Law_69 := fun α op hld h => (direct_21_69 α op hld (direct_85_21 α op hld h))
theorem ld_imp_85_70 : ImpliesLD Law_85 Law_70 := fun α op hld h => (direct_21_70 α op hld (direct_85_21 α op hld h))
theorem ld_imp_85_71 : ImpliesLD Law_85 Law_71 := fun α op hld h => (direct_21_71 α op hld (direct_85_21 α op hld h))
theorem ld_imp_85_72 : ImpliesLD Law_85 Law_72 := fun α op hld h => (direct_21_72 α op hld (direct_85_21 α op hld h))
theorem ld_imp_85_73 : ImpliesLD Law_85 Law_73 := fun α op hld h => (direct_21_73 α op hld (direct_85_21 α op hld h))
theorem ld_imp_85_74 : ImpliesLD Law_85 Law_74 := fun α op hld h => (direct_21_74 α op hld (direct_85_21 α op hld h))
theorem ld_nonimp_85_75 : NotImpliesLD Law_85 Law_75 := not_implies_of_model witOp_3 witIsLD_3 witHolds_3_85 witRefutes_3_75
theorem ld_nonimp_85_76 : NotImpliesLD Law_85 Law_76 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_85 witRefutes_6_76
theorem ld_nonimp_85_77 : NotImpliesLD Law_85 Law_77 := not_implies_of_model witOp_3 witIsLD_3 witHolds_3_85 witRefutes_3_77
theorem ld_nonimp_85_78 : NotImpliesLD Law_85 Law_78 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_85 witRefutes_6_78
theorem ld_nonimp_85_79 : NotImpliesLD Law_85 Law_79 := not_implies_of_model witOp_3 witIsLD_3 witHolds_3_85 witRefutes_3_79
theorem ld_nonimp_85_80 : NotImpliesLD Law_85 Law_80 := not_implies_of_model witOp_3 witIsLD_3 witHolds_3_85 witRefutes_3_80
theorem ld_nonimp_85_81 : NotImpliesLD Law_85 Law_81 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_85 witRefutes_0_81
theorem ld_nonimp_85_82 : NotImpliesLD Law_85 Law_82 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_85 witRefutes_0_82
theorem ld_nonimp_85_83 : NotImpliesLD Law_85 Law_83 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_85 witRefutes_0_83
theorem ld_nonimp_85_84 : NotImpliesLD Law_85 Law_84 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_85 witRefutes_0_84
theorem ld_imp_85_86 : ImpliesLD Law_85 Law_86 := direct_85_86
theorem ld_imp_85_87 : ImpliesLD Law_85 Law_87 := direct_85_87
theorem ld_imp_85_88 : ImpliesLD Law_85 Law_88 := fun α op hld h => (direct_86_88 α op hld (direct_85_86 α op hld h))
theorem ld_nonimp_85_89 : NotImpliesLD Law_85 Law_89 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_85 witRefutes_0_89
theorem ld_nonimp_85_90 : NotImpliesLD Law_85 Law_90 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_85 witRefutes_2_90
theorem ld_nonimp_85_91 : NotImpliesLD Law_85 Law_91 := not_implies_of_model witOp_3 witIsLD_3 witHolds_3_85 witRefutes_3_91
theorem ld_nonimp_85_92 : NotImpliesLD Law_85 Law_92 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_85 witRefutes_0_92
theorem ld_nonimp_85_93 : NotImpliesLD Law_85 Law_93 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_85 witRefutes_0_93
theorem ld_nonimp_85_94 : NotImpliesLD Law_85 Law_94 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_85 witRefutes_2_94
theorem ld_nonimp_85_95 : NotImpliesLD Law_85 Law_95 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_85 witRefutes_2_95
theorem ld_nonimp_85_96 : NotImpliesLD Law_85 Law_96 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_85 witRefutes_0_96
theorem ld_nonimp_85_97 : NotImpliesLD Law_85 Law_97 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_85 witRefutes_0_97
theorem ld_nonimp_85_98 : NotImpliesLD Law_85 Law_98 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_85 witRefutes_0_98
theorem ld_nonimp_85_99 : NotImpliesLD Law_85 Law_99 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_85 witRefutes_6_99
theorem ld_nonimp_85_100 : NotImpliesLD Law_85 Law_100 := not_implies_of_model witOp_3 witIsLD_3 witHolds_3_85 witRefutes_3_100
theorem ld_nonimp_85_101 : NotImpliesLD Law_85 Law_101 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_85 witRefutes_0_101
theorem ld_nonimp_85_102 : NotImpliesLD Law_85 Law_102 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_85 witRefutes_0_102
theorem ld_nonimp_85_103 : NotImpliesLD Law_85 Law_103 := not_implies_of_model witOp_3 witIsLD_3 witHolds_3_85 witRefutes_3_103
theorem ld_nonimp_85_104 : NotImpliesLD Law_85 Law_104 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_85 witRefutes_1_104
theorem ld_nonimp_85_105 : NotImpliesLD Law_85 Law_105 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_85 witRefutes_1_105
theorem ld_nonimp_85_106 : NotImpliesLD Law_85 Law_106 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_85 witRefutes_0_106
theorem ld_nonimp_85_107 : NotImpliesLD Law_85 Law_107 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_85 witRefutes_1_107
theorem ld_nonimp_85_108 : NotImpliesLD Law_85 Law_108 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_85 witRefutes_1_108
theorem ld_nonimp_85_109 : NotImpliesLD Law_85 Law_109 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_85 witRefutes_1_109
theorem ld_nonimp_85_110 : NotImpliesLD Law_85 Law_110 := not_implies_of_model witOp_3 witIsLD_3 witHolds_3_85 witRefutes_3_110
theorem ld_nonimp_85_111 : NotImpliesLD Law_85 Law_111 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_85 witRefutes_2_111
theorem ld_nonimp_85_112 : NotImpliesLD Law_85 Law_112 := not_implies_of_model witOp_3 witIsLD_3 witHolds_3_85 witRefutes_3_112
theorem ld_nonimp_85_113 : NotImpliesLD Law_85 Law_113 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_85 witRefutes_2_113
theorem ld_nonimp_85_114 : NotImpliesLD Law_85 Law_114 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_85 witRefutes_0_114
theorem ld_nonimp_85_115 : NotImpliesLD Law_85 Law_115 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_85 witRefutes_0_115
theorem ld_nonimp_85_116 : NotImpliesLD Law_85 Law_116 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_85 witRefutes_1_116
theorem ld_nonimp_85_117 : NotImpliesLD Law_85 Law_117 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_85 witRefutes_0_117
theorem ld_nonimp_85_118 : NotImpliesLD Law_85 Law_118 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_85 witRefutes_0_118
theorem ld_nonimp_85_119 : NotImpliesLD Law_85 Law_119 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_85 witRefutes_0_119
theorem ld_nonimp_85_120 : NotImpliesLD Law_85 Law_120 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_85 witRefutes_1_120
theorem ld_nonimp_85_121 : NotImpliesLD Law_85 Law_121 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_85 witRefutes_1_121
theorem ld_nonimp_85_122 : NotImpliesLD Law_85 Law_122 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_85 witRefutes_1_122
theorem ld_nonimp_85_123 : NotImpliesLD Law_85 Law_123 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_85 witRefutes_1_123
theorem ld_nonimp_85_124 : NotImpliesLD Law_85 Law_124 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_85 witRefutes_1_124
theorem ld_nonimp_85_125 : NotImpliesLD Law_85 Law_125 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_85 witRefutes_1_125
theorem ld_nonimp_85_126 : NotImpliesLD Law_85 Law_126 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_85 witRefutes_1_126
theorem ld_nonimp_85_127 : NotImpliesLD Law_85 Law_127 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_85 witRefutes_1_127
theorem ld_nonimp_85_128 : NotImpliesLD Law_85 Law_128 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_85 witRefutes_1_128
theorem ld_nonimp_85_129 : NotImpliesLD Law_85 Law_129 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_85 witRefutes_1_129
theorem ld_nonimp_85_130 : NotImpliesLD Law_85 Law_130 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_85 witRefutes_2_130
theorem ld_nonimp_85_131 : NotImpliesLD Law_85 Law_131 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_85 witRefutes_2_131
theorem ld_nonimp_85_132 : NotImpliesLD Law_85 Law_132 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_85 witRefutes_1_132
theorem ld_nonimp_85_133 : NotImpliesLD Law_85 Law_133 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_85 witRefutes_1_133
theorem ld_nonimp_85_134 : NotImpliesLD Law_85 Law_134 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_85 witRefutes_1_134
theorem ld_nonimp_85_135 : NotImpliesLD Law_85 Law_135 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_85 witRefutes_2_135
theorem ld_nonimp_85_136 : NotImpliesLD Law_85 Law_136 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_85 witRefutes_1_136
theorem ld_nonimp_85_137 : NotImpliesLD Law_85 Law_137 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_85 witRefutes_0_137
theorem ld_nonimp_85_138 : NotImpliesLD Law_85 Law_138 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_85 witRefutes_0_138
theorem ld_nonimp_85_139 : NotImpliesLD Law_85 Law_139 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_85 witRefutes_0_139
theorem ld_nonimp_85_140 : NotImpliesLD Law_85 Law_140 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_85 witRefutes_1_140
theorem ld_nonimp_85_141 : NotImpliesLD Law_85 Law_141 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_85 witRefutes_1_141
theorem ld_nonimp_85_142 : NotImpliesLD Law_85 Law_142 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_85 witRefutes_1_142
theorem ld_nonimp_85_143 : NotImpliesLD Law_85 Law_143 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_85 witRefutes_0_143
theorem ld_nonimp_85_144 : NotImpliesLD Law_85 Law_144 := not_implies_of_model witOp_3 witIsLD_3 witHolds_3_85 witRefutes_3_144
theorem ld_nonimp_85_145 : NotImpliesLD Law_85 Law_145 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_85 witRefutes_2_145
theorem ld_nonimp_85_146 : NotImpliesLD Law_85 Law_146 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_85 witRefutes_2_146
theorem ld_nonimp_85_147 : NotImpliesLD Law_85 Law_147 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_85 witRefutes_1_147
theorem ld_nonimp_85_148 : NotImpliesLD Law_85 Law_148 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_85 witRefutes_1_148
theorem ld_nonimp_85_149 : NotImpliesLD Law_85 Law_149 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_85 witRefutes_0_149
theorem ld_nonimp_85_150 : NotImpliesLD Law_85 Law_150 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_85 witRefutes_0_150
theorem ld_nonimp_85_151 : NotImpliesLD Law_85 Law_151 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_85 witRefutes_0_151
theorem ld_imp_85_152 : ImpliesLD Law_85 Law_152 := fun α op hld h => (direct_0_152 α op hld (direct_85_0 α op hld h))
theorem ld_nonimp_85_153 : NotImpliesLD Law_85 Law_153 := not_implies_of_model witOp_3 witIsLD_3 witHolds_3_85 witRefutes_3_153
theorem ld_nonimp_85_154 : NotImpliesLD Law_85 Law_154 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_85 witRefutes_0_154
theorem ld_nonimp_85_155 : NotImpliesLD Law_85 Law_155 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_85 witRefutes_1_155
theorem ld_nonimp_85_156 : NotImpliesLD Law_85 Law_156 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_85 witRefutes_1_156
theorem ld_nonimp_85_157 : NotImpliesLD Law_85 Law_157 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_85 witRefutes_1_157
theorem ld_imp_86_0 : ImpliesLD Law_86 Law_0 := direct_86_0
theorem ld_nonimp_86_1 : NotImpliesLD Law_86 Law_1 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_86 witRefutes_0_1
theorem ld_nonimp_86_2 : NotImpliesLD Law_86 Law_2 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_86 witRefutes_0_2
theorem ld_nonimp_86_3 : NotImpliesLD Law_86 Law_3 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_86 witRefutes_0_3
theorem ld_nonimp_86_4 : NotImpliesLD Law_86 Law_4 := not_implies_of_model witOp_3 witIsLD_3 witHolds_3_86 witRefutes_3_4
theorem ld_nonimp_86_5 : NotImpliesLD Law_86 Law_5 := not_implies_of_model witOp_3 witIsLD_3 witHolds_3_86 witRefutes_3_5
theorem ld_nonimp_86_6 : NotImpliesLD Law_86 Law_6 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_86 witRefutes_2_6
theorem ld_nonimp_86_7 : NotImpliesLD Law_86 Law_7 := not_implies_of_model witOp_3 witIsLD_3 witHolds_3_86 witRefutes_3_7
theorem ld_nonimp_86_8 : NotImpliesLD Law_86 Law_8 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_86 witRefutes_0_8
theorem ld_nonimp_86_9 : NotImpliesLD Law_86 Law_9 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_86 witRefutes_0_9
theorem ld_nonimp_86_10 : NotImpliesLD Law_86 Law_10 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_86 witRefutes_1_10
theorem ld_nonimp_86_11 : NotImpliesLD Law_86 Law_11 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_86 witRefutes_1_11
theorem ld_nonimp_86_12 : NotImpliesLD Law_86 Law_12 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_86 witRefutes_1_12
theorem ld_nonimp_86_13 : NotImpliesLD Law_86 Law_13 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_86 witRefutes_1_13
theorem ld_nonimp_86_14 : NotImpliesLD Law_86 Law_14 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_86 witRefutes_1_14
theorem ld_nonimp_86_15 : NotImpliesLD Law_86 Law_15 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_86 witRefutes_0_15
theorem ld_nonimp_86_16 : NotImpliesLD Law_86 Law_16 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_86 witRefutes_0_16
theorem ld_nonimp_86_17 : NotImpliesLD Law_86 Law_17 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_86 witRefutes_0_17
theorem ld_nonimp_86_18 : NotImpliesLD Law_86 Law_18 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_86 witRefutes_5_18
theorem ld_nonimp_86_19 : NotImpliesLD Law_86 Law_19 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_86 witRefutes_6_19
theorem ld_nonimp_86_20 : NotImpliesLD Law_86 Law_20 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_86 witRefutes_6_20
theorem ld_nonimp_86_21 : NotImpliesLD Law_86 Law_21 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_86 witRefutes_5_21
theorem ld_imp_86_22 : ImpliesLD Law_86 Law_22 := direct_86_22
theorem ld_nonimp_86_23 : NotImpliesLD Law_86 Law_23 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_86 witRefutes_2_23
theorem ld_nonimp_86_24 : NotImpliesLD Law_86 Law_24 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_86 witRefutes_0_24
theorem ld_nonimp_86_25 : NotImpliesLD Law_86 Law_25 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_86 witRefutes_5_25
theorem ld_nonimp_86_26 : NotImpliesLD Law_86 Law_26 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_86 witRefutes_5_26
theorem ld_nonimp_86_27 : NotImpliesLD Law_86 Law_27 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_86 witRefutes_6_27
theorem ld_nonimp_86_28 : NotImpliesLD Law_86 Law_28 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_86 witRefutes_5_28
theorem ld_nonimp_86_29 : NotImpliesLD Law_86 Law_29 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_86 witRefutes_6_29
theorem ld_nonimp_86_30 : NotImpliesLD Law_86 Law_30 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_86 witRefutes_5_30
theorem ld_imp_86_31 : ImpliesLD Law_86 Law_31 := fun α op hld h => (direct_22_31 α op hld (direct_86_22 α op hld h))
theorem ld_nonimp_86_32 : NotImpliesLD Law_86 Law_32 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_86 witRefutes_5_32
theorem ld_imp_86_33 : ImpliesLD Law_86 Law_33 := fun α op hld h => (direct_22_33 α op hld (direct_86_22 α op hld h))
theorem ld_nonimp_86_34 : NotImpliesLD Law_86 Law_34 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_86 witRefutes_5_34
theorem ld_imp_86_35 : ImpliesLD Law_86 Law_35 := fun α op hld h => (direct_22_35 α op hld (direct_86_22 α op hld h))
theorem ld_nonimp_86_36 : NotImpliesLD Law_86 Law_36 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_86 witRefutes_5_36
theorem ld_imp_86_37 : ImpliesLD Law_86 Law_37 := fun α op hld h => (direct_22_37 α op hld (direct_86_22 α op hld h))
theorem ld_nonimp_86_38 : NotImpliesLD Law_86 Law_38 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_86 witRefutes_5_38
theorem ld_imp_86_39 : ImpliesLD Law_86 Law_39 := fun α op hld h => (direct_22_39 α op hld (direct_86_22 α op hld h))
theorem ld_nonimp_86_40 : NotImpliesLD Law_86 Law_40 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_86 witRefutes_5_40
theorem ld_imp_86_41 : ImpliesLD Law_86 Law_41 := fun α op hld h => (direct_22_41 α op hld (direct_86_22 α op hld h))
theorem ld_imp_86_42 : ImpliesLD Law_86 Law_42 := fun α op hld h => (direct_22_42 α op hld (direct_86_22 α op hld h))
theorem ld_nonimp_86_43 : NotImpliesLD Law_86 Law_43 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_86 witRefutes_5_43
theorem ld_imp_86_44 : ImpliesLD Law_86 Law_44 := fun α op hld h => (direct_22_44 α op hld (direct_86_22 α op hld h))
theorem ld_nonimp_86_45 : NotImpliesLD Law_86 Law_45 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_86 witRefutes_5_45
theorem ld_imp_86_46 : ImpliesLD Law_86 Law_46 := fun α op hld h => (direct_22_46 α op hld (direct_86_22 α op hld h))
theorem ld_nonimp_86_47 : NotImpliesLD Law_86 Law_47 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_86 witRefutes_5_47
theorem ld_imp_86_48 : ImpliesLD Law_86 Law_48 := fun α op hld h => (direct_22_48 α op hld (direct_86_22 α op hld h))
theorem ld_nonimp_86_49 : NotImpliesLD Law_86 Law_49 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_86 witRefutes_5_49
theorem ld_imp_86_50 : ImpliesLD Law_86 Law_50 := fun α op hld h => (direct_22_50 α op hld (direct_86_22 α op hld h))
theorem ld_nonimp_86_51 : NotImpliesLD Law_86 Law_51 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_86 witRefutes_5_51
theorem ld_imp_86_52 : ImpliesLD Law_86 Law_52 := fun α op hld h => (direct_22_52 α op hld (direct_86_22 α op hld h))
theorem ld_imp_86_53 : ImpliesLD Law_86 Law_53 := fun α op hld h => (direct_22_53 α op hld (direct_86_22 α op hld h))
theorem ld_nonimp_86_54 : NotImpliesLD Law_86 Law_54 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_86 witRefutes_0_54
theorem ld_nonimp_86_55 : NotImpliesLD Law_86 Law_55 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_86 witRefutes_0_55
theorem ld_nonimp_86_56 : NotImpliesLD Law_86 Law_56 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_86 witRefutes_0_56
theorem ld_nonimp_86_57 : NotImpliesLD Law_86 Law_57 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_86 witRefutes_0_57
theorem ld_nonimp_86_58 : NotImpliesLD Law_86 Law_58 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_86 witRefutes_5_58
theorem ld_nonimp_86_59 : NotImpliesLD Law_86 Law_59 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_86 witRefutes_6_59
theorem ld_nonimp_86_60 : NotImpliesLD Law_86 Law_60 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_86 witRefutes_5_60
theorem ld_nonimp_86_61 : NotImpliesLD Law_86 Law_61 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_86 witRefutes_6_61
theorem ld_nonimp_86_62 : NotImpliesLD Law_86 Law_62 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_86 witRefutes_5_62
theorem ld_nonimp_86_63 : NotImpliesLD Law_86 Law_63 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_86 witRefutes_5_63
theorem ld_imp_86_64 : ImpliesLD Law_86 Law_64 := fun α op hld h => (direct_22_64 α op hld (direct_86_22 α op hld h))
theorem ld_nonimp_86_65 : NotImpliesLD Law_86 Law_65 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_86 witRefutes_5_65
theorem ld_imp_86_66 : ImpliesLD Law_86 Law_66 := fun α op hld h => (direct_22_66 α op hld (direct_86_22 α op hld h))
theorem ld_nonimp_86_67 : NotImpliesLD Law_86 Law_67 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_86 witRefutes_5_67
theorem ld_imp_86_68 : ImpliesLD Law_86 Law_68 := fun α op hld h => (direct_22_68 α op hld (direct_86_22 α op hld h))
theorem ld_nonimp_86_69 : NotImpliesLD Law_86 Law_69 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_86 witRefutes_5_69
theorem ld_imp_86_70 : ImpliesLD Law_86 Law_70 := fun α op hld h => (direct_22_70 α op hld (direct_86_22 α op hld h))
theorem ld_nonimp_86_71 : NotImpliesLD Law_86 Law_71 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_86 witRefutes_5_71
theorem ld_imp_86_72 : ImpliesLD Law_86 Law_72 := fun α op hld h => (direct_22_72 α op hld (direct_86_22 α op hld h))
theorem ld_nonimp_86_73 : NotImpliesLD Law_86 Law_73 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_86 witRefutes_5_73
theorem ld_imp_86_74 : ImpliesLD Law_86 Law_74 := fun α op hld h => (direct_22_74 α op hld (direct_86_22 α op hld h))
theorem ld_nonimp_86_75 : NotImpliesLD Law_86 Law_75 := not_implies_of_model witOp_3 witIsLD_3 witHolds_3_86 witRefutes_3_75
theorem ld_nonimp_86_76 : NotImpliesLD Law_86 Law_76 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_86 witRefutes_6_76
theorem ld_nonimp_86_77 : NotImpliesLD Law_86 Law_77 := not_implies_of_model witOp_3 witIsLD_3 witHolds_3_86 witRefutes_3_77
theorem ld_nonimp_86_78 : NotImpliesLD Law_86 Law_78 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_86 witRefutes_6_78
theorem ld_nonimp_86_79 : NotImpliesLD Law_86 Law_79 := not_implies_of_model witOp_3 witIsLD_3 witHolds_3_86 witRefutes_3_79
theorem ld_nonimp_86_80 : NotImpliesLD Law_86 Law_80 := not_implies_of_model witOp_3 witIsLD_3 witHolds_3_86 witRefutes_3_80
theorem ld_nonimp_86_81 : NotImpliesLD Law_86 Law_81 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_86 witRefutes_0_81
theorem ld_nonimp_86_82 : NotImpliesLD Law_86 Law_82 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_86 witRefutes_0_82
theorem ld_nonimp_86_83 : NotImpliesLD Law_86 Law_83 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_86 witRefutes_0_83
theorem ld_nonimp_86_84 : NotImpliesLD Law_86 Law_84 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_86 witRefutes_0_84
theorem ld_nonimp_86_85 : NotImpliesLD Law_86 Law_85 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_86 witRefutes_5_85
theorem ld_nonimp_86_87 : NotImpliesLD Law_86 Law_87 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_86 witRefutes_5_87
theorem ld_imp_86_88 : ImpliesLD Law_86 Law_88 := direct_86_88
theorem ld_nonimp_86_89 : NotImpliesLD Law_86 Law_89 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_86 witRefutes_0_89
theorem ld_nonimp_86_90 : NotImpliesLD Law_86 Law_90 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_86 witRefutes_2_90
theorem ld_nonimp_86_91 : NotImpliesLD Law_86 Law_91 := not_implies_of_model witOp_3 witIsLD_3 witHolds_3_86 witRefutes_3_91
theorem ld_nonimp_86_92 : NotImpliesLD Law_86 Law_92 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_86 witRefutes_0_92
theorem ld_nonimp_86_93 : NotImpliesLD Law_86 Law_93 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_86 witRefutes_0_93
theorem ld_nonimp_86_94 : NotImpliesLD Law_86 Law_94 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_86 witRefutes_2_94
theorem ld_nonimp_86_95 : NotImpliesLD Law_86 Law_95 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_86 witRefutes_2_95
theorem ld_nonimp_86_96 : NotImpliesLD Law_86 Law_96 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_86 witRefutes_0_96
theorem ld_nonimp_86_97 : NotImpliesLD Law_86 Law_97 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_86 witRefutes_0_97
theorem ld_nonimp_86_98 : NotImpliesLD Law_86 Law_98 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_86 witRefutes_0_98
theorem ld_nonimp_86_99 : NotImpliesLD Law_86 Law_99 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_86 witRefutes_5_99
theorem ld_nonimp_86_100 : NotImpliesLD Law_86 Law_100 := not_implies_of_model witOp_3 witIsLD_3 witHolds_3_86 witRefutes_3_100
theorem ld_nonimp_86_101 : NotImpliesLD Law_86 Law_101 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_86 witRefutes_0_101
theorem ld_nonimp_86_102 : NotImpliesLD Law_86 Law_102 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_86 witRefutes_0_102
theorem ld_nonimp_86_103 : NotImpliesLD Law_86 Law_103 := not_implies_of_model witOp_3 witIsLD_3 witHolds_3_86 witRefutes_3_103
theorem ld_nonimp_86_104 : NotImpliesLD Law_86 Law_104 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_86 witRefutes_1_104
theorem ld_nonimp_86_105 : NotImpliesLD Law_86 Law_105 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_86 witRefutes_1_105
theorem ld_nonimp_86_106 : NotImpliesLD Law_86 Law_106 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_86 witRefutes_0_106
theorem ld_nonimp_86_107 : NotImpliesLD Law_86 Law_107 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_86 witRefutes_1_107
theorem ld_nonimp_86_108 : NotImpliesLD Law_86 Law_108 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_86 witRefutes_1_108
theorem ld_nonimp_86_109 : NotImpliesLD Law_86 Law_109 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_86 witRefutes_1_109
theorem ld_nonimp_86_110 : NotImpliesLD Law_86 Law_110 := not_implies_of_model witOp_3 witIsLD_3 witHolds_3_86 witRefutes_3_110
theorem ld_nonimp_86_111 : NotImpliesLD Law_86 Law_111 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_86 witRefutes_2_111
theorem ld_nonimp_86_112 : NotImpliesLD Law_86 Law_112 := not_implies_of_model witOp_3 witIsLD_3 witHolds_3_86 witRefutes_3_112
theorem ld_nonimp_86_113 : NotImpliesLD Law_86 Law_113 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_86 witRefutes_2_113
theorem ld_nonimp_86_114 : NotImpliesLD Law_86 Law_114 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_86 witRefutes_0_114
theorem ld_nonimp_86_115 : NotImpliesLD Law_86 Law_115 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_86 witRefutes_0_115
theorem ld_nonimp_86_116 : NotImpliesLD Law_86 Law_116 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_86 witRefutes_1_116
theorem ld_nonimp_86_117 : NotImpliesLD Law_86 Law_117 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_86 witRefutes_0_117
theorem ld_nonimp_86_118 : NotImpliesLD Law_86 Law_118 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_86 witRefutes_0_118
theorem ld_nonimp_86_119 : NotImpliesLD Law_86 Law_119 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_86 witRefutes_0_119
theorem ld_nonimp_86_120 : NotImpliesLD Law_86 Law_120 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_86 witRefutes_1_120
theorem ld_nonimp_86_121 : NotImpliesLD Law_86 Law_121 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_86 witRefutes_1_121
theorem ld_nonimp_86_122 : NotImpliesLD Law_86 Law_122 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_86 witRefutes_1_122
theorem ld_nonimp_86_123 : NotImpliesLD Law_86 Law_123 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_86 witRefutes_1_123
theorem ld_nonimp_86_124 : NotImpliesLD Law_86 Law_124 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_86 witRefutes_1_124
theorem ld_nonimp_86_125 : NotImpliesLD Law_86 Law_125 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_86 witRefutes_1_125
theorem ld_nonimp_86_126 : NotImpliesLD Law_86 Law_126 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_86 witRefutes_1_126
theorem ld_nonimp_86_127 : NotImpliesLD Law_86 Law_127 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_86 witRefutes_1_127
theorem ld_nonimp_86_128 : NotImpliesLD Law_86 Law_128 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_86 witRefutes_1_128
theorem ld_nonimp_86_129 : NotImpliesLD Law_86 Law_129 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_86 witRefutes_1_129
theorem ld_nonimp_86_130 : NotImpliesLD Law_86 Law_130 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_86 witRefutes_2_130
theorem ld_nonimp_86_131 : NotImpliesLD Law_86 Law_131 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_86 witRefutes_2_131
theorem ld_nonimp_86_132 : NotImpliesLD Law_86 Law_132 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_86 witRefutes_1_132
theorem ld_nonimp_86_133 : NotImpliesLD Law_86 Law_133 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_86 witRefutes_1_133
theorem ld_nonimp_86_134 : NotImpliesLD Law_86 Law_134 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_86 witRefutes_1_134
theorem ld_nonimp_86_135 : NotImpliesLD Law_86 Law_135 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_86 witRefutes_2_135
theorem ld_nonimp_86_136 : NotImpliesLD Law_86 Law_136 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_86 witRefutes_1_136
theorem ld_nonimp_86_137 : NotImpliesLD Law_86 Law_137 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_86 witRefutes_0_137
theorem ld_nonimp_86_138 : NotImpliesLD Law_86 Law_138 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_86 witRefutes_0_138
theorem ld_nonimp_86_139 : NotImpliesLD Law_86 Law_139 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_86 witRefutes_0_139
theorem ld_nonimp_86_140 : NotImpliesLD Law_86 Law_140 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_86 witRefutes_1_140
theorem ld_nonimp_86_141 : NotImpliesLD Law_86 Law_141 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_86 witRefutes_1_141
theorem ld_nonimp_86_142 : NotImpliesLD Law_86 Law_142 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_86 witRefutes_1_142
theorem ld_nonimp_86_143 : NotImpliesLD Law_86 Law_143 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_86 witRefutes_0_143
theorem ld_nonimp_86_144 : NotImpliesLD Law_86 Law_144 := not_implies_of_model witOp_3 witIsLD_3 witHolds_3_86 witRefutes_3_144
theorem ld_nonimp_86_145 : NotImpliesLD Law_86 Law_145 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_86 witRefutes_2_145
theorem ld_nonimp_86_146 : NotImpliesLD Law_86 Law_146 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_86 witRefutes_2_146
theorem ld_nonimp_86_147 : NotImpliesLD Law_86 Law_147 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_86 witRefutes_1_147
theorem ld_nonimp_86_148 : NotImpliesLD Law_86 Law_148 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_86 witRefutes_1_148
theorem ld_nonimp_86_149 : NotImpliesLD Law_86 Law_149 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_86 witRefutes_0_149
theorem ld_nonimp_86_150 : NotImpliesLD Law_86 Law_150 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_86 witRefutes_0_150
theorem ld_nonimp_86_151 : NotImpliesLD Law_86 Law_151 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_86 witRefutes_0_151
theorem ld_imp_86_152 : ImpliesLD Law_86 Law_152 := fun α op hld h => (direct_0_152 α op hld (direct_86_0 α op hld h))
theorem ld_nonimp_86_153 : NotImpliesLD Law_86 Law_153 := not_implies_of_model witOp_3 witIsLD_3 witHolds_3_86 witRefutes_3_153
theorem ld_nonimp_86_154 : NotImpliesLD Law_86 Law_154 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_86 witRefutes_0_154
theorem ld_nonimp_86_155 : NotImpliesLD Law_86 Law_155 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_86 witRefutes_1_155
theorem ld_nonimp_86_156 : NotImpliesLD Law_86 Law_156 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_86 witRefutes_1_156
theorem ld_nonimp_86_157 : NotImpliesLD Law_86 Law_157 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_86 witRefutes_1_157
theorem ld_imp_87_0 : ImpliesLD Law_87 Law_0 := direct_87_0
theorem ld_nonimp_87_1 : NotImpliesLD Law_87 Law_1 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_87 witRefutes_0_1
theorem ld_nonimp_87_2 : NotImpliesLD Law_87 Law_2 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_87 witRefutes_0_2
theorem ld_nonimp_87_3 : NotImpliesLD Law_87 Law_3 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_87 witRefutes_0_3
theorem ld_nonimp_87_4 : NotImpliesLD Law_87 Law_4 := not_implies_of_model witOp_3 witIsLD_3 witHolds_3_87 witRefutes_3_4
theorem ld_nonimp_87_5 : NotImpliesLD Law_87 Law_5 := not_implies_of_model witOp_3 witIsLD_3 witHolds_3_87 witRefutes_3_5
theorem ld_nonimp_87_6 : NotImpliesLD Law_87 Law_6 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_87 witRefutes_2_6
theorem ld_nonimp_87_7 : NotImpliesLD Law_87 Law_7 := not_implies_of_model witOp_3 witIsLD_3 witHolds_3_87 witRefutes_3_7
theorem ld_nonimp_87_8 : NotImpliesLD Law_87 Law_8 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_87 witRefutes_0_8
theorem ld_nonimp_87_9 : NotImpliesLD Law_87 Law_9 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_87 witRefutes_0_9
theorem ld_nonimp_87_10 : NotImpliesLD Law_87 Law_10 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_87 witRefutes_1_10
theorem ld_nonimp_87_11 : NotImpliesLD Law_87 Law_11 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_87 witRefutes_1_11
theorem ld_nonimp_87_12 : NotImpliesLD Law_87 Law_12 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_87 witRefutes_1_12
theorem ld_nonimp_87_13 : NotImpliesLD Law_87 Law_13 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_87 witRefutes_1_13
theorem ld_nonimp_87_14 : NotImpliesLD Law_87 Law_14 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_87 witRefutes_1_14
theorem ld_nonimp_87_15 : NotImpliesLD Law_87 Law_15 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_87 witRefutes_0_15
theorem ld_nonimp_87_16 : NotImpliesLD Law_87 Law_16 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_87 witRefutes_0_16
theorem ld_nonimp_87_17 : NotImpliesLD Law_87 Law_17 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_87 witRefutes_0_17
theorem ld_nonimp_87_18 : NotImpliesLD Law_87 Law_18 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_87 witRefutes_6_18
theorem ld_nonimp_87_19 : NotImpliesLD Law_87 Law_19 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_87 witRefutes_6_19
theorem ld_nonimp_87_20 : NotImpliesLD Law_87 Law_20 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_87 witRefutes_6_20
theorem ld_nonimp_87_21 : NotImpliesLD Law_87 Law_21 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_87 witRefutes_25_21
theorem ld_nonimp_87_22 : NotImpliesLD Law_87 Law_22 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_87 witRefutes_25_22
theorem ld_nonimp_87_23 : NotImpliesLD Law_87 Law_23 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_87 witRefutes_2_23
theorem ld_nonimp_87_24 : NotImpliesLD Law_87 Law_24 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_87 witRefutes_0_24
theorem ld_nonimp_87_25 : NotImpliesLD Law_87 Law_25 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_87 witRefutes_6_25
theorem ld_nonimp_87_26 : NotImpliesLD Law_87 Law_26 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_87 witRefutes_6_26
theorem ld_nonimp_87_27 : NotImpliesLD Law_87 Law_27 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_87 witRefutes_6_27
theorem ld_nonimp_87_28 : NotImpliesLD Law_87 Law_28 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_87 witRefutes_6_28
theorem ld_nonimp_87_29 : NotImpliesLD Law_87 Law_29 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_87 witRefutes_6_29
theorem ld_imp_87_30 : ImpliesLD Law_87 Law_30 := direct_87_30
theorem ld_nonimp_87_31 : NotImpliesLD Law_87 Law_31 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_87 witRefutes_25_31
theorem ld_nonimp_87_32 : NotImpliesLD Law_87 Law_32 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_87 witRefutes_25_32
theorem ld_imp_87_33 : ImpliesLD Law_87 Law_33 := fun α op hld h => (direct_30_33 α op hld (direct_87_30 α op hld h))
theorem ld_nonimp_87_34 : NotImpliesLD Law_87 Law_34 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_87 witRefutes_25_34
theorem ld_nonimp_87_35 : NotImpliesLD Law_87 Law_35 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_87 witRefutes_25_35
theorem ld_nonimp_87_36 : NotImpliesLD Law_87 Law_36 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_87 witRefutes_25_36
theorem ld_nonimp_87_37 : NotImpliesLD Law_87 Law_37 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_87 witRefutes_25_37
theorem ld_imp_87_38 : ImpliesLD Law_87 Law_38 := fun α op hld h => (direct_30_38 α op hld (direct_87_30 α op hld h))
theorem ld_nonimp_87_39 : NotImpliesLD Law_87 Law_39 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_87 witRefutes_25_39
theorem ld_nonimp_87_40 : NotImpliesLD Law_87 Law_40 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_87 witRefutes_25_40
theorem ld_imp_87_41 : ImpliesLD Law_87 Law_41 := fun α op hld h => (direct_33_41 α op hld (direct_30_33 α op hld (direct_87_30 α op hld h)))
theorem ld_nonimp_87_42 : NotImpliesLD Law_87 Law_42 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_87 witRefutes_25_42
theorem ld_nonimp_87_43 : NotImpliesLD Law_87 Law_43 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_87 witRefutes_25_43
theorem ld_nonimp_87_44 : NotImpliesLD Law_87 Law_44 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_87 witRefutes_25_44
theorem ld_imp_87_45 : ImpliesLD Law_87 Law_45 := fun α op hld h => (direct_38_45 α op hld (direct_30_38 α op hld (direct_87_30 α op hld h)))
theorem ld_nonimp_87_46 : NotImpliesLD Law_87 Law_46 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_87 witRefutes_25_46
theorem ld_nonimp_87_47 : NotImpliesLD Law_87 Law_47 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_87 witRefutes_25_47
theorem ld_imp_87_48 : ImpliesLD Law_87 Law_48 := fun α op hld h => (direct_41_48 α op hld (direct_33_41 α op hld (direct_30_33 α op hld (direct_87_30 α op hld h))))
theorem ld_nonimp_87_49 : NotImpliesLD Law_87 Law_49 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_87 witRefutes_25_49
theorem ld_nonimp_87_50 : NotImpliesLD Law_87 Law_50 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_87 witRefutes_25_50
theorem ld_imp_87_51 : ImpliesLD Law_87 Law_51 := fun α op hld h => (direct_45_51 α op hld (direct_38_45 α op hld (direct_30_38 α op hld (direct_87_30 α op hld h))))
theorem ld_nonimp_87_52 : NotImpliesLD Law_87 Law_52 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_87 witRefutes_25_52
theorem ld_imp_87_53 : ImpliesLD Law_87 Law_53 := fun α op hld h => (direct_48_53 α op hld (direct_41_48 α op hld (direct_33_41 α op hld (direct_30_33 α op hld (direct_87_30 α op hld h)))))
theorem ld_nonimp_87_54 : NotImpliesLD Law_87 Law_54 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_87 witRefutes_0_54
theorem ld_nonimp_87_55 : NotImpliesLD Law_87 Law_55 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_87 witRefutes_0_55
theorem ld_nonimp_87_56 : NotImpliesLD Law_87 Law_56 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_87 witRefutes_0_56
theorem ld_nonimp_87_57 : NotImpliesLD Law_87 Law_57 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_87 witRefutes_0_57
theorem ld_nonimp_87_58 : NotImpliesLD Law_87 Law_58 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_87 witRefutes_6_58
theorem ld_nonimp_87_59 : NotImpliesLD Law_87 Law_59 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_87 witRefutes_6_59
theorem ld_nonimp_87_60 : NotImpliesLD Law_87 Law_60 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_87 witRefutes_6_60
theorem ld_nonimp_87_61 : NotImpliesLD Law_87 Law_61 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_87 witRefutes_6_61
theorem ld_nonimp_87_62 : NotImpliesLD Law_87 Law_62 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_87 witRefutes_6_62
theorem ld_nonimp_87_63 : NotImpliesLD Law_87 Law_63 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_87 witRefutes_25_63
theorem ld_nonimp_87_64 : NotImpliesLD Law_87 Law_64 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_87 witRefutes_25_64
theorem ld_imp_87_65 : ImpliesLD Law_87 Law_65 := fun α op hld h => (direct_30_65 α op hld (direct_87_30 α op hld h))
theorem ld_nonimp_87_66 : NotImpliesLD Law_87 Law_66 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_87 witRefutes_25_66
theorem ld_nonimp_87_67 : NotImpliesLD Law_87 Law_67 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_87 witRefutes_25_67
theorem ld_nonimp_87_68 : NotImpliesLD Law_87 Law_68 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_87 witRefutes_25_68
theorem ld_imp_87_69 : ImpliesLD Law_87 Law_69 := fun α op hld h => (direct_38_69 α op hld (direct_30_38 α op hld (direct_87_30 α op hld h)))
theorem ld_nonimp_87_70 : NotImpliesLD Law_87 Law_70 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_87 witRefutes_25_70
theorem ld_nonimp_87_71 : NotImpliesLD Law_87 Law_71 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_87 witRefutes_25_71
theorem ld_nonimp_87_72 : NotImpliesLD Law_87 Law_72 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_87 witRefutes_25_72
theorem ld_imp_87_73 : ImpliesLD Law_87 Law_73 := fun α op hld h => (direct_45_73 α op hld (direct_38_45 α op hld (direct_30_38 α op hld (direct_87_30 α op hld h))))
theorem ld_nonimp_87_74 : NotImpliesLD Law_87 Law_74 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_87 witRefutes_25_74
theorem ld_nonimp_87_75 : NotImpliesLD Law_87 Law_75 := not_implies_of_model witOp_3 witIsLD_3 witHolds_3_87 witRefutes_3_75
theorem ld_nonimp_87_76 : NotImpliesLD Law_87 Law_76 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_87 witRefutes_6_76
theorem ld_nonimp_87_77 : NotImpliesLD Law_87 Law_77 := not_implies_of_model witOp_3 witIsLD_3 witHolds_3_87 witRefutes_3_77
theorem ld_nonimp_87_78 : NotImpliesLD Law_87 Law_78 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_87 witRefutes_6_78
theorem ld_nonimp_87_79 : NotImpliesLD Law_87 Law_79 := not_implies_of_model witOp_3 witIsLD_3 witHolds_3_87 witRefutes_3_79
theorem ld_nonimp_87_80 : NotImpliesLD Law_87 Law_80 := not_implies_of_model witOp_3 witIsLD_3 witHolds_3_87 witRefutes_3_80
theorem ld_nonimp_87_81 : NotImpliesLD Law_87 Law_81 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_87 witRefutes_0_81
theorem ld_nonimp_87_82 : NotImpliesLD Law_87 Law_82 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_87 witRefutes_0_82
theorem ld_nonimp_87_83 : NotImpliesLD Law_87 Law_83 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_87 witRefutes_0_83
theorem ld_nonimp_87_84 : NotImpliesLD Law_87 Law_84 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_87 witRefutes_0_84
theorem ld_nonimp_87_85 : NotImpliesLD Law_87 Law_85 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_87 witRefutes_25_85
theorem ld_nonimp_87_86 : NotImpliesLD Law_87 Law_86 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_87 witRefutes_25_86
theorem ld_nonimp_87_88 : NotImpliesLD Law_87 Law_88 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_87 witRefutes_25_88
theorem ld_nonimp_87_89 : NotImpliesLD Law_87 Law_89 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_87 witRefutes_0_89
theorem ld_nonimp_87_90 : NotImpliesLD Law_87 Law_90 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_87 witRefutes_2_90
theorem ld_nonimp_87_91 : NotImpliesLD Law_87 Law_91 := not_implies_of_model witOp_3 witIsLD_3 witHolds_3_87 witRefutes_3_91
theorem ld_nonimp_87_92 : NotImpliesLD Law_87 Law_92 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_87 witRefutes_0_92
theorem ld_nonimp_87_93 : NotImpliesLD Law_87 Law_93 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_87 witRefutes_0_93
theorem ld_nonimp_87_94 : NotImpliesLD Law_87 Law_94 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_87 witRefutes_2_94
theorem ld_nonimp_87_95 : NotImpliesLD Law_87 Law_95 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_87 witRefutes_2_95
theorem ld_nonimp_87_96 : NotImpliesLD Law_87 Law_96 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_87 witRefutes_0_96
theorem ld_nonimp_87_97 : NotImpliesLD Law_87 Law_97 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_87 witRefutes_0_97
theorem ld_nonimp_87_98 : NotImpliesLD Law_87 Law_98 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_87 witRefutes_0_98
theorem ld_nonimp_87_99 : NotImpliesLD Law_87 Law_99 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_87 witRefutes_6_99
theorem ld_nonimp_87_100 : NotImpliesLD Law_87 Law_100 := not_implies_of_model witOp_3 witIsLD_3 witHolds_3_87 witRefutes_3_100
theorem ld_nonimp_87_101 : NotImpliesLD Law_87 Law_101 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_87 witRefutes_0_101
theorem ld_nonimp_87_102 : NotImpliesLD Law_87 Law_102 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_87 witRefutes_0_102
theorem ld_nonimp_87_103 : NotImpliesLD Law_87 Law_103 := not_implies_of_model witOp_3 witIsLD_3 witHolds_3_87 witRefutes_3_103
theorem ld_nonimp_87_104 : NotImpliesLD Law_87 Law_104 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_87 witRefutes_1_104
theorem ld_nonimp_87_105 : NotImpliesLD Law_87 Law_105 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_87 witRefutes_1_105
theorem ld_nonimp_87_106 : NotImpliesLD Law_87 Law_106 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_87 witRefutes_0_106
theorem ld_nonimp_87_107 : NotImpliesLD Law_87 Law_107 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_87 witRefutes_1_107
theorem ld_nonimp_87_108 : NotImpliesLD Law_87 Law_108 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_87 witRefutes_1_108
theorem ld_nonimp_87_109 : NotImpliesLD Law_87 Law_109 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_87 witRefutes_1_109
theorem ld_nonimp_87_110 : NotImpliesLD Law_87 Law_110 := not_implies_of_model witOp_3 witIsLD_3 witHolds_3_87 witRefutes_3_110
theorem ld_nonimp_87_111 : NotImpliesLD Law_87 Law_111 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_87 witRefutes_2_111
theorem ld_nonimp_87_112 : NotImpliesLD Law_87 Law_112 := not_implies_of_model witOp_3 witIsLD_3 witHolds_3_87 witRefutes_3_112
theorem ld_nonimp_87_113 : NotImpliesLD Law_87 Law_113 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_87 witRefutes_2_113
theorem ld_nonimp_87_114 : NotImpliesLD Law_87 Law_114 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_87 witRefutes_0_114
theorem ld_nonimp_87_115 : NotImpliesLD Law_87 Law_115 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_87 witRefutes_0_115
theorem ld_nonimp_87_116 : NotImpliesLD Law_87 Law_116 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_87 witRefutes_1_116
theorem ld_nonimp_87_117 : NotImpliesLD Law_87 Law_117 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_87 witRefutes_0_117
theorem ld_nonimp_87_118 : NotImpliesLD Law_87 Law_118 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_87 witRefutes_0_118
theorem ld_nonimp_87_119 : NotImpliesLD Law_87 Law_119 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_87 witRefutes_0_119
theorem ld_nonimp_87_120 : NotImpliesLD Law_87 Law_120 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_87 witRefutes_1_120
theorem ld_nonimp_87_121 : NotImpliesLD Law_87 Law_121 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_87 witRefutes_1_121
theorem ld_nonimp_87_122 : NotImpliesLD Law_87 Law_122 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_87 witRefutes_1_122
theorem ld_nonimp_87_123 : NotImpliesLD Law_87 Law_123 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_87 witRefutes_1_123
theorem ld_nonimp_87_124 : NotImpliesLD Law_87 Law_124 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_87 witRefutes_1_124
theorem ld_nonimp_87_125 : NotImpliesLD Law_87 Law_125 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_87 witRefutes_1_125
theorem ld_nonimp_87_126 : NotImpliesLD Law_87 Law_126 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_87 witRefutes_1_126
theorem ld_nonimp_87_127 : NotImpliesLD Law_87 Law_127 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_87 witRefutes_1_127
theorem ld_nonimp_87_128 : NotImpliesLD Law_87 Law_128 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_87 witRefutes_1_128
theorem ld_nonimp_87_129 : NotImpliesLD Law_87 Law_129 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_87 witRefutes_1_129
theorem ld_nonimp_87_130 : NotImpliesLD Law_87 Law_130 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_87 witRefutes_2_130
theorem ld_nonimp_87_131 : NotImpliesLD Law_87 Law_131 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_87 witRefutes_2_131
theorem ld_nonimp_87_132 : NotImpliesLD Law_87 Law_132 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_87 witRefutes_1_132
theorem ld_nonimp_87_133 : NotImpliesLD Law_87 Law_133 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_87 witRefutes_1_133
theorem ld_nonimp_87_134 : NotImpliesLD Law_87 Law_134 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_87 witRefutes_1_134
theorem ld_nonimp_87_135 : NotImpliesLD Law_87 Law_135 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_87 witRefutes_2_135
theorem ld_nonimp_87_136 : NotImpliesLD Law_87 Law_136 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_87 witRefutes_1_136
theorem ld_nonimp_87_137 : NotImpliesLD Law_87 Law_137 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_87 witRefutes_0_137
theorem ld_nonimp_87_138 : NotImpliesLD Law_87 Law_138 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_87 witRefutes_0_138
theorem ld_nonimp_87_139 : NotImpliesLD Law_87 Law_139 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_87 witRefutes_0_139
theorem ld_nonimp_87_140 : NotImpliesLD Law_87 Law_140 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_87 witRefutes_1_140
theorem ld_nonimp_87_141 : NotImpliesLD Law_87 Law_141 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_87 witRefutes_1_141
theorem ld_nonimp_87_142 : NotImpliesLD Law_87 Law_142 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_87 witRefutes_1_142
theorem ld_nonimp_87_143 : NotImpliesLD Law_87 Law_143 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_87 witRefutes_0_143
theorem ld_nonimp_87_144 : NotImpliesLD Law_87 Law_144 := not_implies_of_model witOp_3 witIsLD_3 witHolds_3_87 witRefutes_3_144
theorem ld_nonimp_87_145 : NotImpliesLD Law_87 Law_145 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_87 witRefutes_2_145
theorem ld_nonimp_87_146 : NotImpliesLD Law_87 Law_146 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_87 witRefutes_2_146
theorem ld_nonimp_87_147 : NotImpliesLD Law_87 Law_147 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_87 witRefutes_1_147
theorem ld_nonimp_87_148 : NotImpliesLD Law_87 Law_148 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_87 witRefutes_1_148
theorem ld_nonimp_87_149 : NotImpliesLD Law_87 Law_149 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_87 witRefutes_0_149
theorem ld_nonimp_87_150 : NotImpliesLD Law_87 Law_150 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_87 witRefutes_0_150
theorem ld_nonimp_87_151 : NotImpliesLD Law_87 Law_151 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_87 witRefutes_0_151
theorem ld_imp_87_152 : ImpliesLD Law_87 Law_152 := fun α op hld h => (direct_0_152 α op hld (direct_87_0 α op hld h))
theorem ld_nonimp_87_153 : NotImpliesLD Law_87 Law_153 := not_implies_of_model witOp_3 witIsLD_3 witHolds_3_87 witRefutes_3_153
theorem ld_nonimp_87_154 : NotImpliesLD Law_87 Law_154 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_87 witRefutes_0_154
theorem ld_nonimp_87_155 : NotImpliesLD Law_87 Law_155 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_87 witRefutes_1_155
theorem ld_nonimp_87_156 : NotImpliesLD Law_87 Law_156 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_87 witRefutes_1_156
theorem ld_nonimp_87_157 : NotImpliesLD Law_87 Law_157 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_87 witRefutes_1_157
theorem ld_imp_88_0 : ImpliesLD Law_88 Law_0 := direct_88_0
theorem ld_nonimp_88_1 : NotImpliesLD Law_88 Law_1 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_88 witRefutes_0_1
theorem ld_nonimp_88_2 : NotImpliesLD Law_88 Law_2 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_88 witRefutes_0_2
theorem ld_nonimp_88_3 : NotImpliesLD Law_88 Law_3 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_88 witRefutes_0_3
theorem ld_nonimp_88_4 : NotImpliesLD Law_88 Law_4 := not_implies_of_model witOp_3 witIsLD_3 witHolds_3_88 witRefutes_3_4
theorem ld_nonimp_88_5 : NotImpliesLD Law_88 Law_5 := not_implies_of_model witOp_3 witIsLD_3 witHolds_3_88 witRefutes_3_5
theorem ld_nonimp_88_6 : NotImpliesLD Law_88 Law_6 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_88 witRefutes_2_6
theorem ld_nonimp_88_7 : NotImpliesLD Law_88 Law_7 := not_implies_of_model witOp_3 witIsLD_3 witHolds_3_88 witRefutes_3_7
theorem ld_nonimp_88_8 : NotImpliesLD Law_88 Law_8 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_88 witRefutes_0_8
theorem ld_nonimp_88_9 : NotImpliesLD Law_88 Law_9 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_88 witRefutes_0_9
theorem ld_nonimp_88_10 : NotImpliesLD Law_88 Law_10 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_88 witRefutes_1_10
theorem ld_nonimp_88_11 : NotImpliesLD Law_88 Law_11 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_88 witRefutes_1_11
theorem ld_nonimp_88_12 : NotImpliesLD Law_88 Law_12 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_88 witRefutes_1_12
theorem ld_nonimp_88_13 : NotImpliesLD Law_88 Law_13 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_88 witRefutes_1_13
theorem ld_nonimp_88_14 : NotImpliesLD Law_88 Law_14 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_88 witRefutes_1_14
theorem ld_nonimp_88_15 : NotImpliesLD Law_88 Law_15 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_88 witRefutes_0_15
theorem ld_nonimp_88_16 : NotImpliesLD Law_88 Law_16 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_88 witRefutes_0_16
theorem ld_nonimp_88_17 : NotImpliesLD Law_88 Law_17 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_88 witRefutes_0_17
theorem ld_nonimp_88_18 : NotImpliesLD Law_88 Law_18 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_88 witRefutes_5_18
theorem ld_nonimp_88_19 : NotImpliesLD Law_88 Law_19 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_88 witRefutes_6_19
theorem ld_nonimp_88_20 : NotImpliesLD Law_88 Law_20 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_88 witRefutes_6_20
theorem ld_nonimp_88_21 : NotImpliesLD Law_88 Law_21 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_88 witRefutes_5_21
theorem ld_nonimp_88_22 : NotImpliesLD Law_88 Law_22 := not_implies_of_model witOp_29 witIsLD_29 witHolds_29_88 witRefutes_29_22
theorem ld_nonimp_88_23 : NotImpliesLD Law_88 Law_23 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_88 witRefutes_2_23
theorem ld_nonimp_88_24 : NotImpliesLD Law_88 Law_24 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_88 witRefutes_0_24
theorem ld_nonimp_88_25 : NotImpliesLD Law_88 Law_25 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_88 witRefutes_5_25
theorem ld_nonimp_88_26 : NotImpliesLD Law_88 Law_26 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_88 witRefutes_5_26
theorem ld_nonimp_88_27 : NotImpliesLD Law_88 Law_27 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_88 witRefutes_6_27
theorem ld_nonimp_88_28 : NotImpliesLD Law_88 Law_28 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_88 witRefutes_5_28
theorem ld_nonimp_88_29 : NotImpliesLD Law_88 Law_29 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_88 witRefutes_6_29
theorem ld_nonimp_88_30 : NotImpliesLD Law_88 Law_30 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_88 witRefutes_5_30
theorem ld_imp_88_31 : ImpliesLD Law_88 Law_31 := direct_88_31
theorem ld_nonimp_88_32 : NotImpliesLD Law_88 Law_32 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_88 witRefutes_5_32
theorem ld_nonimp_88_33 : NotImpliesLD Law_88 Law_33 := not_implies_of_model witOp_29 witIsLD_29 witHolds_29_88 witRefutes_29_33
theorem ld_nonimp_88_34 : NotImpliesLD Law_88 Law_34 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_88 witRefutes_5_34
theorem ld_imp_88_35 : ImpliesLD Law_88 Law_35 := fun α op hld h => (direct_31_35 α op hld (direct_88_31 α op hld h))
theorem ld_nonimp_88_36 : NotImpliesLD Law_88 Law_36 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_88 witRefutes_5_36
theorem ld_nonimp_88_37 : NotImpliesLD Law_88 Law_37 := not_implies_of_model witOp_29 witIsLD_29 witHolds_29_88 witRefutes_29_37
theorem ld_nonimp_88_38 : NotImpliesLD Law_88 Law_38 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_88 witRefutes_5_38
theorem ld_imp_88_39 : ImpliesLD Law_88 Law_39 := fun α op hld h => (direct_31_39 α op hld (direct_88_31 α op hld h))
theorem ld_nonimp_88_40 : NotImpliesLD Law_88 Law_40 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_88 witRefutes_5_40
theorem ld_nonimp_88_41 : NotImpliesLD Law_88 Law_41 := not_implies_of_model witOp_29 witIsLD_29 witHolds_29_88 witRefutes_29_41
theorem ld_imp_88_42 : ImpliesLD Law_88 Law_42 := fun α op hld h => (direct_35_42 α op hld (direct_31_35 α op hld (direct_88_31 α op hld h)))
theorem ld_nonimp_88_43 : NotImpliesLD Law_88 Law_43 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_88 witRefutes_5_43
theorem ld_nonimp_88_44 : NotImpliesLD Law_88 Law_44 := not_implies_of_model witOp_29 witIsLD_29 witHolds_29_88 witRefutes_29_44
theorem ld_nonimp_88_45 : NotImpliesLD Law_88 Law_45 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_88 witRefutes_5_45
theorem ld_imp_88_46 : ImpliesLD Law_88 Law_46 := fun α op hld h => (direct_39_46 α op hld (direct_31_39 α op hld (direct_88_31 α op hld h)))
theorem ld_nonimp_88_47 : NotImpliesLD Law_88 Law_47 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_88 witRefutes_5_47
theorem ld_nonimp_88_48 : NotImpliesLD Law_88 Law_48 := not_implies_of_model witOp_29 witIsLD_29 witHolds_29_88 witRefutes_29_48
theorem ld_nonimp_88_49 : NotImpliesLD Law_88 Law_49 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_88 witRefutes_5_49
theorem ld_nonimp_88_50 : NotImpliesLD Law_88 Law_50 := not_implies_of_model witOp_29 witIsLD_29 witHolds_29_88 witRefutes_29_50
theorem ld_nonimp_88_51 : NotImpliesLD Law_88 Law_51 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_88 witRefutes_5_51
theorem ld_imp_88_52 : ImpliesLD Law_88 Law_52 := fun α op hld h => (direct_46_52 α op hld (direct_39_46 α op hld (direct_31_39 α op hld (direct_88_31 α op hld h))))
theorem ld_nonimp_88_53 : NotImpliesLD Law_88 Law_53 := not_implies_of_model witOp_29 witIsLD_29 witHolds_29_88 witRefutes_29_53
theorem ld_nonimp_88_54 : NotImpliesLD Law_88 Law_54 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_88 witRefutes_0_54
theorem ld_nonimp_88_55 : NotImpliesLD Law_88 Law_55 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_88 witRefutes_0_55
theorem ld_nonimp_88_56 : NotImpliesLD Law_88 Law_56 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_88 witRefutes_0_56
theorem ld_nonimp_88_57 : NotImpliesLD Law_88 Law_57 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_88 witRefutes_0_57
theorem ld_nonimp_88_58 : NotImpliesLD Law_88 Law_58 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_88 witRefutes_5_58
theorem ld_nonimp_88_59 : NotImpliesLD Law_88 Law_59 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_88 witRefutes_6_59
theorem ld_nonimp_88_60 : NotImpliesLD Law_88 Law_60 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_88 witRefutes_5_60
theorem ld_nonimp_88_61 : NotImpliesLD Law_88 Law_61 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_88 witRefutes_6_61
theorem ld_nonimp_88_62 : NotImpliesLD Law_88 Law_62 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_88 witRefutes_5_62
theorem ld_nonimp_88_63 : NotImpliesLD Law_88 Law_63 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_88 witRefutes_5_63
theorem ld_nonimp_88_64 : NotImpliesLD Law_88 Law_64 := not_implies_of_model witOp_29 witIsLD_29 witHolds_29_88 witRefutes_29_64
theorem ld_nonimp_88_65 : NotImpliesLD Law_88 Law_65 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_88 witRefutes_5_65
theorem ld_imp_88_66 : ImpliesLD Law_88 Law_66 := fun α op hld h => (direct_31_66 α op hld (direct_88_31 α op hld h))
theorem ld_nonimp_88_67 : NotImpliesLD Law_88 Law_67 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_88 witRefutes_5_67
theorem ld_nonimp_88_68 : NotImpliesLD Law_88 Law_68 := not_implies_of_model witOp_29 witIsLD_29 witHolds_29_88 witRefutes_29_68
theorem ld_nonimp_88_69 : NotImpliesLD Law_88 Law_69 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_88 witRefutes_5_69
theorem ld_imp_88_70 : ImpliesLD Law_88 Law_70 := fun α op hld h => (direct_39_70 α op hld (direct_31_39 α op hld (direct_88_31 α op hld h)))
theorem ld_nonimp_88_71 : NotImpliesLD Law_88 Law_71 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_88 witRefutes_5_71
theorem ld_nonimp_88_72 : NotImpliesLD Law_88 Law_72 := not_implies_of_model witOp_29 witIsLD_29 witHolds_29_88 witRefutes_29_72
theorem ld_nonimp_88_73 : NotImpliesLD Law_88 Law_73 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_88 witRefutes_5_73
theorem ld_imp_88_74 : ImpliesLD Law_88 Law_74 := fun α op hld h => (direct_46_74 α op hld (direct_39_46 α op hld (direct_31_39 α op hld (direct_88_31 α op hld h))))
theorem ld_nonimp_88_75 : NotImpliesLD Law_88 Law_75 := not_implies_of_model witOp_3 witIsLD_3 witHolds_3_88 witRefutes_3_75
theorem ld_nonimp_88_76 : NotImpliesLD Law_88 Law_76 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_88 witRefutes_6_76
theorem ld_nonimp_88_77 : NotImpliesLD Law_88 Law_77 := not_implies_of_model witOp_3 witIsLD_3 witHolds_3_88 witRefutes_3_77
theorem ld_nonimp_88_78 : NotImpliesLD Law_88 Law_78 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_88 witRefutes_6_78
theorem ld_nonimp_88_79 : NotImpliesLD Law_88 Law_79 := not_implies_of_model witOp_3 witIsLD_3 witHolds_3_88 witRefutes_3_79
theorem ld_nonimp_88_80 : NotImpliesLD Law_88 Law_80 := not_implies_of_model witOp_3 witIsLD_3 witHolds_3_88 witRefutes_3_80
theorem ld_nonimp_88_81 : NotImpliesLD Law_88 Law_81 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_88 witRefutes_0_81
theorem ld_nonimp_88_82 : NotImpliesLD Law_88 Law_82 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_88 witRefutes_0_82
theorem ld_nonimp_88_83 : NotImpliesLD Law_88 Law_83 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_88 witRefutes_0_83
theorem ld_nonimp_88_84 : NotImpliesLD Law_88 Law_84 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_88 witRefutes_0_84
theorem ld_nonimp_88_85 : NotImpliesLD Law_88 Law_85 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_88 witRefutes_5_85
theorem ld_nonimp_88_86 : NotImpliesLD Law_88 Law_86 := not_implies_of_model witOp_29 witIsLD_29 witHolds_29_88 witRefutes_29_86
theorem ld_nonimp_88_87 : NotImpliesLD Law_88 Law_87 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_88 witRefutes_5_87
theorem ld_nonimp_88_89 : NotImpliesLD Law_88 Law_89 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_88 witRefutes_0_89
theorem ld_nonimp_88_90 : NotImpliesLD Law_88 Law_90 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_88 witRefutes_2_90
theorem ld_nonimp_88_91 : NotImpliesLD Law_88 Law_91 := not_implies_of_model witOp_3 witIsLD_3 witHolds_3_88 witRefutes_3_91
theorem ld_nonimp_88_92 : NotImpliesLD Law_88 Law_92 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_88 witRefutes_0_92
theorem ld_nonimp_88_93 : NotImpliesLD Law_88 Law_93 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_88 witRefutes_0_93
theorem ld_nonimp_88_94 : NotImpliesLD Law_88 Law_94 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_88 witRefutes_2_94
theorem ld_nonimp_88_95 : NotImpliesLD Law_88 Law_95 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_88 witRefutes_2_95
theorem ld_nonimp_88_96 : NotImpliesLD Law_88 Law_96 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_88 witRefutes_0_96
theorem ld_nonimp_88_97 : NotImpliesLD Law_88 Law_97 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_88 witRefutes_0_97
theorem ld_nonimp_88_98 : NotImpliesLD Law_88 Law_98 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_88 witRefutes_0_98
theorem ld_nonimp_88_99 : NotImpliesLD Law_88 Law_99 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_88 witRefutes_5_99
theorem ld_nonimp_88_100 : NotImpliesLD Law_88 Law_100 := not_implies_of_model witOp_3 witIsLD_3 witHolds_3_88 witRefutes_3_100
theorem ld_nonimp_88_101 : NotImpliesLD Law_88 Law_101 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_88 witRefutes_0_101
theorem ld_nonimp_88_102 : NotImpliesLD Law_88 Law_102 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_88 witRefutes_0_102
theorem ld_nonimp_88_103 : NotImpliesLD Law_88 Law_103 := not_implies_of_model witOp_3 witIsLD_3 witHolds_3_88 witRefutes_3_103
theorem ld_nonimp_88_104 : NotImpliesLD Law_88 Law_104 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_88 witRefutes_1_104
theorem ld_nonimp_88_105 : NotImpliesLD Law_88 Law_105 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_88 witRefutes_1_105
theorem ld_nonimp_88_106 : NotImpliesLD Law_88 Law_106 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_88 witRefutes_0_106
theorem ld_nonimp_88_107 : NotImpliesLD Law_88 Law_107 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_88 witRefutes_1_107
theorem ld_nonimp_88_108 : NotImpliesLD Law_88 Law_108 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_88 witRefutes_1_108
theorem ld_nonimp_88_109 : NotImpliesLD Law_88 Law_109 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_88 witRefutes_1_109
theorem ld_nonimp_88_110 : NotImpliesLD Law_88 Law_110 := not_implies_of_model witOp_3 witIsLD_3 witHolds_3_88 witRefutes_3_110
theorem ld_nonimp_88_111 : NotImpliesLD Law_88 Law_111 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_88 witRefutes_2_111
theorem ld_nonimp_88_112 : NotImpliesLD Law_88 Law_112 := not_implies_of_model witOp_3 witIsLD_3 witHolds_3_88 witRefutes_3_112
theorem ld_nonimp_88_113 : NotImpliesLD Law_88 Law_113 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_88 witRefutes_2_113
theorem ld_nonimp_88_114 : NotImpliesLD Law_88 Law_114 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_88 witRefutes_0_114
theorem ld_nonimp_88_115 : NotImpliesLD Law_88 Law_115 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_88 witRefutes_0_115
theorem ld_nonimp_88_116 : NotImpliesLD Law_88 Law_116 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_88 witRefutes_1_116
theorem ld_nonimp_88_117 : NotImpliesLD Law_88 Law_117 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_88 witRefutes_0_117
theorem ld_nonimp_88_118 : NotImpliesLD Law_88 Law_118 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_88 witRefutes_0_118
theorem ld_nonimp_88_119 : NotImpliesLD Law_88 Law_119 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_88 witRefutes_0_119
theorem ld_nonimp_88_120 : NotImpliesLD Law_88 Law_120 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_88 witRefutes_1_120
theorem ld_nonimp_88_121 : NotImpliesLD Law_88 Law_121 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_88 witRefutes_1_121
theorem ld_nonimp_88_122 : NotImpliesLD Law_88 Law_122 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_88 witRefutes_1_122
theorem ld_nonimp_88_123 : NotImpliesLD Law_88 Law_123 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_88 witRefutes_1_123
theorem ld_nonimp_88_124 : NotImpliesLD Law_88 Law_124 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_88 witRefutes_1_124
theorem ld_nonimp_88_125 : NotImpliesLD Law_88 Law_125 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_88 witRefutes_1_125
theorem ld_nonimp_88_126 : NotImpliesLD Law_88 Law_126 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_88 witRefutes_1_126
theorem ld_nonimp_88_127 : NotImpliesLD Law_88 Law_127 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_88 witRefutes_1_127
theorem ld_nonimp_88_128 : NotImpliesLD Law_88 Law_128 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_88 witRefutes_1_128
theorem ld_nonimp_88_129 : NotImpliesLD Law_88 Law_129 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_88 witRefutes_1_129
theorem ld_nonimp_88_130 : NotImpliesLD Law_88 Law_130 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_88 witRefutes_2_130
theorem ld_nonimp_88_131 : NotImpliesLD Law_88 Law_131 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_88 witRefutes_2_131
theorem ld_nonimp_88_132 : NotImpliesLD Law_88 Law_132 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_88 witRefutes_1_132
theorem ld_nonimp_88_133 : NotImpliesLD Law_88 Law_133 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_88 witRefutes_1_133
theorem ld_nonimp_88_134 : NotImpliesLD Law_88 Law_134 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_88 witRefutes_1_134
theorem ld_nonimp_88_135 : NotImpliesLD Law_88 Law_135 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_88 witRefutes_2_135
theorem ld_nonimp_88_136 : NotImpliesLD Law_88 Law_136 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_88 witRefutes_1_136
theorem ld_nonimp_88_137 : NotImpliesLD Law_88 Law_137 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_88 witRefutes_0_137
theorem ld_nonimp_88_138 : NotImpliesLD Law_88 Law_138 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_88 witRefutes_0_138
theorem ld_nonimp_88_139 : NotImpliesLD Law_88 Law_139 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_88 witRefutes_0_139
theorem ld_nonimp_88_140 : NotImpliesLD Law_88 Law_140 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_88 witRefutes_1_140
theorem ld_nonimp_88_141 : NotImpliesLD Law_88 Law_141 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_88 witRefutes_1_141
theorem ld_nonimp_88_142 : NotImpliesLD Law_88 Law_142 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_88 witRefutes_1_142
theorem ld_nonimp_88_143 : NotImpliesLD Law_88 Law_143 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_88 witRefutes_0_143
theorem ld_nonimp_88_144 : NotImpliesLD Law_88 Law_144 := not_implies_of_model witOp_3 witIsLD_3 witHolds_3_88 witRefutes_3_144
theorem ld_nonimp_88_145 : NotImpliesLD Law_88 Law_145 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_88 witRefutes_2_145
theorem ld_nonimp_88_146 : NotImpliesLD Law_88 Law_146 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_88 witRefutes_2_146
theorem ld_nonimp_88_147 : NotImpliesLD Law_88 Law_147 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_88 witRefutes_1_147
theorem ld_nonimp_88_148 : NotImpliesLD Law_88 Law_148 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_88 witRefutes_1_148
theorem ld_nonimp_88_149 : NotImpliesLD Law_88 Law_149 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_88 witRefutes_0_149
theorem ld_nonimp_88_150 : NotImpliesLD Law_88 Law_150 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_88 witRefutes_0_150
theorem ld_nonimp_88_151 : NotImpliesLD Law_88 Law_151 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_88 witRefutes_0_151
theorem ld_imp_88_152 : ImpliesLD Law_88 Law_152 := fun α op hld h => (direct_0_152 α op hld (direct_88_0 α op hld h))
theorem ld_nonimp_88_153 : NotImpliesLD Law_88 Law_153 := not_implies_of_model witOp_3 witIsLD_3 witHolds_3_88 witRefutes_3_153
theorem ld_nonimp_88_154 : NotImpliesLD Law_88 Law_154 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_88 witRefutes_0_154
theorem ld_nonimp_88_155 : NotImpliesLD Law_88 Law_155 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_88 witRefutes_1_155
theorem ld_nonimp_88_156 : NotImpliesLD Law_88 Law_156 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_88 witRefutes_1_156
theorem ld_nonimp_88_157 : NotImpliesLD Law_88 Law_157 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_88 witRefutes_1_157
theorem ld_imp_89_0 : ImpliesLD Law_89 Law_0 := direct_89_0
theorem ld_nonimp_89_1 : NotImpliesLD Law_89 Law_1 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_89 witRefutes_2_1
theorem ld_imp_89_2 : ImpliesLD Law_89 Law_2 := direct_89_2
theorem ld_nonimp_89_3 : NotImpliesLD Law_89 Law_3 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_89 witRefutes_2_3
theorem ld_imp_89_4 : ImpliesLD Law_89 Law_4 := fun α op hld h => (direct_8_4 α op hld (direct_89_8 α op hld h))
theorem ld_imp_89_5 : ImpliesLD Law_89 Law_5 := fun α op hld h => (direct_8_5 α op hld (direct_89_8 α op hld h))
theorem ld_nonimp_89_6 : NotImpliesLD Law_89 Law_6 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_89 witRefutes_2_6
theorem ld_imp_89_7 : ImpliesLD Law_89 Law_7 := fun α op hld h => (direct_8_7 α op hld (direct_89_8 α op hld h))
theorem ld_imp_89_8 : ImpliesLD Law_89 Law_8 := direct_89_8
theorem ld_nonimp_89_9 : NotImpliesLD Law_89 Law_9 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_89 witRefutes_2_9
theorem ld_nonimp_89_10 : NotImpliesLD Law_89 Law_10 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_89 witRefutes_2_10
theorem ld_nonimp_89_11 : NotImpliesLD Law_89 Law_11 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_89 witRefutes_2_11
theorem ld_imp_89_12 : ImpliesLD Law_89 Law_12 := direct_89_12
theorem ld_nonimp_89_13 : NotImpliesLD Law_89 Law_13 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_89 witRefutes_2_13
theorem ld_imp_89_14 : ImpliesLD Law_89 Law_14 := direct_89_14
theorem ld_nonimp_89_15 : NotImpliesLD Law_89 Law_15 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_89 witRefutes_2_15
theorem ld_nonimp_89_16 : NotImpliesLD Law_89 Law_16 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_89 witRefutes_2_16
theorem ld_nonimp_89_17 : NotImpliesLD Law_89 Law_17 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_89 witRefutes_2_17
theorem ld_imp_89_18 : ImpliesLD Law_89 Law_18 := direct_89_18
theorem ld_imp_89_19 : ImpliesLD Law_89 Law_19 := direct_89_19
theorem ld_imp_89_20 : ImpliesLD Law_89 Law_20 := fun α op hld h => (direct_8_20 α op hld (direct_89_8 α op hld h))
theorem ld_imp_89_21 : ImpliesLD Law_89 Law_21 := direct_89_21
theorem ld_imp_89_22 : ImpliesLD Law_89 Law_22 := direct_89_22
theorem ld_nonimp_89_23 : NotImpliesLD Law_89 Law_23 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_89 witRefutes_2_23
theorem ld_nonimp_89_24 : NotImpliesLD Law_89 Law_24 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_89 witRefutes_2_24
theorem ld_imp_89_25 : ImpliesLD Law_89 Law_25 := fun α op hld h => (direct_8_25 α op hld (direct_89_8 α op hld h))
theorem ld_imp_89_26 : ImpliesLD Law_89 Law_26 := fun α op hld h => (direct_8_26 α op hld (direct_89_8 α op hld h))
theorem ld_imp_89_27 : ImpliesLD Law_89 Law_27 := fun α op hld h => (direct_8_27 α op hld (direct_89_8 α op hld h))
theorem ld_imp_89_28 : ImpliesLD Law_89 Law_28 := fun α op hld h => (direct_8_28 α op hld (direct_89_8 α op hld h))
theorem ld_imp_89_29 : ImpliesLD Law_89 Law_29 := fun α op hld h => (direct_8_29 α op hld (direct_89_8 α op hld h))
theorem ld_imp_89_30 : ImpliesLD Law_89 Law_30 := fun α op hld h => (direct_8_30 α op hld (direct_89_8 α op hld h))
theorem ld_imp_89_31 : ImpliesLD Law_89 Law_31 := fun α op hld h => (direct_8_31 α op hld (direct_89_8 α op hld h))
theorem ld_imp_89_32 : ImpliesLD Law_89 Law_32 := fun α op hld h => (direct_8_32 α op hld (direct_89_8 α op hld h))
theorem ld_imp_89_33 : ImpliesLD Law_89 Law_33 := fun α op hld h => (direct_8_33 α op hld (direct_89_8 α op hld h))
theorem ld_imp_89_34 : ImpliesLD Law_89 Law_34 := fun α op hld h => (direct_8_34 α op hld (direct_89_8 α op hld h))
theorem ld_imp_89_35 : ImpliesLD Law_89 Law_35 := fun α op hld h => (direct_8_35 α op hld (direct_89_8 α op hld h))
theorem ld_imp_89_36 : ImpliesLD Law_89 Law_36 := fun α op hld h => (direct_8_36 α op hld (direct_89_8 α op hld h))
theorem ld_imp_89_37 : ImpliesLD Law_89 Law_37 := fun α op hld h => (direct_8_37 α op hld (direct_89_8 α op hld h))
theorem ld_imp_89_38 : ImpliesLD Law_89 Law_38 := fun α op hld h => (direct_8_38 α op hld (direct_89_8 α op hld h))
theorem ld_imp_89_39 : ImpliesLD Law_89 Law_39 := fun α op hld h => (direct_8_39 α op hld (direct_89_8 α op hld h))
theorem ld_imp_89_40 : ImpliesLD Law_89 Law_40 := fun α op hld h => (direct_8_40 α op hld (direct_89_8 α op hld h))
theorem ld_imp_89_41 : ImpliesLD Law_89 Law_41 := fun α op hld h => (direct_8_41 α op hld (direct_89_8 α op hld h))
theorem ld_imp_89_42 : ImpliesLD Law_89 Law_42 := fun α op hld h => (direct_8_42 α op hld (direct_89_8 α op hld h))
theorem ld_imp_89_43 : ImpliesLD Law_89 Law_43 := fun α op hld h => (direct_8_43 α op hld (direct_89_8 α op hld h))
theorem ld_imp_89_44 : ImpliesLD Law_89 Law_44 := fun α op hld h => (direct_8_44 α op hld (direct_89_8 α op hld h))
theorem ld_imp_89_45 : ImpliesLD Law_89 Law_45 := fun α op hld h => (direct_8_45 α op hld (direct_89_8 α op hld h))
theorem ld_imp_89_46 : ImpliesLD Law_89 Law_46 := fun α op hld h => (direct_8_46 α op hld (direct_89_8 α op hld h))
theorem ld_imp_89_47 : ImpliesLD Law_89 Law_47 := fun α op hld h => (direct_8_47 α op hld (direct_89_8 α op hld h))
theorem ld_imp_89_48 : ImpliesLD Law_89 Law_48 := fun α op hld h => (direct_8_48 α op hld (direct_89_8 α op hld h))
theorem ld_imp_89_49 : ImpliesLD Law_89 Law_49 := fun α op hld h => (direct_8_49 α op hld (direct_89_8 α op hld h))
theorem ld_imp_89_50 : ImpliesLD Law_89 Law_50 := fun α op hld h => (direct_8_50 α op hld (direct_89_8 α op hld h))
theorem ld_imp_89_51 : ImpliesLD Law_89 Law_51 := fun α op hld h => (direct_8_51 α op hld (direct_89_8 α op hld h))
theorem ld_imp_89_52 : ImpliesLD Law_89 Law_52 := fun α op hld h => (direct_8_52 α op hld (direct_89_8 α op hld h))
theorem ld_imp_89_53 : ImpliesLD Law_89 Law_53 := fun α op hld h => (direct_8_53 α op hld (direct_89_8 α op hld h))
theorem ld_imp_89_54 : ImpliesLD Law_89 Law_54 := fun α op hld h => (direct_2_54 α op hld (direct_89_2 α op hld h))
theorem ld_imp_89_55 : ImpliesLD Law_89 Law_55 := fun α op hld h => (direct_2_55 α op hld (direct_89_2 α op hld h))
theorem ld_imp_89_56 : ImpliesLD Law_89 Law_56 := fun α op hld h => (direct_2_56 α op hld (direct_89_2 α op hld h))
theorem ld_imp_89_57 : ImpliesLD Law_89 Law_57 := fun α op hld h => (direct_2_57 α op hld (direct_89_2 α op hld h))
theorem ld_imp_89_58 : ImpliesLD Law_89 Law_58 := fun α op hld h => (direct_2_58 α op hld (direct_89_2 α op hld h))
theorem ld_imp_89_59 : ImpliesLD Law_89 Law_59 := fun α op hld h => (direct_2_59 α op hld (direct_89_2 α op hld h))
theorem ld_imp_89_60 : ImpliesLD Law_89 Law_60 := fun α op hld h => (direct_2_60 α op hld (direct_89_2 α op hld h))
theorem ld_imp_89_61 : ImpliesLD Law_89 Law_61 := fun α op hld h => (direct_2_61 α op hld (direct_89_2 α op hld h))
theorem ld_imp_89_62 : ImpliesLD Law_89 Law_62 := fun α op hld h => (direct_2_62 α op hld (direct_89_2 α op hld h))
theorem ld_imp_89_63 : ImpliesLD Law_89 Law_63 := fun α op hld h => (direct_2_63 α op hld (direct_89_2 α op hld h))
theorem ld_imp_89_64 : ImpliesLD Law_89 Law_64 := fun α op hld h => (direct_2_64 α op hld (direct_89_2 α op hld h))
theorem ld_imp_89_65 : ImpliesLD Law_89 Law_65 := fun α op hld h => (direct_2_65 α op hld (direct_89_2 α op hld h))
theorem ld_imp_89_66 : ImpliesLD Law_89 Law_66 := fun α op hld h => (direct_2_66 α op hld (direct_89_2 α op hld h))
theorem ld_imp_89_67 : ImpliesLD Law_89 Law_67 := fun α op hld h => (direct_2_67 α op hld (direct_89_2 α op hld h))
theorem ld_imp_89_68 : ImpliesLD Law_89 Law_68 := fun α op hld h => (direct_2_68 α op hld (direct_89_2 α op hld h))
theorem ld_imp_89_69 : ImpliesLD Law_89 Law_69 := fun α op hld h => (direct_2_69 α op hld (direct_89_2 α op hld h))
theorem ld_imp_89_70 : ImpliesLD Law_89 Law_70 := fun α op hld h => (direct_2_70 α op hld (direct_89_2 α op hld h))
theorem ld_imp_89_71 : ImpliesLD Law_89 Law_71 := fun α op hld h => (direct_2_71 α op hld (direct_89_2 α op hld h))
theorem ld_imp_89_72 : ImpliesLD Law_89 Law_72 := fun α op hld h => (direct_2_72 α op hld (direct_89_2 α op hld h))
theorem ld_imp_89_73 : ImpliesLD Law_89 Law_73 := fun α op hld h => (direct_2_73 α op hld (direct_89_2 α op hld h))
theorem ld_imp_89_74 : ImpliesLD Law_89 Law_74 := fun α op hld h => (direct_2_74 α op hld (direct_89_2 α op hld h))
theorem ld_imp_89_75 : ImpliesLD Law_89 Law_75 := fun α op hld h => (direct_8_75 α op hld (direct_89_8 α op hld h))
theorem ld_imp_89_76 : ImpliesLD Law_89 Law_76 := fun α op hld h => (direct_8_76 α op hld (direct_89_8 α op hld h))
theorem ld_imp_89_77 : ImpliesLD Law_89 Law_77 := fun α op hld h => (direct_8_77 α op hld (direct_89_8 α op hld h))
theorem ld_imp_89_78 : ImpliesLD Law_89 Law_78 := fun α op hld h => (direct_76_78 α op hld (direct_8_76 α op hld (direct_89_8 α op hld h)))
theorem ld_imp_89_79 : ImpliesLD Law_89 Law_79 := fun α op hld h => (direct_8_79 α op hld (direct_89_8 α op hld h))
theorem ld_imp_89_80 : ImpliesLD Law_89 Law_80 := fun α op hld h => (direct_8_80 α op hld (direct_89_8 α op hld h))
theorem ld_imp_89_81 : ImpliesLD Law_89 Law_81 := fun α op hld h => (direct_2_81 α op hld (direct_89_2 α op hld h))
theorem ld_nonimp_89_82 : NotImpliesLD Law_89 Law_82 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_89 witRefutes_2_82
theorem ld_nonimp_89_83 : NotImpliesLD Law_89 Law_83 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_89 witRefutes_2_83
theorem ld_nonimp_89_84 : NotImpliesLD Law_89 Law_84 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_89 witRefutes_2_84
theorem ld_imp_89_85 : ImpliesLD Law_89 Law_85 := fun α op hld h => (direct_8_85 α op hld (direct_89_8 α op hld h))
theorem ld_imp_89_86 : ImpliesLD Law_89 Law_86 := fun α op hld h => (direct_8_86 α op hld (direct_89_8 α op hld h))
theorem ld_imp_89_87 : ImpliesLD Law_89 Law_87 := fun α op hld h => (direct_8_87 α op hld (direct_89_8 α op hld h))
theorem ld_imp_89_88 : ImpliesLD Law_89 Law_88 := fun α op hld h => (direct_8_88 α op hld (direct_89_8 α op hld h))
theorem ld_nonimp_89_90 : NotImpliesLD Law_89 Law_90 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_89 witRefutes_2_90
theorem ld_imp_89_91 : ImpliesLD Law_89 Law_91 := fun α op hld h => (direct_2_91 α op hld (direct_89_2 α op hld h))
theorem ld_nonimp_89_92 : NotImpliesLD Law_89 Law_92 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_89 witRefutes_2_92
theorem ld_imp_89_93 : ImpliesLD Law_89 Law_93 := direct_89_93
theorem ld_nonimp_89_94 : NotImpliesLD Law_89 Law_94 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_89 witRefutes_2_94
theorem ld_nonimp_89_95 : NotImpliesLD Law_89 Law_95 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_89 witRefutes_2_95
theorem ld_imp_89_96 : ImpliesLD Law_89 Law_96 := fun α op hld h => (direct_8_96 α op hld (direct_89_8 α op hld h))
theorem ld_nonimp_89_97 : NotImpliesLD Law_89 Law_97 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_89 witRefutes_2_97
theorem ld_imp_89_98 : ImpliesLD Law_89 Law_98 := fun α op hld h => (direct_2_98 α op hld (direct_89_2 α op hld h))
theorem ld_imp_89_99 : ImpliesLD Law_89 Law_99 := fun α op hld h => (direct_2_99 α op hld (direct_89_2 α op hld h))
theorem ld_imp_89_100 : ImpliesLD Law_89 Law_100 := fun α op hld h => (direct_2_100 α op hld (direct_89_2 α op hld h))
theorem ld_imp_89_101 : ImpliesLD Law_89 Law_101 := fun α op hld h => (direct_8_101 α op hld (direct_89_8 α op hld h))
theorem ld_nonimp_89_102 : NotImpliesLD Law_89 Law_102 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_89 witRefutes_2_102
theorem ld_imp_89_103 : ImpliesLD Law_89 Law_103 := fun α op hld h => (direct_8_103 α op hld (direct_89_8 α op hld h))
theorem ld_imp_89_104 : ImpliesLD Law_89 Law_104 := fun α op hld h => (direct_8_104 α op hld (direct_89_8 α op hld h))
theorem ld_nonimp_89_105 : NotImpliesLD Law_89 Law_105 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_89 witRefutes_2_105
theorem ld_nonimp_89_106 : NotImpliesLD Law_89 Law_106 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_89 witRefutes_2_106
theorem ld_nonimp_89_107 : NotImpliesLD Law_89 Law_107 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_89 witRefutes_2_107
theorem ld_imp_89_108 : ImpliesLD Law_89 Law_108 := fun α op hld h => (direct_8_108 α op hld (direct_89_8 α op hld h))
theorem ld_nonimp_89_109 : NotImpliesLD Law_89 Law_109 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_89 witRefutes_2_109
theorem ld_imp_89_110 : ImpliesLD Law_89 Law_110 := fun α op hld h => (direct_8_110 α op hld (direct_89_8 α op hld h))
theorem ld_nonimp_89_111 : NotImpliesLD Law_89 Law_111 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_89 witRefutes_2_111
theorem ld_imp_89_112 : ImpliesLD Law_89 Law_112 := fun α op hld h => (direct_8_112 α op hld (direct_89_8 α op hld h))
theorem ld_nonimp_89_113 : NotImpliesLD Law_89 Law_113 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_89 witRefutes_2_113
theorem ld_imp_89_114 : ImpliesLD Law_89 Law_114 := fun α op hld h => (direct_8_114 α op hld (direct_89_8 α op hld h))
theorem ld_nonimp_89_115 : NotImpliesLD Law_89 Law_115 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_89 witRefutes_2_115
theorem ld_nonimp_89_116 : NotImpliesLD Law_89 Law_116 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_89 witRefutes_2_116
theorem ld_imp_89_117 : ImpliesLD Law_89 Law_117 := fun α op hld h => (direct_8_117 α op hld (direct_89_8 α op hld h))
theorem ld_nonimp_89_118 : NotImpliesLD Law_89 Law_118 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_89 witRefutes_2_118
theorem ld_nonimp_89_119 : NotImpliesLD Law_89 Law_119 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_89 witRefutes_2_119
theorem ld_imp_89_120 : ImpliesLD Law_89 Law_120 := fun α op hld h => (direct_8_120 α op hld (direct_89_8 α op hld h))
theorem ld_nonimp_89_121 : NotImpliesLD Law_89 Law_121 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_89 witRefutes_2_121
theorem ld_nonimp_89_122 : NotImpliesLD Law_89 Law_122 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_89 witRefutes_2_122
theorem ld_imp_89_123 : ImpliesLD Law_89 Law_123 := fun α op hld h => (direct_8_123 α op hld (direct_89_8 α op hld h))
theorem ld_nonimp_89_124 : NotImpliesLD Law_89 Law_124 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_89 witRefutes_2_124
theorem ld_nonimp_89_125 : NotImpliesLD Law_89 Law_125 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_89 witRefutes_2_125
theorem ld_imp_89_126 : ImpliesLD Law_89 Law_126 := fun α op hld h => (direct_8_126 α op hld (direct_89_8 α op hld h))
theorem ld_nonimp_89_127 : NotImpliesLD Law_89 Law_127 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_89 witRefutes_2_127
theorem ld_nonimp_89_128 : NotImpliesLD Law_89 Law_128 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_89 witRefutes_2_128
theorem ld_imp_89_129 : ImpliesLD Law_89 Law_129 := fun α op hld h => (direct_8_129 α op hld (direct_89_8 α op hld h))
theorem ld_nonimp_89_130 : NotImpliesLD Law_89 Law_130 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_89 witRefutes_2_130
theorem ld_nonimp_89_131 : NotImpliesLD Law_89 Law_131 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_89 witRefutes_2_131
theorem ld_imp_89_132 : ImpliesLD Law_89 Law_132 := fun α op hld h => (direct_8_132 α op hld (direct_89_8 α op hld h))
theorem ld_nonimp_89_133 : NotImpliesLD Law_89 Law_133 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_89 witRefutes_2_133
theorem ld_nonimp_89_134 : NotImpliesLD Law_89 Law_134 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_89 witRefutes_2_134
theorem ld_nonimp_89_135 : NotImpliesLD Law_89 Law_135 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_89 witRefutes_2_135
theorem ld_nonimp_89_136 : NotImpliesLD Law_89 Law_136 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_89 witRefutes_2_136
theorem ld_nonimp_89_137 : NotImpliesLD Law_89 Law_137 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_89 witRefutes_2_137
theorem ld_nonimp_89_138 : NotImpliesLD Law_89 Law_138 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_89 witRefutes_2_138
theorem ld_imp_89_139 : ImpliesLD Law_89 Law_139 := fun α op hld h => (direct_8_139 α op hld (direct_89_8 α op hld h))
theorem ld_imp_89_140 : ImpliesLD Law_89 Law_140 := fun α op hld h => (direct_8_140 α op hld (direct_89_8 α op hld h))
theorem ld_imp_89_141 : ImpliesLD Law_89 Law_141 := fun α op hld h => (direct_8_141 α op hld (direct_89_8 α op hld h))
theorem ld_imp_89_142 : ImpliesLD Law_89 Law_142 := fun α op hld h => (direct_8_142 α op hld (direct_89_8 α op hld h))
theorem ld_nonimp_89_143 : NotImpliesLD Law_89 Law_143 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_89 witRefutes_2_143
theorem ld_imp_89_144 : ImpliesLD Law_89 Law_144 := fun α op hld h => (direct_8_144 α op hld (direct_89_8 α op hld h))
theorem ld_nonimp_89_145 : NotImpliesLD Law_89 Law_145 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_89 witRefutes_2_145
theorem ld_nonimp_89_146 : NotImpliesLD Law_89 Law_146 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_89 witRefutes_2_146
theorem ld_imp_89_147 : ImpliesLD Law_89 Law_147 := fun α op hld h => (direct_8_147 α op hld (direct_89_8 α op hld h))
theorem ld_imp_89_148 : ImpliesLD Law_89 Law_148 := fun α op hld h => (direct_8_148 α op hld (direct_89_8 α op hld h))
theorem ld_imp_89_149 : ImpliesLD Law_89 Law_149 := fun α op hld h => (direct_8_149 α op hld (direct_89_8 α op hld h))
theorem ld_nonimp_89_150 : NotImpliesLD Law_89 Law_150 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_89 witRefutes_2_150
theorem ld_nonimp_89_151 : NotImpliesLD Law_89 Law_151 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_89 witRefutes_2_151
theorem ld_imp_89_152 : ImpliesLD Law_89 Law_152 := fun α op hld h => (direct_0_152 α op hld (direct_89_0 α op hld h))
theorem ld_imp_89_153 : ImpliesLD Law_89 Law_153 := fun α op hld h => (direct_8_153 α op hld (direct_89_8 α op hld h))
theorem ld_nonimp_89_154 : NotImpliesLD Law_89 Law_154 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_89 witRefutes_2_154
theorem ld_imp_89_155 : ImpliesLD Law_89 Law_155 := fun α op hld h => (direct_8_155 α op hld (direct_89_8 α op hld h))
theorem ld_imp_89_156 : ImpliesLD Law_89 Law_156 := fun α op hld h => (direct_8_156 α op hld (direct_89_8 α op hld h))
theorem ld_nonimp_89_157 : NotImpliesLD Law_89 Law_157 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_89 witRefutes_2_157

end SimplexLaver.LDAtlas
