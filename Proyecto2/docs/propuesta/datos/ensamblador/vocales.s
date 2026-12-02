	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_zca1p0_zcd1p0_zcf1p0"
	.file	"vocales.c"
	.file	1 "/tmp/claude-0/-home-claude/99825e5e-1609-5e9b-883b-485b4b5856d0/scratchpad/inv" "c/vocales.c"
	.text
	.globl	es_vocal                        # -- Begin function es_vocal
	.p2align	1
	.type	es_vocal,@function
es_vocal:                               # @es_vocal
.Lfunc_begin0:
	.loc	1 4 0                           # c/vocales.c:4:0
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	addi	s0, sp, 16
	.cfi_def_cfa s0, 0
                                        # kill: def $x11 killed $x10
	sb	a0, -9(s0)
.Ltmp0:
	.loc	1 5 12 prologue_end             # c/vocales.c:5:12
	lbu	a0, -9(s0)
	li	a2, 1
	li	a1, 97
	sw	a2, -16(s0)                     # 4-byte Folded Spill
	.loc	1 5 21 is_stmt 0                # c/vocales.c:5:21
	beq	a0, a1, .LBB0_5
	j	.LBB0_1
.LBB0_1:
	.loc	1 5 24                          # c/vocales.c:5:24
	lbu	a0, -9(s0)
	li	a2, 1
	li	a1, 101
	sw	a2, -16(s0)                     # 4-byte Folded Spill
	.loc	1 5 33                          # c/vocales.c:5:33
	beq	a0, a1, .LBB0_5
	j	.LBB0_2
.LBB0_2:
	.loc	1 5 36                          # c/vocales.c:5:36
	lbu	a0, -9(s0)
	li	a2, 1
	li	a1, 105
	sw	a2, -16(s0)                     # 4-byte Folded Spill
	.loc	1 5 45                          # c/vocales.c:5:45
	beq	a0, a1, .LBB0_5
	j	.LBB0_3
.LBB0_3:
	.loc	1 5 48                          # c/vocales.c:5:48
	lbu	a0, -9(s0)
	li	a2, 1
	li	a1, 111
	sw	a2, -16(s0)                     # 4-byte Folded Spill
	.loc	1 5 57                          # c/vocales.c:5:57
	beq	a0, a1, .LBB0_5
	j	.LBB0_4
.LBB0_4:
	.loc	1 5 60                          # c/vocales.c:5:60
	lbu	a0, -9(s0)
	.loc	1 5 62                          # c/vocales.c:5:62
	addi	a0, a0, -117
	seqz	a0, a0
	sw	a0, -16(s0)                     # 4-byte Folded Spill
	.loc	1 5 57                          # c/vocales.c:5:57
	j	.LBB0_5
.LBB0_5:
	.loc	1 0 57                          # c/vocales.c:0:57
	lw	a0, -16(s0)                     # 4-byte Folded Reload
	.loc	1 5 57                          # c/vocales.c:5:57
	andi	a0, a0, 1
	.cfi_def_cfa sp, 16
	.loc	1 5 5 epilogue_begin            # c/vocales.c:5:5
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	.cfi_restore ra
	.cfi_restore s0
	addi	sp, sp, 16
	.cfi_def_cfa_offset 0
	ret
.Ltmp1:
.Lfunc_end0:
	.size	es_vocal, .Lfunc_end0-es_vocal
	.cfi_endproc
                                        # -- End function
	.globl	main                            # -- Begin function main
	.p2align	1
	.type	main,@function
main:                                   # @main
.Lfunc_begin1:
	.loc	1 8 0 is_stmt 1                 # c/vocales.c:8:0
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -16
	.cfi_def_cfa_offset 16
	sw	ra, 12(sp)                      # 4-byte Folded Spill
	sw	s0, 8(sp)                       # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	addi	s0, sp, 16
	.cfi_def_cfa s0, 0
.Ltmp2:
	.loc	1 9 12 prologue_end             # c/vocales.c:9:12
	lui	a1, %hi(cuenta)
	li	a0, 0
	sw	a0, %lo(cuenta)(a1)
.Ltmp3:
	.loc	1 10 14                         # c/vocales.c:10:14
	sw	a0, -12(s0)
	.loc	1 10 10 is_stmt 0               # c/vocales.c:10:10
	j	.LBB1_1
.LBB1_1:                                # =>This Inner Loop Header: Depth=1
.Ltmp4:
	.loc	1 10 27                         # c/vocales.c:10:27
	lw	a1, -12(s0)
	.loc	1 10 21                         # c/vocales.c:10:21
	lui	a0, %hi(texto)
	addi	a0, a0, %lo(texto)
	add	a0, a0, a1
	lbu	a0, 0(a0)
.Ltmp5:
	.loc	1 10 5                          # c/vocales.c:10:5
	beqz	a0, .LBB1_6
	j	.LBB1_2
.LBB1_2:                                #   in Loop: Header=BB1_1 Depth=1
.Ltmp6:
	.loc	1 11 28 is_stmt 1               # c/vocales.c:11:28
	lw	a1, -12(s0)
	.loc	1 11 22 is_stmt 0               # c/vocales.c:11:22
	lui	a0, %hi(texto)
	addi	a0, a0, %lo(texto)
	add	a0, a0, a1
	lbu	a0, 0(a0)
	.loc	1 11 13                         # c/vocales.c:11:13
	call	es_vocal
	beqz	a0, .LBB1_4
	j	.LBB1_3
.LBB1_3:                                #   in Loop: Header=BB1_1 Depth=1
	.loc	1 12 19 is_stmt 1               # c/vocales.c:12:19
	lui	a1, %hi(cuenta)
	lw	a0, %lo(cuenta)(a1)
	addi	a0, a0, 1
	sw	a0, %lo(cuenta)(a1)
	.loc	1 12 13 is_stmt 0               # c/vocales.c:12:13
	j	.LBB1_4
.LBB1_4:                                #   in Loop: Header=BB1_1 Depth=1
	.loc	1 11 30 is_stmt 1               # c/vocales.c:11:30
	j	.LBB1_5
.Ltmp7:
.LBB1_5:                                #   in Loop: Header=BB1_1 Depth=1
	.loc	1 10 40                         # c/vocales.c:10:40
	lw	a0, -12(s0)
	addi	a0, a0, 1
	sw	a0, -12(s0)
	.loc	1 10 5 is_stmt 0                # c/vocales.c:10:5
	j	.LBB1_1
.Ltmp8:
.LBB1_6:
	.loc	1 13 12 is_stmt 1               # c/vocales.c:13:12
	lui	a0, %hi(cuenta)
	lw	a0, %lo(cuenta)(a0)
	.cfi_def_cfa sp, 16
	.loc	1 13 5 epilogue_begin is_stmt 0 # c/vocales.c:13:5
	lw	ra, 12(sp)                      # 4-byte Folded Reload
	lw	s0, 8(sp)                       # 4-byte Folded Reload
	.cfi_restore ra
	.cfi_restore s0
	addi	sp, sp, 16
	.cfi_def_cfa_offset 0
	ret
.Ltmp9:
.Lfunc_end1:
	.size	main, .Lfunc_end1-main
	.cfi_endproc
                                        # -- End function
	.type	texto,@object                   # @texto
	.section	.rodata,"a",@progbits
	.globl	texto
texto:
	.asciz	"arquitectura de computadores segmentada"
	.size	texto, 40

	.type	cuenta,@object                  # @cuenta
	.bss
	.globl	cuenta
	.p2align	2, 0x0
cuenta:
	.word	0                               # 0x0
	.size	cuenta, 4

	.section	.debug_abbrev,"",@progbits
	.byte	1                               # Abbreviation Code
	.byte	17                              # DW_TAG_compile_unit
	.byte	1                               # DW_CHILDREN_yes
	.byte	37                              # DW_AT_producer
	.byte	14                              # DW_FORM_strp
	.byte	19                              # DW_AT_language
	.byte	5                               # DW_FORM_data2
	.byte	3                               # DW_AT_name
	.byte	14                              # DW_FORM_strp
	.byte	16                              # DW_AT_stmt_list
	.byte	23                              # DW_FORM_sec_offset
	.byte	27                              # DW_AT_comp_dir
	.byte	14                              # DW_FORM_strp
	.byte	17                              # DW_AT_low_pc
	.byte	1                               # DW_FORM_addr
	.byte	18                              # DW_AT_high_pc
	.byte	6                               # DW_FORM_data4
	.byte	0                               # EOM(1)
	.byte	0                               # EOM(2)
	.byte	2                               # Abbreviation Code
	.byte	52                              # DW_TAG_variable
	.byte	0                               # DW_CHILDREN_no
	.byte	3                               # DW_AT_name
	.byte	14                              # DW_FORM_strp
	.byte	73                              # DW_AT_type
	.byte	19                              # DW_FORM_ref4
	.byte	63                              # DW_AT_external
	.byte	25                              # DW_FORM_flag_present
	.byte	58                              # DW_AT_decl_file
	.byte	11                              # DW_FORM_data1
	.byte	59                              # DW_AT_decl_line
	.byte	11                              # DW_FORM_data1
	.byte	2                               # DW_AT_location
	.byte	24                              # DW_FORM_exprloc
	.byte	0                               # EOM(1)
	.byte	0                               # EOM(2)
	.byte	3                               # Abbreviation Code
	.byte	1                               # DW_TAG_array_type
	.byte	1                               # DW_CHILDREN_yes
	.byte	73                              # DW_AT_type
	.byte	19                              # DW_FORM_ref4
	.byte	0                               # EOM(1)
	.byte	0                               # EOM(2)
	.byte	4                               # Abbreviation Code
	.byte	33                              # DW_TAG_subrange_type
	.byte	0                               # DW_CHILDREN_no
	.byte	73                              # DW_AT_type
	.byte	19                              # DW_FORM_ref4
	.byte	55                              # DW_AT_count
	.byte	11                              # DW_FORM_data1
	.byte	0                               # EOM(1)
	.byte	0                               # EOM(2)
	.byte	5                               # Abbreviation Code
	.byte	38                              # DW_TAG_const_type
	.byte	0                               # DW_CHILDREN_no
	.byte	73                              # DW_AT_type
	.byte	19                              # DW_FORM_ref4
	.byte	0                               # EOM(1)
	.byte	0                               # EOM(2)
	.byte	6                               # Abbreviation Code
	.byte	36                              # DW_TAG_base_type
	.byte	0                               # DW_CHILDREN_no
	.byte	3                               # DW_AT_name
	.byte	14                              # DW_FORM_strp
	.byte	62                              # DW_AT_encoding
	.byte	11                              # DW_FORM_data1
	.byte	11                              # DW_AT_byte_size
	.byte	11                              # DW_FORM_data1
	.byte	0                               # EOM(1)
	.byte	0                               # EOM(2)
	.byte	7                               # Abbreviation Code
	.byte	36                              # DW_TAG_base_type
	.byte	0                               # DW_CHILDREN_no
	.byte	3                               # DW_AT_name
	.byte	14                              # DW_FORM_strp
	.byte	11                              # DW_AT_byte_size
	.byte	11                              # DW_FORM_data1
	.byte	62                              # DW_AT_encoding
	.byte	11                              # DW_FORM_data1
	.byte	0                               # EOM(1)
	.byte	0                               # EOM(2)
	.byte	8                               # Abbreviation Code
	.byte	46                              # DW_TAG_subprogram
	.byte	1                               # DW_CHILDREN_yes
	.byte	17                              # DW_AT_low_pc
	.byte	1                               # DW_FORM_addr
	.byte	18                              # DW_AT_high_pc
	.byte	6                               # DW_FORM_data4
	.byte	64                              # DW_AT_frame_base
	.byte	24                              # DW_FORM_exprloc
	.byte	3                               # DW_AT_name
	.byte	14                              # DW_FORM_strp
	.byte	58                              # DW_AT_decl_file
	.byte	11                              # DW_FORM_data1
	.byte	59                              # DW_AT_decl_line
	.byte	11                              # DW_FORM_data1
	.byte	39                              # DW_AT_prototyped
	.byte	25                              # DW_FORM_flag_present
	.byte	73                              # DW_AT_type
	.byte	19                              # DW_FORM_ref4
	.byte	63                              # DW_AT_external
	.byte	25                              # DW_FORM_flag_present
	.byte	0                               # EOM(1)
	.byte	0                               # EOM(2)
	.byte	9                               # Abbreviation Code
	.byte	5                               # DW_TAG_formal_parameter
	.byte	0                               # DW_CHILDREN_no
	.byte	2                               # DW_AT_location
	.byte	24                              # DW_FORM_exprloc
	.byte	3                               # DW_AT_name
	.byte	14                              # DW_FORM_strp
	.byte	58                              # DW_AT_decl_file
	.byte	11                              # DW_FORM_data1
	.byte	59                              # DW_AT_decl_line
	.byte	11                              # DW_FORM_data1
	.byte	73                              # DW_AT_type
	.byte	19                              # DW_FORM_ref4
	.byte	0                               # EOM(1)
	.byte	0                               # EOM(2)
	.byte	10                              # Abbreviation Code
	.byte	46                              # DW_TAG_subprogram
	.byte	1                               # DW_CHILDREN_yes
	.byte	17                              # DW_AT_low_pc
	.byte	1                               # DW_FORM_addr
	.byte	18                              # DW_AT_high_pc
	.byte	6                               # DW_FORM_data4
	.byte	64                              # DW_AT_frame_base
	.byte	24                              # DW_FORM_exprloc
	.byte	3                               # DW_AT_name
	.byte	14                              # DW_FORM_strp
	.byte	58                              # DW_AT_decl_file
	.byte	11                              # DW_FORM_data1
	.byte	59                              # DW_AT_decl_line
	.byte	11                              # DW_FORM_data1
	.byte	73                              # DW_AT_type
	.byte	19                              # DW_FORM_ref4
	.byte	63                              # DW_AT_external
	.byte	25                              # DW_FORM_flag_present
	.byte	0                               # EOM(1)
	.byte	0                               # EOM(2)
	.byte	11                              # Abbreviation Code
	.byte	11                              # DW_TAG_lexical_block
	.byte	1                               # DW_CHILDREN_yes
	.byte	17                              # DW_AT_low_pc
	.byte	1                               # DW_FORM_addr
	.byte	18                              # DW_AT_high_pc
	.byte	6                               # DW_FORM_data4
	.byte	0                               # EOM(1)
	.byte	0                               # EOM(2)
	.byte	12                              # Abbreviation Code
	.byte	52                              # DW_TAG_variable
	.byte	0                               # DW_CHILDREN_no
	.byte	2                               # DW_AT_location
	.byte	24                              # DW_FORM_exprloc
	.byte	3                               # DW_AT_name
	.byte	14                              # DW_FORM_strp
	.byte	58                              # DW_AT_decl_file
	.byte	11                              # DW_FORM_data1
	.byte	59                              # DW_AT_decl_line
	.byte	11                              # DW_FORM_data1
	.byte	73                              # DW_AT_type
	.byte	19                              # DW_FORM_ref4
	.byte	0                               # EOM(1)
	.byte	0                               # EOM(2)
	.byte	0                               # EOM(3)
	.section	.debug_info,"",@progbits
.Lcu_begin0:
	.word	.Ldebug_info_end0-.Ldebug_info_start0 # Length of Unit
.Ldebug_info_start0:
	.half	4                               # DWARF version number
	.word	.debug_abbrev                   # Offset Into Abbrev. Section
	.byte	4                               # Address Size (in bytes)
	.byte	1                               # Abbrev [1] 0xb:0xb6 DW_TAG_compile_unit
	.word	.Linfo_string0                  # DW_AT_producer
	.half	29                              # DW_AT_language
	.word	.Linfo_string1                  # DW_AT_name
	.word	.Lline_table_start0             # DW_AT_stmt_list
	.word	.Linfo_string2                  # DW_AT_comp_dir
	.word	.Lfunc_begin0                   # DW_AT_low_pc
	.word	.Lfunc_end1-.Lfunc_begin0       # DW_AT_high_pc
	.byte	2                               # Abbrev [2] 0x26:0x11 DW_TAG_variable
	.word	.Linfo_string3                  # DW_AT_name
	.word	55                              # DW_AT_type
                                        # DW_AT_external
	.byte	1                               # DW_AT_decl_file
	.byte	1                               # DW_AT_decl_line
	.byte	5                               # DW_AT_location
	.byte	3
	.word	texto
	.byte	3                               # Abbrev [3] 0x37:0xc DW_TAG_array_type
	.word	67                              # DW_AT_type
	.byte	4                               # Abbrev [4] 0x3c:0x6 DW_TAG_subrange_type
	.word	79                              # DW_AT_type
	.byte	40                              # DW_AT_count
	.byte	0                               # End Of Children Mark
	.byte	5                               # Abbrev [5] 0x43:0x5 DW_TAG_const_type
	.word	72                              # DW_AT_type
	.byte	6                               # Abbrev [6] 0x48:0x7 DW_TAG_base_type
	.word	.Linfo_string4                  # DW_AT_name
	.byte	8                               # DW_AT_encoding
	.byte	1                               # DW_AT_byte_size
	.byte	7                               # Abbrev [7] 0x4f:0x7 DW_TAG_base_type
	.word	.Linfo_string5                  # DW_AT_name
	.byte	8                               # DW_AT_byte_size
	.byte	7                               # DW_AT_encoding
	.byte	2                               # Abbrev [2] 0x56:0x11 DW_TAG_variable
	.word	.Linfo_string6                  # DW_AT_name
	.word	103                             # DW_AT_type
                                        # DW_AT_external
	.byte	1                               # DW_AT_decl_file
	.byte	2                               # DW_AT_decl_line
	.byte	5                               # DW_AT_location
	.byte	3
	.word	cuenta
	.byte	6                               # Abbrev [6] 0x67:0x7 DW_TAG_base_type
	.word	.Linfo_string7                  # DW_AT_name
	.byte	5                               # DW_AT_encoding
	.byte	4                               # DW_AT_byte_size
	.byte	8                               # Abbrev [8] 0x6e:0x24 DW_TAG_subprogram
	.word	.Lfunc_begin0                   # DW_AT_low_pc
	.word	.Lfunc_end0-.Lfunc_begin0       # DW_AT_high_pc
	.byte	1                               # DW_AT_frame_base
	.byte	88
	.word	.Linfo_string8                  # DW_AT_name
	.byte	1                               # DW_AT_decl_file
	.byte	4                               # DW_AT_decl_line
                                        # DW_AT_prototyped
	.word	103                             # DW_AT_type
                                        # DW_AT_external
	.byte	9                               # Abbrev [9] 0x83:0xe DW_TAG_formal_parameter
	.byte	2                               # DW_AT_location
	.byte	145
	.byte	119
	.word	.Linfo_string10                 # DW_AT_name
	.byte	1                               # DW_AT_decl_file
	.byte	4                               # DW_AT_decl_line
	.word	72                              # DW_AT_type
	.byte	0                               # End Of Children Mark
	.byte	10                              # Abbrev [10] 0x92:0x2e DW_TAG_subprogram
	.word	.Lfunc_begin1                   # DW_AT_low_pc
	.word	.Lfunc_end1-.Lfunc_begin1       # DW_AT_high_pc
	.byte	1                               # DW_AT_frame_base
	.byte	88
	.word	.Linfo_string9                  # DW_AT_name
	.byte	1                               # DW_AT_decl_file
	.byte	8                               # DW_AT_decl_line
	.word	103                             # DW_AT_type
                                        # DW_AT_external
	.byte	11                              # Abbrev [11] 0xa7:0x18 DW_TAG_lexical_block
	.word	.Ltmp3                          # DW_AT_low_pc
	.word	.Ltmp8-.Ltmp3                   # DW_AT_high_pc
	.byte	12                              # Abbrev [12] 0xb0:0xe DW_TAG_variable
	.byte	2                               # DW_AT_location
	.byte	145
	.byte	116
	.word	.Linfo_string11                 # DW_AT_name
	.byte	1                               # DW_AT_decl_file
	.byte	10                              # DW_AT_decl_line
	.word	103                             # DW_AT_type
	.byte	0                               # End Of Children Mark
	.byte	0                               # End Of Children Mark
	.byte	0                               # End Of Children Mark
.Ldebug_info_end0:
	.section	.debug_str,"MS",@progbits,1
.Linfo_string0:
	.asciz	"clang version 22.1.8"          # string offset=0
.Linfo_string1:
	.asciz	"c/vocales.c"                   # string offset=21
.Linfo_string2:
	.asciz	"/tmp/claude-0/-home-claude/99825e5e-1609-5e9b-883b-485b4b5856d0/scratchpad/inv" # string offset=33
.Linfo_string3:
	.asciz	"texto"                         # string offset=112
.Linfo_string4:
	.asciz	"char"                          # string offset=118
.Linfo_string5:
	.asciz	"__ARRAY_SIZE_TYPE__"           # string offset=123
.Linfo_string6:
	.asciz	"cuenta"                        # string offset=143
.Linfo_string7:
	.asciz	"int"                           # string offset=150
.Linfo_string8:
	.asciz	"es_vocal"                      # string offset=154
.Linfo_string9:
	.asciz	"main"                          # string offset=163
.Linfo_string10:
	.asciz	"c"                             # string offset=168
.Linfo_string11:
	.asciz	"i"                             # string offset=170
	.ident	"clang version 22.1.8"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym es_vocal
	.addrsig_sym texto
	.addrsig_sym cuenta
	.section	.debug_line,"",@progbits
.Lline_table_start0:
