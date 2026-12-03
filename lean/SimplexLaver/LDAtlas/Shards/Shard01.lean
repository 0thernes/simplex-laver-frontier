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
# LD-ETP Pairwise Resolution Shard 01 (Source Laws `6 .. 11`)
-/

@[expose] public section
namespace SimplexLaver.LDAtlas

theorem ld_imp_6_0 : ImpliesLD Law_6 Law_0 := direct_6_0
theorem ld_nonimp_6_1 : NotImpliesLD Law_6 Law_1 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_6 witRefutes_0_1
theorem ld_nonimp_6_2 : NotImpliesLD Law_6 Law_2 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_6 witRefutes_0_2
theorem ld_nonimp_6_3 : NotImpliesLD Law_6 Law_3 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_6 witRefutes_0_3
theorem ld_imp_6_4 : ImpliesLD Law_6 Law_4 := direct_6_4
theorem ld_nonimp_6_5 : NotImpliesLD Law_6 Law_5 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_6 witRefutes_24_5
theorem ld_nonimp_6_7 : NotImpliesLD Law_6 Law_7 := not_implies_of_model hall81Op hall81_isLD hall81_holds_6 hall81_refutes_7
theorem ld_nonimp_6_8 : NotImpliesLD Law_6 Law_8 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_6 witRefutes_0_8
theorem ld_nonimp_6_9 : NotImpliesLD Law_6 Law_9 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_6 witRefutes_0_9
theorem ld_nonimp_6_10 : NotImpliesLD Law_6 Law_10 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_6 witRefutes_1_10
theorem ld_nonimp_6_11 : NotImpliesLD Law_6 Law_11 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_6 witRefutes_1_11
theorem ld_nonimp_6_12 : NotImpliesLD Law_6 Law_12 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_6 witRefutes_1_12
theorem ld_nonimp_6_13 : NotImpliesLD Law_6 Law_13 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_6 witRefutes_1_13
theorem ld_nonimp_6_14 : NotImpliesLD Law_6 Law_14 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_6 witRefutes_1_14
theorem ld_nonimp_6_15 : NotImpliesLD Law_6 Law_15 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_6 witRefutes_0_15
theorem ld_nonimp_6_16 : NotImpliesLD Law_6 Law_16 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_6 witRefutes_0_16
theorem ld_nonimp_6_17 : NotImpliesLD Law_6 Law_17 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_6 witRefutes_0_17
theorem ld_nonimp_6_18 : NotImpliesLD Law_6 Law_18 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_6 witRefutes_6_18
theorem ld_nonimp_6_19 : NotImpliesLD Law_6 Law_19 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_6 witRefutes_6_19
theorem ld_nonimp_6_20 : NotImpliesLD Law_6 Law_20 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_6 witRefutes_6_20
theorem ld_nonimp_6_21 : NotImpliesLD Law_6 Law_21 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_6 witRefutes_24_21
theorem ld_nonimp_6_22 : NotImpliesLD Law_6 Law_22 := not_implies_of_model witOp_33 witIsLD_33 witHolds_33_6 witRefutes_33_22
theorem ld_nonimp_6_23 : NotImpliesLD Law_6 Law_23 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_6 witRefutes_24_23
theorem ld_nonimp_6_24 : NotImpliesLD Law_6 Law_24 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_6 witRefutes_0_24
theorem ld_nonimp_6_25 : NotImpliesLD Law_6 Law_25 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_6 witRefutes_6_25
theorem ld_nonimp_6_26 : NotImpliesLD Law_6 Law_26 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_6 witRefutes_6_26
theorem ld_nonimp_6_27 : NotImpliesLD Law_6 Law_27 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_6 witRefutes_6_27
theorem ld_nonimp_6_28 : NotImpliesLD Law_6 Law_28 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_6 witRefutes_6_28
theorem ld_nonimp_6_29 : NotImpliesLD Law_6 Law_29 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_6 witRefutes_6_29
theorem ld_nonimp_6_30 : NotImpliesLD Law_6 Law_30 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_6 witRefutes_24_30
theorem ld_nonimp_6_31 : NotImpliesLD Law_6 Law_31 := not_implies_of_model witOp_38 witIsLD_38 witHolds_38_6 witRefutes_38_31
theorem ld_nonimp_6_32 : NotImpliesLD Law_6 Law_32 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_6 witRefutes_24_32
theorem ld_nonimp_6_33 : NotImpliesLD Law_6 Law_33 := not_implies_of_model witOp_33 witIsLD_33 witHolds_33_6 witRefutes_33_33
theorem ld_nonimp_6_34 : NotImpliesLD Law_6 Law_34 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_6 witRefutes_24_34
theorem ld_nonimp_6_35 : NotImpliesLD Law_6 Law_35 := not_implies_of_model witOp_38 witIsLD_38 witHolds_38_6 witRefutes_38_35
theorem ld_nonimp_6_36 : NotImpliesLD Law_6 Law_36 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_6 witRefutes_24_36
theorem ld_nonimp_6_37 : NotImpliesLD Law_6 Law_37 := not_implies_of_model witOp_33 witIsLD_33 witHolds_33_6 witRefutes_33_37
theorem ld_nonimp_6_38 : NotImpliesLD Law_6 Law_38 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_6 witRefutes_24_38
theorem ld_nonimp_6_39 : NotImpliesLD Law_6 Law_39 := not_implies_of_model witOp_38 witIsLD_38 witHolds_38_6 witRefutes_38_39
theorem ld_nonimp_6_40 : NotImpliesLD Law_6 Law_40 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_6 witRefutes_24_40
theorem ld_nonimp_6_41 : NotImpliesLD Law_6 Law_41 := not_implies_of_model witOp_33 witIsLD_33 witHolds_33_6 witRefutes_33_41
theorem ld_nonimp_6_42 : NotImpliesLD Law_6 Law_42 := not_implies_of_model witOp_38 witIsLD_38 witHolds_38_6 witRefutes_38_42
theorem ld_nonimp_6_43 : NotImpliesLD Law_6 Law_43 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_6 witRefutes_24_43
theorem ld_nonimp_6_44 : NotImpliesLD Law_6 Law_44 := not_implies_of_model witOp_33 witIsLD_33 witHolds_33_6 witRefutes_33_44
theorem ld_nonimp_6_45 : NotImpliesLD Law_6 Law_45 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_6 witRefutes_24_45
theorem ld_nonimp_6_46 : NotImpliesLD Law_6 Law_46 := not_implies_of_model witOp_38 witIsLD_38 witHolds_38_6 witRefutes_38_46
theorem ld_nonimp_6_47 : NotImpliesLD Law_6 Law_47 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_6 witRefutes_24_47
theorem ld_nonimp_6_48 : NotImpliesLD Law_6 Law_48 := not_implies_of_model witOp_33 witIsLD_33 witHolds_33_6 witRefutes_33_48
theorem ld_nonimp_6_49 : NotImpliesLD Law_6 Law_49 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_6 witRefutes_24_49
theorem ld_nonimp_6_50 : NotImpliesLD Law_6 Law_50 := not_implies_of_model witOp_33 witIsLD_33 witHolds_33_6 witRefutes_33_50
theorem ld_nonimp_6_51 : NotImpliesLD Law_6 Law_51 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_6 witRefutes_24_51
theorem ld_nonimp_6_52 : NotImpliesLD Law_6 Law_52 := not_implies_of_model witOp_38 witIsLD_38 witHolds_38_6 witRefutes_38_52
theorem ld_nonimp_6_53 : NotImpliesLD Law_6 Law_53 := not_implies_of_model witOp_33 witIsLD_33 witHolds_33_6 witRefutes_33_53
theorem ld_nonimp_6_54 : NotImpliesLD Law_6 Law_54 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_6 witRefutes_0_54
theorem ld_nonimp_6_55 : NotImpliesLD Law_6 Law_55 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_6 witRefutes_0_55
theorem ld_nonimp_6_56 : NotImpliesLD Law_6 Law_56 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_6 witRefutes_0_56
theorem ld_nonimp_6_57 : NotImpliesLD Law_6 Law_57 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_6 witRefutes_0_57
theorem ld_nonimp_6_58 : NotImpliesLD Law_6 Law_58 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_6 witRefutes_6_58
theorem ld_nonimp_6_59 : NotImpliesLD Law_6 Law_59 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_6 witRefutes_6_59
theorem ld_nonimp_6_60 : NotImpliesLD Law_6 Law_60 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_6 witRefutes_6_60
theorem ld_nonimp_6_61 : NotImpliesLD Law_6 Law_61 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_6 witRefutes_6_61
theorem ld_nonimp_6_62 : NotImpliesLD Law_6 Law_62 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_6 witRefutes_6_62
theorem ld_imp_6_63 : ImpliesLD Law_6 Law_63 := direct_6_63
theorem ld_imp_6_64 : ImpliesLD Law_6 Law_64 := direct_6_64
theorem ld_imp_6_65 : ImpliesLD Law_6 Law_65 := direct_6_65
theorem ld_imp_6_66 : ImpliesLD Law_6 Law_66 := fun α op hld h => (direct_4_66 α op hld (direct_6_4 α op hld h))
theorem ld_imp_6_67 : ImpliesLD Law_6 Law_67 := direct_6_67
theorem ld_imp_6_68 : ImpliesLD Law_6 Law_68 := direct_6_68
theorem ld_imp_6_69 : ImpliesLD Law_6 Law_69 := fun α op hld h => (direct_4_69 α op hld (direct_6_4 α op hld h))
theorem ld_imp_6_70 : ImpliesLD Law_6 Law_70 := fun α op hld h => (direct_4_70 α op hld (direct_6_4 α op hld h))
theorem ld_imp_6_71 : ImpliesLD Law_6 Law_71 := direct_6_71
theorem ld_imp_6_72 : ImpliesLD Law_6 Law_72 := direct_6_72
theorem ld_imp_6_73 : ImpliesLD Law_6 Law_73 := fun α op hld h => (direct_4_73 α op hld (direct_6_4 α op hld h))
theorem ld_imp_6_74 : ImpliesLD Law_6 Law_74 := fun α op hld h => (direct_4_74 α op hld (direct_6_4 α op hld h))
theorem ld_nonimp_6_75 : NotImpliesLD Law_6 Law_75 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_6 witRefutes_6_75
theorem ld_nonimp_6_76 : NotImpliesLD Law_6 Law_76 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_6 witRefutes_6_76
theorem ld_nonimp_6_77 : NotImpliesLD Law_6 Law_77 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_6 witRefutes_6_77
theorem ld_nonimp_6_78 : NotImpliesLD Law_6 Law_78 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_6 witRefutes_6_78
theorem ld_nonimp_6_79 : NotImpliesLD Law_6 Law_79 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_6 witRefutes_24_79
theorem ld_nonimp_6_80 : NotImpliesLD Law_6 Law_80 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_6 witRefutes_24_80
theorem ld_nonimp_6_81 : NotImpliesLD Law_6 Law_81 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_6 witRefutes_0_81
theorem ld_nonimp_6_82 : NotImpliesLD Law_6 Law_82 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_6 witRefutes_0_82
theorem ld_nonimp_6_83 : NotImpliesLD Law_6 Law_83 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_6 witRefutes_0_83
theorem ld_nonimp_6_84 : NotImpliesLD Law_6 Law_84 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_6 witRefutes_0_84
theorem ld_nonimp_6_85 : NotImpliesLD Law_6 Law_85 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_6 witRefutes_24_85
theorem ld_nonimp_6_86 : NotImpliesLD Law_6 Law_86 := not_implies_of_model witOp_33 witIsLD_33 witHolds_33_6 witRefutes_33_86
theorem ld_nonimp_6_87 : NotImpliesLD Law_6 Law_87 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_6 witRefutes_24_87
theorem ld_nonimp_6_88 : NotImpliesLD Law_6 Law_88 := not_implies_of_model witOp_38 witIsLD_38 witHolds_38_6 witRefutes_38_88
theorem ld_nonimp_6_89 : NotImpliesLD Law_6 Law_89 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_6 witRefutes_0_89
theorem ld_nonimp_6_90 : NotImpliesLD Law_6 Law_90 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_6 witRefutes_6_90
theorem ld_nonimp_6_91 : NotImpliesLD Law_6 Law_91 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_6 witRefutes_6_91
theorem ld_nonimp_6_92 : NotImpliesLD Law_6 Law_92 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_6 witRefutes_0_92
theorem ld_nonimp_6_93 : NotImpliesLD Law_6 Law_93 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_6 witRefutes_0_93
theorem ld_nonimp_6_94 : NotImpliesLD Law_6 Law_94 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_6 witRefutes_6_94
theorem ld_nonimp_6_95 : NotImpliesLD Law_6 Law_95 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_6 witRefutes_6_95
theorem ld_nonimp_6_96 : NotImpliesLD Law_6 Law_96 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_6 witRefutes_0_96
theorem ld_nonimp_6_97 : NotImpliesLD Law_6 Law_97 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_6 witRefutes_0_97
theorem ld_nonimp_6_98 : NotImpliesLD Law_6 Law_98 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_6 witRefutes_0_98
theorem ld_nonimp_6_99 : NotImpliesLD Law_6 Law_99 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_6 witRefutes_6_99
theorem ld_nonimp_6_100 : NotImpliesLD Law_6 Law_100 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_6 witRefutes_6_100
theorem ld_nonimp_6_101 : NotImpliesLD Law_6 Law_101 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_6 witRefutes_0_101
theorem ld_nonimp_6_102 : NotImpliesLD Law_6 Law_102 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_6 witRefutes_0_102
theorem ld_nonimp_6_103 : NotImpliesLD Law_6 Law_103 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_6 witRefutes_6_103
theorem ld_nonimp_6_104 : NotImpliesLD Law_6 Law_104 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_6 witRefutes_1_104
theorem ld_nonimp_6_105 : NotImpliesLD Law_6 Law_105 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_6 witRefutes_1_105
theorem ld_nonimp_6_106 : NotImpliesLD Law_6 Law_106 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_6 witRefutes_0_106
theorem ld_nonimp_6_107 : NotImpliesLD Law_6 Law_107 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_6 witRefutes_1_107
theorem ld_nonimp_6_108 : NotImpliesLD Law_6 Law_108 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_6 witRefutes_1_108
theorem ld_nonimp_6_109 : NotImpliesLD Law_6 Law_109 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_6 witRefutes_1_109
theorem ld_nonimp_6_110 : NotImpliesLD Law_6 Law_110 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_6 witRefutes_24_110
theorem ld_imp_6_111 : ImpliesLD Law_6 Law_111 := direct_6_111
theorem ld_nonimp_6_112 : NotImpliesLD Law_6 Law_112 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_6 witRefutes_24_112
theorem ld_nonimp_6_113 : NotImpliesLD Law_6 Law_113 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_6 witRefutes_24_113
theorem ld_nonimp_6_114 : NotImpliesLD Law_6 Law_114 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_6 witRefutes_0_114
theorem ld_nonimp_6_115 : NotImpliesLD Law_6 Law_115 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_6 witRefutes_0_115
theorem ld_nonimp_6_116 : NotImpliesLD Law_6 Law_116 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_6 witRefutes_1_116
theorem ld_nonimp_6_117 : NotImpliesLD Law_6 Law_117 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_6 witRefutes_0_117
theorem ld_nonimp_6_118 : NotImpliesLD Law_6 Law_118 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_6 witRefutes_0_118
theorem ld_nonimp_6_119 : NotImpliesLD Law_6 Law_119 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_6 witRefutes_0_119
theorem ld_nonimp_6_120 : NotImpliesLD Law_6 Law_120 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_6 witRefutes_1_120
theorem ld_nonimp_6_121 : NotImpliesLD Law_6 Law_121 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_6 witRefutes_1_121
theorem ld_nonimp_6_122 : NotImpliesLD Law_6 Law_122 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_6 witRefutes_1_122
theorem ld_nonimp_6_123 : NotImpliesLD Law_6 Law_123 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_6 witRefutes_1_123
theorem ld_nonimp_6_124 : NotImpliesLD Law_6 Law_124 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_6 witRefutes_1_124
theorem ld_nonimp_6_125 : NotImpliesLD Law_6 Law_125 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_6 witRefutes_1_125
theorem ld_nonimp_6_126 : NotImpliesLD Law_6 Law_126 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_6 witRefutes_1_126
theorem ld_nonimp_6_127 : NotImpliesLD Law_6 Law_127 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_6 witRefutes_1_127
theorem ld_nonimp_6_128 : NotImpliesLD Law_6 Law_128 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_6 witRefutes_1_128
theorem ld_nonimp_6_129 : NotImpliesLD Law_6 Law_129 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_6 witRefutes_1_129
theorem ld_nonimp_6_130 : NotImpliesLD Law_6 Law_130 := not_implies_of_model hall81Op hall81_isLD hall81_holds_6 hall81_refutes_130
theorem ld_imp_6_131 : ImpliesLD Law_6 Law_131 := direct_6_131
theorem ld_nonimp_6_132 : NotImpliesLD Law_6 Law_132 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_6 witRefutes_1_132
theorem ld_nonimp_6_133 : NotImpliesLD Law_6 Law_133 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_6 witRefutes_1_133
theorem ld_nonimp_6_134 : NotImpliesLD Law_6 Law_134 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_6 witRefutes_1_134
theorem ld_nonimp_6_135 : NotImpliesLD Law_6 Law_135 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_6 witRefutes_6_135
theorem ld_nonimp_6_136 : NotImpliesLD Law_6 Law_136 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_6 witRefutes_1_136
theorem ld_nonimp_6_137 : NotImpliesLD Law_6 Law_137 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_6 witRefutes_0_137
theorem ld_nonimp_6_138 : NotImpliesLD Law_6 Law_138 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_6 witRefutes_0_138
theorem ld_nonimp_6_139 : NotImpliesLD Law_6 Law_139 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_6 witRefutes_0_139
theorem ld_nonimp_6_140 : NotImpliesLD Law_6 Law_140 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_6 witRefutes_1_140
theorem ld_nonimp_6_141 : NotImpliesLD Law_6 Law_141 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_6 witRefutes_1_141
theorem ld_nonimp_6_142 : NotImpliesLD Law_6 Law_142 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_6 witRefutes_1_142
theorem ld_nonimp_6_143 : NotImpliesLD Law_6 Law_143 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_6 witRefutes_0_143
theorem ld_nonimp_6_144 : NotImpliesLD Law_6 Law_144 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_6 witRefutes_24_144
theorem ld_imp_6_145 : ImpliesLD Law_6 Law_145 := direct_6_145
theorem ld_imp_6_146 : ImpliesLD Law_6 Law_146 := direct_6_146
theorem ld_nonimp_6_147 : NotImpliesLD Law_6 Law_147 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_6 witRefutes_1_147
theorem ld_nonimp_6_148 : NotImpliesLD Law_6 Law_148 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_6 witRefutes_1_148
theorem ld_nonimp_6_149 : NotImpliesLD Law_6 Law_149 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_6 witRefutes_0_149
theorem ld_nonimp_6_150 : NotImpliesLD Law_6 Law_150 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_6 witRefutes_0_150
theorem ld_nonimp_6_151 : NotImpliesLD Law_6 Law_151 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_6 witRefutes_0_151
theorem ld_imp_6_152 : ImpliesLD Law_6 Law_152 := direct_6_152
theorem ld_nonimp_6_153 : NotImpliesLD Law_6 Law_153 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_6 witRefutes_24_153
theorem ld_nonimp_6_154 : NotImpliesLD Law_6 Law_154 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_6 witRefutes_0_154
theorem ld_nonimp_6_155 : NotImpliesLD Law_6 Law_155 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_6 witRefutes_1_155
theorem ld_nonimp_6_156 : NotImpliesLD Law_6 Law_156 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_6 witRefutes_1_156
theorem ld_nonimp_6_157 : NotImpliesLD Law_6 Law_157 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_6 witRefutes_1_157
theorem ld_imp_7_0 : ImpliesLD Law_7 Law_0 := direct_7_0
theorem ld_nonimp_7_1 : NotImpliesLD Law_7 Law_1 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_7 witRefutes_0_1
theorem ld_nonimp_7_2 : NotImpliesLD Law_7 Law_2 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_7 witRefutes_0_2
theorem ld_nonimp_7_3 : NotImpliesLD Law_7 Law_3 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_7 witRefutes_0_3
theorem ld_nonimp_7_4 : NotImpliesLD Law_7 Law_4 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_7 witRefutes_5_4
theorem ld_nonimp_7_5 : NotImpliesLD Law_7 Law_5 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_7 witRefutes_5_5
theorem ld_nonimp_7_6 : NotImpliesLD Law_7 Law_6 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_7 witRefutes_2_6
theorem ld_nonimp_7_8 : NotImpliesLD Law_7 Law_8 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_7 witRefutes_0_8
theorem ld_nonimp_7_9 : NotImpliesLD Law_7 Law_9 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_7 witRefutes_0_9
theorem ld_nonimp_7_10 : NotImpliesLD Law_7 Law_10 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_7 witRefutes_1_10
theorem ld_nonimp_7_11 : NotImpliesLD Law_7 Law_11 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_7 witRefutes_1_11
theorem ld_nonimp_7_12 : NotImpliesLD Law_7 Law_12 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_7 witRefutes_1_12
theorem ld_nonimp_7_13 : NotImpliesLD Law_7 Law_13 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_7 witRefutes_1_13
theorem ld_nonimp_7_14 : NotImpliesLD Law_7 Law_14 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_7 witRefutes_1_14
theorem ld_nonimp_7_15 : NotImpliesLD Law_7 Law_15 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_7 witRefutes_0_15
theorem ld_nonimp_7_16 : NotImpliesLD Law_7 Law_16 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_7 witRefutes_0_16
theorem ld_nonimp_7_17 : NotImpliesLD Law_7 Law_17 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_7 witRefutes_0_17
theorem ld_nonimp_7_18 : NotImpliesLD Law_7 Law_18 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_7 witRefutes_5_18
theorem ld_nonimp_7_19 : NotImpliesLD Law_7 Law_19 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_7 witRefutes_6_19
theorem ld_nonimp_7_20 : NotImpliesLD Law_7 Law_20 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_7 witRefutes_6_20
theorem ld_nonimp_7_21 : NotImpliesLD Law_7 Law_21 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_7 witRefutes_5_21
theorem ld_nonimp_7_22 : NotImpliesLD Law_7 Law_22 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_7 witRefutes_25_22
theorem ld_nonimp_7_23 : NotImpliesLD Law_7 Law_23 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_7 witRefutes_2_23
theorem ld_nonimp_7_24 : NotImpliesLD Law_7 Law_24 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_7 witRefutes_0_24
theorem ld_nonimp_7_25 : NotImpliesLD Law_7 Law_25 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_7 witRefutes_5_25
theorem ld_nonimp_7_26 : NotImpliesLD Law_7 Law_26 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_7 witRefutes_5_26
theorem ld_nonimp_7_27 : NotImpliesLD Law_7 Law_27 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_7 witRefutes_6_27
theorem ld_nonimp_7_28 : NotImpliesLD Law_7 Law_28 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_7 witRefutes_5_28
theorem ld_nonimp_7_29 : NotImpliesLD Law_7 Law_29 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_7 witRefutes_6_29
theorem ld_nonimp_7_30 : NotImpliesLD Law_7 Law_30 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_7 witRefutes_5_30
theorem ld_nonimp_7_31 : NotImpliesLD Law_7 Law_31 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_7 witRefutes_25_31
theorem ld_nonimp_7_32 : NotImpliesLD Law_7 Law_32 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_7 witRefutes_5_32
theorem ld_nonimp_7_33 : NotImpliesLD Law_7 Law_33 := not_implies_of_model witOp_29 witIsLD_29 witHolds_29_7 witRefutes_29_33
theorem ld_nonimp_7_34 : NotImpliesLD Law_7 Law_34 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_7 witRefutes_5_34
theorem ld_nonimp_7_35 : NotImpliesLD Law_7 Law_35 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_7 witRefutes_25_35
theorem ld_nonimp_7_36 : NotImpliesLD Law_7 Law_36 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_7 witRefutes_5_36
theorem ld_nonimp_7_37 : NotImpliesLD Law_7 Law_37 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_7 witRefutes_25_37
theorem ld_nonimp_7_38 : NotImpliesLD Law_7 Law_38 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_7 witRefutes_5_38
theorem ld_nonimp_7_39 : NotImpliesLD Law_7 Law_39 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_7 witRefutes_25_39
theorem ld_nonimp_7_40 : NotImpliesLD Law_7 Law_40 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_7 witRefutes_5_40
theorem ld_nonimp_7_41 : NotImpliesLD Law_7 Law_41 := not_implies_of_model witOp_29 witIsLD_29 witHolds_29_7 witRefutes_29_41
theorem ld_nonimp_7_42 : NotImpliesLD Law_7 Law_42 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_7 witRefutes_25_42
theorem ld_nonimp_7_43 : NotImpliesLD Law_7 Law_43 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_7 witRefutes_5_43
theorem ld_nonimp_7_44 : NotImpliesLD Law_7 Law_44 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_7 witRefutes_25_44
theorem ld_nonimp_7_45 : NotImpliesLD Law_7 Law_45 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_7 witRefutes_5_45
theorem ld_nonimp_7_46 : NotImpliesLD Law_7 Law_46 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_7 witRefutes_25_46
theorem ld_nonimp_7_47 : NotImpliesLD Law_7 Law_47 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_7 witRefutes_5_47
theorem ld_nonimp_7_48 : NotImpliesLD Law_7 Law_48 := not_implies_of_model witOp_29 witIsLD_29 witHolds_29_7 witRefutes_29_48
theorem ld_nonimp_7_49 : NotImpliesLD Law_7 Law_49 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_7 witRefutes_5_49
theorem ld_nonimp_7_50 : NotImpliesLD Law_7 Law_50 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_7 witRefutes_25_50
theorem ld_nonimp_7_51 : NotImpliesLD Law_7 Law_51 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_7 witRefutes_5_51
theorem ld_nonimp_7_52 : NotImpliesLD Law_7 Law_52 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_7 witRefutes_25_52
theorem ld_nonimp_7_53 : NotImpliesLD Law_7 Law_53 := not_implies_of_model witOp_29 witIsLD_29 witHolds_29_7 witRefutes_29_53
theorem ld_nonimp_7_54 : NotImpliesLD Law_7 Law_54 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_7 witRefutes_0_54
theorem ld_nonimp_7_55 : NotImpliesLD Law_7 Law_55 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_7 witRefutes_0_55
theorem ld_nonimp_7_56 : NotImpliesLD Law_7 Law_56 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_7 witRefutes_0_56
theorem ld_nonimp_7_57 : NotImpliesLD Law_7 Law_57 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_7 witRefutes_0_57
theorem ld_nonimp_7_58 : NotImpliesLD Law_7 Law_58 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_7 witRefutes_5_58
theorem ld_nonimp_7_59 : NotImpliesLD Law_7 Law_59 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_7 witRefutes_6_59
theorem ld_nonimp_7_60 : NotImpliesLD Law_7 Law_60 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_7 witRefutes_5_60
theorem ld_nonimp_7_61 : NotImpliesLD Law_7 Law_61 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_7 witRefutes_6_61
theorem ld_nonimp_7_62 : NotImpliesLD Law_7 Law_62 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_7 witRefutes_5_62
theorem ld_nonimp_7_63 : NotImpliesLD Law_7 Law_63 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_7 witRefutes_5_63
theorem ld_nonimp_7_64 : NotImpliesLD Law_7 Law_64 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_7 witRefutes_25_64
theorem ld_nonimp_7_65 : NotImpliesLD Law_7 Law_65 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_7 witRefutes_5_65
theorem ld_nonimp_7_66 : NotImpliesLD Law_7 Law_66 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_7 witRefutes_25_66
theorem ld_nonimp_7_67 : NotImpliesLD Law_7 Law_67 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_7 witRefutes_5_67
theorem ld_nonimp_7_68 : NotImpliesLD Law_7 Law_68 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_7 witRefutes_25_68
theorem ld_nonimp_7_69 : NotImpliesLD Law_7 Law_69 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_7 witRefutes_5_69
theorem ld_nonimp_7_70 : NotImpliesLD Law_7 Law_70 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_7 witRefutes_25_70
theorem ld_nonimp_7_71 : NotImpliesLD Law_7 Law_71 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_7 witRefutes_5_71
theorem ld_nonimp_7_72 : NotImpliesLD Law_7 Law_72 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_7 witRefutes_25_72
theorem ld_nonimp_7_73 : NotImpliesLD Law_7 Law_73 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_7 witRefutes_5_73
theorem ld_nonimp_7_74 : NotImpliesLD Law_7 Law_74 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_7 witRefutes_25_74
theorem ld_nonimp_7_75 : NotImpliesLD Law_7 Law_75 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_7 witRefutes_6_75
theorem ld_nonimp_7_76 : NotImpliesLD Law_7 Law_76 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_7 witRefutes_6_76
theorem ld_nonimp_7_77 : NotImpliesLD Law_7 Law_77 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_7 witRefutes_6_77
theorem ld_nonimp_7_78 : NotImpliesLD Law_7 Law_78 := not_implies_of_model witOp_6 witIsLD_6 witHolds_6_7 witRefutes_6_78
theorem ld_nonimp_7_79 : NotImpliesLD Law_7 Law_79 := not_implies_of_model witOp_14 witIsLD_14 witHolds_14_7 witRefutes_14_79
theorem ld_nonimp_7_80 : NotImpliesLD Law_7 Law_80 := not_implies_of_model witOp_14 witIsLD_14 witHolds_14_7 witRefutes_14_80
theorem ld_nonimp_7_81 : NotImpliesLD Law_7 Law_81 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_7 witRefutes_0_81
theorem ld_nonimp_7_82 : NotImpliesLD Law_7 Law_82 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_7 witRefutes_0_82
theorem ld_nonimp_7_83 : NotImpliesLD Law_7 Law_83 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_7 witRefutes_0_83
theorem ld_nonimp_7_84 : NotImpliesLD Law_7 Law_84 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_7 witRefutes_0_84
theorem ld_nonimp_7_85 : NotImpliesLD Law_7 Law_85 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_7 witRefutes_5_85
theorem ld_nonimp_7_86 : NotImpliesLD Law_7 Law_86 := not_implies_of_model witOp_8 witIsLD_8 witHolds_8_7 witRefutes_8_86
theorem ld_nonimp_7_87 : NotImpliesLD Law_7 Law_87 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_7 witRefutes_5_87
theorem ld_nonimp_7_88 : NotImpliesLD Law_7 Law_88 := not_implies_of_model witOp_8 witIsLD_8 witHolds_8_7 witRefutes_8_88
theorem ld_nonimp_7_89 : NotImpliesLD Law_7 Law_89 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_7 witRefutes_0_89
theorem ld_nonimp_7_90 : NotImpliesLD Law_7 Law_90 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_7 witRefutes_2_90
theorem ld_nonimp_7_91 : NotImpliesLD Law_7 Law_91 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_7 witRefutes_5_91
theorem ld_nonimp_7_92 : NotImpliesLD Law_7 Law_92 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_7 witRefutes_0_92
theorem ld_nonimp_7_93 : NotImpliesLD Law_7 Law_93 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_7 witRefutes_0_93
theorem ld_nonimp_7_94 : NotImpliesLD Law_7 Law_94 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_7 witRefutes_2_94
theorem ld_nonimp_7_95 : NotImpliesLD Law_7 Law_95 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_7 witRefutes_2_95
theorem ld_nonimp_7_96 : NotImpliesLD Law_7 Law_96 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_7 witRefutes_0_96
theorem ld_nonimp_7_97 : NotImpliesLD Law_7 Law_97 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_7 witRefutes_0_97
theorem ld_nonimp_7_98 : NotImpliesLD Law_7 Law_98 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_7 witRefutes_0_98
theorem ld_nonimp_7_99 : NotImpliesLD Law_7 Law_99 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_7 witRefutes_5_99
theorem ld_nonimp_7_100 : NotImpliesLD Law_7 Law_100 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_7 witRefutes_5_100
theorem ld_nonimp_7_101 : NotImpliesLD Law_7 Law_101 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_7 witRefutes_0_101
theorem ld_nonimp_7_102 : NotImpliesLD Law_7 Law_102 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_7 witRefutes_0_102
theorem ld_nonimp_7_103 : NotImpliesLD Law_7 Law_103 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_7 witRefutes_4_103
theorem ld_nonimp_7_104 : NotImpliesLD Law_7 Law_104 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_7 witRefutes_1_104
theorem ld_nonimp_7_105 : NotImpliesLD Law_7 Law_105 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_7 witRefutes_1_105
theorem ld_nonimp_7_106 : NotImpliesLD Law_7 Law_106 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_7 witRefutes_0_106
theorem ld_nonimp_7_107 : NotImpliesLD Law_7 Law_107 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_7 witRefutes_1_107
theorem ld_nonimp_7_108 : NotImpliesLD Law_7 Law_108 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_7 witRefutes_1_108
theorem ld_nonimp_7_109 : NotImpliesLD Law_7 Law_109 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_7 witRefutes_1_109
theorem ld_nonimp_7_110 : NotImpliesLD Law_7 Law_110 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_7 witRefutes_5_110
theorem ld_nonimp_7_111 : NotImpliesLD Law_7 Law_111 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_7 witRefutes_2_111
theorem ld_nonimp_7_112 : NotImpliesLD Law_7 Law_112 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_7 witRefutes_4_112
theorem ld_nonimp_7_113 : NotImpliesLD Law_7 Law_113 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_7 witRefutes_2_113
theorem ld_nonimp_7_114 : NotImpliesLD Law_7 Law_114 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_7 witRefutes_0_114
theorem ld_nonimp_7_115 : NotImpliesLD Law_7 Law_115 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_7 witRefutes_0_115
theorem ld_nonimp_7_116 : NotImpliesLD Law_7 Law_116 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_7 witRefutes_1_116
theorem ld_nonimp_7_117 : NotImpliesLD Law_7 Law_117 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_7 witRefutes_0_117
theorem ld_nonimp_7_118 : NotImpliesLD Law_7 Law_118 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_7 witRefutes_0_118
theorem ld_nonimp_7_119 : NotImpliesLD Law_7 Law_119 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_7 witRefutes_0_119
theorem ld_nonimp_7_120 : NotImpliesLD Law_7 Law_120 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_7 witRefutes_1_120
theorem ld_nonimp_7_121 : NotImpliesLD Law_7 Law_121 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_7 witRefutes_1_121
theorem ld_nonimp_7_122 : NotImpliesLD Law_7 Law_122 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_7 witRefutes_1_122
theorem ld_nonimp_7_123 : NotImpliesLD Law_7 Law_123 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_7 witRefutes_1_123
theorem ld_nonimp_7_124 : NotImpliesLD Law_7 Law_124 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_7 witRefutes_1_124
theorem ld_nonimp_7_125 : NotImpliesLD Law_7 Law_125 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_7 witRefutes_1_125
theorem ld_nonimp_7_126 : NotImpliesLD Law_7 Law_126 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_7 witRefutes_1_126
theorem ld_nonimp_7_127 : NotImpliesLD Law_7 Law_127 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_7 witRefutes_1_127
theorem ld_nonimp_7_128 : NotImpliesLD Law_7 Law_128 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_7 witRefutes_1_128
theorem ld_nonimp_7_129 : NotImpliesLD Law_7 Law_129 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_7 witRefutes_1_129
theorem ld_nonimp_7_130 : NotImpliesLD Law_7 Law_130 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_7 witRefutes_2_130
theorem ld_nonimp_7_131 : NotImpliesLD Law_7 Law_131 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_7 witRefutes_2_131
theorem ld_nonimp_7_132 : NotImpliesLD Law_7 Law_132 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_7 witRefutes_1_132
theorem ld_nonimp_7_133 : NotImpliesLD Law_7 Law_133 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_7 witRefutes_1_133
theorem ld_nonimp_7_134 : NotImpliesLD Law_7 Law_134 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_7 witRefutes_1_134
theorem ld_nonimp_7_135 : NotImpliesLD Law_7 Law_135 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_7 witRefutes_2_135
theorem ld_nonimp_7_136 : NotImpliesLD Law_7 Law_136 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_7 witRefutes_1_136
theorem ld_nonimp_7_137 : NotImpliesLD Law_7 Law_137 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_7 witRefutes_0_137
theorem ld_nonimp_7_138 : NotImpliesLD Law_7 Law_138 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_7 witRefutes_0_138
theorem ld_nonimp_7_139 : NotImpliesLD Law_7 Law_139 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_7 witRefutes_0_139
theorem ld_nonimp_7_140 : NotImpliesLD Law_7 Law_140 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_7 witRefutes_1_140
theorem ld_nonimp_7_141 : NotImpliesLD Law_7 Law_141 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_7 witRefutes_1_141
theorem ld_nonimp_7_142 : NotImpliesLD Law_7 Law_142 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_7 witRefutes_1_142
theorem ld_nonimp_7_143 : NotImpliesLD Law_7 Law_143 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_7 witRefutes_0_143
theorem ld_nonimp_7_144 : NotImpliesLD Law_7 Law_144 := not_implies_of_model witOp_7 witIsLD_7 witHolds_7_7 witRefutes_7_144
theorem ld_nonimp_7_145 : NotImpliesLD Law_7 Law_145 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_7 witRefutes_2_145
theorem ld_nonimp_7_146 : NotImpliesLD Law_7 Law_146 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_7 witRefutes_2_146
theorem ld_nonimp_7_147 : NotImpliesLD Law_7 Law_147 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_7 witRefutes_1_147
theorem ld_nonimp_7_148 : NotImpliesLD Law_7 Law_148 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_7 witRefutes_1_148
theorem ld_nonimp_7_149 : NotImpliesLD Law_7 Law_149 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_7 witRefutes_0_149
theorem ld_nonimp_7_150 : NotImpliesLD Law_7 Law_150 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_7 witRefutes_0_150
theorem ld_nonimp_7_151 : NotImpliesLD Law_7 Law_151 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_7 witRefutes_0_151
theorem ld_imp_7_152 : ImpliesLD Law_7 Law_152 := direct_7_152
theorem ld_nonimp_7_153 : NotImpliesLD Law_7 Law_153 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_7 witRefutes_4_153
theorem ld_nonimp_7_154 : NotImpliesLD Law_7 Law_154 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_7 witRefutes_0_154
theorem ld_nonimp_7_155 : NotImpliesLD Law_7 Law_155 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_7 witRefutes_1_155
theorem ld_nonimp_7_156 : NotImpliesLD Law_7 Law_156 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_7 witRefutes_1_156
theorem ld_nonimp_7_157 : NotImpliesLD Law_7 Law_157 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_7 witRefutes_1_157
theorem ld_imp_8_0 : ImpliesLD Law_8 Law_0 := direct_8_0
theorem ld_nonimp_8_1 : NotImpliesLD Law_8 Law_1 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_8 witRefutes_2_1
theorem ld_imp_8_2 : ImpliesLD Law_8 Law_2 := direct_8_2
theorem ld_nonimp_8_3 : NotImpliesLD Law_8 Law_3 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_8 witRefutes_2_3
theorem ld_imp_8_4 : ImpliesLD Law_8 Law_4 := direct_8_4
theorem ld_imp_8_5 : ImpliesLD Law_8 Law_5 := direct_8_5
theorem ld_nonimp_8_6 : NotImpliesLD Law_8 Law_6 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_8 witRefutes_2_6
theorem ld_imp_8_7 : ImpliesLD Law_8 Law_7 := direct_8_7
theorem ld_nonimp_8_9 : NotImpliesLD Law_8 Law_9 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_8 witRefutes_2_9
theorem ld_nonimp_8_10 : NotImpliesLD Law_8 Law_10 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_8 witRefutes_2_10
theorem ld_nonimp_8_11 : NotImpliesLD Law_8 Law_11 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_8 witRefutes_2_11
theorem ld_imp_8_12 : ImpliesLD Law_8 Law_12 := direct_8_12
theorem ld_nonimp_8_13 : NotImpliesLD Law_8 Law_13 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_8 witRefutes_2_13
theorem ld_imp_8_14 : ImpliesLD Law_8 Law_14 := direct_8_14
theorem ld_nonimp_8_15 : NotImpliesLD Law_8 Law_15 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_8 witRefutes_2_15
theorem ld_nonimp_8_16 : NotImpliesLD Law_8 Law_16 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_8 witRefutes_2_16
theorem ld_nonimp_8_17 : NotImpliesLD Law_8 Law_17 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_8 witRefutes_2_17
theorem ld_imp_8_18 : ImpliesLD Law_8 Law_18 := direct_8_18
theorem ld_imp_8_19 : ImpliesLD Law_8 Law_19 := direct_8_19
theorem ld_imp_8_20 : ImpliesLD Law_8 Law_20 := direct_8_20
theorem ld_imp_8_21 : ImpliesLD Law_8 Law_21 := direct_8_21
theorem ld_imp_8_22 : ImpliesLD Law_8 Law_22 := direct_8_22
theorem ld_nonimp_8_23 : NotImpliesLD Law_8 Law_23 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_8 witRefutes_2_23
theorem ld_nonimp_8_24 : NotImpliesLD Law_8 Law_24 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_8 witRefutes_2_24
theorem ld_imp_8_25 : ImpliesLD Law_8 Law_25 := direct_8_25
theorem ld_imp_8_26 : ImpliesLD Law_8 Law_26 := direct_8_26
theorem ld_imp_8_27 : ImpliesLD Law_8 Law_27 := direct_8_27
theorem ld_imp_8_28 : ImpliesLD Law_8 Law_28 := direct_8_28
theorem ld_imp_8_29 : ImpliesLD Law_8 Law_29 := direct_8_29
theorem ld_imp_8_30 : ImpliesLD Law_8 Law_30 := direct_8_30
theorem ld_imp_8_31 : ImpliesLD Law_8 Law_31 := direct_8_31
theorem ld_imp_8_32 : ImpliesLD Law_8 Law_32 := direct_8_32
theorem ld_imp_8_33 : ImpliesLD Law_8 Law_33 := direct_8_33
theorem ld_imp_8_34 : ImpliesLD Law_8 Law_34 := direct_8_34
theorem ld_imp_8_35 : ImpliesLD Law_8 Law_35 := direct_8_35
theorem ld_imp_8_36 : ImpliesLD Law_8 Law_36 := direct_8_36
theorem ld_imp_8_37 : ImpliesLD Law_8 Law_37 := direct_8_37
theorem ld_imp_8_38 : ImpliesLD Law_8 Law_38 := direct_8_38
theorem ld_imp_8_39 : ImpliesLD Law_8 Law_39 := direct_8_39
theorem ld_imp_8_40 : ImpliesLD Law_8 Law_40 := direct_8_40
theorem ld_imp_8_41 : ImpliesLD Law_8 Law_41 := direct_8_41
theorem ld_imp_8_42 : ImpliesLD Law_8 Law_42 := direct_8_42
theorem ld_imp_8_43 : ImpliesLD Law_8 Law_43 := direct_8_43
theorem ld_imp_8_44 : ImpliesLD Law_8 Law_44 := direct_8_44
theorem ld_imp_8_45 : ImpliesLD Law_8 Law_45 := direct_8_45
theorem ld_imp_8_46 : ImpliesLD Law_8 Law_46 := direct_8_46
theorem ld_imp_8_47 : ImpliesLD Law_8 Law_47 := direct_8_47
theorem ld_imp_8_48 : ImpliesLD Law_8 Law_48 := direct_8_48
theorem ld_imp_8_49 : ImpliesLD Law_8 Law_49 := direct_8_49
theorem ld_imp_8_50 : ImpliesLD Law_8 Law_50 := direct_8_50
theorem ld_imp_8_51 : ImpliesLD Law_8 Law_51 := direct_8_51
theorem ld_imp_8_52 : ImpliesLD Law_8 Law_52 := direct_8_52
theorem ld_imp_8_53 : ImpliesLD Law_8 Law_53 := direct_8_53
theorem ld_imp_8_54 : ImpliesLD Law_8 Law_54 := direct_8_54
theorem ld_imp_8_55 : ImpliesLD Law_8 Law_55 := direct_8_55
theorem ld_imp_8_56 : ImpliesLD Law_8 Law_56 := direct_8_56
theorem ld_imp_8_57 : ImpliesLD Law_8 Law_57 := direct_8_57
theorem ld_imp_8_58 : ImpliesLD Law_8 Law_58 := direct_8_58
theorem ld_imp_8_59 : ImpliesLD Law_8 Law_59 := direct_8_59
theorem ld_imp_8_60 : ImpliesLD Law_8 Law_60 := direct_8_60
theorem ld_imp_8_61 : ImpliesLD Law_8 Law_61 := direct_8_61
theorem ld_imp_8_62 : ImpliesLD Law_8 Law_62 := direct_8_62
theorem ld_imp_8_63 : ImpliesLD Law_8 Law_63 := direct_8_63
theorem ld_imp_8_64 : ImpliesLD Law_8 Law_64 := direct_8_64
theorem ld_imp_8_65 : ImpliesLD Law_8 Law_65 := direct_8_65
theorem ld_imp_8_66 : ImpliesLD Law_8 Law_66 := direct_8_66
theorem ld_imp_8_67 : ImpliesLD Law_8 Law_67 := direct_8_67
theorem ld_imp_8_68 : ImpliesLD Law_8 Law_68 := direct_8_68
theorem ld_imp_8_69 : ImpliesLD Law_8 Law_69 := direct_8_69
theorem ld_imp_8_70 : ImpliesLD Law_8 Law_70 := direct_8_70
theorem ld_imp_8_71 : ImpliesLD Law_8 Law_71 := direct_8_71
theorem ld_imp_8_72 : ImpliesLD Law_8 Law_72 := direct_8_72
theorem ld_imp_8_73 : ImpliesLD Law_8 Law_73 := direct_8_73
theorem ld_imp_8_74 : ImpliesLD Law_8 Law_74 := direct_8_74
theorem ld_imp_8_75 : ImpliesLD Law_8 Law_75 := direct_8_75
theorem ld_imp_8_76 : ImpliesLD Law_8 Law_76 := direct_8_76
theorem ld_imp_8_77 : ImpliesLD Law_8 Law_77 := direct_8_77
theorem ld_imp_8_78 : ImpliesLD Law_8 Law_78 := fun α op hld h => (direct_76_78 α op hld (direct_8_76 α op hld h))
theorem ld_imp_8_79 : ImpliesLD Law_8 Law_79 := direct_8_79
theorem ld_imp_8_80 : ImpliesLD Law_8 Law_80 := direct_8_80
theorem ld_imp_8_81 : ImpliesLD Law_8 Law_81 := direct_8_81
theorem ld_nonimp_8_82 : NotImpliesLD Law_8 Law_82 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_8 witRefutes_2_82
theorem ld_nonimp_8_83 : NotImpliesLD Law_8 Law_83 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_8 witRefutes_2_83
theorem ld_nonimp_8_84 : NotImpliesLD Law_8 Law_84 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_8 witRefutes_2_84
theorem ld_imp_8_85 : ImpliesLD Law_8 Law_85 := direct_8_85
theorem ld_imp_8_86 : ImpliesLD Law_8 Law_86 := direct_8_86
theorem ld_imp_8_87 : ImpliesLD Law_8 Law_87 := direct_8_87
theorem ld_imp_8_88 : ImpliesLD Law_8 Law_88 := direct_8_88
theorem ld_imp_8_89 : ImpliesLD Law_8 Law_89 := direct_8_89
theorem ld_nonimp_8_90 : NotImpliesLD Law_8 Law_90 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_8 witRefutes_2_90
theorem ld_imp_8_91 : ImpliesLD Law_8 Law_91 := direct_8_91
theorem ld_nonimp_8_92 : NotImpliesLD Law_8 Law_92 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_8 witRefutes_2_92
theorem ld_imp_8_93 : ImpliesLD Law_8 Law_93 := direct_8_93
theorem ld_nonimp_8_94 : NotImpliesLD Law_8 Law_94 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_8 witRefutes_2_94
theorem ld_nonimp_8_95 : NotImpliesLD Law_8 Law_95 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_8 witRefutes_2_95
theorem ld_imp_8_96 : ImpliesLD Law_8 Law_96 := direct_8_96
theorem ld_nonimp_8_97 : NotImpliesLD Law_8 Law_97 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_8 witRefutes_2_97
theorem ld_imp_8_98 : ImpliesLD Law_8 Law_98 := direct_8_98
theorem ld_imp_8_99 : ImpliesLD Law_8 Law_99 := direct_8_99
theorem ld_imp_8_100 : ImpliesLD Law_8 Law_100 := direct_8_100
theorem ld_imp_8_101 : ImpliesLD Law_8 Law_101 := direct_8_101
theorem ld_nonimp_8_102 : NotImpliesLD Law_8 Law_102 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_8 witRefutes_2_102
theorem ld_imp_8_103 : ImpliesLD Law_8 Law_103 := direct_8_103
theorem ld_imp_8_104 : ImpliesLD Law_8 Law_104 := direct_8_104
theorem ld_nonimp_8_105 : NotImpliesLD Law_8 Law_105 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_8 witRefutes_2_105
theorem ld_nonimp_8_106 : NotImpliesLD Law_8 Law_106 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_8 witRefutes_2_106
theorem ld_nonimp_8_107 : NotImpliesLD Law_8 Law_107 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_8 witRefutes_2_107
theorem ld_imp_8_108 : ImpliesLD Law_8 Law_108 := direct_8_108
theorem ld_nonimp_8_109 : NotImpliesLD Law_8 Law_109 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_8 witRefutes_2_109
theorem ld_imp_8_110 : ImpliesLD Law_8 Law_110 := direct_8_110
theorem ld_nonimp_8_111 : NotImpliesLD Law_8 Law_111 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_8 witRefutes_2_111
theorem ld_imp_8_112 : ImpliesLD Law_8 Law_112 := direct_8_112
theorem ld_nonimp_8_113 : NotImpliesLD Law_8 Law_113 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_8 witRefutes_2_113
theorem ld_imp_8_114 : ImpliesLD Law_8 Law_114 := direct_8_114
theorem ld_nonimp_8_115 : NotImpliesLD Law_8 Law_115 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_8 witRefutes_2_115
theorem ld_nonimp_8_116 : NotImpliesLD Law_8 Law_116 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_8 witRefutes_2_116
theorem ld_imp_8_117 : ImpliesLD Law_8 Law_117 := direct_8_117
theorem ld_nonimp_8_118 : NotImpliesLD Law_8 Law_118 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_8 witRefutes_2_118
theorem ld_nonimp_8_119 : NotImpliesLD Law_8 Law_119 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_8 witRefutes_2_119
theorem ld_imp_8_120 : ImpliesLD Law_8 Law_120 := direct_8_120
theorem ld_nonimp_8_121 : NotImpliesLD Law_8 Law_121 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_8 witRefutes_2_121
theorem ld_nonimp_8_122 : NotImpliesLD Law_8 Law_122 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_8 witRefutes_2_122
theorem ld_imp_8_123 : ImpliesLD Law_8 Law_123 := direct_8_123
theorem ld_nonimp_8_124 : NotImpliesLD Law_8 Law_124 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_8 witRefutes_2_124
theorem ld_nonimp_8_125 : NotImpliesLD Law_8 Law_125 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_8 witRefutes_2_125
theorem ld_imp_8_126 : ImpliesLD Law_8 Law_126 := direct_8_126
theorem ld_nonimp_8_127 : NotImpliesLD Law_8 Law_127 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_8 witRefutes_2_127
theorem ld_nonimp_8_128 : NotImpliesLD Law_8 Law_128 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_8 witRefutes_2_128
theorem ld_imp_8_129 : ImpliesLD Law_8 Law_129 := direct_8_129
theorem ld_nonimp_8_130 : NotImpliesLD Law_8 Law_130 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_8 witRefutes_2_130
theorem ld_nonimp_8_131 : NotImpliesLD Law_8 Law_131 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_8 witRefutes_2_131
theorem ld_imp_8_132 : ImpliesLD Law_8 Law_132 := direct_8_132
theorem ld_nonimp_8_133 : NotImpliesLD Law_8 Law_133 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_8 witRefutes_2_133
theorem ld_nonimp_8_134 : NotImpliesLD Law_8 Law_134 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_8 witRefutes_2_134
theorem ld_nonimp_8_135 : NotImpliesLD Law_8 Law_135 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_8 witRefutes_2_135
theorem ld_nonimp_8_136 : NotImpliesLD Law_8 Law_136 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_8 witRefutes_2_136
theorem ld_nonimp_8_137 : NotImpliesLD Law_8 Law_137 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_8 witRefutes_2_137
theorem ld_nonimp_8_138 : NotImpliesLD Law_8 Law_138 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_8 witRefutes_2_138
theorem ld_imp_8_139 : ImpliesLD Law_8 Law_139 := direct_8_139
theorem ld_imp_8_140 : ImpliesLD Law_8 Law_140 := direct_8_140
theorem ld_imp_8_141 : ImpliesLD Law_8 Law_141 := direct_8_141
theorem ld_imp_8_142 : ImpliesLD Law_8 Law_142 := direct_8_142
theorem ld_nonimp_8_143 : NotImpliesLD Law_8 Law_143 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_8 witRefutes_2_143
theorem ld_imp_8_144 : ImpliesLD Law_8 Law_144 := direct_8_144
theorem ld_nonimp_8_145 : NotImpliesLD Law_8 Law_145 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_8 witRefutes_2_145
theorem ld_nonimp_8_146 : NotImpliesLD Law_8 Law_146 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_8 witRefutes_2_146
theorem ld_imp_8_147 : ImpliesLD Law_8 Law_147 := direct_8_147
theorem ld_imp_8_148 : ImpliesLD Law_8 Law_148 := direct_8_148
theorem ld_imp_8_149 : ImpliesLD Law_8 Law_149 := direct_8_149
theorem ld_nonimp_8_150 : NotImpliesLD Law_8 Law_150 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_8 witRefutes_2_150
theorem ld_nonimp_8_151 : NotImpliesLD Law_8 Law_151 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_8 witRefutes_2_151
theorem ld_imp_8_152 : ImpliesLD Law_8 Law_152 := direct_8_152
theorem ld_imp_8_153 : ImpliesLD Law_8 Law_153 := direct_8_153
theorem ld_nonimp_8_154 : NotImpliesLD Law_8 Law_154 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_8 witRefutes_2_154
theorem ld_imp_8_155 : ImpliesLD Law_8 Law_155 := direct_8_155
theorem ld_imp_8_156 : ImpliesLD Law_8 Law_156 := direct_8_156
theorem ld_nonimp_8_157 : NotImpliesLD Law_8 Law_157 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_8 witRefutes_2_157
theorem ld_imp_9_0 : ImpliesLD Law_9 Law_0 := direct_9_0
theorem ld_nonimp_9_1 : NotImpliesLD Law_9 Law_1 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_9 witRefutes_4_1
theorem ld_imp_9_2 : ImpliesLD Law_9 Law_2 := direct_9_2
theorem ld_imp_9_3 : ImpliesLD Law_9 Law_3 := direct_9_3
theorem ld_imp_9_4 : ImpliesLD Law_9 Law_4 := direct_9_4
theorem ld_imp_9_5 : ImpliesLD Law_9 Law_5 := direct_9_5
theorem ld_nonimp_9_6 : NotImpliesLD Law_9 Law_6 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_9 witRefutes_4_6
theorem ld_imp_9_7 : ImpliesLD Law_9 Law_7 := direct_9_7
theorem ld_nonimp_9_8 : NotImpliesLD Law_9 Law_8 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_9 witRefutes_4_8
theorem ld_nonimp_9_10 : NotImpliesLD Law_9 Law_10 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_9 witRefutes_4_10
theorem ld_imp_9_11 : ImpliesLD Law_9 Law_11 := direct_9_11
theorem ld_nonimp_9_12 : NotImpliesLD Law_9 Law_12 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_9 witRefutes_4_12
theorem ld_imp_9_13 : ImpliesLD Law_9 Law_13 := direct_9_13
theorem ld_imp_9_14 : ImpliesLD Law_9 Law_14 := direct_9_14
theorem ld_imp_9_15 : ImpliesLD Law_9 Law_15 := direct_9_15
theorem ld_imp_9_16 : ImpliesLD Law_9 Law_16 := direct_9_16
theorem ld_imp_9_17 : ImpliesLD Law_9 Law_17 := direct_9_17
theorem ld_imp_9_18 : ImpliesLD Law_9 Law_18 := direct_9_18
theorem ld_imp_9_19 : ImpliesLD Law_9 Law_19 := direct_9_19
theorem ld_imp_9_20 : ImpliesLD Law_9 Law_20 := direct_9_20
theorem ld_imp_9_21 : ImpliesLD Law_9 Law_21 := direct_9_21
theorem ld_imp_9_22 : ImpliesLD Law_9 Law_22 := direct_9_22
theorem ld_imp_9_23 : ImpliesLD Law_9 Law_23 := direct_9_23
theorem ld_imp_9_24 : ImpliesLD Law_9 Law_24 := direct_9_24
theorem ld_imp_9_25 : ImpliesLD Law_9 Law_25 := direct_9_25
theorem ld_imp_9_26 : ImpliesLD Law_9 Law_26 := direct_9_26
theorem ld_imp_9_27 : ImpliesLD Law_9 Law_27 := direct_9_27
theorem ld_imp_9_28 : ImpliesLD Law_9 Law_28 := direct_9_28
theorem ld_imp_9_29 : ImpliesLD Law_9 Law_29 := direct_9_29
theorem ld_imp_9_30 : ImpliesLD Law_9 Law_30 := direct_9_30
theorem ld_imp_9_31 : ImpliesLD Law_9 Law_31 := direct_9_31
theorem ld_imp_9_32 : ImpliesLD Law_9 Law_32 := direct_9_32
theorem ld_imp_9_33 : ImpliesLD Law_9 Law_33 := direct_9_33
theorem ld_imp_9_34 : ImpliesLD Law_9 Law_34 := direct_9_34
theorem ld_imp_9_35 : ImpliesLD Law_9 Law_35 := direct_9_35
theorem ld_imp_9_36 : ImpliesLD Law_9 Law_36 := direct_9_36
theorem ld_imp_9_37 : ImpliesLD Law_9 Law_37 := direct_9_37
theorem ld_imp_9_38 : ImpliesLD Law_9 Law_38 := direct_9_38
theorem ld_imp_9_39 : ImpliesLD Law_9 Law_39 := direct_9_39
theorem ld_imp_9_40 : ImpliesLD Law_9 Law_40 := direct_9_40
theorem ld_imp_9_41 : ImpliesLD Law_9 Law_41 := direct_9_41
theorem ld_imp_9_42 : ImpliesLD Law_9 Law_42 := direct_9_42
theorem ld_imp_9_43 : ImpliesLD Law_9 Law_43 := direct_9_43
theorem ld_imp_9_44 : ImpliesLD Law_9 Law_44 := direct_9_44
theorem ld_imp_9_45 : ImpliesLD Law_9 Law_45 := direct_9_45
theorem ld_imp_9_46 : ImpliesLD Law_9 Law_46 := direct_9_46
theorem ld_imp_9_47 : ImpliesLD Law_9 Law_47 := direct_9_47
theorem ld_imp_9_48 : ImpliesLD Law_9 Law_48 := direct_9_48
theorem ld_imp_9_49 : ImpliesLD Law_9 Law_49 := direct_9_49
theorem ld_imp_9_50 : ImpliesLD Law_9 Law_50 := direct_9_50
theorem ld_imp_9_51 : ImpliesLD Law_9 Law_51 := direct_9_51
theorem ld_imp_9_52 : ImpliesLD Law_9 Law_52 := direct_9_52
theorem ld_imp_9_53 : ImpliesLD Law_9 Law_53 := direct_9_53
theorem ld_imp_9_54 : ImpliesLD Law_9 Law_54 := direct_9_54
theorem ld_imp_9_55 : ImpliesLD Law_9 Law_55 := direct_9_55
theorem ld_imp_9_56 : ImpliesLD Law_9 Law_56 := direct_9_56
theorem ld_imp_9_57 : ImpliesLD Law_9 Law_57 := direct_9_57
theorem ld_imp_9_58 : ImpliesLD Law_9 Law_58 := direct_9_58
theorem ld_imp_9_59 : ImpliesLD Law_9 Law_59 := direct_9_59
theorem ld_imp_9_60 : ImpliesLD Law_9 Law_60 := direct_9_60
theorem ld_imp_9_61 : ImpliesLD Law_9 Law_61 := direct_9_61
theorem ld_imp_9_62 : ImpliesLD Law_9 Law_62 := direct_9_62
theorem ld_imp_9_63 : ImpliesLD Law_9 Law_63 := direct_9_63
theorem ld_imp_9_64 : ImpliesLD Law_9 Law_64 := direct_9_64
theorem ld_imp_9_65 : ImpliesLD Law_9 Law_65 := direct_9_65
theorem ld_imp_9_66 : ImpliesLD Law_9 Law_66 := direct_9_66
theorem ld_imp_9_67 : ImpliesLD Law_9 Law_67 := direct_9_67
theorem ld_imp_9_68 : ImpliesLD Law_9 Law_68 := direct_9_68
theorem ld_imp_9_69 : ImpliesLD Law_9 Law_69 := direct_9_69
theorem ld_imp_9_70 : ImpliesLD Law_9 Law_70 := direct_9_70
theorem ld_imp_9_71 : ImpliesLD Law_9 Law_71 := direct_9_71
theorem ld_imp_9_72 : ImpliesLD Law_9 Law_72 := direct_9_72
theorem ld_imp_9_73 : ImpliesLD Law_9 Law_73 := direct_9_73
theorem ld_imp_9_74 : ImpliesLD Law_9 Law_74 := direct_9_74
theorem ld_imp_9_75 : ImpliesLD Law_9 Law_75 := direct_9_75
theorem ld_imp_9_76 : ImpliesLD Law_9 Law_76 := direct_9_76
theorem ld_imp_9_77 : ImpliesLD Law_9 Law_77 := direct_9_77
theorem ld_imp_9_78 : ImpliesLD Law_9 Law_78 := direct_9_78
theorem ld_imp_9_79 : ImpliesLD Law_9 Law_79 := direct_9_79
theorem ld_imp_9_80 : ImpliesLD Law_9 Law_80 := direct_9_80
theorem ld_imp_9_81 : ImpliesLD Law_9 Law_81 := direct_9_81
theorem ld_imp_9_82 : ImpliesLD Law_9 Law_82 := direct_9_82
theorem ld_imp_9_83 : ImpliesLD Law_9 Law_83 := direct_9_83
theorem ld_imp_9_84 : ImpliesLD Law_9 Law_84 := direct_9_84
theorem ld_imp_9_85 : ImpliesLD Law_9 Law_85 := direct_9_85
theorem ld_imp_9_86 : ImpliesLD Law_9 Law_86 := direct_9_86
theorem ld_imp_9_87 : ImpliesLD Law_9 Law_87 := direct_9_87
theorem ld_imp_9_88 : ImpliesLD Law_9 Law_88 := direct_9_88
theorem ld_nonimp_9_89 : NotImpliesLD Law_9 Law_89 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_9 witRefutes_4_89
theorem ld_nonimp_9_90 : NotImpliesLD Law_9 Law_90 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_9 witRefutes_4_90
theorem ld_imp_9_91 : ImpliesLD Law_9 Law_91 := direct_9_91
theorem ld_imp_9_92 : ImpliesLD Law_9 Law_92 := direct_9_92
theorem ld_nonimp_9_93 : NotImpliesLD Law_9 Law_93 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_9 witRefutes_4_93
theorem ld_nonimp_9_94 : NotImpliesLD Law_9 Law_94 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_9 witRefutes_4_94
theorem ld_nonimp_9_95 : NotImpliesLD Law_9 Law_95 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_9 witRefutes_4_95
theorem ld_nonimp_9_96 : NotImpliesLD Law_9 Law_96 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_9 witRefutes_4_96
theorem ld_imp_9_97 : ImpliesLD Law_9 Law_97 := direct_9_97
theorem ld_imp_9_98 : ImpliesLD Law_9 Law_98 := direct_9_98
theorem ld_imp_9_99 : ImpliesLD Law_9 Law_99 := direct_9_99
theorem ld_imp_9_100 : ImpliesLD Law_9 Law_100 := direct_9_100
theorem ld_nonimp_9_101 : NotImpliesLD Law_9 Law_101 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_9 witRefutes_4_101
theorem ld_imp_9_102 : ImpliesLD Law_9 Law_102 := direct_9_102
theorem ld_nonimp_9_103 : NotImpliesLD Law_9 Law_103 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_9 witRefutes_4_103
theorem ld_nonimp_9_104 : NotImpliesLD Law_9 Law_104 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_9 witRefutes_4_104
theorem ld_imp_9_105 : ImpliesLD Law_9 Law_105 := direct_9_105
theorem ld_nonimp_9_106 : NotImpliesLD Law_9 Law_106 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_9 witRefutes_4_106
theorem ld_imp_9_107 : ImpliesLD Law_9 Law_107 := direct_9_107
theorem ld_nonimp_9_108 : NotImpliesLD Law_9 Law_108 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_9 witRefutes_4_108
theorem ld_imp_9_109 : ImpliesLD Law_9 Law_109 := direct_9_109
theorem ld_imp_9_110 : ImpliesLD Law_9 Law_110 := direct_9_110
theorem ld_imp_9_111 : ImpliesLD Law_9 Law_111 := direct_9_111
theorem ld_nonimp_9_112 : NotImpliesLD Law_9 Law_112 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_9 witRefutes_4_112
theorem ld_imp_9_113 : ImpliesLD Law_9 Law_113 := direct_9_113
theorem ld_nonimp_9_114 : NotImpliesLD Law_9 Law_114 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_9 witRefutes_4_114
theorem ld_nonimp_9_115 : NotImpliesLD Law_9 Law_115 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_9 witRefutes_4_115
theorem ld_imp_9_116 : ImpliesLD Law_9 Law_116 := direct_9_116
theorem ld_nonimp_9_117 : NotImpliesLD Law_9 Law_117 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_9 witRefutes_4_117
theorem ld_nonimp_9_118 : NotImpliesLD Law_9 Law_118 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_9 witRefutes_4_118
theorem ld_imp_9_119 : ImpliesLD Law_9 Law_119 := direct_9_119
theorem ld_imp_9_120 : ImpliesLD Law_9 Law_120 := direct_9_120
theorem ld_imp_9_121 : ImpliesLD Law_9 Law_121 := direct_9_121
theorem ld_imp_9_122 : ImpliesLD Law_9 Law_122 := direct_9_122
theorem ld_imp_9_123 : ImpliesLD Law_9 Law_123 := direct_9_123
theorem ld_imp_9_124 : ImpliesLD Law_9 Law_124 := direct_9_124
theorem ld_imp_9_125 : ImpliesLD Law_9 Law_125 := direct_9_125
theorem ld_imp_9_126 : ImpliesLD Law_9 Law_126 := direct_9_126
theorem ld_imp_9_127 : ImpliesLD Law_9 Law_127 := direct_9_127
theorem ld_imp_9_128 : ImpliesLD Law_9 Law_128 := direct_9_128
theorem ld_nonimp_9_129 : NotImpliesLD Law_9 Law_129 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_9 witRefutes_4_129
theorem ld_imp_9_130 : ImpliesLD Law_9 Law_130 := direct_9_130
theorem ld_imp_9_131 : ImpliesLD Law_9 Law_131 := direct_9_131
theorem ld_imp_9_132 : ImpliesLD Law_9 Law_132 := direct_9_132
theorem ld_imp_9_133 : ImpliesLD Law_9 Law_133 := direct_9_133
theorem ld_imp_9_134 : ImpliesLD Law_9 Law_134 := direct_9_134
theorem ld_imp_9_135 : ImpliesLD Law_9 Law_135 := direct_9_135
theorem ld_imp_9_136 : ImpliesLD Law_9 Law_136 := direct_9_136
theorem ld_imp_9_137 : ImpliesLD Law_9 Law_137 := direct_9_137
theorem ld_nonimp_9_138 : NotImpliesLD Law_9 Law_138 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_9 witRefutes_4_138
theorem ld_nonimp_9_139 : NotImpliesLD Law_9 Law_139 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_9 witRefutes_4_139
theorem ld_imp_9_140 : ImpliesLD Law_9 Law_140 := direct_9_140
theorem ld_imp_9_141 : ImpliesLD Law_9 Law_141 := direct_9_141
theorem ld_imp_9_142 : ImpliesLD Law_9 Law_142 := direct_9_142
theorem ld_imp_9_143 : ImpliesLD Law_9 Law_143 := direct_9_143
theorem ld_imp_9_144 : ImpliesLD Law_9 Law_144 := direct_9_144
theorem ld_imp_9_145 : ImpliesLD Law_9 Law_145 := direct_9_145
theorem ld_imp_9_146 : ImpliesLD Law_9 Law_146 := direct_9_146
theorem ld_imp_9_147 : ImpliesLD Law_9 Law_147 := direct_9_147
theorem ld_imp_9_148 : ImpliesLD Law_9 Law_148 := direct_9_148
theorem ld_nonimp_9_149 : NotImpliesLD Law_9 Law_149 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_9 witRefutes_4_149
theorem ld_nonimp_9_150 : NotImpliesLD Law_9 Law_150 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_9 witRefutes_4_150
theorem ld_imp_9_151 : ImpliesLD Law_9 Law_151 := direct_9_151
theorem ld_imp_9_152 : ImpliesLD Law_9 Law_152 := direct_9_152
theorem ld_nonimp_9_153 : NotImpliesLD Law_9 Law_153 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_9 witRefutes_4_153
theorem ld_imp_9_154 : ImpliesLD Law_9 Law_154 := direct_9_154
theorem ld_imp_9_155 : ImpliesLD Law_9 Law_155 := direct_9_155
theorem ld_imp_9_156 : ImpliesLD Law_9 Law_156 := direct_9_156
theorem ld_imp_9_157 : ImpliesLD Law_9 Law_157 := direct_9_157
theorem ld_imp_10_0 : ImpliesLD Law_10 Law_0 := direct_10_0
theorem ld_nonimp_10_1 : NotImpliesLD Law_10 Law_1 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_10 witRefutes_0_1
theorem ld_nonimp_10_2 : NotImpliesLD Law_10 Law_2 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_10 witRefutes_0_2
theorem ld_nonimp_10_3 : NotImpliesLD Law_10 Law_3 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_10 witRefutes_0_3
theorem ld_imp_10_4 : ImpliesLD Law_10 Law_4 := fun α op hld h => (direct_6_4 α op hld (direct_10_6 α op hld h))
theorem ld_imp_10_5 : ImpliesLD Law_10 Law_5 := fun α op hld h => (direct_12_5 α op hld (direct_10_12 α op hld h))
theorem ld_imp_10_6 : ImpliesLD Law_10 Law_6 := direct_10_6
theorem ld_imp_10_7 : ImpliesLD Law_10 Law_7 := fun α op hld h => (direct_11_7 α op hld (direct_10_11 α op hld h))
theorem ld_nonimp_10_8 : NotImpliesLD Law_10 Law_8 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_10 witRefutes_0_8
theorem ld_nonimp_10_9 : NotImpliesLD Law_10 Law_9 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_10 witRefutes_0_9
theorem ld_imp_10_11 : ImpliesLD Law_10 Law_11 := direct_10_11
theorem ld_imp_10_12 : ImpliesLD Law_10 Law_12 := direct_10_12
theorem ld_imp_10_13 : ImpliesLD Law_10 Law_13 := fun α op hld h => (direct_11_13 α op hld (direct_10_11 α op hld h))
theorem ld_imp_10_14 : ImpliesLD Law_10 Law_14 := fun α op hld h => (direct_12_14 α op hld (direct_10_12 α op hld h))
theorem ld_nonimp_10_15 : NotImpliesLD Law_10 Law_15 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_10 witRefutes_0_15
theorem ld_nonimp_10_16 : NotImpliesLD Law_10 Law_16 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_10 witRefutes_0_16
theorem ld_nonimp_10_17 : NotImpliesLD Law_10 Law_17 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_10 witRefutes_0_17
theorem ld_imp_10_18 : ImpliesLD Law_10 Law_18 := direct_10_18
theorem ld_imp_10_19 : ImpliesLD Law_10 Law_19 := direct_10_19
theorem ld_imp_10_20 : ImpliesLD Law_10 Law_20 := fun α op hld h => (direct_12_20 α op hld (direct_10_12 α op hld h))
theorem ld_imp_10_21 : ImpliesLD Law_10 Law_21 := direct_10_21
theorem ld_imp_10_22 : ImpliesLD Law_10 Law_22 := fun α op hld h => (direct_12_22 α op hld (direct_10_12 α op hld h))
theorem ld_imp_10_23 : ImpliesLD Law_10 Law_23 := fun α op hld h => (direct_11_23 α op hld (direct_10_11 α op hld h))
theorem ld_nonimp_10_24 : NotImpliesLD Law_10 Law_24 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_10 witRefutes_0_24
theorem ld_imp_10_25 : ImpliesLD Law_10 Law_25 := fun α op hld h => (direct_12_25 α op hld (direct_10_12 α op hld h))
theorem ld_imp_10_26 : ImpliesLD Law_10 Law_26 := fun α op hld h => (direct_12_26 α op hld (direct_10_12 α op hld h))
theorem ld_imp_10_27 : ImpliesLD Law_10 Law_27 := fun α op hld h => (direct_12_27 α op hld (direct_10_12 α op hld h))
theorem ld_imp_10_28 : ImpliesLD Law_10 Law_28 := fun α op hld h => (direct_12_28 α op hld (direct_10_12 α op hld h))
theorem ld_imp_10_29 : ImpliesLD Law_10 Law_29 := fun α op hld h => (direct_12_29 α op hld (direct_10_12 α op hld h))
theorem ld_imp_10_30 : ImpliesLD Law_10 Law_30 := fun α op hld h => (direct_12_30 α op hld (direct_10_12 α op hld h))
theorem ld_imp_10_31 : ImpliesLD Law_10 Law_31 := fun α op hld h => (direct_12_31 α op hld (direct_10_12 α op hld h))
theorem ld_imp_10_32 : ImpliesLD Law_10 Law_32 := fun α op hld h => (direct_12_32 α op hld (direct_10_12 α op hld h))
theorem ld_imp_10_33 : ImpliesLD Law_10 Law_33 := fun α op hld h => (direct_12_33 α op hld (direct_10_12 α op hld h))
theorem ld_imp_10_34 : ImpliesLD Law_10 Law_34 := fun α op hld h => (direct_12_34 α op hld (direct_10_12 α op hld h))
theorem ld_imp_10_35 : ImpliesLD Law_10 Law_35 := fun α op hld h => (direct_12_35 α op hld (direct_10_12 α op hld h))
theorem ld_imp_10_36 : ImpliesLD Law_10 Law_36 := fun α op hld h => (direct_12_36 α op hld (direct_10_12 α op hld h))
theorem ld_imp_10_37 : ImpliesLD Law_10 Law_37 := fun α op hld h => (direct_12_37 α op hld (direct_10_12 α op hld h))
theorem ld_imp_10_38 : ImpliesLD Law_10 Law_38 := fun α op hld h => (direct_12_38 α op hld (direct_10_12 α op hld h))
theorem ld_imp_10_39 : ImpliesLD Law_10 Law_39 := fun α op hld h => (direct_12_39 α op hld (direct_10_12 α op hld h))
theorem ld_imp_10_40 : ImpliesLD Law_10 Law_40 := fun α op hld h => (direct_12_40 α op hld (direct_10_12 α op hld h))
theorem ld_imp_10_41 : ImpliesLD Law_10 Law_41 := fun α op hld h => (direct_12_41 α op hld (direct_10_12 α op hld h))
theorem ld_imp_10_42 : ImpliesLD Law_10 Law_42 := fun α op hld h => (direct_12_42 α op hld (direct_10_12 α op hld h))
theorem ld_imp_10_43 : ImpliesLD Law_10 Law_43 := fun α op hld h => (direct_12_43 α op hld (direct_10_12 α op hld h))
theorem ld_imp_10_44 : ImpliesLD Law_10 Law_44 := fun α op hld h => (direct_12_44 α op hld (direct_10_12 α op hld h))
theorem ld_imp_10_45 : ImpliesLD Law_10 Law_45 := fun α op hld h => (direct_12_45 α op hld (direct_10_12 α op hld h))
theorem ld_imp_10_46 : ImpliesLD Law_10 Law_46 := fun α op hld h => (direct_12_46 α op hld (direct_10_12 α op hld h))
theorem ld_imp_10_47 : ImpliesLD Law_10 Law_47 := fun α op hld h => (direct_12_47 α op hld (direct_10_12 α op hld h))
theorem ld_imp_10_48 : ImpliesLD Law_10 Law_48 := fun α op hld h => (direct_12_48 α op hld (direct_10_12 α op hld h))
theorem ld_imp_10_49 : ImpliesLD Law_10 Law_49 := fun α op hld h => (direct_12_49 α op hld (direct_10_12 α op hld h))
theorem ld_imp_10_50 : ImpliesLD Law_10 Law_50 := fun α op hld h => (direct_12_50 α op hld (direct_10_12 α op hld h))
theorem ld_imp_10_51 : ImpliesLD Law_10 Law_51 := fun α op hld h => (direct_12_51 α op hld (direct_10_12 α op hld h))
theorem ld_imp_10_52 : ImpliesLD Law_10 Law_52 := fun α op hld h => (direct_12_52 α op hld (direct_10_12 α op hld h))
theorem ld_imp_10_53 : ImpliesLD Law_10 Law_53 := fun α op hld h => (direct_12_53 α op hld (direct_10_12 α op hld h))
theorem ld_nonimp_10_54 : NotImpliesLD Law_10 Law_54 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_10 witRefutes_0_54
theorem ld_nonimp_10_55 : NotImpliesLD Law_10 Law_55 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_10 witRefutes_0_55
theorem ld_nonimp_10_56 : NotImpliesLD Law_10 Law_56 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_10 witRefutes_0_56
theorem ld_nonimp_10_57 : NotImpliesLD Law_10 Law_57 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_10 witRefutes_0_57
theorem ld_imp_10_58 : ImpliesLD Law_10 Law_58 := direct_10_58
theorem ld_imp_10_59 : ImpliesLD Law_10 Law_59 := direct_10_59
theorem ld_imp_10_60 : ImpliesLD Law_10 Law_60 := direct_10_60
theorem ld_imp_10_61 : ImpliesLD Law_10 Law_61 := fun α op hld h => (direct_12_61 α op hld (direct_10_12 α op hld h))
theorem ld_imp_10_62 : ImpliesLD Law_10 Law_62 := fun α op hld h => (direct_12_62 α op hld (direct_10_12 α op hld h))
theorem ld_imp_10_63 : ImpliesLD Law_10 Law_63 := direct_10_63
theorem ld_imp_10_64 : ImpliesLD Law_10 Law_64 := direct_10_64
theorem ld_imp_10_65 : ImpliesLD Law_10 Law_65 := fun α op hld h => (direct_6_65 α op hld (direct_10_6 α op hld h))
theorem ld_imp_10_66 : ImpliesLD Law_10 Law_66 := fun α op hld h => (direct_12_66 α op hld (direct_10_12 α op hld h))
theorem ld_imp_10_67 : ImpliesLD Law_10 Law_67 := direct_10_67
theorem ld_imp_10_68 : ImpliesLD Law_10 Law_68 := fun α op hld h => (direct_6_68 α op hld (direct_10_6 α op hld h))
theorem ld_imp_10_69 : ImpliesLD Law_10 Law_69 := fun α op hld h => (direct_12_69 α op hld (direct_10_12 α op hld h))
theorem ld_imp_10_70 : ImpliesLD Law_10 Law_70 := fun α op hld h => (direct_12_70 α op hld (direct_10_12 α op hld h))
theorem ld_imp_10_71 : ImpliesLD Law_10 Law_71 := fun α op hld h => (direct_6_71 α op hld (direct_10_6 α op hld h))
theorem ld_imp_10_72 : ImpliesLD Law_10 Law_72 := fun α op hld h => (direct_6_72 α op hld (direct_10_6 α op hld h))
theorem ld_imp_10_73 : ImpliesLD Law_10 Law_73 := fun α op hld h => (direct_12_73 α op hld (direct_10_12 α op hld h))
theorem ld_imp_10_74 : ImpliesLD Law_10 Law_74 := fun α op hld h => (direct_12_74 α op hld (direct_10_12 α op hld h))
theorem ld_imp_10_75 : ImpliesLD Law_10 Law_75 := direct_10_75
theorem ld_imp_10_76 : ImpliesLD Law_10 Law_76 := direct_10_76
theorem ld_imp_10_77 : ImpliesLD Law_10 Law_77 := fun α op hld h => (direct_11_77 α op hld (direct_10_11 α op hld h))
theorem ld_imp_10_78 : ImpliesLD Law_10 Law_78 := fun α op hld h => (direct_11_78 α op hld (direct_10_11 α op hld h))
theorem ld_imp_10_79 : ImpliesLD Law_10 Law_79 := direct_10_79
theorem ld_imp_10_80 : ImpliesLD Law_10 Law_80 := fun α op hld h => (direct_11_80 α op hld (direct_10_11 α op hld h))
theorem ld_nonimp_10_81 : NotImpliesLD Law_10 Law_81 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_10 witRefutes_0_81
theorem ld_nonimp_10_82 : NotImpliesLD Law_10 Law_82 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_10 witRefutes_0_82
theorem ld_nonimp_10_83 : NotImpliesLD Law_10 Law_83 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_10 witRefutes_0_83
theorem ld_nonimp_10_84 : NotImpliesLD Law_10 Law_84 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_10 witRefutes_0_84
theorem ld_imp_10_85 : ImpliesLD Law_10 Law_85 := fun α op hld h => (direct_12_85 α op hld (direct_10_12 α op hld h))
theorem ld_imp_10_86 : ImpliesLD Law_10 Law_86 := fun α op hld h => (direct_12_86 α op hld (direct_10_12 α op hld h))
theorem ld_imp_10_87 : ImpliesLD Law_10 Law_87 := fun α op hld h => (direct_12_87 α op hld (direct_10_12 α op hld h))
theorem ld_imp_10_88 : ImpliesLD Law_10 Law_88 := fun α op hld h => (direct_12_88 α op hld (direct_10_12 α op hld h))
theorem ld_nonimp_10_89 : NotImpliesLD Law_10 Law_89 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_10 witRefutes_0_89
theorem ld_imp_10_90 : ImpliesLD Law_10 Law_90 := direct_10_90
theorem ld_imp_10_91 : ImpliesLD Law_10 Law_91 := direct_10_91
theorem ld_nonimp_10_92 : NotImpliesLD Law_10 Law_92 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_10 witRefutes_0_92
theorem ld_nonimp_10_93 : NotImpliesLD Law_10 Law_93 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_10 witRefutes_0_93
theorem ld_imp_10_94 : ImpliesLD Law_10 Law_94 := direct_10_94
theorem ld_imp_10_95 : ImpliesLD Law_10 Law_95 := fun α op hld h => (direct_90_95 α op hld (direct_10_90 α op hld h))
theorem ld_nonimp_10_96 : NotImpliesLD Law_10 Law_96 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_10 witRefutes_0_96
theorem ld_nonimp_10_97 : NotImpliesLD Law_10 Law_97 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_10 witRefutes_0_97
theorem ld_nonimp_10_98 : NotImpliesLD Law_10 Law_98 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_10 witRefutes_0_98
theorem ld_imp_10_99 : ImpliesLD Law_10 Law_99 := direct_10_99
theorem ld_imp_10_100 : ImpliesLD Law_10 Law_100 := direct_10_100
theorem ld_nonimp_10_101 : NotImpliesLD Law_10 Law_101 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_10 witRefutes_0_101
theorem ld_nonimp_10_102 : NotImpliesLD Law_10 Law_102 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_10 witRefutes_0_102
theorem ld_imp_10_103 : ImpliesLD Law_10 Law_103 := direct_10_103
theorem ld_imp_10_104 : ImpliesLD Law_10 Law_104 := direct_10_104
theorem ld_imp_10_105 : ImpliesLD Law_10 Law_105 := direct_10_105
theorem ld_nonimp_10_106 : NotImpliesLD Law_10 Law_106 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_10 witRefutes_0_106
theorem ld_imp_10_107 : ImpliesLD Law_10 Law_107 := direct_10_107
theorem ld_imp_10_108 : ImpliesLD Law_10 Law_108 := direct_10_108
theorem ld_imp_10_109 : ImpliesLD Law_10 Law_109 := direct_10_109
theorem ld_imp_10_110 : ImpliesLD Law_10 Law_110 := fun α op hld h => (direct_12_110 α op hld (direct_10_12 α op hld h))
theorem ld_imp_10_111 : ImpliesLD Law_10 Law_111 := fun α op hld h => (direct_6_111 α op hld (direct_10_6 α op hld h))
theorem ld_imp_10_112 : ImpliesLD Law_10 Law_112 := fun α op hld h => (direct_12_112 α op hld (direct_10_12 α op hld h))
theorem ld_imp_10_113 : ImpliesLD Law_10 Law_113 := fun α op hld h => (direct_116_113 α op hld (direct_10_116 α op hld h))
theorem ld_nonimp_10_114 : NotImpliesLD Law_10 Law_114 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_10 witRefutes_0_114
theorem ld_nonimp_10_115 : NotImpliesLD Law_10 Law_115 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_10 witRefutes_0_115
theorem ld_imp_10_116 : ImpliesLD Law_10 Law_116 := direct_10_116
theorem ld_nonimp_10_117 : NotImpliesLD Law_10 Law_117 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_10 witRefutes_0_117
theorem ld_nonimp_10_118 : NotImpliesLD Law_10 Law_118 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_10 witRefutes_0_118
theorem ld_nonimp_10_119 : NotImpliesLD Law_10 Law_119 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_10 witRefutes_0_119
theorem ld_imp_10_120 : ImpliesLD Law_10 Law_120 := fun α op hld h => (direct_11_120 α op hld (direct_10_11 α op hld h))
theorem ld_imp_10_121 : ImpliesLD Law_10 Law_121 := fun α op hld h => (direct_11_121 α op hld (direct_10_11 α op hld h))
theorem ld_imp_10_122 : ImpliesLD Law_10 Law_122 := fun α op hld h => (direct_116_122 α op hld (direct_10_116 α op hld h))
theorem ld_imp_10_123 : ImpliesLD Law_10 Law_123 := fun α op hld h => (direct_12_123 α op hld (direct_10_12 α op hld h))
theorem ld_imp_10_124 : ImpliesLD Law_10 Law_124 := fun α op hld h => (direct_11_124 α op hld (direct_10_11 α op hld h))
theorem ld_imp_10_125 : ImpliesLD Law_10 Law_125 := fun α op hld h => (direct_116_125 α op hld (direct_10_116 α op hld h))
theorem ld_imp_10_126 : ImpliesLD Law_10 Law_126 := fun α op hld h => (direct_12_126 α op hld (direct_10_12 α op hld h))
theorem ld_imp_10_127 : ImpliesLD Law_10 Law_127 := fun α op hld h => (direct_116_127 α op hld (direct_10_116 α op hld h))
theorem ld_imp_10_128 : ImpliesLD Law_10 Law_128 := fun α op hld h => (direct_116_128 α op hld (direct_10_116 α op hld h))
theorem ld_imp_10_129 : ImpliesLD Law_10 Law_129 := fun α op hld h => (direct_12_129 α op hld (direct_10_12 α op hld h))
theorem ld_imp_10_130 : ImpliesLD Law_10 Law_130 := fun α op hld h => (direct_11_130 α op hld (direct_10_11 α op hld h))
theorem ld_imp_10_131 : ImpliesLD Law_10 Law_131 := fun α op hld h => (direct_6_131 α op hld (direct_10_6 α op hld h))
theorem ld_imp_10_132 : ImpliesLD Law_10 Law_132 := fun α op hld h => (direct_11_132 α op hld (direct_10_11 α op hld h))
theorem ld_imp_10_133 : ImpliesLD Law_10 Law_133 := fun α op hld h => (direct_11_133 α op hld (direct_10_11 α op hld h))
theorem ld_imp_10_134 : ImpliesLD Law_10 Law_134 := fun α op hld h => (direct_116_134 α op hld (direct_10_116 α op hld h))
theorem ld_imp_10_135 : ImpliesLD Law_10 Law_135 := fun α op hld h => (direct_11_135 α op hld (direct_10_11 α op hld h))
theorem ld_imp_10_136 : ImpliesLD Law_10 Law_136 := fun α op hld h => (direct_11_136 α op hld (direct_10_11 α op hld h))
theorem ld_nonimp_10_137 : NotImpliesLD Law_10 Law_137 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_10 witRefutes_0_137
theorem ld_nonimp_10_138 : NotImpliesLD Law_10 Law_138 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_10 witRefutes_0_138
theorem ld_nonimp_10_139 : NotImpliesLD Law_10 Law_139 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_10 witRefutes_0_139
theorem ld_imp_10_140 : ImpliesLD Law_10 Law_140 := fun α op hld h => (direct_12_140 α op hld (direct_10_12 α op hld h))
theorem ld_imp_10_141 : ImpliesLD Law_10 Law_141 := fun α op hld h => (direct_12_141 α op hld (direct_10_12 α op hld h))
theorem ld_imp_10_142 : ImpliesLD Law_10 Law_142 := fun α op hld h => (direct_12_142 α op hld (direct_10_12 α op hld h))
theorem ld_nonimp_10_143 : NotImpliesLD Law_10 Law_143 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_10 witRefutes_0_143
theorem ld_imp_10_144 : ImpliesLD Law_10 Law_144 := direct_10_144
theorem ld_imp_10_145 : ImpliesLD Law_10 Law_145 := direct_10_145
theorem ld_imp_10_146 : ImpliesLD Law_10 Law_146 := direct_10_146
theorem ld_imp_10_147 : ImpliesLD Law_10 Law_147 := fun α op hld h => (direct_12_147 α op hld (direct_10_12 α op hld h))
theorem ld_imp_10_148 : ImpliesLD Law_10 Law_148 := fun α op hld h => (direct_12_148 α op hld (direct_10_12 α op hld h))
theorem ld_nonimp_10_149 : NotImpliesLD Law_10 Law_149 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_10 witRefutes_0_149
theorem ld_nonimp_10_150 : NotImpliesLD Law_10 Law_150 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_10 witRefutes_0_150
theorem ld_nonimp_10_151 : NotImpliesLD Law_10 Law_151 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_10 witRefutes_0_151
theorem ld_imp_10_152 : ImpliesLD Law_10 Law_152 := direct_10_152
theorem ld_imp_10_153 : ImpliesLD Law_10 Law_153 := fun α op hld h => (direct_12_153 α op hld (direct_10_12 α op hld h))
theorem ld_nonimp_10_154 : NotImpliesLD Law_10 Law_154 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_10 witRefutes_0_154
theorem ld_imp_10_155 : ImpliesLD Law_10 Law_155 := fun α op hld h => (direct_11_155 α op hld (direct_10_11 α op hld h))
theorem ld_imp_10_156 : ImpliesLD Law_10 Law_156 := fun α op hld h => (direct_11_156 α op hld (direct_10_11 α op hld h))
theorem ld_imp_10_157 : ImpliesLD Law_10 Law_157 := fun α op hld h => (direct_11_157 α op hld (direct_10_11 α op hld h))
theorem ld_imp_11_0 : ImpliesLD Law_11 Law_0 := direct_11_0
theorem ld_nonimp_11_1 : NotImpliesLD Law_11 Law_1 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_11 witRefutes_0_1
theorem ld_nonimp_11_2 : NotImpliesLD Law_11 Law_2 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_11 witRefutes_0_2
theorem ld_nonimp_11_3 : NotImpliesLD Law_11 Law_3 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_11 witRefutes_0_3
theorem ld_nonimp_11_4 : NotImpliesLD Law_11 Law_4 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_11 witRefutes_5_4
theorem ld_nonimp_11_5 : NotImpliesLD Law_11 Law_5 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_11 witRefutes_5_5
theorem ld_nonimp_11_6 : NotImpliesLD Law_11 Law_6 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_11 witRefutes_4_6
theorem ld_imp_11_7 : ImpliesLD Law_11 Law_7 := direct_11_7
theorem ld_nonimp_11_8 : NotImpliesLD Law_11 Law_8 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_11 witRefutes_0_8
theorem ld_nonimp_11_9 : NotImpliesLD Law_11 Law_9 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_11 witRefutes_0_9
theorem ld_nonimp_11_10 : NotImpliesLD Law_11 Law_10 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_11 witRefutes_4_10
theorem ld_nonimp_11_12 : NotImpliesLD Law_11 Law_12 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_11 witRefutes_4_12
theorem ld_imp_11_13 : ImpliesLD Law_11 Law_13 := direct_11_13
theorem ld_nonimp_11_14 : NotImpliesLD Law_11 Law_14 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_11 witRefutes_5_14
theorem ld_nonimp_11_15 : NotImpliesLD Law_11 Law_15 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_11 witRefutes_0_15
theorem ld_nonimp_11_16 : NotImpliesLD Law_11 Law_16 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_11 witRefutes_0_16
theorem ld_nonimp_11_17 : NotImpliesLD Law_11 Law_17 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_11 witRefutes_0_17
theorem ld_nonimp_11_18 : NotImpliesLD Law_11 Law_18 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_11 witRefutes_5_18
theorem ld_nonimp_11_19 : NotImpliesLD Law_11 Law_19 := not_implies_of_model witOp_18 witIsLD_18 witHolds_18_11 witRefutes_18_19
theorem ld_nonimp_11_20 : NotImpliesLD Law_11 Law_20 := not_implies_of_model witOp_18 witIsLD_18 witHolds_18_11 witRefutes_18_20
theorem ld_nonimp_11_21 : NotImpliesLD Law_11 Law_21 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_11 witRefutes_5_21
theorem ld_nonimp_11_22 : NotImpliesLD Law_11 Law_22 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_11 witRefutes_25_22
theorem ld_imp_11_23 : ImpliesLD Law_11 Law_23 := direct_11_23
theorem ld_nonimp_11_24 : NotImpliesLD Law_11 Law_24 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_11 witRefutes_0_24
theorem ld_nonimp_11_25 : NotImpliesLD Law_11 Law_25 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_11 witRefutes_5_25
theorem ld_nonimp_11_26 : NotImpliesLD Law_11 Law_26 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_11 witRefutes_5_26
theorem ld_nonimp_11_27 : NotImpliesLD Law_11 Law_27 := not_implies_of_model witOp_18 witIsLD_18 witHolds_18_11 witRefutes_18_27
theorem ld_nonimp_11_28 : NotImpliesLD Law_11 Law_28 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_11 witRefutes_5_28
theorem ld_nonimp_11_29 : NotImpliesLD Law_11 Law_29 := not_implies_of_model witOp_18 witIsLD_18 witHolds_18_11 witRefutes_18_29
theorem ld_nonimp_11_30 : NotImpliesLD Law_11 Law_30 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_11 witRefutes_5_30
theorem ld_nonimp_11_31 : NotImpliesLD Law_11 Law_31 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_11 witRefutes_25_31
theorem ld_nonimp_11_32 : NotImpliesLD Law_11 Law_32 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_11 witRefutes_5_32
theorem ld_nonimp_11_33 : NotImpliesLD Law_11 Law_33 := not_implies_of_model witOp_29 witIsLD_29 witHolds_29_11 witRefutes_29_33
theorem ld_nonimp_11_34 : NotImpliesLD Law_11 Law_34 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_11 witRefutes_5_34
theorem ld_nonimp_11_35 : NotImpliesLD Law_11 Law_35 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_11 witRefutes_25_35
theorem ld_nonimp_11_36 : NotImpliesLD Law_11 Law_36 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_11 witRefutes_5_36
theorem ld_nonimp_11_37 : NotImpliesLD Law_11 Law_37 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_11 witRefutes_25_37
theorem ld_nonimp_11_38 : NotImpliesLD Law_11 Law_38 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_11 witRefutes_5_38
theorem ld_nonimp_11_39 : NotImpliesLD Law_11 Law_39 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_11 witRefutes_25_39
theorem ld_nonimp_11_40 : NotImpliesLD Law_11 Law_40 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_11 witRefutes_5_40
theorem ld_nonimp_11_41 : NotImpliesLD Law_11 Law_41 := not_implies_of_model witOp_29 witIsLD_29 witHolds_29_11 witRefutes_29_41
theorem ld_nonimp_11_42 : NotImpliesLD Law_11 Law_42 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_11 witRefutes_25_42
theorem ld_nonimp_11_43 : NotImpliesLD Law_11 Law_43 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_11 witRefutes_5_43
theorem ld_nonimp_11_44 : NotImpliesLD Law_11 Law_44 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_11 witRefutes_25_44
theorem ld_nonimp_11_45 : NotImpliesLD Law_11 Law_45 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_11 witRefutes_5_45
theorem ld_nonimp_11_46 : NotImpliesLD Law_11 Law_46 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_11 witRefutes_25_46
theorem ld_nonimp_11_47 : NotImpliesLD Law_11 Law_47 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_11 witRefutes_5_47
theorem ld_nonimp_11_48 : NotImpliesLD Law_11 Law_48 := not_implies_of_model witOp_29 witIsLD_29 witHolds_29_11 witRefutes_29_48
theorem ld_nonimp_11_49 : NotImpliesLD Law_11 Law_49 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_11 witRefutes_5_49
theorem ld_nonimp_11_50 : NotImpliesLD Law_11 Law_50 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_11 witRefutes_25_50
theorem ld_nonimp_11_51 : NotImpliesLD Law_11 Law_51 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_11 witRefutes_5_51
theorem ld_nonimp_11_52 : NotImpliesLD Law_11 Law_52 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_11 witRefutes_25_52
theorem ld_nonimp_11_53 : NotImpliesLD Law_11 Law_53 := not_implies_of_model witOp_29 witIsLD_29 witHolds_29_11 witRefutes_29_53
theorem ld_nonimp_11_54 : NotImpliesLD Law_11 Law_54 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_11 witRefutes_0_54
theorem ld_nonimp_11_55 : NotImpliesLD Law_11 Law_55 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_11 witRefutes_0_55
theorem ld_nonimp_11_56 : NotImpliesLD Law_11 Law_56 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_11 witRefutes_0_56
theorem ld_nonimp_11_57 : NotImpliesLD Law_11 Law_57 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_11 witRefutes_0_57
theorem ld_nonimp_11_58 : NotImpliesLD Law_11 Law_58 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_11 witRefutes_5_58
theorem ld_nonimp_11_59 : NotImpliesLD Law_11 Law_59 := not_implies_of_model witOp_18 witIsLD_18 witHolds_18_11 witRefutes_18_59
theorem ld_nonimp_11_60 : NotImpliesLD Law_11 Law_60 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_11 witRefutes_5_60
theorem ld_nonimp_11_61 : NotImpliesLD Law_11 Law_61 := not_implies_of_model witOp_18 witIsLD_18 witHolds_18_11 witRefutes_18_61
theorem ld_nonimp_11_62 : NotImpliesLD Law_11 Law_62 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_11 witRefutes_5_62
theorem ld_nonimp_11_63 : NotImpliesLD Law_11 Law_63 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_11 witRefutes_5_63
theorem ld_nonimp_11_64 : NotImpliesLD Law_11 Law_64 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_11 witRefutes_25_64
theorem ld_nonimp_11_65 : NotImpliesLD Law_11 Law_65 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_11 witRefutes_5_65
theorem ld_nonimp_11_66 : NotImpliesLD Law_11 Law_66 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_11 witRefutes_25_66
theorem ld_nonimp_11_67 : NotImpliesLD Law_11 Law_67 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_11 witRefutes_5_67
theorem ld_nonimp_11_68 : NotImpliesLD Law_11 Law_68 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_11 witRefutes_25_68
theorem ld_nonimp_11_69 : NotImpliesLD Law_11 Law_69 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_11 witRefutes_5_69
theorem ld_nonimp_11_70 : NotImpliesLD Law_11 Law_70 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_11 witRefutes_25_70
theorem ld_nonimp_11_71 : NotImpliesLD Law_11 Law_71 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_11 witRefutes_5_71
theorem ld_nonimp_11_72 : NotImpliesLD Law_11 Law_72 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_11 witRefutes_25_72
theorem ld_nonimp_11_73 : NotImpliesLD Law_11 Law_73 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_11 witRefutes_5_73
theorem ld_nonimp_11_74 : NotImpliesLD Law_11 Law_74 := not_implies_of_model witOp_25 witIsLD_25 witHolds_25_11 witRefutes_25_74
theorem ld_imp_11_75 : ImpliesLD Law_11 Law_75 := direct_11_75
theorem ld_imp_11_76 : ImpliesLD Law_11 Law_76 := direct_11_76
theorem ld_imp_11_77 : ImpliesLD Law_11 Law_77 := direct_11_77
theorem ld_imp_11_78 : ImpliesLD Law_11 Law_78 := direct_11_78
theorem ld_imp_11_79 : ImpliesLD Law_11 Law_79 := direct_11_79
theorem ld_imp_11_80 : ImpliesLD Law_11 Law_80 := direct_11_80
theorem ld_nonimp_11_81 : NotImpliesLD Law_11 Law_81 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_11 witRefutes_0_81
theorem ld_nonimp_11_82 : NotImpliesLD Law_11 Law_82 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_11 witRefutes_0_82
theorem ld_nonimp_11_83 : NotImpliesLD Law_11 Law_83 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_11 witRefutes_0_83
theorem ld_nonimp_11_84 : NotImpliesLD Law_11 Law_84 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_11 witRefutes_0_84
theorem ld_nonimp_11_85 : NotImpliesLD Law_11 Law_85 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_11 witRefutes_5_85
theorem ld_nonimp_11_86 : NotImpliesLD Law_11 Law_86 := not_implies_of_model witOp_18 witIsLD_18 witHolds_18_11 witRefutes_18_86
theorem ld_nonimp_11_87 : NotImpliesLD Law_11 Law_87 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_11 witRefutes_5_87
theorem ld_nonimp_11_88 : NotImpliesLD Law_11 Law_88 := not_implies_of_model witOp_18 witIsLD_18 witHolds_18_11 witRefutes_18_88
theorem ld_nonimp_11_89 : NotImpliesLD Law_11 Law_89 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_11 witRefutes_0_89
theorem ld_nonimp_11_90 : NotImpliesLD Law_11 Law_90 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_11 witRefutes_4_90
theorem ld_nonimp_11_91 : NotImpliesLD Law_11 Law_91 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_11 witRefutes_5_91
theorem ld_nonimp_11_92 : NotImpliesLD Law_11 Law_92 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_11 witRefutes_0_92
theorem ld_nonimp_11_93 : NotImpliesLD Law_11 Law_93 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_11 witRefutes_0_93
theorem ld_nonimp_11_94 : NotImpliesLD Law_11 Law_94 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_11 witRefutes_4_94
theorem ld_nonimp_11_95 : NotImpliesLD Law_11 Law_95 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_11 witRefutes_4_95
theorem ld_nonimp_11_96 : NotImpliesLD Law_11 Law_96 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_11 witRefutes_0_96
theorem ld_nonimp_11_97 : NotImpliesLD Law_11 Law_97 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_11 witRefutes_0_97
theorem ld_nonimp_11_98 : NotImpliesLD Law_11 Law_98 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_11 witRefutes_0_98
theorem ld_nonimp_11_99 : NotImpliesLD Law_11 Law_99 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_11 witRefutes_5_99
theorem ld_nonimp_11_100 : NotImpliesLD Law_11 Law_100 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_11 witRefutes_5_100
theorem ld_nonimp_11_101 : NotImpliesLD Law_11 Law_101 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_11 witRefutes_0_101
theorem ld_nonimp_11_102 : NotImpliesLD Law_11 Law_102 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_11 witRefutes_0_102
theorem ld_nonimp_11_103 : NotImpliesLD Law_11 Law_103 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_11 witRefutes_4_103
theorem ld_nonimp_11_104 : NotImpliesLD Law_11 Law_104 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_11 witRefutes_4_104
theorem ld_imp_11_105 : ImpliesLD Law_11 Law_105 := direct_11_105
theorem ld_nonimp_11_106 : NotImpliesLD Law_11 Law_106 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_11 witRefutes_0_106
theorem ld_imp_11_107 : ImpliesLD Law_11 Law_107 := direct_11_107
theorem ld_nonimp_11_108 : NotImpliesLD Law_11 Law_108 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_11 witRefutes_4_108
theorem ld_nonimp_11_109 : NotImpliesLD Law_11 Law_109 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_11 witRefutes_5_109
theorem ld_nonimp_11_110 : NotImpliesLD Law_11 Law_110 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_11 witRefutes_5_110
theorem ld_imp_11_111 : ImpliesLD Law_11 Law_111 := direct_11_111
theorem ld_nonimp_11_112 : NotImpliesLD Law_11 Law_112 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_11 witRefutes_4_112
theorem ld_nonimp_11_113 : NotImpliesLD Law_11 Law_113 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_11 witRefutes_5_113
theorem ld_nonimp_11_114 : NotImpliesLD Law_11 Law_114 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_11 witRefutes_0_114
theorem ld_nonimp_11_115 : NotImpliesLD Law_11 Law_115 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_11 witRefutes_0_115
theorem ld_nonimp_11_116 : NotImpliesLD Law_11 Law_116 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_11 witRefutes_5_116
theorem ld_nonimp_11_117 : NotImpliesLD Law_11 Law_117 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_11 witRefutes_0_117
theorem ld_nonimp_11_118 : NotImpliesLD Law_11 Law_118 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_11 witRefutes_0_118
theorem ld_nonimp_11_119 : NotImpliesLD Law_11 Law_119 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_11 witRefutes_0_119
theorem ld_imp_11_120 : ImpliesLD Law_11 Law_120 := direct_11_120
theorem ld_imp_11_121 : ImpliesLD Law_11 Law_121 := direct_11_121
theorem ld_nonimp_11_122 : NotImpliesLD Law_11 Law_122 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_11 witRefutes_5_122
theorem ld_nonimp_11_123 : NotImpliesLD Law_11 Law_123 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_11 witRefutes_5_123
theorem ld_imp_11_124 : ImpliesLD Law_11 Law_124 := direct_11_124
theorem ld_nonimp_11_125 : NotImpliesLD Law_11 Law_125 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_11 witRefutes_5_125
theorem ld_nonimp_11_126 : NotImpliesLD Law_11 Law_126 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_11 witRefutes_5_126
theorem ld_nonimp_11_127 : NotImpliesLD Law_11 Law_127 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_11 witRefutes_5_127
theorem ld_nonimp_11_128 : NotImpliesLD Law_11 Law_128 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_11 witRefutes_5_128
theorem ld_nonimp_11_129 : NotImpliesLD Law_11 Law_129 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_11 witRefutes_4_129
theorem ld_imp_11_130 : ImpliesLD Law_11 Law_130 := direct_11_130
theorem ld_imp_11_131 : ImpliesLD Law_11 Law_131 := direct_11_131
theorem ld_imp_11_132 : ImpliesLD Law_11 Law_132 := direct_11_132
theorem ld_imp_11_133 : ImpliesLD Law_11 Law_133 := direct_11_133
theorem ld_nonimp_11_134 : NotImpliesLD Law_11 Law_134 := not_implies_of_model witOp_18 witIsLD_18 witHolds_18_11 witRefutes_18_134
theorem ld_imp_11_135 : ImpliesLD Law_11 Law_135 := direct_11_135
theorem ld_imp_11_136 : ImpliesLD Law_11 Law_136 := direct_11_136
theorem ld_nonimp_11_137 : NotImpliesLD Law_11 Law_137 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_11 witRefutes_0_137
theorem ld_nonimp_11_138 : NotImpliesLD Law_11 Law_138 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_11 witRefutes_0_138
theorem ld_nonimp_11_139 : NotImpliesLD Law_11 Law_139 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_11 witRefutes_0_139
theorem ld_nonimp_11_140 : NotImpliesLD Law_11 Law_140 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_11 witRefutes_5_140
theorem ld_nonimp_11_141 : NotImpliesLD Law_11 Law_141 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_11 witRefutes_5_141
theorem ld_nonimp_11_142 : NotImpliesLD Law_11 Law_142 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_11 witRefutes_5_142
theorem ld_nonimp_11_143 : NotImpliesLD Law_11 Law_143 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_11 witRefutes_0_143
theorem ld_imp_11_144 : ImpliesLD Law_11 Law_144 := direct_11_144
theorem ld_nonimp_11_145 : NotImpliesLD Law_11 Law_145 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_11 witRefutes_5_145
theorem ld_nonimp_11_146 : NotImpliesLD Law_11 Law_146 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_11 witRefutes_5_146
theorem ld_nonimp_11_147 : NotImpliesLD Law_11 Law_147 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_11 witRefutes_5_147
theorem ld_nonimp_11_148 : NotImpliesLD Law_11 Law_148 := not_implies_of_model witOp_18 witIsLD_18 witHolds_18_11 witRefutes_18_148
theorem ld_nonimp_11_149 : NotImpliesLD Law_11 Law_149 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_11 witRefutes_0_149
theorem ld_nonimp_11_150 : NotImpliesLD Law_11 Law_150 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_11 witRefutes_0_150
theorem ld_nonimp_11_151 : NotImpliesLD Law_11 Law_151 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_11 witRefutes_0_151
theorem ld_imp_11_152 : ImpliesLD Law_11 Law_152 := direct_11_152
theorem ld_nonimp_11_153 : NotImpliesLD Law_11 Law_153 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_11 witRefutes_4_153
theorem ld_nonimp_11_154 : NotImpliesLD Law_11 Law_154 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_11 witRefutes_0_154
theorem ld_imp_11_155 : ImpliesLD Law_11 Law_155 := direct_11_155
theorem ld_imp_11_156 : ImpliesLD Law_11 Law_156 := direct_11_156
theorem ld_imp_11_157 : ImpliesLD Law_11 Law_157 := direct_11_157

end SimplexLaver.LDAtlas
