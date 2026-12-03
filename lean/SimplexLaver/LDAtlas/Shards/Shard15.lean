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
# LD-ETP Pairwise Resolution Shard 15 (Source Laws `90 .. 95`)
-/

@[expose] public section
namespace SimplexLaver.LDAtlas

theorem ld_imp_90_0 : ImpliesLD Law_90 Law_0 := direct_90_0
theorem ld_nonimp_90_1 : NotImpliesLD Law_90 Law_1 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_90 witRefutes_0_1
theorem ld_nonimp_90_2 : NotImpliesLD Law_90 Law_2 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_90 witRefutes_0_2
theorem ld_nonimp_90_3 : NotImpliesLD Law_90 Law_3 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_90 witRefutes_0_3
theorem ld_imp_90_4 : ImpliesLD Law_90 Law_4 := direct_90_4
theorem ld_nonimp_90_5 : NotImpliesLD Law_90 Law_5 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_90 witRefutes_24_5
theorem ld_imp_90_6 : ImpliesLD Law_90 Law_6 := direct_90_6
theorem ld_nonimp_90_7 : NotImpliesLD Law_90 Law_7 := not_implies_of_model hall81Op hall81_isLD hall81_holds_90 hall81_refutes_7
theorem ld_nonimp_90_8 : NotImpliesLD Law_90 Law_8 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_90 witRefutes_0_8
theorem ld_nonimp_90_9 : NotImpliesLD Law_90 Law_9 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_90 witRefutes_0_9
theorem ld_nonimp_90_10 : NotImpliesLD Law_90 Law_10 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_90 witRefutes_1_10
theorem ld_nonimp_90_11 : NotImpliesLD Law_90 Law_11 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_90 witRefutes_1_11
theorem ld_nonimp_90_12 : NotImpliesLD Law_90 Law_12 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_90 witRefutes_1_12
theorem ld_nonimp_90_13 : NotImpliesLD Law_90 Law_13 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_90 witRefutes_1_13
theorem ld_nonimp_90_14 : NotImpliesLD Law_90 Law_14 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_90 witRefutes_1_14
theorem ld_nonimp_90_15 : NotImpliesLD Law_90 Law_15 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_90 witRefutes_0_15
theorem ld_nonimp_90_16 : NotImpliesLD Law_90 Law_16 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_90 witRefutes_0_16
theorem ld_nonimp_90_17 : NotImpliesLD Law_90 Law_17 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_90 witRefutes_0_17
theorem ld_nonimp_90_18 : NotImpliesLD Law_90 Law_18 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_90 witRefutes_24_18
theorem ld_nonimp_90_19 : NotImpliesLD Law_90 Law_19 := not_implies_of_model witOp_33 witIsLD_33 witHolds_33_90 witRefutes_33_19
theorem ld_nonimp_90_20 : NotImpliesLD Law_90 Law_20 := not_implies_of_model witOp_38 witIsLD_38 witHolds_38_90 witRefutes_38_20
theorem ld_nonimp_90_21 : NotImpliesLD Law_90 Law_21 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_90 witRefutes_24_21
theorem ld_nonimp_90_22 : NotImpliesLD Law_90 Law_22 := not_implies_of_model witOp_33 witIsLD_33 witHolds_33_90 witRefutes_33_22
theorem ld_nonimp_90_23 : NotImpliesLD Law_90 Law_23 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_90 witRefutes_24_23
theorem ld_nonimp_90_24 : NotImpliesLD Law_90 Law_24 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_90 witRefutes_0_24
theorem ld_nonimp_90_25 : NotImpliesLD Law_90 Law_25 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_90 witRefutes_24_25
theorem ld_nonimp_90_26 : NotImpliesLD Law_90 Law_26 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_90 witRefutes_24_26
theorem ld_nonimp_90_27 : NotImpliesLD Law_90 Law_27 := not_implies_of_model witOp_33 witIsLD_33 witHolds_33_90 witRefutes_33_27
theorem ld_nonimp_90_28 : NotImpliesLD Law_90 Law_28 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_90 witRefutes_24_28
theorem ld_nonimp_90_29 : NotImpliesLD Law_90 Law_29 := not_implies_of_model witOp_38 witIsLD_38 witHolds_38_90 witRefutes_38_29
theorem ld_nonimp_90_30 : NotImpliesLD Law_90 Law_30 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_90 witRefutes_24_30
theorem ld_nonimp_90_31 : NotImpliesLD Law_90 Law_31 := not_implies_of_model witOp_38 witIsLD_38 witHolds_38_90 witRefutes_38_31
theorem ld_nonimp_90_32 : NotImpliesLD Law_90 Law_32 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_90 witRefutes_24_32
theorem ld_nonimp_90_33 : NotImpliesLD Law_90 Law_33 := not_implies_of_model witOp_33 witIsLD_33 witHolds_33_90 witRefutes_33_33
theorem ld_nonimp_90_34 : NotImpliesLD Law_90 Law_34 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_90 witRefutes_24_34
theorem ld_nonimp_90_35 : NotImpliesLD Law_90 Law_35 := not_implies_of_model witOp_38 witIsLD_38 witHolds_38_90 witRefutes_38_35
theorem ld_nonimp_90_36 : NotImpliesLD Law_90 Law_36 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_90 witRefutes_24_36
theorem ld_nonimp_90_37 : NotImpliesLD Law_90 Law_37 := not_implies_of_model witOp_33 witIsLD_33 witHolds_33_90 witRefutes_33_37
theorem ld_nonimp_90_38 : NotImpliesLD Law_90 Law_38 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_90 witRefutes_24_38
theorem ld_nonimp_90_39 : NotImpliesLD Law_90 Law_39 := not_implies_of_model witOp_38 witIsLD_38 witHolds_38_90 witRefutes_38_39
theorem ld_nonimp_90_40 : NotImpliesLD Law_90 Law_40 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_90 witRefutes_24_40
theorem ld_nonimp_90_41 : NotImpliesLD Law_90 Law_41 := not_implies_of_model witOp_33 witIsLD_33 witHolds_33_90 witRefutes_33_41
theorem ld_nonimp_90_42 : NotImpliesLD Law_90 Law_42 := not_implies_of_model witOp_38 witIsLD_38 witHolds_38_90 witRefutes_38_42
theorem ld_nonimp_90_43 : NotImpliesLD Law_90 Law_43 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_90 witRefutes_24_43
theorem ld_nonimp_90_44 : NotImpliesLD Law_90 Law_44 := not_implies_of_model witOp_33 witIsLD_33 witHolds_33_90 witRefutes_33_44
theorem ld_nonimp_90_45 : NotImpliesLD Law_90 Law_45 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_90 witRefutes_24_45
theorem ld_nonimp_90_46 : NotImpliesLD Law_90 Law_46 := not_implies_of_model witOp_38 witIsLD_38 witHolds_38_90 witRefutes_38_46
theorem ld_nonimp_90_47 : NotImpliesLD Law_90 Law_47 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_90 witRefutes_24_47
theorem ld_nonimp_90_48 : NotImpliesLD Law_90 Law_48 := not_implies_of_model witOp_33 witIsLD_33 witHolds_33_90 witRefutes_33_48
theorem ld_nonimp_90_49 : NotImpliesLD Law_90 Law_49 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_90 witRefutes_24_49
theorem ld_nonimp_90_50 : NotImpliesLD Law_90 Law_50 := not_implies_of_model witOp_33 witIsLD_33 witHolds_33_90 witRefutes_33_50
theorem ld_nonimp_90_51 : NotImpliesLD Law_90 Law_51 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_90 witRefutes_24_51
theorem ld_nonimp_90_52 : NotImpliesLD Law_90 Law_52 := not_implies_of_model witOp_38 witIsLD_38 witHolds_38_90 witRefutes_38_52
theorem ld_nonimp_90_53 : NotImpliesLD Law_90 Law_53 := not_implies_of_model witOp_33 witIsLD_33 witHolds_33_90 witRefutes_33_53
theorem ld_nonimp_90_54 : NotImpliesLD Law_90 Law_54 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_90 witRefutes_0_54
theorem ld_nonimp_90_55 : NotImpliesLD Law_90 Law_55 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_90 witRefutes_0_55
theorem ld_nonimp_90_56 : NotImpliesLD Law_90 Law_56 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_90 witRefutes_0_56
theorem ld_nonimp_90_57 : NotImpliesLD Law_90 Law_57 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_90 witRefutes_0_57
theorem ld_imp_90_58 : ImpliesLD Law_90 Law_58 := fun α op hld h => (direct_91_58 α op hld (direct_103_91 α op hld (direct_90_103 α op hld h)))
theorem ld_imp_90_59 : ImpliesLD Law_90 Law_59 := fun α op hld h => (direct_58_59 α op hld (direct_91_58 α op hld (direct_103_91 α op hld (direct_90_103 α op hld h))))
theorem ld_imp_90_60 : ImpliesLD Law_90 Law_60 := fun α op hld h => (direct_58_60 α op hld (direct_91_58 α op hld (direct_103_91 α op hld (direct_90_103 α op hld h))))
theorem ld_imp_90_61 : ImpliesLD Law_90 Law_61 := fun α op hld h => (direct_59_61 α op hld (direct_58_59 α op hld (direct_91_58 α op hld (direct_103_91 α op hld (direct_90_103 α op hld h)))))
theorem ld_imp_90_62 : ImpliesLD Law_90 Law_62 := fun α op hld h => (direct_58_62 α op hld (direct_91_58 α op hld (direct_103_91 α op hld (direct_90_103 α op hld h))))
theorem ld_imp_90_63 : ImpliesLD Law_90 Law_63 := fun α op hld h => (direct_4_63 α op hld (direct_90_4 α op hld h))
theorem ld_imp_90_64 : ImpliesLD Law_90 Law_64 := fun α op hld h => (direct_4_64 α op hld (direct_90_4 α op hld h))
theorem ld_imp_90_65 : ImpliesLD Law_90 Law_65 := fun α op hld h => (direct_4_65 α op hld (direct_90_4 α op hld h))
theorem ld_imp_90_66 : ImpliesLD Law_90 Law_66 := fun α op hld h => (direct_4_66 α op hld (direct_90_4 α op hld h))
theorem ld_imp_90_67 : ImpliesLD Law_90 Law_67 := fun α op hld h => (direct_4_67 α op hld (direct_90_4 α op hld h))
theorem ld_imp_90_68 : ImpliesLD Law_90 Law_68 := fun α op hld h => (direct_4_68 α op hld (direct_90_4 α op hld h))
theorem ld_imp_90_69 : ImpliesLD Law_90 Law_69 := fun α op hld h => (direct_4_69 α op hld (direct_90_4 α op hld h))
theorem ld_imp_90_70 : ImpliesLD Law_90 Law_70 := fun α op hld h => (direct_4_70 α op hld (direct_90_4 α op hld h))
theorem ld_imp_90_71 : ImpliesLD Law_90 Law_71 := fun α op hld h => (direct_4_71 α op hld (direct_90_4 α op hld h))
theorem ld_imp_90_72 : ImpliesLD Law_90 Law_72 := fun α op hld h => (direct_4_72 α op hld (direct_90_4 α op hld h))
theorem ld_imp_90_73 : ImpliesLD Law_90 Law_73 := fun α op hld h => (direct_4_73 α op hld (direct_90_4 α op hld h))
theorem ld_imp_90_74 : ImpliesLD Law_90 Law_74 := fun α op hld h => (direct_4_74 α op hld (direct_90_4 α op hld h))
theorem ld_nonimp_90_75 : NotImpliesLD Law_90 Law_75 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_90 witRefutes_24_75
theorem ld_nonimp_90_76 : NotImpliesLD Law_90 Law_76 := not_implies_of_model witOp_33 witIsLD_33 witHolds_33_90 witRefutes_33_76
theorem ld_nonimp_90_77 : NotImpliesLD Law_90 Law_77 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_90 witRefutes_24_77
theorem ld_nonimp_90_78 : NotImpliesLD Law_90 Law_78 := not_implies_of_model witOp_38 witIsLD_38 witHolds_38_90 witRefutes_38_78
theorem ld_nonimp_90_79 : NotImpliesLD Law_90 Law_79 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_90 witRefutes_24_79
theorem ld_nonimp_90_80 : NotImpliesLD Law_90 Law_80 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_90 witRefutes_24_80
theorem ld_nonimp_90_81 : NotImpliesLD Law_90 Law_81 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_90 witRefutes_0_81
theorem ld_nonimp_90_82 : NotImpliesLD Law_90 Law_82 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_90 witRefutes_0_82
theorem ld_nonimp_90_83 : NotImpliesLD Law_90 Law_83 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_90 witRefutes_0_83
theorem ld_nonimp_90_84 : NotImpliesLD Law_90 Law_84 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_90 witRefutes_0_84
theorem ld_nonimp_90_85 : NotImpliesLD Law_90 Law_85 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_90 witRefutes_24_85
theorem ld_nonimp_90_86 : NotImpliesLD Law_90 Law_86 := not_implies_of_model witOp_33 witIsLD_33 witHolds_33_90 witRefutes_33_86
theorem ld_nonimp_90_87 : NotImpliesLD Law_90 Law_87 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_90 witRefutes_24_87
theorem ld_nonimp_90_88 : NotImpliesLD Law_90 Law_88 := not_implies_of_model witOp_38 witIsLD_38 witHolds_38_90 witRefutes_38_88
theorem ld_nonimp_90_89 : NotImpliesLD Law_90 Law_89 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_90 witRefutes_0_89
theorem ld_imp_90_91 : ImpliesLD Law_90 Law_91 := fun α op hld h => (direct_103_91 α op hld (direct_90_103 α op hld h))
theorem ld_nonimp_90_92 : NotImpliesLD Law_90 Law_92 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_90 witRefutes_0_92
theorem ld_nonimp_90_93 : NotImpliesLD Law_90 Law_93 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_90 witRefutes_0_93
theorem ld_imp_90_94 : ImpliesLD Law_90 Law_94 := direct_90_94
theorem ld_imp_90_95 : ImpliesLD Law_90 Law_95 := direct_90_95
theorem ld_nonimp_90_96 : NotImpliesLD Law_90 Law_96 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_90 witRefutes_0_96
theorem ld_nonimp_90_97 : NotImpliesLD Law_90 Law_97 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_90 witRefutes_0_97
theorem ld_nonimp_90_98 : NotImpliesLD Law_90 Law_98 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_90 witRefutes_0_98
theorem ld_imp_90_99 : ImpliesLD Law_90 Law_99 := fun α op hld h => (direct_58_99 α op hld (direct_91_58 α op hld (direct_103_91 α op hld (direct_90_103 α op hld h))))
theorem ld_imp_90_100 : ImpliesLD Law_90 Law_100 := fun α op hld h => (direct_91_100 α op hld (direct_103_91 α op hld (direct_90_103 α op hld h)))
theorem ld_nonimp_90_101 : NotImpliesLD Law_90 Law_101 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_90 witRefutes_0_101
theorem ld_nonimp_90_102 : NotImpliesLD Law_90 Law_102 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_90 witRefutes_0_102
theorem ld_imp_90_103 : ImpliesLD Law_90 Law_103 := direct_90_103
theorem ld_nonimp_90_104 : NotImpliesLD Law_90 Law_104 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_90 witRefutes_1_104
theorem ld_nonimp_90_105 : NotImpliesLD Law_90 Law_105 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_90 witRefutes_1_105
theorem ld_nonimp_90_106 : NotImpliesLD Law_90 Law_106 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_90 witRefutes_0_106
theorem ld_nonimp_90_107 : NotImpliesLD Law_90 Law_107 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_90 witRefutes_1_107
theorem ld_nonimp_90_108 : NotImpliesLD Law_90 Law_108 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_90 witRefutes_1_108
theorem ld_nonimp_90_109 : NotImpliesLD Law_90 Law_109 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_90 witRefutes_1_109
theorem ld_nonimp_90_110 : NotImpliesLD Law_90 Law_110 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_90 witRefutes_24_110
theorem ld_imp_90_111 : ImpliesLD Law_90 Law_111 := fun α op hld h => (direct_6_111 α op hld (direct_90_6 α op hld h))
theorem ld_nonimp_90_112 : NotImpliesLD Law_90 Law_112 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_90 witRefutes_24_112
theorem ld_nonimp_90_113 : NotImpliesLD Law_90 Law_113 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_90 witRefutes_24_113
theorem ld_nonimp_90_114 : NotImpliesLD Law_90 Law_114 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_90 witRefutes_0_114
theorem ld_nonimp_90_115 : NotImpliesLD Law_90 Law_115 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_90 witRefutes_0_115
theorem ld_nonimp_90_116 : NotImpliesLD Law_90 Law_116 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_90 witRefutes_1_116
theorem ld_nonimp_90_117 : NotImpliesLD Law_90 Law_117 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_90 witRefutes_0_117
theorem ld_nonimp_90_118 : NotImpliesLD Law_90 Law_118 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_90 witRefutes_0_118
theorem ld_nonimp_90_119 : NotImpliesLD Law_90 Law_119 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_90 witRefutes_0_119
theorem ld_nonimp_90_120 : NotImpliesLD Law_90 Law_120 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_90 witRefutes_1_120
theorem ld_nonimp_90_121 : NotImpliesLD Law_90 Law_121 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_90 witRefutes_1_121
theorem ld_nonimp_90_122 : NotImpliesLD Law_90 Law_122 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_90 witRefutes_1_122
theorem ld_nonimp_90_123 : NotImpliesLD Law_90 Law_123 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_90 witRefutes_1_123
theorem ld_nonimp_90_124 : NotImpliesLD Law_90 Law_124 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_90 witRefutes_1_124
theorem ld_nonimp_90_125 : NotImpliesLD Law_90 Law_125 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_90 witRefutes_1_125
theorem ld_nonimp_90_126 : NotImpliesLD Law_90 Law_126 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_90 witRefutes_1_126
theorem ld_nonimp_90_127 : NotImpliesLD Law_90 Law_127 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_90 witRefutes_1_127
theorem ld_nonimp_90_128 : NotImpliesLD Law_90 Law_128 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_90 witRefutes_1_128
theorem ld_nonimp_90_129 : NotImpliesLD Law_90 Law_129 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_90 witRefutes_1_129
theorem ld_nonimp_90_130 : NotImpliesLD Law_90 Law_130 := not_implies_of_model hall81Op hall81_isLD hall81_holds_90 hall81_refutes_130
theorem ld_imp_90_131 : ImpliesLD Law_90 Law_131 := fun α op hld h => (direct_6_131 α op hld (direct_90_6 α op hld h))
theorem ld_nonimp_90_132 : NotImpliesLD Law_90 Law_132 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_90 witRefutes_1_132
theorem ld_nonimp_90_133 : NotImpliesLD Law_90 Law_133 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_90 witRefutes_1_133
theorem ld_nonimp_90_134 : NotImpliesLD Law_90 Law_134 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_90 witRefutes_1_134
theorem ld_nonimp_90_135 : NotImpliesLD Law_90 Law_135 := not_implies_of_model witOp_33 witIsLD_33 witHolds_33_90 witRefutes_33_135
theorem ld_nonimp_90_136 : NotImpliesLD Law_90 Law_136 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_90 witRefutes_1_136
theorem ld_nonimp_90_137 : NotImpliesLD Law_90 Law_137 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_90 witRefutes_0_137
theorem ld_nonimp_90_138 : NotImpliesLD Law_90 Law_138 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_90 witRefutes_0_138
theorem ld_nonimp_90_139 : NotImpliesLD Law_90 Law_139 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_90 witRefutes_0_139
theorem ld_nonimp_90_140 : NotImpliesLD Law_90 Law_140 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_90 witRefutes_1_140
theorem ld_nonimp_90_141 : NotImpliesLD Law_90 Law_141 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_90 witRefutes_1_141
theorem ld_nonimp_90_142 : NotImpliesLD Law_90 Law_142 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_90 witRefutes_1_142
theorem ld_nonimp_90_143 : NotImpliesLD Law_90 Law_143 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_90 witRefutes_0_143
theorem ld_nonimp_90_144 : NotImpliesLD Law_90 Law_144 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_90 witRefutes_24_144
theorem ld_imp_90_145 : ImpliesLD Law_90 Law_145 := fun α op hld h => (direct_6_145 α op hld (direct_90_6 α op hld h))
theorem ld_imp_90_146 : ImpliesLD Law_90 Law_146 := fun α op hld h => (direct_6_146 α op hld (direct_90_6 α op hld h))
theorem ld_nonimp_90_147 : NotImpliesLD Law_90 Law_147 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_90 witRefutes_1_147
theorem ld_nonimp_90_148 : NotImpliesLD Law_90 Law_148 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_90 witRefutes_1_148
theorem ld_nonimp_90_149 : NotImpliesLD Law_90 Law_149 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_90 witRefutes_0_149
theorem ld_nonimp_90_150 : NotImpliesLD Law_90 Law_150 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_90 witRefutes_0_150
theorem ld_nonimp_90_151 : NotImpliesLD Law_90 Law_151 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_90 witRefutes_0_151
theorem ld_imp_90_152 : ImpliesLD Law_90 Law_152 := fun α op hld h => (direct_0_152 α op hld (direct_90_0 α op hld h))
theorem ld_nonimp_90_153 : NotImpliesLD Law_90 Law_153 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_90 witRefutes_24_153
theorem ld_nonimp_90_154 : NotImpliesLD Law_90 Law_154 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_90 witRefutes_0_154
theorem ld_nonimp_90_155 : NotImpliesLD Law_90 Law_155 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_90 witRefutes_1_155
theorem ld_nonimp_90_156 : NotImpliesLD Law_90 Law_156 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_90 witRefutes_1_156
theorem ld_nonimp_90_157 : NotImpliesLD Law_90 Law_157 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_90 witRefutes_1_157
theorem ld_imp_91_0 : ImpliesLD Law_91 Law_0 := direct_91_0
theorem ld_nonimp_91_1 : NotImpliesLD Law_91 Law_1 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_91 witRefutes_0_1
theorem ld_nonimp_91_2 : NotImpliesLD Law_91 Law_2 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_91 witRefutes_0_2
theorem ld_nonimp_91_3 : NotImpliesLD Law_91 Law_3 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_91 witRefutes_0_3
theorem ld_nonimp_91_4 : NotImpliesLD Law_91 Law_4 := not_implies_of_model witOp_11 witIsLD_11 witHolds_11_91 witRefutes_11_4
theorem ld_nonimp_91_5 : NotImpliesLD Law_91 Law_5 := not_implies_of_model witOp_12 witIsLD_12 witHolds_12_91 witRefutes_12_5
theorem ld_nonimp_91_6 : NotImpliesLD Law_91 Law_6 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_91 witRefutes_2_6
theorem ld_nonimp_91_7 : NotImpliesLD Law_91 Law_7 := not_implies_of_model witOp_11 witIsLD_11 witHolds_11_91 witRefutes_11_7
theorem ld_nonimp_91_8 : NotImpliesLD Law_91 Law_8 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_91 witRefutes_0_8
theorem ld_nonimp_91_9 : NotImpliesLD Law_91 Law_9 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_91 witRefutes_0_9
theorem ld_nonimp_91_10 : NotImpliesLD Law_91 Law_10 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_91 witRefutes_1_10
theorem ld_nonimp_91_11 : NotImpliesLD Law_91 Law_11 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_91 witRefutes_1_11
theorem ld_nonimp_91_12 : NotImpliesLD Law_91 Law_12 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_91 witRefutes_1_12
theorem ld_nonimp_91_13 : NotImpliesLD Law_91 Law_13 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_91 witRefutes_1_13
theorem ld_nonimp_91_14 : NotImpliesLD Law_91 Law_14 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_91 witRefutes_1_14
theorem ld_nonimp_91_15 : NotImpliesLD Law_91 Law_15 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_91 witRefutes_0_15
theorem ld_nonimp_91_16 : NotImpliesLD Law_91 Law_16 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_91 witRefutes_0_16
theorem ld_nonimp_91_17 : NotImpliesLD Law_91 Law_17 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_91 witRefutes_0_17
theorem ld_nonimp_91_18 : NotImpliesLD Law_91 Law_18 := not_implies_of_model witOp_12 witIsLD_12 witHolds_12_91 witRefutes_12_18
theorem ld_nonimp_91_19 : NotImpliesLD Law_91 Law_19 := not_implies_of_model witOp_12 witIsLD_12 witHolds_12_91 witRefutes_12_19
theorem ld_nonimp_91_20 : NotImpliesLD Law_91 Law_20 := not_implies_of_model witOp_12 witIsLD_12 witHolds_12_91 witRefutes_12_20
theorem ld_nonimp_91_21 : NotImpliesLD Law_91 Law_21 := not_implies_of_model witOp_13 witIsLD_13 witHolds_13_91 witRefutes_13_21
theorem ld_nonimp_91_22 : NotImpliesLD Law_91 Law_22 := not_implies_of_model witOp_26 witIsLD_26 witHolds_26_91 witRefutes_26_22
theorem ld_nonimp_91_23 : NotImpliesLD Law_91 Law_23 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_91 witRefutes_2_23
theorem ld_nonimp_91_24 : NotImpliesLD Law_91 Law_24 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_91 witRefutes_0_24
theorem ld_nonimp_91_25 : NotImpliesLD Law_91 Law_25 := not_implies_of_model witOp_12 witIsLD_12 witHolds_12_91 witRefutes_12_25
theorem ld_nonimp_91_26 : NotImpliesLD Law_91 Law_26 := not_implies_of_model witOp_12 witIsLD_12 witHolds_12_91 witRefutes_12_26
theorem ld_nonimp_91_27 : NotImpliesLD Law_91 Law_27 := not_implies_of_model witOp_12 witIsLD_12 witHolds_12_91 witRefutes_12_27
theorem ld_nonimp_91_28 : NotImpliesLD Law_91 Law_28 := not_implies_of_model witOp_12 witIsLD_12 witHolds_12_91 witRefutes_12_28
theorem ld_nonimp_91_29 : NotImpliesLD Law_91 Law_29 := not_implies_of_model witOp_12 witIsLD_12 witHolds_12_91 witRefutes_12_29
theorem ld_nonimp_91_30 : NotImpliesLD Law_91 Law_30 := not_implies_of_model witOp_13 witIsLD_13 witHolds_13_91 witRefutes_13_30
theorem ld_nonimp_91_31 : NotImpliesLD Law_91 Law_31 := not_implies_of_model witOp_26 witIsLD_26 witHolds_26_91 witRefutes_26_31
theorem ld_nonimp_91_32 : NotImpliesLD Law_91 Law_32 := not_implies_of_model witOp_13 witIsLD_13 witHolds_13_91 witRefutes_13_32
theorem ld_nonimp_91_33 : NotImpliesLD Law_91 Law_33 := not_implies_of_model witOp_32 witIsLD_32 witHolds_32_91 witRefutes_32_33
theorem ld_nonimp_91_34 : NotImpliesLD Law_91 Law_34 := not_implies_of_model witOp_13 witIsLD_13 witHolds_13_91 witRefutes_13_34
theorem ld_nonimp_91_35 : NotImpliesLD Law_91 Law_35 := not_implies_of_model witOp_26 witIsLD_26 witHolds_26_91 witRefutes_26_35
theorem ld_nonimp_91_36 : NotImpliesLD Law_91 Law_36 := not_implies_of_model witOp_13 witIsLD_13 witHolds_13_91 witRefutes_13_36
theorem ld_nonimp_91_37 : NotImpliesLD Law_91 Law_37 := not_implies_of_model witOp_26 witIsLD_26 witHolds_26_91 witRefutes_26_37
theorem ld_nonimp_91_38 : NotImpliesLD Law_91 Law_38 := not_implies_of_model witOp_13 witIsLD_13 witHolds_13_91 witRefutes_13_38
theorem ld_nonimp_91_39 : NotImpliesLD Law_91 Law_39 := not_implies_of_model witOp_26 witIsLD_26 witHolds_26_91 witRefutes_26_39
theorem ld_nonimp_91_40 : NotImpliesLD Law_91 Law_40 := not_implies_of_model witOp_13 witIsLD_13 witHolds_13_91 witRefutes_13_40
theorem ld_nonimp_91_41 : NotImpliesLD Law_91 Law_41 := not_implies_of_model witOp_32 witIsLD_32 witHolds_32_91 witRefutes_32_41
theorem ld_nonimp_91_42 : NotImpliesLD Law_91 Law_42 := not_implies_of_model witOp_26 witIsLD_26 witHolds_26_91 witRefutes_26_42
theorem ld_nonimp_91_43 : NotImpliesLD Law_91 Law_43 := not_implies_of_model witOp_13 witIsLD_13 witHolds_13_91 witRefutes_13_43
theorem ld_nonimp_91_44 : NotImpliesLD Law_91 Law_44 := not_implies_of_model witOp_26 witIsLD_26 witHolds_26_91 witRefutes_26_44
theorem ld_nonimp_91_45 : NotImpliesLD Law_91 Law_45 := not_implies_of_model witOp_13 witIsLD_13 witHolds_13_91 witRefutes_13_45
theorem ld_nonimp_91_46 : NotImpliesLD Law_91 Law_46 := not_implies_of_model witOp_26 witIsLD_26 witHolds_26_91 witRefutes_26_46
theorem ld_nonimp_91_47 : NotImpliesLD Law_91 Law_47 := not_implies_of_model witOp_13 witIsLD_13 witHolds_13_91 witRefutes_13_47
theorem ld_nonimp_91_48 : NotImpliesLD Law_91 Law_48 := not_implies_of_model witOp_32 witIsLD_32 witHolds_32_91 witRefutes_32_48
theorem ld_nonimp_91_49 : NotImpliesLD Law_91 Law_49 := not_implies_of_model witOp_13 witIsLD_13 witHolds_13_91 witRefutes_13_49
theorem ld_nonimp_91_50 : NotImpliesLD Law_91 Law_50 := not_implies_of_model witOp_26 witIsLD_26 witHolds_26_91 witRefutes_26_50
theorem ld_nonimp_91_51 : NotImpliesLD Law_91 Law_51 := not_implies_of_model witOp_13 witIsLD_13 witHolds_13_91 witRefutes_13_51
theorem ld_nonimp_91_52 : NotImpliesLD Law_91 Law_52 := not_implies_of_model witOp_26 witIsLD_26 witHolds_26_91 witRefutes_26_52
theorem ld_nonimp_91_53 : NotImpliesLD Law_91 Law_53 := not_implies_of_model witOp_32 witIsLD_32 witHolds_32_91 witRefutes_32_53
theorem ld_nonimp_91_54 : NotImpliesLD Law_91 Law_54 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_91 witRefutes_0_54
theorem ld_nonimp_91_55 : NotImpliesLD Law_91 Law_55 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_91 witRefutes_0_55
theorem ld_nonimp_91_56 : NotImpliesLD Law_91 Law_56 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_91 witRefutes_0_56
theorem ld_nonimp_91_57 : NotImpliesLD Law_91 Law_57 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_91 witRefutes_0_57
theorem ld_imp_91_58 : ImpliesLD Law_91 Law_58 := direct_91_58
theorem ld_imp_91_59 : ImpliesLD Law_91 Law_59 := fun α op hld h => (direct_58_59 α op hld (direct_91_58 α op hld h))
theorem ld_imp_91_60 : ImpliesLD Law_91 Law_60 := fun α op hld h => (direct_58_60 α op hld (direct_91_58 α op hld h))
theorem ld_imp_91_61 : ImpliesLD Law_91 Law_61 := fun α op hld h => (direct_59_61 α op hld (direct_58_59 α op hld (direct_91_58 α op hld h)))
theorem ld_imp_91_62 : ImpliesLD Law_91 Law_62 := fun α op hld h => (direct_58_62 α op hld (direct_91_58 α op hld h))
theorem ld_imp_91_63 : ImpliesLD Law_91 Law_63 := fun α op hld h => (direct_58_63 α op hld (direct_91_58 α op hld h))
theorem ld_imp_91_64 : ImpliesLD Law_91 Law_64 := fun α op hld h => (direct_59_64 α op hld (direct_58_59 α op hld (direct_91_58 α op hld h)))
theorem ld_imp_91_65 : ImpliesLD Law_91 Law_65 := fun α op hld h => (direct_60_65 α op hld (direct_58_60 α op hld (direct_91_58 α op hld h)))
theorem ld_imp_91_66 : ImpliesLD Law_91 Law_66 := fun α op hld h => (direct_61_66 α op hld (direct_59_61 α op hld (direct_58_59 α op hld (direct_91_58 α op hld h))))
theorem ld_imp_91_67 : ImpliesLD Law_91 Law_67 := fun α op hld h => (direct_63_67 α op hld (direct_58_63 α op hld (direct_91_58 α op hld h)))
theorem ld_imp_91_68 : ImpliesLD Law_91 Law_68 := fun α op hld h => (direct_64_68 α op hld (direct_59_64 α op hld (direct_58_59 α op hld (direct_91_58 α op hld h))))
theorem ld_imp_91_69 : ImpliesLD Law_91 Law_69 := fun α op hld h => (direct_65_69 α op hld (direct_60_65 α op hld (direct_58_60 α op hld (direct_91_58 α op hld h))))
theorem ld_imp_91_70 : ImpliesLD Law_91 Law_70 := fun α op hld h => (direct_66_70 α op hld (direct_61_66 α op hld (direct_59_61 α op hld (direct_58_59 α op hld (direct_91_58 α op hld h)))))
theorem ld_imp_91_71 : ImpliesLD Law_91 Law_71 := fun α op hld h => (direct_67_71 α op hld (direct_63_67 α op hld (direct_58_63 α op hld (direct_91_58 α op hld h))))
theorem ld_imp_91_72 : ImpliesLD Law_91 Law_72 := fun α op hld h => (direct_68_72 α op hld (direct_64_68 α op hld (direct_59_64 α op hld (direct_58_59 α op hld (direct_91_58 α op hld h)))))
theorem ld_imp_91_73 : ImpliesLD Law_91 Law_73 := fun α op hld h => (direct_69_73 α op hld (direct_65_69 α op hld (direct_60_65 α op hld (direct_58_60 α op hld (direct_91_58 α op hld h)))))
theorem ld_imp_91_74 : ImpliesLD Law_91 Law_74 := fun α op hld h => (direct_70_74 α op hld (direct_66_70 α op hld (direct_61_66 α op hld (direct_59_61 α op hld (direct_58_59 α op hld (direct_91_58 α op hld h))))))
theorem ld_nonimp_91_75 : NotImpliesLD Law_91 Law_75 := not_implies_of_model witOp_14 witIsLD_14 witHolds_14_91 witRefutes_14_75
theorem ld_nonimp_91_76 : NotImpliesLD Law_91 Law_76 := not_implies_of_model witOp_21 witIsLD_21 witHolds_21_91 witRefutes_21_76
theorem ld_nonimp_91_77 : NotImpliesLD Law_91 Law_77 := not_implies_of_model witOp_14 witIsLD_14 witHolds_14_91 witRefutes_14_77
theorem ld_nonimp_91_78 : NotImpliesLD Law_91 Law_78 := not_implies_of_model witOp_21 witIsLD_21 witHolds_21_91 witRefutes_21_78
theorem ld_nonimp_91_79 : NotImpliesLD Law_91 Law_79 := not_implies_of_model witOp_14 witIsLD_14 witHolds_14_91 witRefutes_14_79
theorem ld_nonimp_91_80 : NotImpliesLD Law_91 Law_80 := not_implies_of_model witOp_14 witIsLD_14 witHolds_14_91 witRefutes_14_80
theorem ld_nonimp_91_81 : NotImpliesLD Law_91 Law_81 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_91 witRefutes_0_81
theorem ld_nonimp_91_82 : NotImpliesLD Law_91 Law_82 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_91 witRefutes_0_82
theorem ld_nonimp_91_83 : NotImpliesLD Law_91 Law_83 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_91 witRefutes_0_83
theorem ld_nonimp_91_84 : NotImpliesLD Law_91 Law_84 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_91 witRefutes_0_84
theorem ld_nonimp_91_85 : NotImpliesLD Law_91 Law_85 := not_implies_of_model witOp_12 witIsLD_12 witHolds_12_91 witRefutes_12_85
theorem ld_nonimp_91_86 : NotImpliesLD Law_91 Law_86 := not_implies_of_model witOp_12 witIsLD_12 witHolds_12_91 witRefutes_12_86
theorem ld_nonimp_91_87 : NotImpliesLD Law_91 Law_87 := not_implies_of_model witOp_12 witIsLD_12 witHolds_12_91 witRefutes_12_87
theorem ld_nonimp_91_88 : NotImpliesLD Law_91 Law_88 := not_implies_of_model witOp_12 witIsLD_12 witHolds_12_91 witRefutes_12_88
theorem ld_nonimp_91_89 : NotImpliesLD Law_91 Law_89 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_91 witRefutes_0_89
theorem ld_nonimp_91_90 : NotImpliesLD Law_91 Law_90 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_91 witRefutes_2_90
theorem ld_nonimp_91_92 : NotImpliesLD Law_91 Law_92 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_91 witRefutes_0_92
theorem ld_nonimp_91_93 : NotImpliesLD Law_91 Law_93 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_91 witRefutes_0_93
theorem ld_nonimp_91_94 : NotImpliesLD Law_91 Law_94 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_91 witRefutes_2_94
theorem ld_nonimp_91_95 : NotImpliesLD Law_91 Law_95 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_91 witRefutes_2_95
theorem ld_nonimp_91_96 : NotImpliesLD Law_91 Law_96 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_91 witRefutes_0_96
theorem ld_nonimp_91_97 : NotImpliesLD Law_91 Law_97 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_91 witRefutes_0_97
theorem ld_nonimp_91_98 : NotImpliesLD Law_91 Law_98 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_91 witRefutes_0_98
theorem ld_imp_91_99 : ImpliesLD Law_91 Law_99 := fun α op hld h => (direct_58_99 α op hld (direct_91_58 α op hld h))
theorem ld_imp_91_100 : ImpliesLD Law_91 Law_100 := direct_91_100
theorem ld_nonimp_91_101 : NotImpliesLD Law_91 Law_101 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_91 witRefutes_0_101
theorem ld_nonimp_91_102 : NotImpliesLD Law_91 Law_102 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_91 witRefutes_0_102
theorem ld_nonimp_91_103 : NotImpliesLD Law_91 Law_103 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_91 witRefutes_4_103
theorem ld_nonimp_91_104 : NotImpliesLD Law_91 Law_104 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_91 witRefutes_1_104
theorem ld_nonimp_91_105 : NotImpliesLD Law_91 Law_105 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_91 witRefutes_1_105
theorem ld_nonimp_91_106 : NotImpliesLD Law_91 Law_106 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_91 witRefutes_0_106
theorem ld_nonimp_91_107 : NotImpliesLD Law_91 Law_107 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_91 witRefutes_1_107
theorem ld_nonimp_91_108 : NotImpliesLD Law_91 Law_108 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_91 witRefutes_1_108
theorem ld_nonimp_91_109 : NotImpliesLD Law_91 Law_109 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_91 witRefutes_1_109
theorem ld_nonimp_91_110 : NotImpliesLD Law_91 Law_110 := not_implies_of_model witOp_12 witIsLD_12 witHolds_12_91 witRefutes_12_110
theorem ld_nonimp_91_111 : NotImpliesLD Law_91 Law_111 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_91 witRefutes_2_111
theorem ld_nonimp_91_112 : NotImpliesLD Law_91 Law_112 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_91 witRefutes_4_112
theorem ld_nonimp_91_113 : NotImpliesLD Law_91 Law_113 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_91 witRefutes_2_113
theorem ld_nonimp_91_114 : NotImpliesLD Law_91 Law_114 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_91 witRefutes_0_114
theorem ld_nonimp_91_115 : NotImpliesLD Law_91 Law_115 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_91 witRefutes_0_115
theorem ld_nonimp_91_116 : NotImpliesLD Law_91 Law_116 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_91 witRefutes_1_116
theorem ld_nonimp_91_117 : NotImpliesLD Law_91 Law_117 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_91 witRefutes_0_117
theorem ld_nonimp_91_118 : NotImpliesLD Law_91 Law_118 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_91 witRefutes_0_118
theorem ld_nonimp_91_119 : NotImpliesLD Law_91 Law_119 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_91 witRefutes_0_119
theorem ld_nonimp_91_120 : NotImpliesLD Law_91 Law_120 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_91 witRefutes_1_120
theorem ld_nonimp_91_121 : NotImpliesLD Law_91 Law_121 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_91 witRefutes_1_121
theorem ld_nonimp_91_122 : NotImpliesLD Law_91 Law_122 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_91 witRefutes_1_122
theorem ld_nonimp_91_123 : NotImpliesLD Law_91 Law_123 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_91 witRefutes_1_123
theorem ld_nonimp_91_124 : NotImpliesLD Law_91 Law_124 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_91 witRefutes_1_124
theorem ld_nonimp_91_125 : NotImpliesLD Law_91 Law_125 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_91 witRefutes_1_125
theorem ld_nonimp_91_126 : NotImpliesLD Law_91 Law_126 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_91 witRefutes_1_126
theorem ld_nonimp_91_127 : NotImpliesLD Law_91 Law_127 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_91 witRefutes_1_127
theorem ld_nonimp_91_128 : NotImpliesLD Law_91 Law_128 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_91 witRefutes_1_128
theorem ld_nonimp_91_129 : NotImpliesLD Law_91 Law_129 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_91 witRefutes_1_129
theorem ld_nonimp_91_130 : NotImpliesLD Law_91 Law_130 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_91 witRefutes_2_130
theorem ld_nonimp_91_131 : NotImpliesLD Law_91 Law_131 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_91 witRefutes_2_131
theorem ld_nonimp_91_132 : NotImpliesLD Law_91 Law_132 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_91 witRefutes_1_132
theorem ld_nonimp_91_133 : NotImpliesLD Law_91 Law_133 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_91 witRefutes_1_133
theorem ld_nonimp_91_134 : NotImpliesLD Law_91 Law_134 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_91 witRefutes_1_134
theorem ld_nonimp_91_135 : NotImpliesLD Law_91 Law_135 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_91 witRefutes_2_135
theorem ld_nonimp_91_136 : NotImpliesLD Law_91 Law_136 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_91 witRefutes_1_136
theorem ld_nonimp_91_137 : NotImpliesLD Law_91 Law_137 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_91 witRefutes_0_137
theorem ld_nonimp_91_138 : NotImpliesLD Law_91 Law_138 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_91 witRefutes_0_138
theorem ld_nonimp_91_139 : NotImpliesLD Law_91 Law_139 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_91 witRefutes_0_139
theorem ld_nonimp_91_140 : NotImpliesLD Law_91 Law_140 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_91 witRefutes_1_140
theorem ld_nonimp_91_141 : NotImpliesLD Law_91 Law_141 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_91 witRefutes_1_141
theorem ld_nonimp_91_142 : NotImpliesLD Law_91 Law_142 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_91 witRefutes_1_142
theorem ld_nonimp_91_143 : NotImpliesLD Law_91 Law_143 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_91 witRefutes_0_143
theorem ld_nonimp_91_144 : NotImpliesLD Law_91 Law_144 := not_implies_of_model witOp_12 witIsLD_12 witHolds_12_91 witRefutes_12_144
theorem ld_nonimp_91_145 : NotImpliesLD Law_91 Law_145 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_91 witRefutes_2_145
theorem ld_nonimp_91_146 : NotImpliesLD Law_91 Law_146 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_91 witRefutes_2_146
theorem ld_nonimp_91_147 : NotImpliesLD Law_91 Law_147 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_91 witRefutes_1_147
theorem ld_nonimp_91_148 : NotImpliesLD Law_91 Law_148 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_91 witRefutes_1_148
theorem ld_nonimp_91_149 : NotImpliesLD Law_91 Law_149 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_91 witRefutes_0_149
theorem ld_nonimp_91_150 : NotImpliesLD Law_91 Law_150 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_91 witRefutes_0_150
theorem ld_nonimp_91_151 : NotImpliesLD Law_91 Law_151 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_91 witRefutes_0_151
theorem ld_imp_91_152 : ImpliesLD Law_91 Law_152 := fun α op hld h => (direct_0_152 α op hld (direct_91_0 α op hld h))
theorem ld_nonimp_91_153 : NotImpliesLD Law_91 Law_153 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_91 witRefutes_4_153
theorem ld_nonimp_91_154 : NotImpliesLD Law_91 Law_154 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_91 witRefutes_0_154
theorem ld_nonimp_91_155 : NotImpliesLD Law_91 Law_155 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_91 witRefutes_1_155
theorem ld_nonimp_91_156 : NotImpliesLD Law_91 Law_156 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_91 witRefutes_1_156
theorem ld_nonimp_91_157 : NotImpliesLD Law_91 Law_157 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_91 witRefutes_1_157
theorem ld_imp_92_0 : ImpliesLD Law_92 Law_0 := direct_92_0
theorem ld_nonimp_92_1 : NotImpliesLD Law_92 Law_1 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_92 witRefutes_4_1
theorem ld_nonimp_92_2 : NotImpliesLD Law_92 Law_2 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_92 witRefutes_5_2
theorem ld_imp_92_3 : ImpliesLD Law_92 Law_3 := direct_92_3
theorem ld_nonimp_92_4 : NotImpliesLD Law_92 Law_4 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_92 witRefutes_5_4
theorem ld_nonimp_92_5 : NotImpliesLD Law_92 Law_5 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_92 witRefutes_5_5
theorem ld_nonimp_92_6 : NotImpliesLD Law_92 Law_6 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_92 witRefutes_4_6
theorem ld_imp_92_7 : ImpliesLD Law_92 Law_7 := fun α op hld h => (direct_11_7 α op hld (direct_92_11 α op hld h))
theorem ld_nonimp_92_8 : NotImpliesLD Law_92 Law_8 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_92 witRefutes_4_8
theorem ld_nonimp_92_9 : NotImpliesLD Law_92 Law_9 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_92 witRefutes_5_9
theorem ld_nonimp_92_10 : NotImpliesLD Law_92 Law_10 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_92 witRefutes_4_10
theorem ld_imp_92_11 : ImpliesLD Law_92 Law_11 := direct_92_11
theorem ld_nonimp_92_12 : NotImpliesLD Law_92 Law_12 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_92 witRefutes_4_12
theorem ld_imp_92_13 : ImpliesLD Law_92 Law_13 := direct_92_13
theorem ld_nonimp_92_14 : NotImpliesLD Law_92 Law_14 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_92 witRefutes_5_14
theorem ld_nonimp_92_15 : NotImpliesLD Law_92 Law_15 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_92 witRefutes_5_15
theorem ld_imp_92_16 : ImpliesLD Law_92 Law_16 := fun α op hld h => (direct_3_16 α op hld (direct_92_3 α op hld h))
theorem ld_imp_92_17 : ImpliesLD Law_92 Law_17 := fun α op hld h => (direct_3_17 α op hld (direct_92_3 α op hld h))
theorem ld_nonimp_92_18 : NotImpliesLD Law_92 Law_18 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_92 witRefutes_5_18
theorem ld_imp_92_19 : ImpliesLD Law_92 Law_19 := direct_92_19
theorem ld_imp_92_20 : ImpliesLD Law_92 Law_20 := fun α op hld h => (direct_3_20 α op hld (direct_92_3 α op hld h))
theorem ld_nonimp_92_21 : NotImpliesLD Law_92 Law_21 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_92 witRefutes_5_21
theorem ld_imp_92_22 : ImpliesLD Law_92 Law_22 := direct_92_22
theorem ld_imp_92_23 : ImpliesLD Law_92 Law_23 := direct_92_23
theorem ld_imp_92_24 : ImpliesLD Law_92 Law_24 := fun α op hld h => (direct_3_24 α op hld (direct_92_3 α op hld h))
theorem ld_nonimp_92_25 : NotImpliesLD Law_92 Law_25 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_92 witRefutes_5_25
theorem ld_nonimp_92_26 : NotImpliesLD Law_92 Law_26 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_92 witRefutes_5_26
theorem ld_imp_92_27 : ImpliesLD Law_92 Law_27 := fun α op hld h => (direct_3_27 α op hld (direct_92_3 α op hld h))
theorem ld_nonimp_92_28 : NotImpliesLD Law_92 Law_28 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_92 witRefutes_5_28
theorem ld_imp_92_29 : ImpliesLD Law_92 Law_29 := fun α op hld h => (direct_3_29 α op hld (direct_92_3 α op hld h))
theorem ld_nonimp_92_30 : NotImpliesLD Law_92 Law_30 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_92 witRefutes_5_30
theorem ld_imp_92_31 : ImpliesLD Law_92 Law_31 := fun α op hld h => (direct_3_31 α op hld (direct_92_3 α op hld h))
theorem ld_nonimp_92_32 : NotImpliesLD Law_92 Law_32 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_92 witRefutes_5_32
theorem ld_imp_92_33 : ImpliesLD Law_92 Law_33 := fun α op hld h => (direct_3_33 α op hld (direct_92_3 α op hld h))
theorem ld_nonimp_92_34 : NotImpliesLD Law_92 Law_34 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_92 witRefutes_5_34
theorem ld_imp_92_35 : ImpliesLD Law_92 Law_35 := fun α op hld h => (direct_3_35 α op hld (direct_92_3 α op hld h))
theorem ld_nonimp_92_36 : NotImpliesLD Law_92 Law_36 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_92 witRefutes_5_36
theorem ld_imp_92_37 : ImpliesLD Law_92 Law_37 := fun α op hld h => (direct_3_37 α op hld (direct_92_3 α op hld h))
theorem ld_nonimp_92_38 : NotImpliesLD Law_92 Law_38 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_92 witRefutes_5_38
theorem ld_imp_92_39 : ImpliesLD Law_92 Law_39 := fun α op hld h => (direct_3_39 α op hld (direct_92_3 α op hld h))
theorem ld_nonimp_92_40 : NotImpliesLD Law_92 Law_40 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_92 witRefutes_5_40
theorem ld_imp_92_41 : ImpliesLD Law_92 Law_41 := fun α op hld h => (direct_3_41 α op hld (direct_92_3 α op hld h))
theorem ld_imp_92_42 : ImpliesLD Law_92 Law_42 := fun α op hld h => (direct_3_42 α op hld (direct_92_3 α op hld h))
theorem ld_nonimp_92_43 : NotImpliesLD Law_92 Law_43 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_92 witRefutes_5_43
theorem ld_imp_92_44 : ImpliesLD Law_92 Law_44 := fun α op hld h => (direct_3_44 α op hld (direct_92_3 α op hld h))
theorem ld_nonimp_92_45 : NotImpliesLD Law_92 Law_45 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_92 witRefutes_5_45
theorem ld_imp_92_46 : ImpliesLD Law_92 Law_46 := fun α op hld h => (direct_3_46 α op hld (direct_92_3 α op hld h))
theorem ld_nonimp_92_47 : NotImpliesLD Law_92 Law_47 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_92 witRefutes_5_47
theorem ld_imp_92_48 : ImpliesLD Law_92 Law_48 := fun α op hld h => (direct_3_48 α op hld (direct_92_3 α op hld h))
theorem ld_nonimp_92_49 : NotImpliesLD Law_92 Law_49 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_92 witRefutes_5_49
theorem ld_imp_92_50 : ImpliesLD Law_92 Law_50 := fun α op hld h => (direct_3_50 α op hld (direct_92_3 α op hld h))
theorem ld_nonimp_92_51 : NotImpliesLD Law_92 Law_51 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_92 witRefutes_5_51
theorem ld_imp_92_52 : ImpliesLD Law_92 Law_52 := fun α op hld h => (direct_3_52 α op hld (direct_92_3 α op hld h))
theorem ld_imp_92_53 : ImpliesLD Law_92 Law_53 := fun α op hld h => (direct_3_53 α op hld (direct_92_3 α op hld h))
theorem ld_imp_92_54 : ImpliesLD Law_92 Law_54 := fun α op hld h => (direct_3_54 α op hld (direct_92_3 α op hld h))
theorem ld_nonimp_92_55 : NotImpliesLD Law_92 Law_55 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_92 witRefutes_5_55
theorem ld_imp_92_56 : ImpliesLD Law_92 Law_56 := fun α op hld h => (direct_3_56 α op hld (direct_92_3 α op hld h))
theorem ld_nonimp_92_57 : NotImpliesLD Law_92 Law_57 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_92 witRefutes_5_57
theorem ld_nonimp_92_58 : NotImpliesLD Law_92 Law_58 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_92 witRefutes_5_58
theorem ld_imp_92_59 : ImpliesLD Law_92 Law_59 := fun α op hld h => (direct_3_59 α op hld (direct_92_3 α op hld h))
theorem ld_nonimp_92_60 : NotImpliesLD Law_92 Law_60 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_92 witRefutes_5_60
theorem ld_imp_92_61 : ImpliesLD Law_92 Law_61 := fun α op hld h => (direct_3_61 α op hld (direct_92_3 α op hld h))
theorem ld_nonimp_92_62 : NotImpliesLD Law_92 Law_62 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_92 witRefutes_5_62
theorem ld_nonimp_92_63 : NotImpliesLD Law_92 Law_63 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_92 witRefutes_5_63
theorem ld_imp_92_64 : ImpliesLD Law_92 Law_64 := fun α op hld h => (direct_3_64 α op hld (direct_92_3 α op hld h))
theorem ld_nonimp_92_65 : NotImpliesLD Law_92 Law_65 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_92 witRefutes_5_65
theorem ld_imp_92_66 : ImpliesLD Law_92 Law_66 := fun α op hld h => (direct_3_66 α op hld (direct_92_3 α op hld h))
theorem ld_nonimp_92_67 : NotImpliesLD Law_92 Law_67 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_92 witRefutes_5_67
theorem ld_imp_92_68 : ImpliesLD Law_92 Law_68 := fun α op hld h => (direct_3_68 α op hld (direct_92_3 α op hld h))
theorem ld_nonimp_92_69 : NotImpliesLD Law_92 Law_69 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_92 witRefutes_5_69
theorem ld_imp_92_70 : ImpliesLD Law_92 Law_70 := fun α op hld h => (direct_3_70 α op hld (direct_92_3 α op hld h))
theorem ld_nonimp_92_71 : NotImpliesLD Law_92 Law_71 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_92 witRefutes_5_71
theorem ld_imp_92_72 : ImpliesLD Law_92 Law_72 := fun α op hld h => (direct_3_72 α op hld (direct_92_3 α op hld h))
theorem ld_nonimp_92_73 : NotImpliesLD Law_92 Law_73 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_92 witRefutes_5_73
theorem ld_imp_92_74 : ImpliesLD Law_92 Law_74 := fun α op hld h => (direct_3_74 α op hld (direct_92_3 α op hld h))
theorem ld_imp_92_75 : ImpliesLD Law_92 Law_75 := fun α op hld h => (direct_11_75 α op hld (direct_92_11 α op hld h))
theorem ld_imp_92_76 : ImpliesLD Law_92 Law_76 := fun α op hld h => (direct_11_76 α op hld (direct_92_11 α op hld h))
theorem ld_imp_92_77 : ImpliesLD Law_92 Law_77 := fun α op hld h => (direct_11_77 α op hld (direct_92_11 α op hld h))
theorem ld_imp_92_78 : ImpliesLD Law_92 Law_78 := fun α op hld h => (direct_11_78 α op hld (direct_92_11 α op hld h))
theorem ld_imp_92_79 : ImpliesLD Law_92 Law_79 := fun α op hld h => (direct_11_79 α op hld (direct_92_11 α op hld h))
theorem ld_imp_92_80 : ImpliesLD Law_92 Law_80 := fun α op hld h => (direct_11_80 α op hld (direct_92_11 α op hld h))
theorem ld_nonimp_92_81 : NotImpliesLD Law_92 Law_81 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_92 witRefutes_5_81
theorem ld_nonimp_92_82 : NotImpliesLD Law_92 Law_82 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_92 witRefutes_5_82
theorem ld_imp_92_83 : ImpliesLD Law_92 Law_83 := fun α op hld h => (direct_3_83 α op hld (direct_92_3 α op hld h))
theorem ld_nonimp_92_84 : NotImpliesLD Law_92 Law_84 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_92 witRefutes_5_84
theorem ld_nonimp_92_85 : NotImpliesLD Law_92 Law_85 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_92 witRefutes_5_85
theorem ld_imp_92_86 : ImpliesLD Law_92 Law_86 := fun α op hld h => (direct_3_86 α op hld (direct_92_3 α op hld h))
theorem ld_nonimp_92_87 : NotImpliesLD Law_92 Law_87 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_92 witRefutes_5_87
theorem ld_imp_92_88 : ImpliesLD Law_92 Law_88 := fun α op hld h => (direct_3_88 α op hld (direct_92_3 α op hld h))
theorem ld_nonimp_92_89 : NotImpliesLD Law_92 Law_89 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_92 witRefutes_4_89
theorem ld_nonimp_92_90 : NotImpliesLD Law_92 Law_90 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_92 witRefutes_4_90
theorem ld_nonimp_92_91 : NotImpliesLD Law_92 Law_91 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_92 witRefutes_5_91
theorem ld_nonimp_92_93 : NotImpliesLD Law_92 Law_93 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_92 witRefutes_4_93
theorem ld_nonimp_92_94 : NotImpliesLD Law_92 Law_94 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_92 witRefutes_4_94
theorem ld_nonimp_92_95 : NotImpliesLD Law_92 Law_95 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_92 witRefutes_4_95
theorem ld_nonimp_92_96 : NotImpliesLD Law_92 Law_96 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_92 witRefutes_4_96
theorem ld_imp_92_97 : ImpliesLD Law_92 Law_97 := direct_92_97
theorem ld_imp_92_98 : ImpliesLD Law_92 Law_98 := fun α op hld h => (direct_3_98 α op hld (direct_92_3 α op hld h))
theorem ld_nonimp_92_99 : NotImpliesLD Law_92 Law_99 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_92 witRefutes_5_99
theorem ld_nonimp_92_100 : NotImpliesLD Law_92 Law_100 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_92 witRefutes_5_100
theorem ld_nonimp_92_101 : NotImpliesLD Law_92 Law_101 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_92 witRefutes_4_101
theorem ld_imp_92_102 : ImpliesLD Law_92 Law_102 := direct_92_102
theorem ld_nonimp_92_103 : NotImpliesLD Law_92 Law_103 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_92 witRefutes_4_103
theorem ld_nonimp_92_104 : NotImpliesLD Law_92 Law_104 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_92 witRefutes_4_104
theorem ld_imp_92_105 : ImpliesLD Law_92 Law_105 := fun α op hld h => (direct_11_105 α op hld (direct_92_11 α op hld h))
theorem ld_nonimp_92_106 : NotImpliesLD Law_92 Law_106 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_92 witRefutes_4_106
theorem ld_imp_92_107 : ImpliesLD Law_92 Law_107 := fun α op hld h => (direct_11_107 α op hld (direct_92_11 α op hld h))
theorem ld_nonimp_92_108 : NotImpliesLD Law_92 Law_108 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_92 witRefutes_4_108
theorem ld_nonimp_92_109 : NotImpliesLD Law_92 Law_109 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_92 witRefutes_5_109
theorem ld_nonimp_92_110 : NotImpliesLD Law_92 Law_110 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_92 witRefutes_5_110
theorem ld_imp_92_111 : ImpliesLD Law_92 Law_111 := fun α op hld h => (direct_11_111 α op hld (direct_92_11 α op hld h))
theorem ld_nonimp_92_112 : NotImpliesLD Law_92 Law_112 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_92 witRefutes_4_112
theorem ld_nonimp_92_113 : NotImpliesLD Law_92 Law_113 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_92 witRefutes_5_113
theorem ld_nonimp_92_114 : NotImpliesLD Law_92 Law_114 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_92 witRefutes_4_114
theorem ld_nonimp_92_115 : NotImpliesLD Law_92 Law_115 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_92 witRefutes_4_115
theorem ld_nonimp_92_116 : NotImpliesLD Law_92 Law_116 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_92 witRefutes_5_116
theorem ld_nonimp_92_117 : NotImpliesLD Law_92 Law_117 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_92 witRefutes_4_117
theorem ld_nonimp_92_118 : NotImpliesLD Law_92 Law_118 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_92 witRefutes_4_118
theorem ld_imp_92_119 : ImpliesLD Law_92 Law_119 := direct_92_119
theorem ld_imp_92_120 : ImpliesLD Law_92 Law_120 := fun α op hld h => (direct_11_120 α op hld (direct_92_11 α op hld h))
theorem ld_imp_92_121 : ImpliesLD Law_92 Law_121 := fun α op hld h => (direct_11_121 α op hld (direct_92_11 α op hld h))
theorem ld_nonimp_92_122 : NotImpliesLD Law_92 Law_122 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_92 witRefutes_5_122
theorem ld_nonimp_92_123 : NotImpliesLD Law_92 Law_123 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_92 witRefutes_5_123
theorem ld_imp_92_124 : ImpliesLD Law_92 Law_124 := fun α op hld h => (direct_11_124 α op hld (direct_92_11 α op hld h))
theorem ld_nonimp_92_125 : NotImpliesLD Law_92 Law_125 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_92 witRefutes_5_125
theorem ld_nonimp_92_126 : NotImpliesLD Law_92 Law_126 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_92 witRefutes_5_126
theorem ld_nonimp_92_127 : NotImpliesLD Law_92 Law_127 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_92 witRefutes_5_127
theorem ld_nonimp_92_128 : NotImpliesLD Law_92 Law_128 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_92 witRefutes_5_128
theorem ld_nonimp_92_129 : NotImpliesLD Law_92 Law_129 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_92 witRefutes_4_129
theorem ld_imp_92_130 : ImpliesLD Law_92 Law_130 := fun α op hld h => (direct_11_130 α op hld (direct_92_11 α op hld h))
theorem ld_imp_92_131 : ImpliesLD Law_92 Law_131 := fun α op hld h => (direct_11_131 α op hld (direct_92_11 α op hld h))
theorem ld_imp_92_132 : ImpliesLD Law_92 Law_132 := fun α op hld h => (direct_11_132 α op hld (direct_92_11 α op hld h))
theorem ld_imp_92_133 : ImpliesLD Law_92 Law_133 := fun α op hld h => (direct_3_133 α op hld (direct_92_3 α op hld h))
theorem ld_imp_92_134 : ImpliesLD Law_92 Law_134 := fun α op hld h => (direct_3_134 α op hld (direct_92_3 α op hld h))
theorem ld_imp_92_135 : ImpliesLD Law_92 Law_135 := fun α op hld h => (direct_3_135 α op hld (direct_92_3 α op hld h))
theorem ld_imp_92_136 : ImpliesLD Law_92 Law_136 := fun α op hld h => (direct_3_136 α op hld (direct_92_3 α op hld h))
theorem ld_imp_92_137 : ImpliesLD Law_92 Law_137 := direct_92_137
theorem ld_nonimp_92_138 : NotImpliesLD Law_92 Law_138 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_92 witRefutes_4_138
theorem ld_nonimp_92_139 : NotImpliesLD Law_92 Law_139 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_92 witRefutes_4_139
theorem ld_nonimp_92_140 : NotImpliesLD Law_92 Law_140 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_92 witRefutes_5_140
theorem ld_nonimp_92_141 : NotImpliesLD Law_92 Law_141 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_92 witRefutes_5_141
theorem ld_nonimp_92_142 : NotImpliesLD Law_92 Law_142 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_92 witRefutes_5_142
theorem ld_imp_92_143 : ImpliesLD Law_92 Law_143 := direct_92_143
theorem ld_imp_92_144 : ImpliesLD Law_92 Law_144 := fun α op hld h => (direct_11_144 α op hld (direct_92_11 α op hld h))
theorem ld_nonimp_92_145 : NotImpliesLD Law_92 Law_145 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_92 witRefutes_5_145
theorem ld_nonimp_92_146 : NotImpliesLD Law_92 Law_146 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_92 witRefutes_5_146
theorem ld_nonimp_92_147 : NotImpliesLD Law_92 Law_147 := not_implies_of_model witOp_5 witIsLD_5 witHolds_5_92 witRefutes_5_147
theorem ld_imp_92_148 : ImpliesLD Law_92 Law_148 := fun α op hld h => (direct_3_148 α op hld (direct_92_3 α op hld h))
theorem ld_nonimp_92_149 : NotImpliesLD Law_92 Law_149 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_92 witRefutes_4_149
theorem ld_nonimp_92_150 : NotImpliesLD Law_92 Law_150 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_92 witRefutes_4_150
theorem ld_imp_92_151 : ImpliesLD Law_92 Law_151 := direct_92_151
theorem ld_imp_92_152 : ImpliesLD Law_92 Law_152 := fun α op hld h => (direct_0_152 α op hld (direct_92_0 α op hld h))
theorem ld_nonimp_92_153 : NotImpliesLD Law_92 Law_153 := not_implies_of_model witOp_4 witIsLD_4 witHolds_4_92 witRefutes_4_153
theorem ld_imp_92_154 : ImpliesLD Law_92 Law_154 := direct_92_154
theorem ld_imp_92_155 : ImpliesLD Law_92 Law_155 := fun α op hld h => (direct_11_155 α op hld (direct_92_11 α op hld h))
theorem ld_imp_92_156 : ImpliesLD Law_92 Law_156 := fun α op hld h => (direct_11_156 α op hld (direct_92_11 α op hld h))
theorem ld_imp_92_157 : ImpliesLD Law_92 Law_157 := fun α op hld h => (direct_11_157 α op hld (direct_92_11 α op hld h))
theorem ld_imp_93_0 : ImpliesLD Law_93 Law_0 := direct_93_0
theorem ld_nonimp_93_1 : NotImpliesLD Law_93 Law_1 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_93 witRefutes_2_1
theorem ld_imp_93_2 : ImpliesLD Law_93 Law_2 := direct_93_2
theorem ld_nonimp_93_3 : NotImpliesLD Law_93 Law_3 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_93 witRefutes_2_3
theorem ld_imp_93_4 : ImpliesLD Law_93 Law_4 := fun α op hld h => (direct_8_4 α op hld (direct_93_8 α op hld h))
theorem ld_imp_93_5 : ImpliesLD Law_93 Law_5 := fun α op hld h => (direct_8_5 α op hld (direct_93_8 α op hld h))
theorem ld_nonimp_93_6 : NotImpliesLD Law_93 Law_6 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_93 witRefutes_2_6
theorem ld_imp_93_7 : ImpliesLD Law_93 Law_7 := fun α op hld h => (direct_8_7 α op hld (direct_93_8 α op hld h))
theorem ld_imp_93_8 : ImpliesLD Law_93 Law_8 := direct_93_8
theorem ld_nonimp_93_9 : NotImpliesLD Law_93 Law_9 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_93 witRefutes_2_9
theorem ld_nonimp_93_10 : NotImpliesLD Law_93 Law_10 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_93 witRefutes_2_10
theorem ld_nonimp_93_11 : NotImpliesLD Law_93 Law_11 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_93 witRefutes_2_11
theorem ld_imp_93_12 : ImpliesLD Law_93 Law_12 := direct_93_12
theorem ld_nonimp_93_13 : NotImpliesLD Law_93 Law_13 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_93 witRefutes_2_13
theorem ld_imp_93_14 : ImpliesLD Law_93 Law_14 := fun α op hld h => (direct_8_14 α op hld (direct_93_8 α op hld h))
theorem ld_nonimp_93_15 : NotImpliesLD Law_93 Law_15 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_93 witRefutes_2_15
theorem ld_nonimp_93_16 : NotImpliesLD Law_93 Law_16 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_93 witRefutes_2_16
theorem ld_nonimp_93_17 : NotImpliesLD Law_93 Law_17 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_93 witRefutes_2_17
theorem ld_imp_93_18 : ImpliesLD Law_93 Law_18 := direct_93_18
theorem ld_imp_93_19 : ImpliesLD Law_93 Law_19 := direct_93_19
theorem ld_imp_93_20 : ImpliesLD Law_93 Law_20 := direct_93_20
theorem ld_imp_93_21 : ImpliesLD Law_93 Law_21 := direct_93_21
theorem ld_imp_93_22 : ImpliesLD Law_93 Law_22 := direct_93_22
theorem ld_nonimp_93_23 : NotImpliesLD Law_93 Law_23 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_93 witRefutes_2_23
theorem ld_nonimp_93_24 : NotImpliesLD Law_93 Law_24 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_93 witRefutes_2_24
theorem ld_imp_93_25 : ImpliesLD Law_93 Law_25 := fun α op hld h => (direct_8_25 α op hld (direct_93_8 α op hld h))
theorem ld_imp_93_26 : ImpliesLD Law_93 Law_26 := fun α op hld h => (direct_8_26 α op hld (direct_93_8 α op hld h))
theorem ld_imp_93_27 : ImpliesLD Law_93 Law_27 := fun α op hld h => (direct_8_27 α op hld (direct_93_8 α op hld h))
theorem ld_imp_93_28 : ImpliesLD Law_93 Law_28 := fun α op hld h => (direct_8_28 α op hld (direct_93_8 α op hld h))
theorem ld_imp_93_29 : ImpliesLD Law_93 Law_29 := fun α op hld h => (direct_8_29 α op hld (direct_93_8 α op hld h))
theorem ld_imp_93_30 : ImpliesLD Law_93 Law_30 := fun α op hld h => (direct_8_30 α op hld (direct_93_8 α op hld h))
theorem ld_imp_93_31 : ImpliesLD Law_93 Law_31 := fun α op hld h => (direct_8_31 α op hld (direct_93_8 α op hld h))
theorem ld_imp_93_32 : ImpliesLD Law_93 Law_32 := fun α op hld h => (direct_8_32 α op hld (direct_93_8 α op hld h))
theorem ld_imp_93_33 : ImpliesLD Law_93 Law_33 := fun α op hld h => (direct_8_33 α op hld (direct_93_8 α op hld h))
theorem ld_imp_93_34 : ImpliesLD Law_93 Law_34 := fun α op hld h => (direct_8_34 α op hld (direct_93_8 α op hld h))
theorem ld_imp_93_35 : ImpliesLD Law_93 Law_35 := fun α op hld h => (direct_8_35 α op hld (direct_93_8 α op hld h))
theorem ld_imp_93_36 : ImpliesLD Law_93 Law_36 := fun α op hld h => (direct_8_36 α op hld (direct_93_8 α op hld h))
theorem ld_imp_93_37 : ImpliesLD Law_93 Law_37 := fun α op hld h => (direct_8_37 α op hld (direct_93_8 α op hld h))
theorem ld_imp_93_38 : ImpliesLD Law_93 Law_38 := fun α op hld h => (direct_8_38 α op hld (direct_93_8 α op hld h))
theorem ld_imp_93_39 : ImpliesLD Law_93 Law_39 := fun α op hld h => (direct_8_39 α op hld (direct_93_8 α op hld h))
theorem ld_imp_93_40 : ImpliesLD Law_93 Law_40 := fun α op hld h => (direct_8_40 α op hld (direct_93_8 α op hld h))
theorem ld_imp_93_41 : ImpliesLD Law_93 Law_41 := fun α op hld h => (direct_8_41 α op hld (direct_93_8 α op hld h))
theorem ld_imp_93_42 : ImpliesLD Law_93 Law_42 := fun α op hld h => (direct_8_42 α op hld (direct_93_8 α op hld h))
theorem ld_imp_93_43 : ImpliesLD Law_93 Law_43 := fun α op hld h => (direct_8_43 α op hld (direct_93_8 α op hld h))
theorem ld_imp_93_44 : ImpliesLD Law_93 Law_44 := fun α op hld h => (direct_8_44 α op hld (direct_93_8 α op hld h))
theorem ld_imp_93_45 : ImpliesLD Law_93 Law_45 := fun α op hld h => (direct_8_45 α op hld (direct_93_8 α op hld h))
theorem ld_imp_93_46 : ImpliesLD Law_93 Law_46 := fun α op hld h => (direct_8_46 α op hld (direct_93_8 α op hld h))
theorem ld_imp_93_47 : ImpliesLD Law_93 Law_47 := fun α op hld h => (direct_8_47 α op hld (direct_93_8 α op hld h))
theorem ld_imp_93_48 : ImpliesLD Law_93 Law_48 := fun α op hld h => (direct_8_48 α op hld (direct_93_8 α op hld h))
theorem ld_imp_93_49 : ImpliesLD Law_93 Law_49 := fun α op hld h => (direct_8_49 α op hld (direct_93_8 α op hld h))
theorem ld_imp_93_50 : ImpliesLD Law_93 Law_50 := fun α op hld h => (direct_8_50 α op hld (direct_93_8 α op hld h))
theorem ld_imp_93_51 : ImpliesLD Law_93 Law_51 := fun α op hld h => (direct_8_51 α op hld (direct_93_8 α op hld h))
theorem ld_imp_93_52 : ImpliesLD Law_93 Law_52 := fun α op hld h => (direct_8_52 α op hld (direct_93_8 α op hld h))
theorem ld_imp_93_53 : ImpliesLD Law_93 Law_53 := fun α op hld h => (direct_8_53 α op hld (direct_93_8 α op hld h))
theorem ld_imp_93_54 : ImpliesLD Law_93 Law_54 := fun α op hld h => (direct_2_54 α op hld (direct_93_2 α op hld h))
theorem ld_imp_93_55 : ImpliesLD Law_93 Law_55 := fun α op hld h => (direct_2_55 α op hld (direct_93_2 α op hld h))
theorem ld_imp_93_56 : ImpliesLD Law_93 Law_56 := fun α op hld h => (direct_2_56 α op hld (direct_93_2 α op hld h))
theorem ld_imp_93_57 : ImpliesLD Law_93 Law_57 := fun α op hld h => (direct_2_57 α op hld (direct_93_2 α op hld h))
theorem ld_imp_93_58 : ImpliesLD Law_93 Law_58 := fun α op hld h => (direct_2_58 α op hld (direct_93_2 α op hld h))
theorem ld_imp_93_59 : ImpliesLD Law_93 Law_59 := fun α op hld h => (direct_2_59 α op hld (direct_93_2 α op hld h))
theorem ld_imp_93_60 : ImpliesLD Law_93 Law_60 := fun α op hld h => (direct_2_60 α op hld (direct_93_2 α op hld h))
theorem ld_imp_93_61 : ImpliesLD Law_93 Law_61 := fun α op hld h => (direct_2_61 α op hld (direct_93_2 α op hld h))
theorem ld_imp_93_62 : ImpliesLD Law_93 Law_62 := fun α op hld h => (direct_2_62 α op hld (direct_93_2 α op hld h))
theorem ld_imp_93_63 : ImpliesLD Law_93 Law_63 := fun α op hld h => (direct_2_63 α op hld (direct_93_2 α op hld h))
theorem ld_imp_93_64 : ImpliesLD Law_93 Law_64 := fun α op hld h => (direct_2_64 α op hld (direct_93_2 α op hld h))
theorem ld_imp_93_65 : ImpliesLD Law_93 Law_65 := fun α op hld h => (direct_2_65 α op hld (direct_93_2 α op hld h))
theorem ld_imp_93_66 : ImpliesLD Law_93 Law_66 := fun α op hld h => (direct_2_66 α op hld (direct_93_2 α op hld h))
theorem ld_imp_93_67 : ImpliesLD Law_93 Law_67 := fun α op hld h => (direct_2_67 α op hld (direct_93_2 α op hld h))
theorem ld_imp_93_68 : ImpliesLD Law_93 Law_68 := fun α op hld h => (direct_2_68 α op hld (direct_93_2 α op hld h))
theorem ld_imp_93_69 : ImpliesLD Law_93 Law_69 := fun α op hld h => (direct_2_69 α op hld (direct_93_2 α op hld h))
theorem ld_imp_93_70 : ImpliesLD Law_93 Law_70 := fun α op hld h => (direct_2_70 α op hld (direct_93_2 α op hld h))
theorem ld_imp_93_71 : ImpliesLD Law_93 Law_71 := fun α op hld h => (direct_2_71 α op hld (direct_93_2 α op hld h))
theorem ld_imp_93_72 : ImpliesLD Law_93 Law_72 := fun α op hld h => (direct_2_72 α op hld (direct_93_2 α op hld h))
theorem ld_imp_93_73 : ImpliesLD Law_93 Law_73 := fun α op hld h => (direct_2_73 α op hld (direct_93_2 α op hld h))
theorem ld_imp_93_74 : ImpliesLD Law_93 Law_74 := fun α op hld h => (direct_2_74 α op hld (direct_93_2 α op hld h))
theorem ld_imp_93_75 : ImpliesLD Law_93 Law_75 := fun α op hld h => (direct_8_75 α op hld (direct_93_8 α op hld h))
theorem ld_imp_93_76 : ImpliesLD Law_93 Law_76 := fun α op hld h => (direct_8_76 α op hld (direct_93_8 α op hld h))
theorem ld_imp_93_77 : ImpliesLD Law_93 Law_77 := fun α op hld h => (direct_8_77 α op hld (direct_93_8 α op hld h))
theorem ld_imp_93_78 : ImpliesLD Law_93 Law_78 := fun α op hld h => (direct_76_78 α op hld (direct_8_76 α op hld (direct_93_8 α op hld h)))
theorem ld_imp_93_79 : ImpliesLD Law_93 Law_79 := fun α op hld h => (direct_8_79 α op hld (direct_93_8 α op hld h))
theorem ld_imp_93_80 : ImpliesLD Law_93 Law_80 := fun α op hld h => (direct_8_80 α op hld (direct_93_8 α op hld h))
theorem ld_imp_93_81 : ImpliesLD Law_93 Law_81 := fun α op hld h => (direct_2_81 α op hld (direct_93_2 α op hld h))
theorem ld_nonimp_93_82 : NotImpliesLD Law_93 Law_82 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_93 witRefutes_2_82
theorem ld_nonimp_93_83 : NotImpliesLD Law_93 Law_83 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_93 witRefutes_2_83
theorem ld_nonimp_93_84 : NotImpliesLD Law_93 Law_84 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_93 witRefutes_2_84
theorem ld_imp_93_85 : ImpliesLD Law_93 Law_85 := fun α op hld h => (direct_8_85 α op hld (direct_93_8 α op hld h))
theorem ld_imp_93_86 : ImpliesLD Law_93 Law_86 := fun α op hld h => (direct_8_86 α op hld (direct_93_8 α op hld h))
theorem ld_imp_93_87 : ImpliesLD Law_93 Law_87 := fun α op hld h => (direct_8_87 α op hld (direct_93_8 α op hld h))
theorem ld_imp_93_88 : ImpliesLD Law_93 Law_88 := fun α op hld h => (direct_8_88 α op hld (direct_93_8 α op hld h))
theorem ld_imp_93_89 : ImpliesLD Law_93 Law_89 := fun α op hld h => (direct_8_89 α op hld (direct_93_8 α op hld h))
theorem ld_nonimp_93_90 : NotImpliesLD Law_93 Law_90 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_93 witRefutes_2_90
theorem ld_imp_93_91 : ImpliesLD Law_93 Law_91 := fun α op hld h => (direct_2_91 α op hld (direct_93_2 α op hld h))
theorem ld_nonimp_93_92 : NotImpliesLD Law_93 Law_92 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_93 witRefutes_2_92
theorem ld_nonimp_93_94 : NotImpliesLD Law_93 Law_94 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_93 witRefutes_2_94
theorem ld_nonimp_93_95 : NotImpliesLD Law_93 Law_95 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_93 witRefutes_2_95
theorem ld_imp_93_96 : ImpliesLD Law_93 Law_96 := direct_93_96
theorem ld_nonimp_93_97 : NotImpliesLD Law_93 Law_97 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_93 witRefutes_2_97
theorem ld_imp_93_98 : ImpliesLD Law_93 Law_98 := fun α op hld h => (direct_2_98 α op hld (direct_93_2 α op hld h))
theorem ld_imp_93_99 : ImpliesLD Law_93 Law_99 := fun α op hld h => (direct_2_99 α op hld (direct_93_2 α op hld h))
theorem ld_imp_93_100 : ImpliesLD Law_93 Law_100 := fun α op hld h => (direct_2_100 α op hld (direct_93_2 α op hld h))
theorem ld_imp_93_101 : ImpliesLD Law_93 Law_101 := fun α op hld h => (direct_8_101 α op hld (direct_93_8 α op hld h))
theorem ld_nonimp_93_102 : NotImpliesLD Law_93 Law_102 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_93 witRefutes_2_102
theorem ld_imp_93_103 : ImpliesLD Law_93 Law_103 := fun α op hld h => (direct_8_103 α op hld (direct_93_8 α op hld h))
theorem ld_imp_93_104 : ImpliesLD Law_93 Law_104 := fun α op hld h => (direct_8_104 α op hld (direct_93_8 α op hld h))
theorem ld_nonimp_93_105 : NotImpliesLD Law_93 Law_105 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_93 witRefutes_2_105
theorem ld_nonimp_93_106 : NotImpliesLD Law_93 Law_106 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_93 witRefutes_2_106
theorem ld_nonimp_93_107 : NotImpliesLD Law_93 Law_107 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_93 witRefutes_2_107
theorem ld_imp_93_108 : ImpliesLD Law_93 Law_108 := fun α op hld h => (direct_8_108 α op hld (direct_93_8 α op hld h))
theorem ld_nonimp_93_109 : NotImpliesLD Law_93 Law_109 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_93 witRefutes_2_109
theorem ld_imp_93_110 : ImpliesLD Law_93 Law_110 := fun α op hld h => (direct_8_110 α op hld (direct_93_8 α op hld h))
theorem ld_nonimp_93_111 : NotImpliesLD Law_93 Law_111 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_93 witRefutes_2_111
theorem ld_imp_93_112 : ImpliesLD Law_93 Law_112 := fun α op hld h => (direct_8_112 α op hld (direct_93_8 α op hld h))
theorem ld_nonimp_93_113 : NotImpliesLD Law_93 Law_113 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_93 witRefutes_2_113
theorem ld_imp_93_114 : ImpliesLD Law_93 Law_114 := fun α op hld h => (direct_8_114 α op hld (direct_93_8 α op hld h))
theorem ld_nonimp_93_115 : NotImpliesLD Law_93 Law_115 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_93 witRefutes_2_115
theorem ld_nonimp_93_116 : NotImpliesLD Law_93 Law_116 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_93 witRefutes_2_116
theorem ld_imp_93_117 : ImpliesLD Law_93 Law_117 := fun α op hld h => (direct_8_117 α op hld (direct_93_8 α op hld h))
theorem ld_nonimp_93_118 : NotImpliesLD Law_93 Law_118 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_93 witRefutes_2_118
theorem ld_nonimp_93_119 : NotImpliesLD Law_93 Law_119 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_93 witRefutes_2_119
theorem ld_imp_93_120 : ImpliesLD Law_93 Law_120 := fun α op hld h => (direct_8_120 α op hld (direct_93_8 α op hld h))
theorem ld_nonimp_93_121 : NotImpliesLD Law_93 Law_121 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_93 witRefutes_2_121
theorem ld_nonimp_93_122 : NotImpliesLD Law_93 Law_122 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_93 witRefutes_2_122
theorem ld_imp_93_123 : ImpliesLD Law_93 Law_123 := fun α op hld h => (direct_8_123 α op hld (direct_93_8 α op hld h))
theorem ld_nonimp_93_124 : NotImpliesLD Law_93 Law_124 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_93 witRefutes_2_124
theorem ld_nonimp_93_125 : NotImpliesLD Law_93 Law_125 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_93 witRefutes_2_125
theorem ld_imp_93_126 : ImpliesLD Law_93 Law_126 := fun α op hld h => (direct_8_126 α op hld (direct_93_8 α op hld h))
theorem ld_nonimp_93_127 : NotImpliesLD Law_93 Law_127 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_93 witRefutes_2_127
theorem ld_nonimp_93_128 : NotImpliesLD Law_93 Law_128 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_93 witRefutes_2_128
theorem ld_imp_93_129 : ImpliesLD Law_93 Law_129 := fun α op hld h => (direct_8_129 α op hld (direct_93_8 α op hld h))
theorem ld_nonimp_93_130 : NotImpliesLD Law_93 Law_130 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_93 witRefutes_2_130
theorem ld_nonimp_93_131 : NotImpliesLD Law_93 Law_131 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_93 witRefutes_2_131
theorem ld_imp_93_132 : ImpliesLD Law_93 Law_132 := fun α op hld h => (direct_8_132 α op hld (direct_93_8 α op hld h))
theorem ld_nonimp_93_133 : NotImpliesLD Law_93 Law_133 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_93 witRefutes_2_133
theorem ld_nonimp_93_134 : NotImpliesLD Law_93 Law_134 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_93 witRefutes_2_134
theorem ld_nonimp_93_135 : NotImpliesLD Law_93 Law_135 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_93 witRefutes_2_135
theorem ld_nonimp_93_136 : NotImpliesLD Law_93 Law_136 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_93 witRefutes_2_136
theorem ld_nonimp_93_137 : NotImpliesLD Law_93 Law_137 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_93 witRefutes_2_137
theorem ld_nonimp_93_138 : NotImpliesLD Law_93 Law_138 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_93 witRefutes_2_138
theorem ld_imp_93_139 : ImpliesLD Law_93 Law_139 := fun α op hld h => (direct_8_139 α op hld (direct_93_8 α op hld h))
theorem ld_imp_93_140 : ImpliesLD Law_93 Law_140 := fun α op hld h => (direct_8_140 α op hld (direct_93_8 α op hld h))
theorem ld_imp_93_141 : ImpliesLD Law_93 Law_141 := fun α op hld h => (direct_8_141 α op hld (direct_93_8 α op hld h))
theorem ld_imp_93_142 : ImpliesLD Law_93 Law_142 := fun α op hld h => (direct_8_142 α op hld (direct_93_8 α op hld h))
theorem ld_nonimp_93_143 : NotImpliesLD Law_93 Law_143 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_93 witRefutes_2_143
theorem ld_imp_93_144 : ImpliesLD Law_93 Law_144 := fun α op hld h => (direct_8_144 α op hld (direct_93_8 α op hld h))
theorem ld_nonimp_93_145 : NotImpliesLD Law_93 Law_145 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_93 witRefutes_2_145
theorem ld_nonimp_93_146 : NotImpliesLD Law_93 Law_146 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_93 witRefutes_2_146
theorem ld_imp_93_147 : ImpliesLD Law_93 Law_147 := fun α op hld h => (direct_8_147 α op hld (direct_93_8 α op hld h))
theorem ld_imp_93_148 : ImpliesLD Law_93 Law_148 := fun α op hld h => (direct_8_148 α op hld (direct_93_8 α op hld h))
theorem ld_imp_93_149 : ImpliesLD Law_93 Law_149 := fun α op hld h => (direct_8_149 α op hld (direct_93_8 α op hld h))
theorem ld_nonimp_93_150 : NotImpliesLD Law_93 Law_150 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_93 witRefutes_2_150
theorem ld_nonimp_93_151 : NotImpliesLD Law_93 Law_151 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_93 witRefutes_2_151
theorem ld_imp_93_152 : ImpliesLD Law_93 Law_152 := fun α op hld h => (direct_0_152 α op hld (direct_93_0 α op hld h))
theorem ld_imp_93_153 : ImpliesLD Law_93 Law_153 := fun α op hld h => (direct_8_153 α op hld (direct_93_8 α op hld h))
theorem ld_nonimp_93_154 : NotImpliesLD Law_93 Law_154 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_93 witRefutes_2_154
theorem ld_imp_93_155 : ImpliesLD Law_93 Law_155 := fun α op hld h => (direct_8_155 α op hld (direct_93_8 α op hld h))
theorem ld_imp_93_156 : ImpliesLD Law_93 Law_156 := fun α op hld h => (direct_8_156 α op hld (direct_93_8 α op hld h))
theorem ld_nonimp_93_157 : NotImpliesLD Law_93 Law_157 := not_implies_of_model witOp_2 witIsLD_2 witHolds_2_93 witRefutes_2_157
theorem ld_imp_94_0 : ImpliesLD Law_94 Law_0 := direct_94_0
theorem ld_nonimp_94_1 : NotImpliesLD Law_94 Law_1 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_94 witRefutes_0_1
theorem ld_nonimp_94_2 : NotImpliesLD Law_94 Law_2 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_94 witRefutes_0_2
theorem ld_nonimp_94_3 : NotImpliesLD Law_94 Law_3 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_94 witRefutes_0_3
theorem ld_imp_94_4 : ImpliesLD Law_94 Law_4 := direct_94_4
theorem ld_nonimp_94_5 : NotImpliesLD Law_94 Law_5 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_94 witRefutes_24_5
theorem ld_imp_94_6 : ImpliesLD Law_94 Law_6 := direct_94_6
theorem ld_nonimp_94_7 : NotImpliesLD Law_94 Law_7 := not_implies_of_model hall81Op hall81_isLD hall81_holds_94 hall81_refutes_7
theorem ld_nonimp_94_8 : NotImpliesLD Law_94 Law_8 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_94 witRefutes_0_8
theorem ld_nonimp_94_9 : NotImpliesLD Law_94 Law_9 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_94 witRefutes_0_9
theorem ld_nonimp_94_10 : NotImpliesLD Law_94 Law_10 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_94 witRefutes_1_10
theorem ld_nonimp_94_11 : NotImpliesLD Law_94 Law_11 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_94 witRefutes_1_11
theorem ld_nonimp_94_12 : NotImpliesLD Law_94 Law_12 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_94 witRefutes_1_12
theorem ld_nonimp_94_13 : NotImpliesLD Law_94 Law_13 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_94 witRefutes_1_13
theorem ld_nonimp_94_14 : NotImpliesLD Law_94 Law_14 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_94 witRefutes_1_14
theorem ld_nonimp_94_15 : NotImpliesLD Law_94 Law_15 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_94 witRefutes_0_15
theorem ld_nonimp_94_16 : NotImpliesLD Law_94 Law_16 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_94 witRefutes_0_16
theorem ld_nonimp_94_17 : NotImpliesLD Law_94 Law_17 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_94 witRefutes_0_17
theorem ld_nonimp_94_18 : NotImpliesLD Law_94 Law_18 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_94 witRefutes_24_18
theorem ld_nonimp_94_19 : NotImpliesLD Law_94 Law_19 := not_implies_of_model witOp_33 witIsLD_33 witHolds_33_94 witRefutes_33_19
theorem ld_nonimp_94_20 : NotImpliesLD Law_94 Law_20 := not_implies_of_model witOp_38 witIsLD_38 witHolds_38_94 witRefutes_38_20
theorem ld_nonimp_94_21 : NotImpliesLD Law_94 Law_21 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_94 witRefutes_24_21
theorem ld_nonimp_94_22 : NotImpliesLD Law_94 Law_22 := not_implies_of_model witOp_33 witIsLD_33 witHolds_33_94 witRefutes_33_22
theorem ld_nonimp_94_23 : NotImpliesLD Law_94 Law_23 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_94 witRefutes_24_23
theorem ld_nonimp_94_24 : NotImpliesLD Law_94 Law_24 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_94 witRefutes_0_24
theorem ld_nonimp_94_25 : NotImpliesLD Law_94 Law_25 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_94 witRefutes_24_25
theorem ld_nonimp_94_26 : NotImpliesLD Law_94 Law_26 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_94 witRefutes_24_26
theorem ld_nonimp_94_27 : NotImpliesLD Law_94 Law_27 := not_implies_of_model witOp_33 witIsLD_33 witHolds_33_94 witRefutes_33_27
theorem ld_nonimp_94_28 : NotImpliesLD Law_94 Law_28 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_94 witRefutes_24_28
theorem ld_nonimp_94_29 : NotImpliesLD Law_94 Law_29 := not_implies_of_model witOp_38 witIsLD_38 witHolds_38_94 witRefutes_38_29
theorem ld_nonimp_94_30 : NotImpliesLD Law_94 Law_30 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_94 witRefutes_24_30
theorem ld_nonimp_94_31 : NotImpliesLD Law_94 Law_31 := not_implies_of_model witOp_38 witIsLD_38 witHolds_38_94 witRefutes_38_31
theorem ld_nonimp_94_32 : NotImpliesLD Law_94 Law_32 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_94 witRefutes_24_32
theorem ld_nonimp_94_33 : NotImpliesLD Law_94 Law_33 := not_implies_of_model witOp_33 witIsLD_33 witHolds_33_94 witRefutes_33_33
theorem ld_nonimp_94_34 : NotImpliesLD Law_94 Law_34 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_94 witRefutes_24_34
theorem ld_nonimp_94_35 : NotImpliesLD Law_94 Law_35 := not_implies_of_model witOp_38 witIsLD_38 witHolds_38_94 witRefutes_38_35
theorem ld_nonimp_94_36 : NotImpliesLD Law_94 Law_36 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_94 witRefutes_24_36
theorem ld_nonimp_94_37 : NotImpliesLD Law_94 Law_37 := not_implies_of_model witOp_33 witIsLD_33 witHolds_33_94 witRefutes_33_37
theorem ld_nonimp_94_38 : NotImpliesLD Law_94 Law_38 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_94 witRefutes_24_38
theorem ld_nonimp_94_39 : NotImpliesLD Law_94 Law_39 := not_implies_of_model witOp_38 witIsLD_38 witHolds_38_94 witRefutes_38_39
theorem ld_nonimp_94_40 : NotImpliesLD Law_94 Law_40 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_94 witRefutes_24_40
theorem ld_nonimp_94_41 : NotImpliesLD Law_94 Law_41 := not_implies_of_model witOp_33 witIsLD_33 witHolds_33_94 witRefutes_33_41
theorem ld_nonimp_94_42 : NotImpliesLD Law_94 Law_42 := not_implies_of_model witOp_38 witIsLD_38 witHolds_38_94 witRefutes_38_42
theorem ld_nonimp_94_43 : NotImpliesLD Law_94 Law_43 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_94 witRefutes_24_43
theorem ld_nonimp_94_44 : NotImpliesLD Law_94 Law_44 := not_implies_of_model witOp_33 witIsLD_33 witHolds_33_94 witRefutes_33_44
theorem ld_nonimp_94_45 : NotImpliesLD Law_94 Law_45 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_94 witRefutes_24_45
theorem ld_nonimp_94_46 : NotImpliesLD Law_94 Law_46 := not_implies_of_model witOp_38 witIsLD_38 witHolds_38_94 witRefutes_38_46
theorem ld_nonimp_94_47 : NotImpliesLD Law_94 Law_47 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_94 witRefutes_24_47
theorem ld_nonimp_94_48 : NotImpliesLD Law_94 Law_48 := not_implies_of_model witOp_33 witIsLD_33 witHolds_33_94 witRefutes_33_48
theorem ld_nonimp_94_49 : NotImpliesLD Law_94 Law_49 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_94 witRefutes_24_49
theorem ld_nonimp_94_50 : NotImpliesLD Law_94 Law_50 := not_implies_of_model witOp_33 witIsLD_33 witHolds_33_94 witRefutes_33_50
theorem ld_nonimp_94_51 : NotImpliesLD Law_94 Law_51 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_94 witRefutes_24_51
theorem ld_nonimp_94_52 : NotImpliesLD Law_94 Law_52 := not_implies_of_model witOp_38 witIsLD_38 witHolds_38_94 witRefutes_38_52
theorem ld_nonimp_94_53 : NotImpliesLD Law_94 Law_53 := not_implies_of_model witOp_33 witIsLD_33 witHolds_33_94 witRefutes_33_53
theorem ld_nonimp_94_54 : NotImpliesLD Law_94 Law_54 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_94 witRefutes_0_54
theorem ld_nonimp_94_55 : NotImpliesLD Law_94 Law_55 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_94 witRefutes_0_55
theorem ld_nonimp_94_56 : NotImpliesLD Law_94 Law_56 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_94 witRefutes_0_56
theorem ld_nonimp_94_57 : NotImpliesLD Law_94 Law_57 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_94 witRefutes_0_57
theorem ld_imp_94_58 : ImpliesLD Law_94 Law_58 := fun α op hld h => (direct_91_58 α op hld (direct_103_91 α op hld (direct_90_103 α op hld (direct_94_90 α op hld h))))
theorem ld_imp_94_59 : ImpliesLD Law_94 Law_59 := fun α op hld h => (direct_58_59 α op hld (direct_91_58 α op hld (direct_103_91 α op hld (direct_90_103 α op hld (direct_94_90 α op hld h)))))
theorem ld_imp_94_60 : ImpliesLD Law_94 Law_60 := fun α op hld h => (direct_58_60 α op hld (direct_91_58 α op hld (direct_103_91 α op hld (direct_90_103 α op hld (direct_94_90 α op hld h)))))
theorem ld_imp_94_61 : ImpliesLD Law_94 Law_61 := fun α op hld h => (direct_59_61 α op hld (direct_58_59 α op hld (direct_91_58 α op hld (direct_103_91 α op hld (direct_90_103 α op hld (direct_94_90 α op hld h))))))
theorem ld_imp_94_62 : ImpliesLD Law_94 Law_62 := fun α op hld h => (direct_58_62 α op hld (direct_91_58 α op hld (direct_103_91 α op hld (direct_90_103 α op hld (direct_94_90 α op hld h)))))
theorem ld_imp_94_63 : ImpliesLD Law_94 Law_63 := fun α op hld h => (direct_4_63 α op hld (direct_94_4 α op hld h))
theorem ld_imp_94_64 : ImpliesLD Law_94 Law_64 := fun α op hld h => (direct_4_64 α op hld (direct_94_4 α op hld h))
theorem ld_imp_94_65 : ImpliesLD Law_94 Law_65 := fun α op hld h => (direct_4_65 α op hld (direct_94_4 α op hld h))
theorem ld_imp_94_66 : ImpliesLD Law_94 Law_66 := fun α op hld h => (direct_4_66 α op hld (direct_94_4 α op hld h))
theorem ld_imp_94_67 : ImpliesLD Law_94 Law_67 := fun α op hld h => (direct_4_67 α op hld (direct_94_4 α op hld h))
theorem ld_imp_94_68 : ImpliesLD Law_94 Law_68 := fun α op hld h => (direct_4_68 α op hld (direct_94_4 α op hld h))
theorem ld_imp_94_69 : ImpliesLD Law_94 Law_69 := fun α op hld h => (direct_4_69 α op hld (direct_94_4 α op hld h))
theorem ld_imp_94_70 : ImpliesLD Law_94 Law_70 := fun α op hld h => (direct_4_70 α op hld (direct_94_4 α op hld h))
theorem ld_imp_94_71 : ImpliesLD Law_94 Law_71 := fun α op hld h => (direct_4_71 α op hld (direct_94_4 α op hld h))
theorem ld_imp_94_72 : ImpliesLD Law_94 Law_72 := fun α op hld h => (direct_4_72 α op hld (direct_94_4 α op hld h))
theorem ld_imp_94_73 : ImpliesLD Law_94 Law_73 := fun α op hld h => (direct_4_73 α op hld (direct_94_4 α op hld h))
theorem ld_imp_94_74 : ImpliesLD Law_94 Law_74 := fun α op hld h => (direct_4_74 α op hld (direct_94_4 α op hld h))
theorem ld_nonimp_94_75 : NotImpliesLD Law_94 Law_75 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_94 witRefutes_24_75
theorem ld_nonimp_94_76 : NotImpliesLD Law_94 Law_76 := not_implies_of_model witOp_33 witIsLD_33 witHolds_33_94 witRefutes_33_76
theorem ld_nonimp_94_77 : NotImpliesLD Law_94 Law_77 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_94 witRefutes_24_77
theorem ld_nonimp_94_78 : NotImpliesLD Law_94 Law_78 := not_implies_of_model witOp_38 witIsLD_38 witHolds_38_94 witRefutes_38_78
theorem ld_nonimp_94_79 : NotImpliesLD Law_94 Law_79 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_94 witRefutes_24_79
theorem ld_nonimp_94_80 : NotImpliesLD Law_94 Law_80 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_94 witRefutes_24_80
theorem ld_nonimp_94_81 : NotImpliesLD Law_94 Law_81 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_94 witRefutes_0_81
theorem ld_nonimp_94_82 : NotImpliesLD Law_94 Law_82 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_94 witRefutes_0_82
theorem ld_nonimp_94_83 : NotImpliesLD Law_94 Law_83 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_94 witRefutes_0_83
theorem ld_nonimp_94_84 : NotImpliesLD Law_94 Law_84 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_94 witRefutes_0_84
theorem ld_nonimp_94_85 : NotImpliesLD Law_94 Law_85 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_94 witRefutes_24_85
theorem ld_nonimp_94_86 : NotImpliesLD Law_94 Law_86 := not_implies_of_model witOp_33 witIsLD_33 witHolds_33_94 witRefutes_33_86
theorem ld_nonimp_94_87 : NotImpliesLD Law_94 Law_87 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_94 witRefutes_24_87
theorem ld_nonimp_94_88 : NotImpliesLD Law_94 Law_88 := not_implies_of_model witOp_38 witIsLD_38 witHolds_38_94 witRefutes_38_88
theorem ld_nonimp_94_89 : NotImpliesLD Law_94 Law_89 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_94 witRefutes_0_89
theorem ld_imp_94_90 : ImpliesLD Law_94 Law_90 := direct_94_90
theorem ld_imp_94_91 : ImpliesLD Law_94 Law_91 := fun α op hld h => (direct_103_91 α op hld (direct_90_103 α op hld (direct_94_90 α op hld h)))
theorem ld_nonimp_94_92 : NotImpliesLD Law_94 Law_92 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_94 witRefutes_0_92
theorem ld_nonimp_94_93 : NotImpliesLD Law_94 Law_93 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_94 witRefutes_0_93
theorem ld_imp_94_95 : ImpliesLD Law_94 Law_95 := direct_94_95
theorem ld_nonimp_94_96 : NotImpliesLD Law_94 Law_96 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_94 witRefutes_0_96
theorem ld_nonimp_94_97 : NotImpliesLD Law_94 Law_97 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_94 witRefutes_0_97
theorem ld_nonimp_94_98 : NotImpliesLD Law_94 Law_98 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_94 witRefutes_0_98
theorem ld_imp_94_99 : ImpliesLD Law_94 Law_99 := fun α op hld h => (direct_58_99 α op hld (direct_91_58 α op hld (direct_103_91 α op hld (direct_90_103 α op hld (direct_94_90 α op hld h)))))
theorem ld_imp_94_100 : ImpliesLD Law_94 Law_100 := fun α op hld h => (direct_91_100 α op hld (direct_103_91 α op hld (direct_90_103 α op hld (direct_94_90 α op hld h))))
theorem ld_nonimp_94_101 : NotImpliesLD Law_94 Law_101 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_94 witRefutes_0_101
theorem ld_nonimp_94_102 : NotImpliesLD Law_94 Law_102 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_94 witRefutes_0_102
theorem ld_imp_94_103 : ImpliesLD Law_94 Law_103 := fun α op hld h => (direct_90_103 α op hld (direct_94_90 α op hld h))
theorem ld_nonimp_94_104 : NotImpliesLD Law_94 Law_104 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_94 witRefutes_1_104
theorem ld_nonimp_94_105 : NotImpliesLD Law_94 Law_105 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_94 witRefutes_1_105
theorem ld_nonimp_94_106 : NotImpliesLD Law_94 Law_106 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_94 witRefutes_0_106
theorem ld_nonimp_94_107 : NotImpliesLD Law_94 Law_107 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_94 witRefutes_1_107
theorem ld_nonimp_94_108 : NotImpliesLD Law_94 Law_108 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_94 witRefutes_1_108
theorem ld_nonimp_94_109 : NotImpliesLD Law_94 Law_109 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_94 witRefutes_1_109
theorem ld_nonimp_94_110 : NotImpliesLD Law_94 Law_110 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_94 witRefutes_24_110
theorem ld_imp_94_111 : ImpliesLD Law_94 Law_111 := fun α op hld h => (direct_6_111 α op hld (direct_94_6 α op hld h))
theorem ld_nonimp_94_112 : NotImpliesLD Law_94 Law_112 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_94 witRefutes_24_112
theorem ld_nonimp_94_113 : NotImpliesLD Law_94 Law_113 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_94 witRefutes_24_113
theorem ld_nonimp_94_114 : NotImpliesLD Law_94 Law_114 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_94 witRefutes_0_114
theorem ld_nonimp_94_115 : NotImpliesLD Law_94 Law_115 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_94 witRefutes_0_115
theorem ld_nonimp_94_116 : NotImpliesLD Law_94 Law_116 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_94 witRefutes_1_116
theorem ld_nonimp_94_117 : NotImpliesLD Law_94 Law_117 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_94 witRefutes_0_117
theorem ld_nonimp_94_118 : NotImpliesLD Law_94 Law_118 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_94 witRefutes_0_118
theorem ld_nonimp_94_119 : NotImpliesLD Law_94 Law_119 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_94 witRefutes_0_119
theorem ld_nonimp_94_120 : NotImpliesLD Law_94 Law_120 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_94 witRefutes_1_120
theorem ld_nonimp_94_121 : NotImpliesLD Law_94 Law_121 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_94 witRefutes_1_121
theorem ld_nonimp_94_122 : NotImpliesLD Law_94 Law_122 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_94 witRefutes_1_122
theorem ld_nonimp_94_123 : NotImpliesLD Law_94 Law_123 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_94 witRefutes_1_123
theorem ld_nonimp_94_124 : NotImpliesLD Law_94 Law_124 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_94 witRefutes_1_124
theorem ld_nonimp_94_125 : NotImpliesLD Law_94 Law_125 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_94 witRefutes_1_125
theorem ld_nonimp_94_126 : NotImpliesLD Law_94 Law_126 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_94 witRefutes_1_126
theorem ld_nonimp_94_127 : NotImpliesLD Law_94 Law_127 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_94 witRefutes_1_127
theorem ld_nonimp_94_128 : NotImpliesLD Law_94 Law_128 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_94 witRefutes_1_128
theorem ld_nonimp_94_129 : NotImpliesLD Law_94 Law_129 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_94 witRefutes_1_129
theorem ld_nonimp_94_130 : NotImpliesLD Law_94 Law_130 := not_implies_of_model hall81Op hall81_isLD hall81_holds_94 hall81_refutes_130
theorem ld_imp_94_131 : ImpliesLD Law_94 Law_131 := fun α op hld h => (direct_6_131 α op hld (direct_94_6 α op hld h))
theorem ld_nonimp_94_132 : NotImpliesLD Law_94 Law_132 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_94 witRefutes_1_132
theorem ld_nonimp_94_133 : NotImpliesLD Law_94 Law_133 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_94 witRefutes_1_133
theorem ld_nonimp_94_134 : NotImpliesLD Law_94 Law_134 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_94 witRefutes_1_134
theorem ld_nonimp_94_135 : NotImpliesLD Law_94 Law_135 := not_implies_of_model witOp_33 witIsLD_33 witHolds_33_94 witRefutes_33_135
theorem ld_nonimp_94_136 : NotImpliesLD Law_94 Law_136 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_94 witRefutes_1_136
theorem ld_nonimp_94_137 : NotImpliesLD Law_94 Law_137 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_94 witRefutes_0_137
theorem ld_nonimp_94_138 : NotImpliesLD Law_94 Law_138 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_94 witRefutes_0_138
theorem ld_nonimp_94_139 : NotImpliesLD Law_94 Law_139 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_94 witRefutes_0_139
theorem ld_nonimp_94_140 : NotImpliesLD Law_94 Law_140 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_94 witRefutes_1_140
theorem ld_nonimp_94_141 : NotImpliesLD Law_94 Law_141 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_94 witRefutes_1_141
theorem ld_nonimp_94_142 : NotImpliesLD Law_94 Law_142 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_94 witRefutes_1_142
theorem ld_nonimp_94_143 : NotImpliesLD Law_94 Law_143 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_94 witRefutes_0_143
theorem ld_nonimp_94_144 : NotImpliesLD Law_94 Law_144 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_94 witRefutes_24_144
theorem ld_imp_94_145 : ImpliesLD Law_94 Law_145 := fun α op hld h => (direct_6_145 α op hld (direct_94_6 α op hld h))
theorem ld_imp_94_146 : ImpliesLD Law_94 Law_146 := fun α op hld h => (direct_6_146 α op hld (direct_94_6 α op hld h))
theorem ld_nonimp_94_147 : NotImpliesLD Law_94 Law_147 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_94 witRefutes_1_147
theorem ld_nonimp_94_148 : NotImpliesLD Law_94 Law_148 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_94 witRefutes_1_148
theorem ld_nonimp_94_149 : NotImpliesLD Law_94 Law_149 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_94 witRefutes_0_149
theorem ld_nonimp_94_150 : NotImpliesLD Law_94 Law_150 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_94 witRefutes_0_150
theorem ld_nonimp_94_151 : NotImpliesLD Law_94 Law_151 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_94 witRefutes_0_151
theorem ld_imp_94_152 : ImpliesLD Law_94 Law_152 := fun α op hld h => (direct_0_152 α op hld (direct_94_0 α op hld h))
theorem ld_nonimp_94_153 : NotImpliesLD Law_94 Law_153 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_94 witRefutes_24_153
theorem ld_nonimp_94_154 : NotImpliesLD Law_94 Law_154 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_94 witRefutes_0_154
theorem ld_nonimp_94_155 : NotImpliesLD Law_94 Law_155 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_94 witRefutes_1_155
theorem ld_nonimp_94_156 : NotImpliesLD Law_94 Law_156 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_94 witRefutes_1_156
theorem ld_nonimp_94_157 : NotImpliesLD Law_94 Law_157 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_94 witRefutes_1_157
theorem ld_imp_95_0 : ImpliesLD Law_95 Law_0 := direct_95_0
theorem ld_nonimp_95_1 : NotImpliesLD Law_95 Law_1 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_95 witRefutes_0_1
theorem ld_nonimp_95_2 : NotImpliesLD Law_95 Law_2 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_95 witRefutes_0_2
theorem ld_nonimp_95_3 : NotImpliesLD Law_95 Law_3 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_95 witRefutes_0_3
theorem ld_imp_95_4 : ImpliesLD Law_95 Law_4 := direct_95_4
theorem ld_nonimp_95_5 : NotImpliesLD Law_95 Law_5 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_95 witRefutes_24_5
theorem ld_imp_95_6 : ImpliesLD Law_95 Law_6 := direct_95_6
theorem ld_nonimp_95_7 : NotImpliesLD Law_95 Law_7 := not_implies_of_model hall81Op hall81_isLD hall81_holds_95 hall81_refutes_7
theorem ld_nonimp_95_8 : NotImpliesLD Law_95 Law_8 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_95 witRefutes_0_8
theorem ld_nonimp_95_9 : NotImpliesLD Law_95 Law_9 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_95 witRefutes_0_9
theorem ld_nonimp_95_10 : NotImpliesLD Law_95 Law_10 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_95 witRefutes_1_10
theorem ld_nonimp_95_11 : NotImpliesLD Law_95 Law_11 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_95 witRefutes_1_11
theorem ld_nonimp_95_12 : NotImpliesLD Law_95 Law_12 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_95 witRefutes_1_12
theorem ld_nonimp_95_13 : NotImpliesLD Law_95 Law_13 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_95 witRefutes_1_13
theorem ld_nonimp_95_14 : NotImpliesLD Law_95 Law_14 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_95 witRefutes_1_14
theorem ld_nonimp_95_15 : NotImpliesLD Law_95 Law_15 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_95 witRefutes_0_15
theorem ld_nonimp_95_16 : NotImpliesLD Law_95 Law_16 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_95 witRefutes_0_16
theorem ld_nonimp_95_17 : NotImpliesLD Law_95 Law_17 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_95 witRefutes_0_17
theorem ld_nonimp_95_18 : NotImpliesLD Law_95 Law_18 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_95 witRefutes_24_18
theorem ld_nonimp_95_19 : NotImpliesLD Law_95 Law_19 := not_implies_of_model witOp_33 witIsLD_33 witHolds_33_95 witRefutes_33_19
theorem ld_nonimp_95_20 : NotImpliesLD Law_95 Law_20 := not_implies_of_model witOp_38 witIsLD_38 witHolds_38_95 witRefutes_38_20
theorem ld_nonimp_95_21 : NotImpliesLD Law_95 Law_21 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_95 witRefutes_24_21
theorem ld_nonimp_95_22 : NotImpliesLD Law_95 Law_22 := not_implies_of_model witOp_33 witIsLD_33 witHolds_33_95 witRefutes_33_22
theorem ld_nonimp_95_23 : NotImpliesLD Law_95 Law_23 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_95 witRefutes_24_23
theorem ld_nonimp_95_24 : NotImpliesLD Law_95 Law_24 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_95 witRefutes_0_24
theorem ld_nonimp_95_25 : NotImpliesLD Law_95 Law_25 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_95 witRefutes_24_25
theorem ld_nonimp_95_26 : NotImpliesLD Law_95 Law_26 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_95 witRefutes_24_26
theorem ld_nonimp_95_27 : NotImpliesLD Law_95 Law_27 := not_implies_of_model witOp_33 witIsLD_33 witHolds_33_95 witRefutes_33_27
theorem ld_nonimp_95_28 : NotImpliesLD Law_95 Law_28 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_95 witRefutes_24_28
theorem ld_nonimp_95_29 : NotImpliesLD Law_95 Law_29 := not_implies_of_model witOp_38 witIsLD_38 witHolds_38_95 witRefutes_38_29
theorem ld_nonimp_95_30 : NotImpliesLD Law_95 Law_30 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_95 witRefutes_24_30
theorem ld_nonimp_95_31 : NotImpliesLD Law_95 Law_31 := not_implies_of_model witOp_38 witIsLD_38 witHolds_38_95 witRefutes_38_31
theorem ld_nonimp_95_32 : NotImpliesLD Law_95 Law_32 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_95 witRefutes_24_32
theorem ld_nonimp_95_33 : NotImpliesLD Law_95 Law_33 := not_implies_of_model witOp_33 witIsLD_33 witHolds_33_95 witRefutes_33_33
theorem ld_nonimp_95_34 : NotImpliesLD Law_95 Law_34 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_95 witRefutes_24_34
theorem ld_nonimp_95_35 : NotImpliesLD Law_95 Law_35 := not_implies_of_model witOp_38 witIsLD_38 witHolds_38_95 witRefutes_38_35
theorem ld_nonimp_95_36 : NotImpliesLD Law_95 Law_36 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_95 witRefutes_24_36
theorem ld_nonimp_95_37 : NotImpliesLD Law_95 Law_37 := not_implies_of_model witOp_33 witIsLD_33 witHolds_33_95 witRefutes_33_37
theorem ld_nonimp_95_38 : NotImpliesLD Law_95 Law_38 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_95 witRefutes_24_38
theorem ld_nonimp_95_39 : NotImpliesLD Law_95 Law_39 := not_implies_of_model witOp_38 witIsLD_38 witHolds_38_95 witRefutes_38_39
theorem ld_nonimp_95_40 : NotImpliesLD Law_95 Law_40 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_95 witRefutes_24_40
theorem ld_nonimp_95_41 : NotImpliesLD Law_95 Law_41 := not_implies_of_model witOp_33 witIsLD_33 witHolds_33_95 witRefutes_33_41
theorem ld_nonimp_95_42 : NotImpliesLD Law_95 Law_42 := not_implies_of_model witOp_38 witIsLD_38 witHolds_38_95 witRefutes_38_42
theorem ld_nonimp_95_43 : NotImpliesLD Law_95 Law_43 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_95 witRefutes_24_43
theorem ld_nonimp_95_44 : NotImpliesLD Law_95 Law_44 := not_implies_of_model witOp_33 witIsLD_33 witHolds_33_95 witRefutes_33_44
theorem ld_nonimp_95_45 : NotImpliesLD Law_95 Law_45 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_95 witRefutes_24_45
theorem ld_nonimp_95_46 : NotImpliesLD Law_95 Law_46 := not_implies_of_model witOp_38 witIsLD_38 witHolds_38_95 witRefutes_38_46
theorem ld_nonimp_95_47 : NotImpliesLD Law_95 Law_47 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_95 witRefutes_24_47
theorem ld_nonimp_95_48 : NotImpliesLD Law_95 Law_48 := not_implies_of_model witOp_33 witIsLD_33 witHolds_33_95 witRefutes_33_48
theorem ld_nonimp_95_49 : NotImpliesLD Law_95 Law_49 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_95 witRefutes_24_49
theorem ld_nonimp_95_50 : NotImpliesLD Law_95 Law_50 := not_implies_of_model witOp_33 witIsLD_33 witHolds_33_95 witRefutes_33_50
theorem ld_nonimp_95_51 : NotImpliesLD Law_95 Law_51 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_95 witRefutes_24_51
theorem ld_nonimp_95_52 : NotImpliesLD Law_95 Law_52 := not_implies_of_model witOp_38 witIsLD_38 witHolds_38_95 witRefutes_38_52
theorem ld_nonimp_95_53 : NotImpliesLD Law_95 Law_53 := not_implies_of_model witOp_33 witIsLD_33 witHolds_33_95 witRefutes_33_53
theorem ld_nonimp_95_54 : NotImpliesLD Law_95 Law_54 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_95 witRefutes_0_54
theorem ld_nonimp_95_55 : NotImpliesLD Law_95 Law_55 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_95 witRefutes_0_55
theorem ld_nonimp_95_56 : NotImpliesLD Law_95 Law_56 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_95 witRefutes_0_56
theorem ld_nonimp_95_57 : NotImpliesLD Law_95 Law_57 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_95 witRefutes_0_57
theorem ld_imp_95_58 : ImpliesLD Law_95 Law_58 := fun α op hld h => (direct_91_58 α op hld (direct_103_91 α op hld (direct_90_103 α op hld (direct_95_90 α op hld h))))
theorem ld_imp_95_59 : ImpliesLD Law_95 Law_59 := fun α op hld h => (direct_58_59 α op hld (direct_91_58 α op hld (direct_103_91 α op hld (direct_90_103 α op hld (direct_95_90 α op hld h)))))
theorem ld_imp_95_60 : ImpliesLD Law_95 Law_60 := fun α op hld h => (direct_58_60 α op hld (direct_91_58 α op hld (direct_103_91 α op hld (direct_90_103 α op hld (direct_95_90 α op hld h)))))
theorem ld_imp_95_61 : ImpliesLD Law_95 Law_61 := fun α op hld h => (direct_59_61 α op hld (direct_58_59 α op hld (direct_91_58 α op hld (direct_103_91 α op hld (direct_90_103 α op hld (direct_95_90 α op hld h))))))
theorem ld_imp_95_62 : ImpliesLD Law_95 Law_62 := fun α op hld h => (direct_58_62 α op hld (direct_91_58 α op hld (direct_103_91 α op hld (direct_90_103 α op hld (direct_95_90 α op hld h)))))
theorem ld_imp_95_63 : ImpliesLD Law_95 Law_63 := fun α op hld h => (direct_4_63 α op hld (direct_95_4 α op hld h))
theorem ld_imp_95_64 : ImpliesLD Law_95 Law_64 := fun α op hld h => (direct_4_64 α op hld (direct_95_4 α op hld h))
theorem ld_imp_95_65 : ImpliesLD Law_95 Law_65 := fun α op hld h => (direct_4_65 α op hld (direct_95_4 α op hld h))
theorem ld_imp_95_66 : ImpliesLD Law_95 Law_66 := fun α op hld h => (direct_4_66 α op hld (direct_95_4 α op hld h))
theorem ld_imp_95_67 : ImpliesLD Law_95 Law_67 := fun α op hld h => (direct_4_67 α op hld (direct_95_4 α op hld h))
theorem ld_imp_95_68 : ImpliesLD Law_95 Law_68 := fun α op hld h => (direct_4_68 α op hld (direct_95_4 α op hld h))
theorem ld_imp_95_69 : ImpliesLD Law_95 Law_69 := fun α op hld h => (direct_4_69 α op hld (direct_95_4 α op hld h))
theorem ld_imp_95_70 : ImpliesLD Law_95 Law_70 := fun α op hld h => (direct_4_70 α op hld (direct_95_4 α op hld h))
theorem ld_imp_95_71 : ImpliesLD Law_95 Law_71 := fun α op hld h => (direct_4_71 α op hld (direct_95_4 α op hld h))
theorem ld_imp_95_72 : ImpliesLD Law_95 Law_72 := fun α op hld h => (direct_4_72 α op hld (direct_95_4 α op hld h))
theorem ld_imp_95_73 : ImpliesLD Law_95 Law_73 := fun α op hld h => (direct_4_73 α op hld (direct_95_4 α op hld h))
theorem ld_imp_95_74 : ImpliesLD Law_95 Law_74 := fun α op hld h => (direct_4_74 α op hld (direct_95_4 α op hld h))
theorem ld_nonimp_95_75 : NotImpliesLD Law_95 Law_75 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_95 witRefutes_24_75
theorem ld_nonimp_95_76 : NotImpliesLD Law_95 Law_76 := not_implies_of_model witOp_33 witIsLD_33 witHolds_33_95 witRefutes_33_76
theorem ld_nonimp_95_77 : NotImpliesLD Law_95 Law_77 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_95 witRefutes_24_77
theorem ld_nonimp_95_78 : NotImpliesLD Law_95 Law_78 := not_implies_of_model witOp_38 witIsLD_38 witHolds_38_95 witRefutes_38_78
theorem ld_nonimp_95_79 : NotImpliesLD Law_95 Law_79 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_95 witRefutes_24_79
theorem ld_nonimp_95_80 : NotImpliesLD Law_95 Law_80 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_95 witRefutes_24_80
theorem ld_nonimp_95_81 : NotImpliesLD Law_95 Law_81 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_95 witRefutes_0_81
theorem ld_nonimp_95_82 : NotImpliesLD Law_95 Law_82 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_95 witRefutes_0_82
theorem ld_nonimp_95_83 : NotImpliesLD Law_95 Law_83 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_95 witRefutes_0_83
theorem ld_nonimp_95_84 : NotImpliesLD Law_95 Law_84 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_95 witRefutes_0_84
theorem ld_nonimp_95_85 : NotImpliesLD Law_95 Law_85 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_95 witRefutes_24_85
theorem ld_nonimp_95_86 : NotImpliesLD Law_95 Law_86 := not_implies_of_model witOp_33 witIsLD_33 witHolds_33_95 witRefutes_33_86
theorem ld_nonimp_95_87 : NotImpliesLD Law_95 Law_87 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_95 witRefutes_24_87
theorem ld_nonimp_95_88 : NotImpliesLD Law_95 Law_88 := not_implies_of_model witOp_38 witIsLD_38 witHolds_38_95 witRefutes_38_88
theorem ld_nonimp_95_89 : NotImpliesLD Law_95 Law_89 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_95 witRefutes_0_89
theorem ld_imp_95_90 : ImpliesLD Law_95 Law_90 := direct_95_90
theorem ld_imp_95_91 : ImpliesLD Law_95 Law_91 := fun α op hld h => (direct_103_91 α op hld (direct_90_103 α op hld (direct_95_90 α op hld h)))
theorem ld_nonimp_95_92 : NotImpliesLD Law_95 Law_92 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_95 witRefutes_0_92
theorem ld_nonimp_95_93 : NotImpliesLD Law_95 Law_93 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_95 witRefutes_0_93
theorem ld_imp_95_94 : ImpliesLD Law_95 Law_94 := direct_95_94
theorem ld_nonimp_95_96 : NotImpliesLD Law_95 Law_96 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_95 witRefutes_0_96
theorem ld_nonimp_95_97 : NotImpliesLD Law_95 Law_97 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_95 witRefutes_0_97
theorem ld_nonimp_95_98 : NotImpliesLD Law_95 Law_98 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_95 witRefutes_0_98
theorem ld_imp_95_99 : ImpliesLD Law_95 Law_99 := fun α op hld h => (direct_58_99 α op hld (direct_91_58 α op hld (direct_103_91 α op hld (direct_90_103 α op hld (direct_95_90 α op hld h)))))
theorem ld_imp_95_100 : ImpliesLD Law_95 Law_100 := fun α op hld h => (direct_91_100 α op hld (direct_103_91 α op hld (direct_90_103 α op hld (direct_95_90 α op hld h))))
theorem ld_nonimp_95_101 : NotImpliesLD Law_95 Law_101 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_95 witRefutes_0_101
theorem ld_nonimp_95_102 : NotImpliesLD Law_95 Law_102 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_95 witRefutes_0_102
theorem ld_imp_95_103 : ImpliesLD Law_95 Law_103 := fun α op hld h => (direct_90_103 α op hld (direct_95_90 α op hld h))
theorem ld_nonimp_95_104 : NotImpliesLD Law_95 Law_104 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_95 witRefutes_1_104
theorem ld_nonimp_95_105 : NotImpliesLD Law_95 Law_105 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_95 witRefutes_1_105
theorem ld_nonimp_95_106 : NotImpliesLD Law_95 Law_106 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_95 witRefutes_0_106
theorem ld_nonimp_95_107 : NotImpliesLD Law_95 Law_107 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_95 witRefutes_1_107
theorem ld_nonimp_95_108 : NotImpliesLD Law_95 Law_108 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_95 witRefutes_1_108
theorem ld_nonimp_95_109 : NotImpliesLD Law_95 Law_109 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_95 witRefutes_1_109
theorem ld_nonimp_95_110 : NotImpliesLD Law_95 Law_110 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_95 witRefutes_24_110
theorem ld_imp_95_111 : ImpliesLD Law_95 Law_111 := fun α op hld h => (direct_6_111 α op hld (direct_95_6 α op hld h))
theorem ld_nonimp_95_112 : NotImpliesLD Law_95 Law_112 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_95 witRefutes_24_112
theorem ld_nonimp_95_113 : NotImpliesLD Law_95 Law_113 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_95 witRefutes_24_113
theorem ld_nonimp_95_114 : NotImpliesLD Law_95 Law_114 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_95 witRefutes_0_114
theorem ld_nonimp_95_115 : NotImpliesLD Law_95 Law_115 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_95 witRefutes_0_115
theorem ld_nonimp_95_116 : NotImpliesLD Law_95 Law_116 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_95 witRefutes_1_116
theorem ld_nonimp_95_117 : NotImpliesLD Law_95 Law_117 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_95 witRefutes_0_117
theorem ld_nonimp_95_118 : NotImpliesLD Law_95 Law_118 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_95 witRefutes_0_118
theorem ld_nonimp_95_119 : NotImpliesLD Law_95 Law_119 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_95 witRefutes_0_119
theorem ld_nonimp_95_120 : NotImpliesLD Law_95 Law_120 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_95 witRefutes_1_120
theorem ld_nonimp_95_121 : NotImpliesLD Law_95 Law_121 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_95 witRefutes_1_121
theorem ld_nonimp_95_122 : NotImpliesLD Law_95 Law_122 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_95 witRefutes_1_122
theorem ld_nonimp_95_123 : NotImpliesLD Law_95 Law_123 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_95 witRefutes_1_123
theorem ld_nonimp_95_124 : NotImpliesLD Law_95 Law_124 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_95 witRefutes_1_124
theorem ld_nonimp_95_125 : NotImpliesLD Law_95 Law_125 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_95 witRefutes_1_125
theorem ld_nonimp_95_126 : NotImpliesLD Law_95 Law_126 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_95 witRefutes_1_126
theorem ld_nonimp_95_127 : NotImpliesLD Law_95 Law_127 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_95 witRefutes_1_127
theorem ld_nonimp_95_128 : NotImpliesLD Law_95 Law_128 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_95 witRefutes_1_128
theorem ld_nonimp_95_129 : NotImpliesLD Law_95 Law_129 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_95 witRefutes_1_129
theorem ld_nonimp_95_130 : NotImpliesLD Law_95 Law_130 := not_implies_of_model hall81Op hall81_isLD hall81_holds_95 hall81_refutes_130
theorem ld_imp_95_131 : ImpliesLD Law_95 Law_131 := fun α op hld h => (direct_6_131 α op hld (direct_95_6 α op hld h))
theorem ld_nonimp_95_132 : NotImpliesLD Law_95 Law_132 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_95 witRefutes_1_132
theorem ld_nonimp_95_133 : NotImpliesLD Law_95 Law_133 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_95 witRefutes_1_133
theorem ld_nonimp_95_134 : NotImpliesLD Law_95 Law_134 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_95 witRefutes_1_134
theorem ld_nonimp_95_135 : NotImpliesLD Law_95 Law_135 := not_implies_of_model witOp_33 witIsLD_33 witHolds_33_95 witRefutes_33_135
theorem ld_nonimp_95_136 : NotImpliesLD Law_95 Law_136 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_95 witRefutes_1_136
theorem ld_nonimp_95_137 : NotImpliesLD Law_95 Law_137 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_95 witRefutes_0_137
theorem ld_nonimp_95_138 : NotImpliesLD Law_95 Law_138 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_95 witRefutes_0_138
theorem ld_nonimp_95_139 : NotImpliesLD Law_95 Law_139 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_95 witRefutes_0_139
theorem ld_nonimp_95_140 : NotImpliesLD Law_95 Law_140 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_95 witRefutes_1_140
theorem ld_nonimp_95_141 : NotImpliesLD Law_95 Law_141 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_95 witRefutes_1_141
theorem ld_nonimp_95_142 : NotImpliesLD Law_95 Law_142 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_95 witRefutes_1_142
theorem ld_nonimp_95_143 : NotImpliesLD Law_95 Law_143 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_95 witRefutes_0_143
theorem ld_nonimp_95_144 : NotImpliesLD Law_95 Law_144 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_95 witRefutes_24_144
theorem ld_imp_95_145 : ImpliesLD Law_95 Law_145 := fun α op hld h => (direct_6_145 α op hld (direct_95_6 α op hld h))
theorem ld_imp_95_146 : ImpliesLD Law_95 Law_146 := fun α op hld h => (direct_6_146 α op hld (direct_95_6 α op hld h))
theorem ld_nonimp_95_147 : NotImpliesLD Law_95 Law_147 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_95 witRefutes_1_147
theorem ld_nonimp_95_148 : NotImpliesLD Law_95 Law_148 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_95 witRefutes_1_148
theorem ld_nonimp_95_149 : NotImpliesLD Law_95 Law_149 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_95 witRefutes_0_149
theorem ld_nonimp_95_150 : NotImpliesLD Law_95 Law_150 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_95 witRefutes_0_150
theorem ld_nonimp_95_151 : NotImpliesLD Law_95 Law_151 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_95 witRefutes_0_151
theorem ld_imp_95_152 : ImpliesLD Law_95 Law_152 := fun α op hld h => (direct_0_152 α op hld (direct_95_0 α op hld h))
theorem ld_nonimp_95_153 : NotImpliesLD Law_95 Law_153 := not_implies_of_model witOp_24 witIsLD_24 witHolds_24_95 witRefutes_24_153
theorem ld_nonimp_95_154 : NotImpliesLD Law_95 Law_154 := not_implies_of_model witOp_0 witIsLD_0 witHolds_0_95 witRefutes_0_154
theorem ld_nonimp_95_155 : NotImpliesLD Law_95 Law_155 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_95 witRefutes_1_155
theorem ld_nonimp_95_156 : NotImpliesLD Law_95 Law_156 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_95 witRefutes_1_156
theorem ld_nonimp_95_157 : NotImpliesLD Law_95 Law_157 := not_implies_of_model witOp_1 witIsLD_1 witHolds_1_95 witRefutes_1_157

end SimplexLaver.LDAtlas
