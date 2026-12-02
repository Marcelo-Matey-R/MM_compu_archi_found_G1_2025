	.attribute	4, 16
	.attribute	5, "rv32i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zmmul1p0_zaamo1p0_zalrsc1p0_zca1p0_zcd1p0_zcf1p0"
	.file	"matrices.c"
	.file	1 "/tmp/claude-0/-home-claude/99825e5e-1609-5e9b-883b-485b4b5856d0/scratchpad/inv" "c/matrices.c"
	.text
	.globl	main                            # -- Begin function main
	.p2align	1
	.type	main,@function
main:                                   # @main
.Lfunc_begin0:
	.loc	1 3 0                           # c/matrices.c:3:0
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
	.loc	1 4 14 prologue_end             # c/matrices.c:4:14
	sw	a0, -12(s0)
	.loc	1 4 10 is_stmt 0                # c/matrices.c:4:10
	j	.LBB0_1
.LBB0_1:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_3 Depth 2
.Ltmp1:
	.loc	1 4 21                          # c/matrices.c:4:21
	lw	a1, -12(s0)
	li	a0, 3
.Ltmp2:
	.loc	1 4 5                           # c/matrices.c:4:5
	blt	a0, a1, .LBB0_8
	j	.LBB0_2
.LBB0_2:                                #   in Loop: Header=BB0_1 Depth=1
	.loc	1 0 5                           # c/matrices.c:0:5
	li	a0, 0
.Ltmp3:
	.loc	1 5 18 is_stmt 1                # c/matrices.c:5:18
	sw	a0, -16(s0)
	.loc	1 5 14 is_stmt 0                # c/matrices.c:5:14
	j	.LBB0_3
.LBB0_3:                                #   Parent Loop BB0_1 Depth=1
                                        # =>  This Inner Loop Header: Depth=2
.Ltmp4:
	.loc	1 5 25                          # c/matrices.c:5:25
	lw	a1, -16(s0)
	li	a0, 3
.Ltmp5:
	.loc	1 5 9                           # c/matrices.c:5:9
	blt	a0, a1, .LBB0_6
	j	.LBB0_4
.LBB0_4:                                #   in Loop: Header=BB0_3 Depth=2
.Ltmp6:
	.loc	1 6 23 is_stmt 1                # c/matrices.c:6:23
	lw	a1, -12(s0)
	.loc	1 6 27 is_stmt 0                # c/matrices.c:6:27
	lw	a2, -16(s0)
	.loc	1 6 25                          # c/matrices.c:6:25
	add	a0, a1, a2
	.loc	1 6 13                          # c/matrices.c:6:13
	slli	a3, a1, 4
	lui	a1, %hi(A)
	addi	a1, a1, %lo(A)
	add	a1, a1, a3
	slli	a2, a2, 2
	add	a1, a1, a2
	.loc	1 6 21                          # c/matrices.c:6:21
	sw	a0, 0(a1)
	.loc	1 7 23 is_stmt 1                # c/matrices.c:7:23
	lw	a1, -12(s0)
	.loc	1 7 27 is_stmt 0                # c/matrices.c:7:27
	lw	a2, -16(s0)
	.loc	1 7 25                          # c/matrices.c:7:25
	sub	a0, a1, a2
	.loc	1 7 13                          # c/matrices.c:7:13
	slli	a3, a1, 4
	lui	a1, %hi(B)
	addi	a1, a1, %lo(B)
	add	a1, a1, a3
	slli	a2, a2, 2
	add	a1, a1, a2
	.loc	1 7 21                          # c/matrices.c:7:21
	sw	a0, 0(a1)
	.loc	1 8 9 is_stmt 1                 # c/matrices.c:8:9
	j	.LBB0_5
.Ltmp7:
.LBB0_5:                                #   in Loop: Header=BB0_3 Depth=2
	.loc	1 5 33                          # c/matrices.c:5:33
	lw	a0, -16(s0)
	addi	a0, a0, 1
	sw	a0, -16(s0)
	.loc	1 5 9 is_stmt 0                 # c/matrices.c:5:9
	j	.LBB0_3
.Ltmp8:
.LBB0_6:                                #   in Loop: Header=BB0_1 Depth=1
	.loc	1 8 9 is_stmt 1                 # c/matrices.c:8:9
	j	.LBB0_7
.Ltmp9:
.LBB0_7:                                #   in Loop: Header=BB0_1 Depth=1
	.loc	1 4 29                          # c/matrices.c:4:29
	lw	a0, -12(s0)
	addi	a0, a0, 1
	sw	a0, -12(s0)
	.loc	1 4 5 is_stmt 0                 # c/matrices.c:4:5
	j	.LBB0_1
.Ltmp10:
.LBB0_8:
	.loc	1 0 5                           # c/matrices.c:0:5
	li	a0, 0
.Ltmp11:
	.loc	1 9 14 is_stmt 1                # c/matrices.c:9:14
	sw	a0, -20(s0)
	.loc	1 9 10 is_stmt 0                # c/matrices.c:9:10
	j	.LBB0_9
.LBB0_9:                                # =>This Loop Header: Depth=1
                                        #     Child Loop BB0_11 Depth 2
                                        #       Child Loop BB0_13 Depth 3
.Ltmp12:
	.loc	1 9 21                          # c/matrices.c:9:21
	lw	a1, -20(s0)
	li	a0, 3
.Ltmp13:
	.loc	1 9 5                           # c/matrices.c:9:5
	blt	a0, a1, .LBB0_20
	j	.LBB0_10
.LBB0_10:                               #   in Loop: Header=BB0_9 Depth=1
	.loc	1 0 5                           # c/matrices.c:0:5
	li	a0, 0
.Ltmp14:
	.loc	1 10 18 is_stmt 1               # c/matrices.c:10:18
	sw	a0, -24(s0)
	.loc	1 10 14 is_stmt 0               # c/matrices.c:10:14
	j	.LBB0_11
.LBB0_11:                               #   Parent Loop BB0_9 Depth=1
                                        # =>  This Loop Header: Depth=2
                                        #       Child Loop BB0_13 Depth 3
.Ltmp15:
	.loc	1 10 25                         # c/matrices.c:10:25
	lw	a1, -24(s0)
	li	a0, 3
.Ltmp16:
	.loc	1 10 9                          # c/matrices.c:10:9
	blt	a0, a1, .LBB0_18
	j	.LBB0_12
.LBB0_12:                               #   in Loop: Header=BB0_11 Depth=2
	.loc	1 0 9                           # c/matrices.c:0:9
	li	a0, 0
.Ltmp17:
	.loc	1 11 17 is_stmt 1               # c/matrices.c:11:17
	sw	a0, -28(s0)
.Ltmp18:
	.loc	1 12 22                         # c/matrices.c:12:22
	sw	a0, -32(s0)
	.loc	1 12 18 is_stmt 0               # c/matrices.c:12:18
	j	.LBB0_13
.LBB0_13:                               #   Parent Loop BB0_9 Depth=1
                                        #     Parent Loop BB0_11 Depth=2
                                        # =>    This Inner Loop Header: Depth=3
.Ltmp19:
	.loc	1 12 29                         # c/matrices.c:12:29
	lw	a1, -32(s0)
	li	a0, 3
.Ltmp20:
	.loc	1 12 13                         # c/matrices.c:12:13
	blt	a0, a1, .LBB0_16
	j	.LBB0_14
.LBB0_14:                               #   in Loop: Header=BB0_13 Depth=3
.Ltmp21:
	.loc	1 13 24 is_stmt 1               # c/matrices.c:13:24
	lw	a0, -20(s0)
	.loc	1 13 22 is_stmt 0               # c/matrices.c:13:22
	slli	a1, a0, 4
	lui	a0, %hi(A)
	addi	a0, a0, %lo(A)
	add	a0, a0, a1
	.loc	1 13 27                         # c/matrices.c:13:27
	lw	a1, -32(s0)
	.loc	1 13 22                         # c/matrices.c:13:22
	slli	a2, a1, 2
	add	a0, a0, a2
	lw	a0, 0(a0)
	.loc	1 13 32                         # c/matrices.c:13:32
	slli	a2, a1, 4
	lui	a1, %hi(B)
	addi	a1, a1, %lo(B)
	add	a1, a1, a2
	.loc	1 13 37                         # c/matrices.c:13:37
	lw	a2, -24(s0)
	.loc	1 13 32                         # c/matrices.c:13:32
	slli	a2, a2, 2
	add	a1, a1, a2
	lw	a1, 0(a1)
	.loc	1 13 30                         # c/matrices.c:13:30
	mul	a1, a0, a1
	.loc	1 13 19                         # c/matrices.c:13:19
	lw	a0, -28(s0)
	add	a0, a0, a1
	sw	a0, -28(s0)
	.loc	1 13 17                         # c/matrices.c:13:17
	j	.LBB0_15
.LBB0_15:                               #   in Loop: Header=BB0_13 Depth=3
	.loc	1 12 37 is_stmt 1               # c/matrices.c:12:37
	lw	a0, -32(s0)
	addi	a0, a0, 1
	sw	a0, -32(s0)
	.loc	1 12 13 is_stmt 0               # c/matrices.c:12:13
	j	.LBB0_13
.Ltmp22:
.LBB0_16:                               #   in Loop: Header=BB0_11 Depth=2
	.loc	1 14 23 is_stmt 1               # c/matrices.c:14:23
	lw	a0, -28(s0)
	.loc	1 14 15 is_stmt 0               # c/matrices.c:14:15
	lw	a1, -20(s0)
	.loc	1 14 13                         # c/matrices.c:14:13
	slli	a2, a1, 4
	lui	a1, %hi(C)
	addi	a1, a1, %lo(C)
	add	a1, a1, a2
	.loc	1 14 18                         # c/matrices.c:14:18
	lw	a2, -24(s0)
	.loc	1 14 13                         # c/matrices.c:14:13
	slli	a2, a2, 2
	add	a1, a1, a2
	.loc	1 14 21                         # c/matrices.c:14:21
	sw	a0, 0(a1)
	.loc	1 15 9 is_stmt 1                # c/matrices.c:15:9
	j	.LBB0_17
.Ltmp23:
.LBB0_17:                               #   in Loop: Header=BB0_11 Depth=2
	.loc	1 10 33                         # c/matrices.c:10:33
	lw	a0, -24(s0)
	addi	a0, a0, 1
	sw	a0, -24(s0)
	.loc	1 10 9 is_stmt 0                # c/matrices.c:10:9
	j	.LBB0_11
.Ltmp24:
.LBB0_18:                               #   in Loop: Header=BB0_9 Depth=1
	.loc	1 15 9 is_stmt 1                # c/matrices.c:15:9
	j	.LBB0_19
.Ltmp25:
.LBB0_19:                               #   in Loop: Header=BB0_9 Depth=1
	.loc	1 9 29                          # c/matrices.c:9:29
	lw	a0, -20(s0)
	addi	a0, a0, 1
	sw	a0, -20(s0)
	.loc	1 9 5 is_stmt 0                 # c/matrices.c:9:5
	j	.LBB0_9
.Ltmp26:
.LBB0_20:
	.loc	1 16 12 is_stmt 1               # c/matrices.c:16:12
	lui	a0, %hi(C)
	addi	a0, a0, %lo(C)
	lw	a0, 60(a0)
	.cfi_def_cfa sp, 32
	.loc	1 16 5 epilogue_begin is_stmt 0 # c/matrices.c:16:5
	lw	ra, 28(sp)                      # 4-byte Folded Reload
	lw	s0, 24(sp)                      # 4-byte Folded Reload
	.cfi_restore ra
	.cfi_restore s0
	addi	sp, sp, 32
	.cfi_def_cfa_offset 0
	ret
.Ltmp27:
.Lfunc_end0:
	.size	main, .Lfunc_end0-main
	.cfi_endproc
                                        # -- End function
	.type	A,@object                       # @A
	.bss
	.globl	A
	.p2align	2, 0x0
A:
	.zero	64
	.size	A, 64

	.type	B,@object                       # @B
	.globl	B
	.p2align	2, 0x0
B:
	.zero	64
	.size	B, 64

	.type	C,@object                       # @C
	.globl	C
	.p2align	2, 0x0
C:
	.zero	64
	.size	C, 64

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
	.byte	1                               # Abbrev [1] 0xb:0x115 DW_TAG_compile_unit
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
	.word	A
	.byte	3                               # Abbrev [3] 0x37:0x12 DW_TAG_array_type
	.word	73                              # DW_AT_type
	.byte	4                               # Abbrev [4] 0x3c:0x6 DW_TAG_subrange_type
	.word	80                              # DW_AT_type
	.byte	4                               # DW_AT_count
	.byte	4                               # Abbrev [4] 0x42:0x6 DW_TAG_subrange_type
	.word	80                              # DW_AT_type
	.byte	4                               # DW_AT_count
	.byte	0                               # End Of Children Mark
	.byte	5                               # Abbrev [5] 0x49:0x7 DW_TAG_base_type
	.word	.Linfo_string4                  # DW_AT_name
	.byte	5                               # DW_AT_encoding
	.byte	4                               # DW_AT_byte_size
	.byte	6                               # Abbrev [6] 0x50:0x7 DW_TAG_base_type
	.word	.Linfo_string5                  # DW_AT_name
	.byte	8                               # DW_AT_byte_size
	.byte	7                               # DW_AT_encoding
	.byte	2                               # Abbrev [2] 0x57:0x11 DW_TAG_variable
	.word	.Linfo_string6                  # DW_AT_name
	.word	55                              # DW_AT_type
                                        # DW_AT_external
	.byte	1                               # DW_AT_decl_file
	.byte	1                               # DW_AT_decl_line
	.byte	5                               # DW_AT_location
	.byte	3
	.word	B
	.byte	2                               # Abbrev [2] 0x68:0x11 DW_TAG_variable
	.word	.Linfo_string7                  # DW_AT_name
	.word	55                              # DW_AT_type
                                        # DW_AT_external
	.byte	1                               # DW_AT_decl_file
	.byte	1                               # DW_AT_decl_line
	.byte	5                               # DW_AT_location
	.byte	3
	.word	C
	.byte	7                               # Abbrev [7] 0x79:0xa6 DW_TAG_subprogram
	.word	.Lfunc_begin0                   # DW_AT_low_pc
	.word	.Lfunc_end0-.Lfunc_begin0       # DW_AT_high_pc
	.byte	1                               # DW_AT_frame_base
	.byte	88
	.word	.Linfo_string8                  # DW_AT_name
	.byte	1                               # DW_AT_decl_file
	.byte	3                               # DW_AT_decl_line
	.word	73                              # DW_AT_type
                                        # DW_AT_external
	.byte	8                               # Abbrev [8] 0x8e:0x30 DW_TAG_lexical_block
	.word	.Ltmp0                          # DW_AT_low_pc
	.word	.Ltmp10-.Ltmp0                  # DW_AT_high_pc
	.byte	9                               # Abbrev [9] 0x97:0xe DW_TAG_variable
	.byte	2                               # DW_AT_location
	.byte	145
	.byte	116
	.word	.Linfo_string9                  # DW_AT_name
	.byte	1                               # DW_AT_decl_file
	.byte	4                               # DW_AT_decl_line
	.word	73                              # DW_AT_type
	.byte	8                               # Abbrev [8] 0xa5:0x18 DW_TAG_lexical_block
	.word	.Ltmp3                          # DW_AT_low_pc
	.word	.Ltmp9-.Ltmp3                   # DW_AT_high_pc
	.byte	9                               # Abbrev [9] 0xae:0xe DW_TAG_variable
	.byte	2                               # DW_AT_location
	.byte	145
	.byte	112
	.word	.Linfo_string10                 # DW_AT_name
	.byte	1                               # DW_AT_decl_file
	.byte	5                               # DW_AT_decl_line
	.word	73                              # DW_AT_type
	.byte	0                               # End Of Children Mark
	.byte	0                               # End Of Children Mark
	.byte	8                               # Abbrev [8] 0xbe:0x60 DW_TAG_lexical_block
	.word	.Ltmp11                         # DW_AT_low_pc
	.word	.Ltmp26-.Ltmp11                 # DW_AT_high_pc
	.byte	9                               # Abbrev [9] 0xc7:0xe DW_TAG_variable
	.byte	2                               # DW_AT_location
	.byte	145
	.byte	108
	.word	.Linfo_string9                  # DW_AT_name
	.byte	1                               # DW_AT_decl_file
	.byte	9                               # DW_AT_decl_line
	.word	73                              # DW_AT_type
	.byte	8                               # Abbrev [8] 0xd5:0x48 DW_TAG_lexical_block
	.word	.Ltmp14                         # DW_AT_low_pc
	.word	.Ltmp25-.Ltmp14                 # DW_AT_high_pc
	.byte	9                               # Abbrev [9] 0xde:0xe DW_TAG_variable
	.byte	2                               # DW_AT_location
	.byte	145
	.byte	104
	.word	.Linfo_string10                 # DW_AT_name
	.byte	1                               # DW_AT_decl_file
	.byte	10                              # DW_AT_decl_line
	.word	73                              # DW_AT_type
	.byte	8                               # Abbrev [8] 0xec:0x30 DW_TAG_lexical_block
	.word	.Ltmp17                         # DW_AT_low_pc
	.word	.Ltmp23-.Ltmp17                 # DW_AT_high_pc
	.byte	9                               # Abbrev [9] 0xf5:0xe DW_TAG_variable
	.byte	2                               # DW_AT_location
	.byte	145
	.byte	100
	.word	.Linfo_string11                 # DW_AT_name
	.byte	1                               # DW_AT_decl_file
	.byte	11                              # DW_AT_decl_line
	.word	73                              # DW_AT_type
	.byte	8                               # Abbrev [8] 0x103:0x18 DW_TAG_lexical_block
	.word	.Ltmp18                         # DW_AT_low_pc
	.word	.Ltmp22-.Ltmp18                 # DW_AT_high_pc
	.byte	9                               # Abbrev [9] 0x10c:0xe DW_TAG_variable
	.byte	2                               # DW_AT_location
	.byte	145
	.byte	96
	.word	.Linfo_string12                 # DW_AT_name
	.byte	1                               # DW_AT_decl_file
	.byte	12                              # DW_AT_decl_line
	.word	73                              # DW_AT_type
	.byte	0                               # End Of Children Mark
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
	.asciz	"c/matrices.c"                  # string offset=21
.Linfo_string2:
	.asciz	"/tmp/claude-0/-home-claude/99825e5e-1609-5e9b-883b-485b4b5856d0/scratchpad/inv" # string offset=34
.Linfo_string3:
	.asciz	"A"                             # string offset=113
.Linfo_string4:
	.asciz	"int"                           # string offset=115
.Linfo_string5:
	.asciz	"__ARRAY_SIZE_TYPE__"           # string offset=119
.Linfo_string6:
	.asciz	"B"                             # string offset=139
.Linfo_string7:
	.asciz	"C"                             # string offset=141
.Linfo_string8:
	.asciz	"main"                          # string offset=143
.Linfo_string9:
	.asciz	"i"                             # string offset=148
.Linfo_string10:
	.asciz	"j"                             # string offset=150
.Linfo_string11:
	.asciz	"s"                             # string offset=152
.Linfo_string12:
	.asciz	"k"                             # string offset=154
	.ident	"clang version 22.1.8"
	.section	".note.GNU-stack","",@progbits
	.addrsig
	.addrsig_sym A
	.addrsig_sym B
	.addrsig_sym C
	.section	.debug_line,"",@progbits
.Lline_table_start0:
