	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_zca1p0_zcd1p0_zcf1p0"
	.file	"burbuja.c"
	.file	1 "/tmp/claude-0/-home-claude/99825e5e-1609-5e9b-883b-485b4b5856d0/scratchpad/inv" "c/burbuja.c"
	.text
	.globl	main                            # -- Begin function main
	.p2align	1
	.type	main,@function
main:                                   # @main
.Lfunc_begin0:
	.loc	1 3 0                           # c/burbuja.c:3:0
	.cfi_startproc
# %bb.0:
	addi	sp, sp, -32
	.cfi_def_cfa_offset 32
	sw	ra, 28(sp)                      # 4-byte Folded Spill
	sw	s0, 24(sp)                      # 4-byte Folded Spill
	.cfi_offset ra, -4
	.cfi_offset s0, -8
	addi	s0, sp, 32
	.cfi_def_cfa s0, 0
	li	a0, 0
.Ltmp0:
	.loc	1 4 14 prologue_end             # c/burbuja.c:4:14
	sw	a0, -12(s0)
	.loc	1 4 10 is_stmt 0                # c/burbuja.c:4:10
	j	.LBB0_1
.LBB0_1:                                # =>This Inner Loop Header: Depth=1
.Ltmp1:
	.loc	1 4 21                          # c/burbuja.c:4:21
	lw	a1, -12(s0)
	li	a0, 15
.Ltmp2:
	.loc	1 4 5                           # c/burbuja.c:4:5
	blt	a0, a1, .LBB0_4
	j	.LBB0_2
.LBB0_2:                                #   in Loop: Header=BB0_1 Depth=1
.Ltmp3:
	.loc	1 5 17 is_stmt 1                # c/burbuja.c:5:17
	lw	a1, -12(s0)
	.loc	1 5 19 is_stmt 0                # c/burbuja.c:5:19
	slli	a0, a1, 3
	sub	a0, a0, a1
	.loc	1 5 23                          # c/burbuja.c:5:23
	addi	a0, a0, 3
	.loc	1 5 28                          # c/burbuja.c:5:28
	srai	a2, a0, 31
	srli	a2, a2, 28
	add	a2, a2, a0
	andi	a2, a2, -16
	sub	a0, a0, a2
	.loc	1 5 9                           # c/burbuja.c:5:9
	slli	a2, a1, 2
	lui	a1, %hi(v)
	addi	a1, a1, %lo(v)
	add	a1, a1, a2
	.loc	1 5 14                          # c/burbuja.c:5:14
	sw	a0, 0(a1)
	.loc	1 5 9                           # c/burbuja.c:5:9
	j	.LBB0_3
.LBB0_3:                                #   in Loop: Header=BB0_1 Depth=1
	.loc	1 4 30 is_stmt 1                # c/burbuja.c:4:30
	lw	a0, -12(s0)
	addi	a0, a0, 1
	sw	a0, -12(s0)
	.loc	1 4 5 is_stmt 0                 # c/burbuja.c:4:5
	j	.LBB0_1
.Ltmp4:
.LBB0_4:
	.loc	1 0 5                           # c/burbuja.c:0:5
	li	a0, 0
.Ltmp5:
	.loc	1 6 14 is_stmt 1                # c/burbuja.c:6:14
	sw	a0, -16(s0)
	.loc	1 6 10 is_stmt 0                # c/burbuja.c:6:10
	j	.LBB0_5
.LBB0_5:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_7 Depth 2
.Ltmp6:
	.loc	1 6 21                          # c/burbuja.c:6:21
	lw	a1, -16(s0)
	li	a0, 14
.Ltmp7:
	.loc	1 6 5                           # c/burbuja.c:6:5
	blt	a0, a1, .LBB0_14
	j	.LBB0_6
.LBB0_6:                                #   in Loop: Header=BB0_5 Depth=1
	.loc	1 0 5                           # c/burbuja.c:0:5
	li	a0, 0
.Ltmp8:
	.loc	1 7 18 is_stmt 1                # c/burbuja.c:7:18
	sw	a0, -20(s0)
	.loc	1 7 14 is_stmt 0                # c/burbuja.c:7:14
	j	.LBB0_7
.LBB0_7:                                #   Parent Loop BB0_5 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
.Ltmp9:
	.loc	1 7 25                          # c/burbuja.c:7:25
	lw	a0, -20(s0)
	.loc	1 7 34                          # c/burbuja.c:7:34
	lw	a2, -16(s0)
	li	a1, 15
	.loc	1 7 32                          # c/burbuja.c:7:32
	sub	a1, a1, a2
.Ltmp10:
	.loc	1 7 9                           # c/burbuja.c:7:9
	bge	a0, a1, .LBB0_12
	j	.LBB0_8
.LBB0_8:                                #   in Loop: Header=BB0_7 Depth=2
.Ltmp11:
	.loc	1 8 19 is_stmt 1                # c/burbuja.c:8:19
	lw	a0, -20(s0)
	.loc	1 8 17 is_stmt 0                # c/burbuja.c:8:17
	slli	a1, a0, 2
	lui	a0, %hi(v)
	addi	a0, a0, %lo(v)
	add	a0, a0, a1
	lw	a1, 0(a0)
	.loc	1 8 24                          # c/burbuja.c:8:24
	lw	a0, 4(a0)
	.loc	1 8 22                          # c/burbuja.c:8:22
	bge	a0, a1, .LBB0_10
	j	.LBB0_9
.LBB0_9:                                #   in Loop: Header=BB0_7 Depth=2
.Ltmp12:
	.loc	1 9 27 is_stmt 1                # c/burbuja.c:9:27
	lw	a0, -20(s0)
	.loc	1 9 25 is_stmt 0                # c/burbuja.c:9:25
	slli	a0, a0, 2
	lui	a2, %hi(v)
	addi	a2, a2, %lo(v)
	add	a0, a0, a2
	lw	a0, 0(a0)
	.loc	1 9 21                          # c/burbuja.c:9:21
	sw	a0, -24(s0)
	.loc	1 10 26 is_stmt 1               # c/burbuja.c:10:26
	lw	a0, -20(s0)
	.loc	1 10 28 is_stmt 0               # c/burbuja.c:10:28
	slli	a0, a0, 2
	.loc	1 10 17                         # c/burbuja.c:10:17
	add	a1, a2, a0
	.loc	1 10 24                         # c/burbuja.c:10:24
	lw	a0, 4(a1)
	.loc	1 10 22                         # c/burbuja.c:10:22
	sw	a0, 0(a1)
	.loc	1 11 28 is_stmt 1               # c/burbuja.c:11:28
	lw	a0, -24(s0)
	.loc	1 11 19 is_stmt 0               # c/burbuja.c:11:19
	lw	a1, -20(s0)
	.loc	1 11 21                         # c/burbuja.c:11:21
	slli	a1, a1, 2
	.loc	1 11 17                         # c/burbuja.c:11:17
	add	a1, a1, a2
	.loc	1 11 26                         # c/burbuja.c:11:26
	sw	a0, 4(a1)
	.loc	1 12 13 is_stmt 1               # c/burbuja.c:12:13
	j	.LBB0_10
.Ltmp13:
.LBB0_10:                               #   in Loop: Header=BB0_7 Depth=2
	.loc	1 8 31                          # c/burbuja.c:8:31
	j	.LBB0_11
.Ltmp14:
.LBB0_11:                               #   in Loop: Header=BB0_7 Depth=2
	.loc	1 7 38                          # c/burbuja.c:7:38
	lw	a0, -20(s0)
	addi	a0, a0, 1
	sw	a0, -20(s0)
	.loc	1 7 9 is_stmt 0                 # c/burbuja.c:7:9
	j	.LBB0_7
.Ltmp15:
.LBB0_12:                               #   in Loop: Header=BB0_5 Depth=1
	.loc	1 12 13 is_stmt 1               # c/burbuja.c:12:13
	j	.LBB0_13
.Ltmp16:
.LBB0_13:                               #   in Loop: Header=BB0_5 Depth=1
	.loc	1 6 30                          # c/burbuja.c:6:30
	lw	a0, -16(s0)
	addi	a0, a0, 1
	sw	a0, -16(s0)
	.loc	1 6 5 is_stmt 0                 # c/burbuja.c:6:5
	j	.LBB0_5
.Ltmp17:
.LBB0_14:
	.loc	1 13 12 is_stmt 1               # c/burbuja.c:13:12
	lui	a1, %hi(v)
	addi	a1, a1, %lo(v)
	lw	a0, 0(a1)
	li	a2, 100
	.loc	1 13 17 is_stmt 0               # c/burbuja.c:13:17
	mul	a0, a0, a2
	.loc	1 13 25                         # c/burbuja.c:13:25
	lw	a1, 60(a1)
	.loc	1 13 23                         # c/burbuja.c:13:23
	add	a0, a0, a1
	.cfi_def_cfa sp, 32
	.loc	1 13 5 epilogue_begin           # c/burbuja.c:13:5
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	.cfi_restore ra
	.cfi_restore s0
	addi	sp, sp, 32
	.cfi_def_cfa_offset 0
	ret
.Ltmp18:
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cfi_endproc
                                        # -- End function
	.type	v,@object                       # @v
	.bss
	.globl	v
	.p2align	2, 0x0
v:
	.zero	64
	.size	v, 64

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
	.byte	6                               # Abbreviation Code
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
	.byte	7                               # Abbreviation Code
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
	.byte	8                               # Abbreviation Code
	.byte	11                              # DW_TAG_lexical_block
	.byte	1                               # DW_CHILDREN_yes
	.byte	17                              # DW_AT_low_pc
	.byte	1                               # DW_FORM_addr
	.byte	18                              # DW_AT_high_pc
	.byte	6                               # DW_FORM_data4
	.byte	0                               # EOM(1)
	.byte	0                               # EOM(2)
	.byte	9                               # Abbreviation Code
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
	.byte	1                               # Abbrev [1] 0xb:0xbd DW_TAG_compile_unit
	.word	.Linfo_string0                  # DW_AT_producer
	.half	29                              # DW_AT_language
	.word	.Linfo_string1                  # DW_AT_name
	.word	.Lline_table_start0             # DW_AT_stmt_list
	.word	.Linfo_string2                  # DW_AT_comp_dir
	.word	.Lfunc_begin0                   # DW_AT_low_pc
	.word	.Lfunc_end0-.Lfunc_begin0       # DW_AT_high_pc
	.byte	2                               # Abbrev [2] 0x26:0x11 DW_TAG_variable
	.word	.Linfo_string3                  # DW_AT_name
	.word	55                              # DW_AT_type
                                        # DW_AT_external
	.byte	1                               # DW_AT_decl_file
	.byte	1                               # DW_AT_decl_line
	.byte	5                               # DW_AT_location
	.byte	3
	.word	v
	.byte	3                               # Abbrev [3] 0x37:0xc DW_TAG_array_type
	.word	67                              # DW_AT_type
	.byte	4                               # Abbrev [4] 0x3c:0x6 DW_TAG_subrange_type
	.word	74                              # DW_AT_type
	.byte	16                              # DW_AT_count
	.byte	0                               # End Of Children Mark
	.byte	5                               # Abbrev [5] 0x43:0x7 DW_TAG_base_type
	.word	.Linfo_string4                  # DW_AT_name
	.byte	5                               # DW_AT_encoding
	.byte	4                               # DW_AT_byte_size
	.byte	6                               # Abbrev [6] 0x4a:0x7 DW_TAG_base_type
	.word	.Linfo_string5                  # DW_AT_name
	.byte	8                               # DW_AT_byte_size
	.byte	7                               # DW_AT_encoding
	.byte	7                               # Abbrev [7] 0x51:0x76 DW_TAG_subprogram
	.word	.Lfunc_begin0                   # DW_AT_low_pc
	.word	.Lfunc_end0-.Lfunc_begin0       # DW_AT_high_pc
	.byte	1                               # DW_AT_frame_base
	.byte	88
	.word	.Linfo_string6                  # DW_AT_name
	.byte	1                               # DW_AT_decl_file
	.byte	3                               # DW_AT_decl_line
	.word	67                              # DW_AT_type
                                        # DW_AT_external
	.byte	8                               # Abbrev [8] 0x66:0x18 DW_TAG_lexical_block
	.word	.Ltmp0                          # DW_AT_low_pc
	.word	.Ltmp4-.Ltmp0                   # DW_AT_high_pc
	.byte	9                               # Abbrev [9] 0x6f:0xe DW_TAG_variable
	.byte	2                               # DW_AT_location
	.byte	145
	.byte	116
	.word	.Linfo_string7                  # DW_AT_name
	.byte	1                               # DW_AT_decl_file
	.byte	4                               # DW_AT_decl_line
	.word	67                              # DW_AT_type
	.byte	0                               # End Of Children Mark
	.byte	8                               # Abbrev [8] 0x7e:0x48 DW_TAG_lexical_block
	.word	.Ltmp5                          # DW_AT_low_pc
	.word	.Ltmp17-.Ltmp5                  # DW_AT_high_pc
	.byte	9                               # Abbrev [9] 0x87:0xe DW_TAG_variable
	.byte	2                               # DW_AT_location
	.byte	145
	.byte	112
	.word	.Linfo_string7                  # DW_AT_name
	.byte	1                               # DW_AT_decl_file
	.byte	6                               # DW_AT_decl_line
	.word	67                              # DW_AT_type
	.byte	8                               # Abbrev [8] 0x95:0x30 DW_TAG_lexical_block
	.word	.Ltmp8                          # DW_AT_low_pc
	.word	.Ltmp16-.Ltmp8                  # DW_AT_high_pc
	.byte	9                               # Abbrev [9] 0x9e:0xe DW_TAG_variable
	.byte	2                               # DW_AT_location
	.byte	145
	.byte	108
	.word	.Linfo_string8                  # DW_AT_name
	.byte	1                               # DW_AT_decl_file
	.byte	7                               # DW_AT_decl_line
	.word	67                              # DW_AT_type
	.byte	8                               # Abbrev [8] 0xac:0x18 DW_TAG_lexical_block
	.word	.Ltmp12                         # DW_AT_low_pc
	.word	.Ltmp13-.Ltmp12                 # DW_AT_high_pc
	.byte	9                               # Abbrev [9] 0xb5:0xe DW_TAG_variable
	.byte	2                               # DW_AT_location
	.byte	145
	.byte	104
	.word	.Linfo_string9                  # DW_AT_name
	.byte	1                               # DW_AT_decl_file
	.byte	9                               # DW_AT_decl_line
	.word	67                              # DW_AT_type
	.byte	0                               # End Of Children Mark
	.byte	0                               # End Of Children Mark
	.byte	0                               # End Of Children Mark
	.byte	0                               # End Of Children Mark
	.byte	0                               # End Of Children Mark
.Ldebug_info_end0:
	.section	.debug_str,"MS",@progbits,1
.Linfo_string0:
	.asciz	"clang version 22.1.8"          # string offset=0
.Linfo_string1:
	.asciz	"c/burbuja.c"                   # string offset=21
.Linfo_string2:
	.asciz	"/tmp/claude-0/-home-claude/99825e5e-1609-5e9b-883b-485b4b5856d0/scratchpad/inv" # string offset=33
.Linfo_string3:
	.asciz	"v"                             # string offset=112
.Linfo_string4:
	.asciz	"int"                           # string offset=114
.Linfo_string5:
	.asciz	"__ARRAY_SIZE_TYPE__"           # string offset=118
.Linfo_string6:
	.asciz	"main"                          # string offset=138
.Linfo_string7:
	.asciz	"i"                             # string offset=143
.Linfo_string8:
	.asciz	"j"                             # string offset=145
.Linfo_string9:
	.asciz	"t"                             # string offset=147
	.ident	"clang version 22.1.8"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym v
	.section	.debug_line,"",@progbits
.Lline_table_start0:
