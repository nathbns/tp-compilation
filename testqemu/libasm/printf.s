	.file	"printf.c"
	.option nopic
	.attribute arch, "rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0"
	.attribute unaligned_access, 0
	.attribute stack_align, 16
	.text
.Ltext0:
	.cfi_sections	.debug_frame
	.file 0 "/home/petrot/tmp/ex_compil_n_qemu/libasm" "printf.c"
	.align	1
	.type	_out_buffer, @function
_out_buffer:
.LFB0:
	.file 1 "printf.c"
	.loc 1 134 1
	.cfi_startproc
	addi	sp,sp,-48
	.cfi_def_cfa_offset 48
	sd	s0,40(sp)
	.cfi_offset 8, -8
	addi	s0,sp,48
	.cfi_def_cfa 8, 0
	mv	a5,a0
	sd	a1,-32(s0)
	sd	a2,-40(s0)
	sd	a3,-48(s0)
	sb	a5,-17(s0)
	.loc 1 135 6
	ld	a4,-40(s0)
	ld	a5,-48(s0)
	bgeu	a4,a5,.L3
	.loc 1 136 20
	ld	a4,-32(s0)
	ld	a5,-40(s0)
	add	a5,a4,a5
	.loc 1 136 26
	lbu	a4,-17(s0)
	sb	a4,0(a5)
.L3:
	.loc 1 138 1
	nop
	ld	s0,40(sp)
	.cfi_restore 8
	.cfi_def_cfa 2, 48
	addi	sp,sp,48
	.cfi_def_cfa_offset 0
	jr	ra
	.cfi_endproc
.LFE0:
	.size	_out_buffer, .-_out_buffer
	.align	1
	.type	_out_null, @function
_out_null:
.LFB1:
	.loc 1 143 1
	.cfi_startproc
	addi	sp,sp,-48
	.cfi_def_cfa_offset 48
	sd	s0,40(sp)
	.cfi_offset 8, -8
	addi	s0,sp,48
	.cfi_def_cfa 8, 0
	mv	a5,a0
	sd	a1,-32(s0)
	sd	a2,-40(s0)
	sd	a3,-48(s0)
	sb	a5,-17(s0)
	.loc 1 145 1
	nop
	ld	s0,40(sp)
	.cfi_restore 8
	.cfi_def_cfa 2, 48
	addi	sp,sp,48
	.cfi_def_cfa_offset 0
	jr	ra
	.cfi_endproc
.LFE1:
	.size	_out_null, .-_out_null
	.align	1
	.type	_putchar, @function
_putchar:
.LFB2:
	.loc 1 151 1
	.cfi_startproc
	addi	sp,sp,-32
	.cfi_def_cfa_offset 32
	sd	s0,24(sp)
	.cfi_offset 8, -8
	addi	s0,sp,32
	.cfi_def_cfa 8, 0
	mv	a5,a0
	sb	a5,-17(s0)
	.loc 1 152 5
	li	a5,268435456
	.loc 1 152 24
	lbu	a4,-17(s0)
	sb	a4,0(a5)
	.loc 1 153 1
	nop
	ld	s0,24(sp)
	.cfi_restore 8
	.cfi_def_cfa 2, 32
	addi	sp,sp,32
	.cfi_def_cfa_offset 0
	jr	ra
	.cfi_endproc
.LFE2:
	.size	_putchar, .-_putchar
	.align	1
	.globl	putchar
	.type	putchar, @function
putchar:
.LFB3:
	.loc 1 156 1
	.cfi_startproc
	addi	sp,sp,-32
	.cfi_def_cfa_offset 32
	sd	ra,24(sp)
	sd	s0,16(sp)
	.cfi_offset 1, -8
	.cfi_offset 8, -16
	addi	s0,sp,32
	.cfi_def_cfa 8, 0
	mv	a5,a0
	sw	a5,-20(s0)
	.loc 1 157 5
	lw	a5,-20(s0)
	andi	a5,a5,0xff
	mv	a0,a5
	call	_putchar
	.loc 1 158 12
	lw	a5,-20(s0)
	andi	a5,a5,0xff
	sext.w	a5,a5
	.loc 1 159 1
	mv	a0,a5
	ld	ra,24(sp)
	.cfi_restore 1
	ld	s0,16(sp)
	.cfi_restore 8
	.cfi_def_cfa 2, 32
	addi	sp,sp,32
	.cfi_def_cfa_offset 0
	jr	ra
	.cfi_endproc
.LFE3:
	.size	putchar, .-putchar
	.align	1
	.type	_out_char, @function
_out_char:
.LFB4:
	.loc 1 162 1
	.cfi_startproc
	addi	sp,sp,-48
	.cfi_def_cfa_offset 48
	sd	ra,40(sp)
	sd	s0,32(sp)
	.cfi_offset 1, -8
	.cfi_offset 8, -16
	addi	s0,sp,48
	.cfi_def_cfa 8, 0
	mv	a5,a0
	sd	a1,-32(s0)
	sd	a2,-40(s0)
	sd	a3,-48(s0)
	sb	a5,-17(s0)
	.loc 1 164 6
	lbu	a5,-17(s0)
	andi	a5,a5,0xff
	beq	a5,zero,.L10
	.loc 1 165 5
	lbu	a5,-17(s0)
	mv	a0,a5
	call	_putchar
.L10:
	.loc 1 167 1
	nop
	ld	ra,40(sp)
	.cfi_restore 1
	ld	s0,32(sp)
	.cfi_restore 8
	.cfi_def_cfa 2, 48
	addi	sp,sp,48
	.cfi_def_cfa_offset 0
	jr	ra
	.cfi_endproc
.LFE4:
	.size	_out_char, .-_out_char
	.align	1
	.type	_out_fct, @function
_out_fct:
.LFB5:
	.loc 1 172 1
	.cfi_startproc
	addi	sp,sp,-48
	.cfi_def_cfa_offset 48
	sd	ra,40(sp)
	sd	s0,32(sp)
	.cfi_offset 1, -8
	.cfi_offset 8, -16
	addi	s0,sp,48
	.cfi_def_cfa 8, 0
	mv	a5,a0
	sd	a1,-32(s0)
	sd	a2,-40(s0)
	sd	a3,-48(s0)
	sb	a5,-17(s0)
	.loc 1 174 6
	lbu	a5,-17(s0)
	andi	a5,a5,0xff
	beq	a5,zero,.L13
	.loc 1 176 33
	ld	a5,-32(s0)
	ld	a5,0(a5)
	.loc 1 176 6
	ld	a4,-32(s0)
	ld	a3,8(a4)
	lbu	a4,-17(s0)
	mv	a1,a3
	mv	a0,a4
	jalr	a5
.LVL0:
.L13:
	.loc 1 178 1
	nop
	ld	ra,40(sp)
	.cfi_restore 1
	ld	s0,32(sp)
	.cfi_restore 8
	.cfi_def_cfa 2, 48
	addi	sp,sp,48
	.cfi_def_cfa_offset 0
	jr	ra
	.cfi_endproc
.LFE5:
	.size	_out_fct, .-_out_fct
	.align	1
	.type	_strnlen_s, @function
_strnlen_s:
.LFB6:
	.loc 1 184 1
	.cfi_startproc
	addi	sp,sp,-48
	.cfi_def_cfa_offset 48
	sd	s0,40(sp)
	.cfi_offset 8, -8
	addi	s0,sp,48
	.cfi_def_cfa 8, 0
	sd	a0,-40(s0)
	sd	a1,-48(s0)
	.loc 1 186 10
	ld	a5,-40(s0)
	sd	a5,-24(s0)
	.loc 1 186 3
	j	.L15
.L17:
	.loc 1 186 34 discriminator 4
	ld	a5,-24(s0)
	addi	a5,a5,1
	sd	a5,-24(s0)
.L15:
	.loc 1 186 17 discriminator 1
	ld	a5,-24(s0)
	lbu	a5,0(a5)
	.loc 1 186 20 discriminator 1
	beq	a5,zero,.L16
	.loc 1 186 30 discriminator 3
	ld	a5,-48(s0)
	addi	a4,a5,-1
	sd	a4,-48(s0)
	.loc 1 186 20 discriminator 3
	bne	a5,zero,.L17
.L16:
	.loc 1 187 27
	ld	a4,-24(s0)
	ld	a5,-40(s0)
	sub	a5,a4,a5
	.loc 1 187 10
	sext.w	a5,a5
	.loc 1 188 1
	mv	a0,a5
	ld	s0,40(sp)
	.cfi_restore 8
	.cfi_def_cfa 2, 48
	addi	sp,sp,48
	.cfi_def_cfa_offset 0
	jr	ra
	.cfi_endproc
.LFE6:
	.size	_strnlen_s, .-_strnlen_s
	.align	1
	.type	_is_digit, @function
_is_digit:
.LFB7:
	.loc 1 194 1
	.cfi_startproc
	addi	sp,sp,-32
	.cfi_def_cfa_offset 32
	sd	s0,24(sp)
	.cfi_offset 8, -8
	addi	s0,sp,32
	.cfi_def_cfa 8, 0
	mv	a5,a0
	sb	a5,-17(s0)
	.loc 1 195 22
	lbu	a5,-17(s0)
	andi	a4,a5,0xff
	li	a5,47
	bleu	a4,a5,.L20
	.loc 1 195 22 is_stmt 0 discriminator 1
	lbu	a5,-17(s0)
	andi	a4,a5,0xff
	li	a5,57
	bgtu	a4,a5,.L20
	.loc 1 195 22 discriminator 3
	li	a5,1
	.loc 1 195 22
	j	.L21
.L20:
	.loc 1 195 22 discriminator 4
	li	a5,0
.L21:
	.loc 1 195 22 discriminator 6
	andi	a5,a5,1
	andi	a5,a5,0xff
	.loc 1 196 1 is_stmt 1
	mv	a0,a5
	ld	s0,24(sp)
	.cfi_restore 8
	.cfi_def_cfa 2, 32
	addi	sp,sp,32
	.cfi_def_cfa_offset 0
	jr	ra
	.cfi_endproc
.LFE7:
	.size	_is_digit, .-_is_digit
	.align	1
	.type	_atoi, @function
_atoi:
.LFB8:
	.loc 1 201 1
	.cfi_startproc
	addi	sp,sp,-48
	.cfi_def_cfa_offset 48
	sd	ra,40(sp)
	sd	s0,32(sp)
	.cfi_offset 1, -8
	.cfi_offset 8, -16
	addi	s0,sp,48
	.cfi_def_cfa 8, 0
	sd	a0,-40(s0)
	.loc 1 202 16
	sw	zero,-20(s0)
	.loc 1 203 9
	j	.L24
.L25:
	.loc 1 204 11
	lw	a5,-20(s0)
	mv	a4,a5
	mv	a5,a4
	slliw	a5,a5,2
	addw	a5,a5,a4
	slliw	a5,a5,1
	sext.w	a4,a5
	.loc 1 204 37
	ld	a5,-40(s0)
	ld	a5,0(a5)
	.loc 1 204 42
	addi	a2,a5,1
	ld	a3,-40(s0)
	sd	a2,0(a3)
	.loc 1 204 34
	lbu	a5,0(a5)
	.loc 1 204 17
	sext.w	a5,a5
	addw	a5,a4,a5
	sext.w	a5,a5
	.loc 1 204 7
	addiw	a5,a5,-48
	sw	a5,-20(s0)
.L24:
	.loc 1 203 21
	ld	a5,-40(s0)
	ld	a5,0(a5)
	.loc 1 203 10
	lbu	a5,0(a5)
	mv	a0,a5
	call	_is_digit
	mv	a5,a0
	.loc 1 203 10 is_stmt 0 discriminator 1
	bne	a5,zero,.L25
	.loc 1 206 10 is_stmt 1
	lw	a5,-20(s0)
	.loc 1 207 1
	mv	a0,a5
	ld	ra,40(sp)
	.cfi_restore 1
	ld	s0,32(sp)
	.cfi_restore 8
	.cfi_def_cfa 2, 48
	addi	sp,sp,48
	.cfi_def_cfa_offset 0
	jr	ra
	.cfi_endproc
.LFE8:
	.size	_atoi, .-_atoi
	.align	1
	.type	_out_rev, @function
_out_rev:
.LFB9:
	.loc 1 212 1
	.cfi_startproc
	addi	sp,sp,-96
	.cfi_def_cfa_offset 96
	sd	ra,88(sp)
	sd	s0,80(sp)
	.cfi_offset 1, -8
	.cfi_offset 8, -16
	addi	s0,sp,96
	.cfi_def_cfa 8, 0
	sd	a0,-40(s0)
	sd	a1,-48(s0)
	sd	a2,-56(s0)
	sd	a3,-64(s0)
	sd	a4,-72(s0)
	sd	a5,-80(s0)
	mv	a5,a6
	mv	a4,a7
	sw	a5,-84(s0)
	mv	a5,a4
	sw	a5,-88(s0)
	.loc 1 213 16
	ld	a5,-56(s0)
	sd	a5,-32(s0)
	.loc 1 216 15
	lw	a5,-88(s0)
	andi	a5,a5,2
	sext.w	a5,a5
	.loc 1 216 6
	bne	a5,zero,.L31
	.loc 1 216 40 discriminator 1
	lw	a5,-88(s0)
	andi	a5,a5,1
	sext.w	a5,a5
	.loc 1 216 29 discriminator 1
	bne	a5,zero,.L31
.LBB2:
	.loc 1 217 17
	ld	a5,-80(s0)
	sd	a5,-24(s0)
	.loc 1 217 5
	j	.L29
.L30:
	.loc 1 218 7
	ld	a5,-56(s0)
	addi	a4,a5,1
	sd	a4,-56(s0)
	ld	a4,-40(s0)
	ld	a3,-64(s0)
	mv	a2,a5
	ld	a1,-48(s0)
	li	a0,32
	jalr	a4
.LVL1:
	.loc 1 217 38 discriminator 3
	ld	a5,-24(s0)
	addi	a5,a5,1
	sd	a5,-24(s0)
.L29:
	.loc 1 217 28 discriminator 1
	lwu	a5,-84(s0)
	ld	a4,-24(s0)
	bltu	a4,a5,.L30
.LBE2:
	.loc 1 223 9
	j	.L31
.L32:
	.loc 1 224 5
	ld	a5,-80(s0)
	addi	a5,a5,-1
	sd	a5,-80(s0)
	.loc 1 224 12
	ld	a4,-72(s0)
	ld	a5,-80(s0)
	add	a5,a4,a5
	.loc 1 224 5
	lbu	a0,0(a5)
	ld	a5,-56(s0)
	addi	a4,a5,1
	sd	a4,-56(s0)
	ld	a4,-40(s0)
	ld	a3,-64(s0)
	mv	a2,a5
	ld	a1,-48(s0)
	jalr	a4
.LVL2:
.L31:
	.loc 1 223 10
	ld	a5,-80(s0)
	bne	a5,zero,.L32
	.loc 1 228 13
	lw	a5,-88(s0)
	andi	a5,a5,2
	sext.w	a5,a5
	.loc 1 228 6
	beq	a5,zero,.L33
	.loc 1 229 11
	j	.L34
.L35:
	.loc 1 230 7
	ld	a5,-56(s0)
	addi	a4,a5,1
	sd	a4,-56(s0)
	ld	a4,-40(s0)
	ld	a3,-64(s0)
	mv	a2,a5
	ld	a1,-48(s0)
	li	a0,32
	jalr	a4
.LVL3:
.L34:
	.loc 1 229 16
	ld	a4,-56(s0)
	ld	a5,-32(s0)
	sub	a4,a4,a5
	.loc 1 229 28
	lwu	a5,-84(s0)
	bltu	a4,a5,.L35
.L33:
	.loc 1 234 10
	ld	a5,-56(s0)
	.loc 1 235 1
	mv	a0,a5
	ld	ra,88(sp)
	.cfi_restore 1
	ld	s0,80(sp)
	.cfi_restore 8
	.cfi_def_cfa 2, 96
	addi	sp,sp,96
	.cfi_def_cfa_offset 0
	jr	ra
	.cfi_endproc
.LFE9:
	.size	_out_rev, .-_out_rev
	.align	1
	.type	_ntoa_format, @function
_ntoa_format:
.LFB10:
	.loc 1 240 1
	.cfi_startproc
	addi	sp,sp,-80
	.cfi_def_cfa_offset 80
	sd	ra,72(sp)
	sd	s0,64(sp)
	.cfi_offset 1, -8
	.cfi_offset 8, -16
	addi	s0,sp,80
	.cfi_def_cfa 8, 0
	sd	a0,-24(s0)
	sd	a1,-32(s0)
	sd	a2,-40(s0)
	sd	a3,-48(s0)
	sd	a4,-56(s0)
	sd	a5,-64(s0)
	mv	a5,a6
	mv	a4,a7
	sb	a5,-65(s0)
	mv	a5,a4
	sw	a5,-72(s0)
	.loc 1 242 15
	lw	a5,16(s0)
	andi	a5,a5,2
	sext.w	a5,a5
	.loc 1 242 6
	bne	a5,zero,.L38
	.loc 1 243 8
	lw	a5,8(s0)
	sext.w	a5,a5
	beq	a5,zero,.L41
	.loc 1 243 25 discriminator 1
	lw	a5,16(s0)
	andi	a5,a5,1
	sext.w	a5,a5
	.loc 1 243 15 discriminator 1
	beq	a5,zero,.L41
	.loc 1 243 42 discriminator 2
	lbu	a5,-65(s0)
	andi	a5,a5,0xff
	bne	a5,zero,.L40
	.loc 1 243 65 discriminator 3
	lw	a5,16(s0)
	andi	a5,a5,12
	sext.w	a5,a5
	.loc 1 243 55 discriminator 3
	beq	a5,zero,.L41
.L40:
	.loc 1 244 12
	lw	a5,8(s0)
	addiw	a5,a5,-1
	sw	a5,8(s0)
	.loc 1 246 11
	j	.L41
.L43:
	.loc 1 247 14
	ld	a5,-64(s0)
	addi	a4,a5,1
	sd	a4,-64(s0)
	.loc 1 247 10
	ld	a4,-56(s0)
	add	a5,a4,a5
	.loc 1 247 18
	li	a4,48
	sb	a4,0(a5)
.L41:
	.loc 1 246 17
	lwu	a5,0(s0)
	.loc 1 246 25
	ld	a4,-64(s0)
	bgeu	a4,a5,.L44
	.loc 1 246 25 is_stmt 0 discriminator 1
	ld	a4,-64(s0)
	li	a5,31
	bleu	a4,a5,.L43
	.loc 1 249 11 is_stmt 1
	j	.L44
.L45:
	.loc 1 250 14
	ld	a5,-64(s0)
	addi	a4,a5,1
	sd	a4,-64(s0)
	.loc 1 250 10
	ld	a4,-56(s0)
	add	a5,a4,a5
	.loc 1 250 18
	li	a4,48
	sb	a4,0(a5)
.L44:
	.loc 1 249 19
	lw	a5,16(s0)
	andi	a5,a5,1
	sext.w	a5,a5
	.loc 1 249 53
	beq	a5,zero,.L38
	.loc 1 249 44 discriminator 1
	lwu	a5,8(s0)
	.loc 1 249 36 discriminator 1
	ld	a4,-64(s0)
	bgeu	a4,a5,.L38
	.loc 1 249 53 discriminator 2
	ld	a4,-64(s0)
	li	a5,31
	bleu	a4,a5,.L45
.L38:
	.loc 1 255 13
	lw	a5,16(s0)
	andi	a5,a5,16
	sext.w	a5,a5
	.loc 1 255 6
	beq	a5,zero,.L46
	.loc 1 256 17
	lw	a5,16(s0)
	andi	a5,a5,1024
	sext.w	a5,a5
	.loc 1 256 8
	bne	a5,zero,.L47
	.loc 1 256 36 discriminator 1
	ld	a5,-64(s0)
	beq	a5,zero,.L47
	.loc 1 256 52 discriminator 2
	lwu	a5,0(s0)
	.loc 1 256 43 discriminator 2
	ld	a4,-64(s0)
	beq	a4,a5,.L48
	.loc 1 256 69 discriminator 3
	lwu	a5,8(s0)
	.loc 1 256 61 discriminator 3
	ld	a4,-64(s0)
	bne	a4,a5,.L47
.L48:
	.loc 1 257 10
	ld	a5,-64(s0)
	addi	a5,a5,-1
	sd	a5,-64(s0)
	.loc 1 258 10
	ld	a5,-64(s0)
	beq	a5,zero,.L47
	.loc 1 258 15 discriminator 1
	lw	a5,-72(s0)
	sext.w	a4,a5
	li	a5,16
	bne	a4,a5,.L47
	.loc 1 259 12
	ld	a5,-64(s0)
	addi	a5,a5,-1
	sd	a5,-64(s0)
.L47:
	.loc 1 262 8
	lw	a5,-72(s0)
	sext.w	a4,a5
	li	a5,16
	bne	a4,a5,.L49
	.loc 1 262 34 discriminator 1
	lw	a5,16(s0)
	andi	a5,a5,32
	sext.w	a5,a5
	.loc 1 262 23 discriminator 1
	bne	a5,zero,.L49
	.loc 1 262 53 discriminator 2
	ld	a4,-64(s0)
	li	a5,31
	bgtu	a4,a5,.L49
	.loc 1 263 14
	ld	a5,-64(s0)
	addi	a4,a5,1
	sd	a4,-64(s0)
	.loc 1 263 10
	ld	a4,-56(s0)
	add	a5,a4,a5
	.loc 1 263 18
	li	a4,120
	sb	a4,0(a5)
	j	.L50
.L49:
	.loc 1 265 13
	lw	a5,-72(s0)
	sext.w	a4,a5
	li	a5,16
	bne	a4,a5,.L51
	.loc 1 265 38 discriminator 1
	lw	a5,16(s0)
	andi	a5,a5,32
	sext.w	a5,a5
	.loc 1 265 28 discriminator 1
	beq	a5,zero,.L51
	.loc 1 265 57 discriminator 2
	ld	a4,-64(s0)
	li	a5,31
	bgtu	a4,a5,.L51
	.loc 1 266 14
	ld	a5,-64(s0)
	addi	a4,a5,1
	sd	a4,-64(s0)
	.loc 1 266 10
	ld	a4,-56(s0)
	add	a5,a4,a5
	.loc 1 266 18
	li	a4,88
	sb	a4,0(a5)
	j	.L50
.L51:
	.loc 1 268 13
	lw	a5,-72(s0)
	sext.w	a4,a5
	li	a5,2
	bne	a4,a5,.L50
	.loc 1 268 27 discriminator 1
	ld	a4,-64(s0)
	li	a5,31
	bgtu	a4,a5,.L50
	.loc 1 269 14
	ld	a5,-64(s0)
	addi	a4,a5,1
	sd	a4,-64(s0)
	.loc 1 269 10
	ld	a4,-56(s0)
	add	a5,a4,a5
	.loc 1 269 18
	li	a4,98
	sb	a4,0(a5)
.L50:
	.loc 1 271 8
	ld	a4,-64(s0)
	li	a5,31
	bgtu	a4,a5,.L46
	.loc 1 272 14
	ld	a5,-64(s0)
	addi	a4,a5,1
	sd	a4,-64(s0)
	.loc 1 272 10
	ld	a4,-56(s0)
	add	a5,a4,a5
	.loc 1 272 18
	li	a4,48
	sb	a4,0(a5)
.L46:
	.loc 1 276 6
	ld	a4,-64(s0)
	li	a5,31
	bgtu	a4,a5,.L52
	.loc 1 277 8
	lbu	a5,-65(s0)
	andi	a5,a5,0xff
	beq	a5,zero,.L53
	.loc 1 278 14
	ld	a5,-64(s0)
	addi	a4,a5,1
	sd	a4,-64(s0)
	.loc 1 278 10
	ld	a4,-56(s0)
	add	a5,a4,a5
	.loc 1 278 18
	li	a4,45
	sb	a4,0(a5)
	j	.L52
.L53:
	.loc 1 280 20
	lw	a5,16(s0)
	andi	a5,a5,4
	sext.w	a5,a5
	.loc 1 280 13
	beq	a5,zero,.L54
	.loc 1 281 14
	ld	a5,-64(s0)
	addi	a4,a5,1
	sd	a4,-64(s0)
	.loc 1 281 10
	ld	a4,-56(s0)
	add	a5,a4,a5
	.loc 1 281 18
	li	a4,43
	sb	a4,0(a5)
	j	.L52
.L54:
	.loc 1 283 20
	lw	a5,16(s0)
	andi	a5,a5,8
	sext.w	a5,a5
	.loc 1 283 13
	beq	a5,zero,.L52
	.loc 1 284 14
	ld	a5,-64(s0)
	addi	a4,a5,1
	sd	a4,-64(s0)
	.loc 1 284 10
	ld	a4,-56(s0)
	add	a5,a4,a5
	.loc 1 284 18
	li	a4,32
	sb	a4,0(a5)
.L52:
	.loc 1 288 10
	lw	a4,16(s0)
	lw	a5,8(s0)
	mv	a7,a4
	mv	a6,a5
	ld	a5,-64(s0)
	ld	a4,-56(s0)
	ld	a3,-48(s0)
	ld	a2,-40(s0)
	ld	a1,-32(s0)
	ld	a0,-24(s0)
	call	_out_rev
	mv	a5,a0
	.loc 1 289 1
	mv	a0,a5
	ld	ra,72(sp)
	.cfi_restore 1
	ld	s0,64(sp)
	.cfi_restore 8
	.cfi_def_cfa 2, 80
	addi	sp,sp,80
	.cfi_def_cfa_offset 0
	jr	ra
	.cfi_endproc
.LFE10:
	.size	_ntoa_format, .-_ntoa_format
	.align	1
	.type	_ntoa_long, @function
_ntoa_long:
.LFB11:
	.loc 1 294 1
	.cfi_startproc
	addi	sp,sp,-160
	.cfi_def_cfa_offset 160
	sd	ra,152(sp)
	sd	s0,144(sp)
	.cfi_offset 1, -8
	.cfi_offset 8, -16
	addi	s0,sp,160
	.cfi_def_cfa 8, 0
	sd	a0,-72(s0)
	sd	a1,-80(s0)
	sd	a2,-88(s0)
	sd	a3,-96(s0)
	sd	a4,-104(s0)
	sd	a6,-120(s0)
	mv	a4,a7
	sb	a5,-105(s0)
	mv	a5,a4
	sw	a5,-112(s0)
	.loc 1 296 10
	sd	zero,-24(s0)
	.loc 1 299 6
	ld	a5,-104(s0)
	bne	a5,zero,.L57
	.loc 1 300 11
	lw	a5,8(s0)
	andi	a5,a5,-17
	sw	a5,8(s0)
.L57:
	.loc 1 304 15
	lw	a5,8(s0)
	andi	a5,a5,1024
	sext.w	a5,a5
	.loc 1 304 6
	beq	a5,zero,.L64
	.loc 1 304 34 discriminator 1
	ld	a5,-104(s0)
	beq	a5,zero,.L59
.L64:
.LBB3:
	.loc 1 306 39
	ld	a4,-104(s0)
	ld	a5,-120(s0)
	remu	a5,a4,a5
	.loc 1 306 18
	sb	a5,-25(s0)
	.loc 1 307 18
	lbu	a5,-25(s0)
	andi	a4,a5,0xff
	li	a5,9
	bgtu	a4,a5,.L60
	.loc 1 307 18 is_stmt 0 discriminator 1
	lbu	a5,-25(s0)
	addiw	a5,a5,48
	andi	a5,a5,0xff
	j	.L61
.L60:
	.loc 1 307 54 is_stmt 1 discriminator 2
	lw	a5,8(s0)
	andi	a5,a5,32
	sext.w	a5,a5
	.loc 1 307 85 discriminator 2
	beq	a5,zero,.L62
	.loc 1 307 85 is_stmt 0 discriminator 4
	li	a5,65
	j	.L63
.L62:
	.loc 1 307 85 discriminator 5
	li	a5,97
.L63:
	.loc 1 307 85 discriminator 7
	lbu	a4,-25(s0)
	addw	a5,a5,a4
	andi	a5,a5,0xff
	.loc 1 307 18 is_stmt 1 discriminator 7
	addiw	a5,a5,-10
	andi	a5,a5,0xff
.L61:
	.loc 1 307 14 discriminator 8
	ld	a4,-24(s0)
	addi	a3,a4,1
	sd	a3,-24(s0)
	.loc 1 307 18 discriminator 8
	addi	a4,a4,-16
	add	a4,a4,s0
	sb	a5,-48(a4)
	.loc 1 308 13
	ld	a4,-104(s0)
	ld	a5,-120(s0)
	divu	a5,a4,a5
	sd	a5,-104(s0)
.LBE3:
	.loc 1 309 20
	ld	a5,-104(s0)
	beq	a5,zero,.L59
	.loc 1 309 20 is_stmt 0 discriminator 1
	ld	a4,-24(s0)
	li	a5,31
	bleu	a4,a5,.L64
.L59:
	.loc 1 312 10 is_stmt 1
	ld	a5,-120(s0)
	sext.w	a2,a5
	lbu	a3,-105(s0)
	addi	a4,s0,-64
	lw	a5,8(s0)
	sd	a5,16(sp)
	lw	a5,0(s0)
	sd	a5,8(sp)
	lw	a5,-112(s0)
	sd	a5,0(sp)
	mv	a7,a2
	mv	a6,a3
	ld	a5,-24(s0)
	ld	a3,-96(s0)
	ld	a2,-88(s0)
	ld	a1,-80(s0)
	ld	a0,-72(s0)
	call	_ntoa_format
	mv	a5,a0
	.loc 1 313 1
	mv	a0,a5
	ld	ra,152(sp)
	.cfi_restore 1
	ld	s0,144(sp)
	.cfi_restore 8
	.cfi_def_cfa 2, 160
	addi	sp,sp,160
	.cfi_def_cfa_offset 0
	jr	ra
	.cfi_endproc
.LFE11:
	.size	_ntoa_long, .-_ntoa_long
	.align	1
	.type	_ntoa_long_long, @function
_ntoa_long_long:
.LFB12:
	.loc 1 319 1
	.cfi_startproc
	addi	sp,sp,-160
	.cfi_def_cfa_offset 160
	sd	ra,152(sp)
	sd	s0,144(sp)
	.cfi_offset 1, -8
	.cfi_offset 8, -16
	addi	s0,sp,160
	.cfi_def_cfa 8, 0
	sd	a0,-72(s0)
	sd	a1,-80(s0)
	sd	a2,-88(s0)
	sd	a3,-96(s0)
	sd	a4,-104(s0)
	sd	a6,-120(s0)
	mv	a4,a7
	sb	a5,-105(s0)
	mv	a5,a4
	sw	a5,-112(s0)
	.loc 1 321 10
	sd	zero,-24(s0)
	.loc 1 324 6
	ld	a5,-104(s0)
	bne	a5,zero,.L67
	.loc 1 325 11
	lw	a5,8(s0)
	andi	a5,a5,-17
	sw	a5,8(s0)
.L67:
	.loc 1 329 15
	lw	a5,8(s0)
	andi	a5,a5,1024
	sext.w	a5,a5
	.loc 1 329 6
	beq	a5,zero,.L74
	.loc 1 329 34 discriminator 1
	ld	a5,-104(s0)
	beq	a5,zero,.L69
.L74:
.LBB4:
	.loc 1 331 39
	ld	a4,-104(s0)
	ld	a5,-120(s0)
	remu	a5,a4,a5
	.loc 1 331 18
	sb	a5,-25(s0)
	.loc 1 332 18
	lbu	a5,-25(s0)
	andi	a4,a5,0xff
	li	a5,9
	bgtu	a4,a5,.L70
	.loc 1 332 18 is_stmt 0 discriminator 1
	lbu	a5,-25(s0)
	addiw	a5,a5,48
	andi	a5,a5,0xff
	j	.L71
.L70:
	.loc 1 332 54 is_stmt 1 discriminator 2
	lw	a5,8(s0)
	andi	a5,a5,32
	sext.w	a5,a5
	.loc 1 332 85 discriminator 2
	beq	a5,zero,.L72
	.loc 1 332 85 is_stmt 0 discriminator 4
	li	a5,65
	j	.L73
.L72:
	.loc 1 332 85 discriminator 5
	li	a5,97
.L73:
	.loc 1 332 85 discriminator 7
	lbu	a4,-25(s0)
	addw	a5,a5,a4
	andi	a5,a5,0xff
	.loc 1 332 18 is_stmt 1 discriminator 7
	addiw	a5,a5,-10
	andi	a5,a5,0xff
.L71:
	.loc 1 332 14 discriminator 8
	ld	a4,-24(s0)
	addi	a3,a4,1
	sd	a3,-24(s0)
	.loc 1 332 18 discriminator 8
	addi	a4,a4,-16
	add	a4,a4,s0
	sb	a5,-48(a4)
	.loc 1 333 13
	ld	a4,-104(s0)
	ld	a5,-120(s0)
	divu	a5,a4,a5
	sd	a5,-104(s0)
.LBE4:
	.loc 1 334 20
	ld	a5,-104(s0)
	beq	a5,zero,.L69
	.loc 1 334 20 is_stmt 0 discriminator 1
	ld	a4,-24(s0)
	li	a5,31
	bleu	a4,a5,.L74
.L69:
	.loc 1 337 10 is_stmt 1
	ld	a5,-120(s0)
	sext.w	a2,a5
	lbu	a3,-105(s0)
	addi	a4,s0,-64
	lw	a5,8(s0)
	sd	a5,16(sp)
	lw	a5,0(s0)
	sd	a5,8(sp)
	lw	a5,-112(s0)
	sd	a5,0(sp)
	mv	a7,a2
	mv	a6,a3
	ld	a5,-24(s0)
	ld	a3,-96(s0)
	ld	a2,-88(s0)
	ld	a1,-80(s0)
	ld	a0,-72(s0)
	call	_ntoa_format
	mv	a5,a0
	.loc 1 338 1
	mv	a0,a5
	ld	ra,152(sp)
	.cfi_restore 1
	ld	s0,144(sp)
	.cfi_restore 8
	.cfi_def_cfa 2, 160
	addi	sp,sp,160
	.cfi_def_cfa_offset 0
	jr	ra
	.cfi_endproc
.LFE12:
	.size	_ntoa_long_long, .-_ntoa_long_long
	.section	.rodata
	.align	3
.LC0:
	.string	"nan"
	.align	3
.LC2:
	.string	"fni-"
	.align	3
.LC4:
	.string	"fni+"
	.align	3
.LC5:
	.string	"fni"
	.text
	.align	1
	.type	_ftoa, @function
_ftoa:
.LFB13:
	.loc 1 352 1
	.cfi_startproc
	addi	sp,sp,-160
	.cfi_def_cfa_offset 160
	sd	ra,152(sp)
	sd	s0,144(sp)
	.cfi_offset 1, -8
	.cfi_offset 8, -16
	addi	s0,sp,160
	.cfi_def_cfa 8, 0
	sd	a0,-104(s0)
	sd	a1,-112(s0)
	sd	a2,-120(s0)
	sd	a3,-128(s0)
	fsd	fa0,-136(s0)
	mv	a2,a4
	mv	a3,a5
	mv	a4,a6
	mv	a5,a2
	sw	a5,-140(s0)
	mv	a5,a3
	sw	a5,-144(s0)
	mv	a5,a4
	sw	a5,-148(s0)
	.loc 1 354 10
	sd	zero,-24(s0)
	.loc 1 355 10
	fmv.d.x	fa5,zero
	fsd	fa5,-56(s0)
	.loc 1 361 6
	fld	fa4,-136(s0)
	fld	fa5,-136(s0)
	feq.d	a5,fa4,fa5
	bne	a5,zero,.L77
	.loc 1 362 12
	lw	a4,-148(s0)
	lw	a5,-144(s0)
	mv	a7,a4
	mv	a6,a5
	li	a5,3
	lla	a4,.LC0
	ld	a3,-128(s0)
	ld	a2,-120(s0)
	ld	a1,-112(s0)
	ld	a0,-104(s0)
	call	_out_rev
	mv	a5,a0
	j	.L122
.L77:
	.loc 1 363 6
	fld	fa4,-136(s0)
	lla	a5,.LC1
	fld	fa5,0(a5)
	flt.d	a5,fa4,fa5
	beq	a5,zero,.L128
	.loc 1 364 12
	lw	a4,-148(s0)
	lw	a5,-144(s0)
	mv	a7,a4
	mv	a6,a5
	li	a5,4
	lla	a4,.LC2
	ld	a3,-128(s0)
	ld	a2,-120(s0)
	ld	a1,-112(s0)
	ld	a0,-104(s0)
	call	_out_rev
	mv	a5,a0
	j	.L122
.L128:
	.loc 1 365 6
	fld	fa4,-136(s0)
	lla	a5,.LC3
	fld	fa5,0(a5)
	fgt.d	a5,fa4,fa5
	beq	a5,zero,.L129
	.loc 1 366 54
	lw	a5,-148(s0)
	andi	a5,a5,4
	sext.w	a5,a5
	.loc 1 366 12
	beq	a5,zero,.L83
	.loc 1 366 12 is_stmt 0 discriminator 1
	lla	a4,.LC4
	j	.L84
.L83:
	.loc 1 366 12 discriminator 2
	lla	a4,.LC5
.L84:
	.loc 1 366 93 is_stmt 1 discriminator 4
	lw	a5,-148(s0)
	andi	a5,a5,4
	sext.w	a5,a5
	.loc 1 366 12 discriminator 4
	beq	a5,zero,.L85
	.loc 1 366 12 is_stmt 0 discriminator 5
	li	a5,4
	j	.L86
.L85:
	.loc 1 366 12 discriminator 6
	li	a5,3
.L86:
	.loc 1 366 12 discriminator 8
	lw	a2,-148(s0)
	lw	a3,-144(s0)
	mv	a7,a2
	mv	a6,a3
	ld	a3,-128(s0)
	ld	a2,-120(s0)
	ld	a1,-112(s0)
	ld	a0,-104(s0)
	call	_out_rev
	mv	a5,a0
	.loc 1 366 12
	j	.L122
.L129:
	.loc 1 370 6 is_stmt 1
	fld	fa4,-136(s0)
	lla	a5,.LC6
	fld	fa5,0(a5)
	fgt.d	a5,fa4,fa5
	bne	a5,zero,.L87
	.loc 1 370 34 discriminator 1
	fld	fa4,-136(s0)
	lla	a5,.LC7
	fld	fa5,0(a5)
	flt.d	a5,fa4,fa5
	beq	a5,zero,.L130
.L87:
	.loc 1 372 12
	lw	a3,-148(s0)
	lw	a5,-144(s0)
	lw	a4,-140(s0)
	mv	a6,a3
	fld	fa0,-136(s0)
	ld	a3,-128(s0)
	ld	a2,-120(s0)
	ld	a1,-112(s0)
	ld	a0,-104(s0)
	call	_etoa
	mv	a5,a0
	j	.L122
.L130:
	.loc 1 379 8
	sb	zero,-25(s0)
	.loc 1 380 6
	fld	fa5,-136(s0)
	fmv.d.x	fa4,zero
	flt.d	a5,fa5,fa4
	beq	a5,zero,.L90
	.loc 1 381 14
	li	a5,1
	sb	a5,-25(s0)
	.loc 1 382 11
	fmv.d.x	fa4,zero
	fld	fa5,-136(s0)
	fsub.d	fa5,fa4,fa5
	fsd	fa5,-136(s0)
.L90:
	.loc 1 386 15
	lw	a5,-148(s0)
	andi	a5,a5,1024
	sext.w	a5,a5
	.loc 1 386 6
	bne	a5,zero,.L93
	.loc 1 387 10
	li	a5,6
	sw	a5,-140(s0)
	.loc 1 390 9
	j	.L93
.L95:
	.loc 1 391 12
	ld	a5,-24(s0)
	addi	a4,a5,1
	sd	a4,-24(s0)
	.loc 1 391 16
	addi	a5,a5,-16
	add	a5,a5,s0
	li	a4,48
	sb	a4,-80(a5)
	.loc 1 392 9
	lw	a5,-140(s0)
	addiw	a5,a5,-1
	sw	a5,-140(s0)
.L93:
	.loc 1 390 42
	ld	a4,-24(s0)
	li	a5,31
	bgtu	a4,a5,.L94
	.loc 1 390 42 is_stmt 0 discriminator 1
	lw	a5,-140(s0)
	sext.w	a4,a5
	li	a5,9
	bgtu	a4,a5,.L95
.L94:
	.loc 1 395 7 is_stmt 1
	fld	fa5,-136(s0)
	fcvt.w.d a5,fa5,rtz
	sw	a5,-32(s0)
	.loc 1 396 23
	lw	a5,-32(s0)
	fcvt.d.w	fa5,a5
	fld	fa4,-136(s0)
	fsub.d	fa4,fa4,fa5
	.loc 1 396 39
	lla	a4,pow10.0
	lwu	a5,-140(s0)
	slli	a5,a5,3
	add	a5,a4,a5
	fld	fa5,0(a5)
	.loc 1 396 10
	fmul.d	fa5,fa4,fa5
	fsd	fa5,-64(s0)
	.loc 1 397 17
	fld	fa5,-64(s0)
	fcvt.lu.d a5,fa5,rtz
	sd	a5,-40(s0)
	.loc 1 398 14
	ld	a5,-40(s0)
	fcvt.d.lu	fa5,a5
	.loc 1 398 8
	fld	fa4,-64(s0)
	fsub.d	fa5,fa4,fa5
	fsd	fa5,-56(s0)
	.loc 1 400 6
	fld	fa4,-56(s0)
	lla	a5,.LC8
	fld	fa5,0(a5)
	fgt.d	a5,fa4,fa5
	beq	a5,zero,.L131
	.loc 1 401 5
	ld	a5,-40(s0)
	addi	a5,a5,1
	sd	a5,-40(s0)
	.loc 1 403 14
	ld	a5,-40(s0)
	fcvt.d.lu	fa4,a5
	.loc 1 403 22
	lla	a4,pow10.0
	lwu	a5,-140(s0)
	slli	a5,a5,3
	add	a5,a4,a5
	fld	fa5,0(a5)
	.loc 1 403 8
	fge.d	a5,fa4,fa5
	beq	a5,zero,.L98
	.loc 1 404 12
	sd	zero,-40(s0)
	.loc 1 405 7
	lw	a5,-32(s0)
	addiw	a5,a5,1
	sw	a5,-32(s0)
	j	.L98
.L131:
	.loc 1 408 11
	fld	fa4,-56(s0)
	lla	a5,.LC8
	fld	fa5,0(a5)
	flt.d	a5,fa4,fa5
	bne	a5,zero,.L98
	.loc 1 410 11
	ld	a5,-40(s0)
	beq	a5,zero,.L100
	.loc 1 410 34 discriminator 1
	ld	a5,-40(s0)
	andi	a5,a5,1
	.loc 1 410 25 discriminator 1
	beq	a5,zero,.L98
.L100:
	.loc 1 412 5
	ld	a5,-40(s0)
	addi	a5,a5,1
	sd	a5,-40(s0)
.L98:
	.loc 1 415 6
	lw	a5,-140(s0)
	sext.w	a5,a5
	bne	a5,zero,.L101
	.loc 1 416 20
	lw	a5,-32(s0)
	fcvt.d.w	fa5,a5
	.loc 1 416 10
	fld	fa4,-136(s0)
	fsub.d	fa5,fa4,fa5
	fsd	fa5,-56(s0)
	.loc 1 417 17
	fld	fa4,-56(s0)
	lla	a5,.LC8
	fld	fa5,0(a5)
	flt.d	a5,fa4,fa5
	snez	a5,a5
	andi	a5,a5,0xff
	.loc 1 417 10
	xori	a5,a5,1
	andi	a5,a5,0xff
	.loc 1 417 8
	bne	a5,zero,.L102
	.loc 1 417 24 discriminator 2
	fld	fa4,-56(s0)
	lla	a5,.LC8
	fld	fa5,0(a5)
	fgt.d	a5,fa4,fa5
	beq	a5,zero,.L103
.L102:
	.loc 1 417 51 discriminator 3
	lw	a5,-32(s0)
	andi	a5,a5,1
	sext.w	a5,a5
	.loc 1 417 41 discriminator 3
	beq	a5,zero,.L111
	.loc 1 420 7
	lw	a5,-32(s0)
	addiw	a5,a5,1
	sw	a5,-32(s0)
	j	.L111
.L101:
.LBB5:
	.loc 1 424 18
	lw	a5,-140(s0)
	sw	a5,-44(s0)
	.loc 1 426 11
	j	.L105
.L107:
	.loc 1 427 7
	lw	a5,-44(s0)
	addiw	a5,a5,-1
	sw	a5,-44(s0)
	.loc 1 428 39
	ld	a4,-40(s0)
	li	a5,10
	remu	a5,a4,a5
	.loc 1 428 20
	andi	a4,a5,0xff
	.loc 1 428 14
	ld	a5,-24(s0)
	addi	a3,a5,1
	sd	a3,-24(s0)
	.loc 1 428 20
	addiw	a4,a4,48
	andi	a4,a4,0xff
	.loc 1 428 18
	addi	a5,a5,-16
	add	a5,a5,s0
	sb	a4,-80(a5)
	.loc 1 429 18
	ld	a4,-40(s0)
	li	a5,10
	divu	a5,a4,a5
	sd	a5,-40(s0)
	.loc 1 429 10
	ld	a5,-40(s0)
	beq	a5,zero,.L132
.L105:
	.loc 1 426 16
	ld	a4,-24(s0)
	li	a5,31
	bleu	a4,a5,.L107
	j	.L108
.L132:
	.loc 1 430 9
	nop
	.loc 1 434 11
	j	.L108
.L110:
	.loc 1 435 14
	ld	a5,-24(s0)
	addi	a4,a5,1
	sd	a4,-24(s0)
	.loc 1 435 18
	addi	a5,a5,-16
	add	a5,a5,s0
	li	a4,48
	sb	a4,-80(a5)
.L108:
	.loc 1 434 44
	ld	a4,-24(s0)
	li	a5,31
	bgtu	a4,a5,.L109
	.loc 1 434 53 discriminator 1
	lw	a5,-44(s0)
	addiw	a4,a5,-1
	sw	a4,-44(s0)
	.loc 1 434 44 discriminator 1
	bne	a5,zero,.L110
.L109:
	.loc 1 437 8
	ld	a4,-24(s0)
	li	a5,31
	bgtu	a4,a5,.L111
	.loc 1 439 14
	ld	a5,-24(s0)
	addi	a4,a5,1
	sd	a4,-24(s0)
	.loc 1 439 18
	addi	a5,a5,-16
	add	a5,a5,s0
	li	a4,46
	sb	a4,-80(a5)
.L103:
.LBE5:
	.loc 1 444 9
	j	.L111
.L113:
	.loc 1 445 37
	lw	a5,-32(s0)
	mv	a4,a5
	li	a5,10
	remw	a5,a4,a5
	sext.w	a5,a5
	.loc 1 445 18
	andi	a4,a5,0xff
	.loc 1 445 12
	ld	a5,-24(s0)
	addi	a3,a5,1
	sd	a3,-24(s0)
	.loc 1 445 18
	addiw	a4,a4,48
	andi	a4,a4,0xff
	.loc 1 445 16
	addi	a5,a5,-16
	add	a5,a5,s0
	sb	a4,-80(a5)
	.loc 1 446 17
	lw	a5,-32(s0)
	mv	a4,a5
	li	a5,10
	divw	a5,a4,a5
	sw	a5,-32(s0)
	.loc 1 446 8
	lw	a5,-32(s0)
	sext.w	a5,a5
	beq	a5,zero,.L133
.L111:
	.loc 1 444 14
	ld	a4,-24(s0)
	li	a5,31
	bleu	a4,a5,.L113
	j	.L112
.L133:
	.loc 1 447 7
	nop
.L112:
	.loc 1 452 15
	lw	a5,-148(s0)
	andi	a5,a5,2
	sext.w	a5,a5
	.loc 1 452 6
	bne	a5,zero,.L114
	.loc 1 452 39 discriminator 1
	lw	a5,-148(s0)
	andi	a5,a5,1
	sext.w	a5,a5
	.loc 1 452 29 discriminator 1
	beq	a5,zero,.L114
	.loc 1 453 8
	lw	a5,-144(s0)
	sext.w	a5,a5
	beq	a5,zero,.L117
	.loc 1 453 15 discriminator 1
	lbu	a5,-25(s0)
	andi	a5,a5,0xff
	bne	a5,zero,.L116
	.loc 1 453 38 discriminator 2
	lw	a5,-148(s0)
	andi	a5,a5,12
	sext.w	a5,a5
	.loc 1 453 28 discriminator 2
	beq	a5,zero,.L117
.L116:
	.loc 1 454 12
	lw	a5,-144(s0)
	addiw	a5,a5,-1
	sw	a5,-144(s0)
	.loc 1 456 11
	j	.L117
.L118:
	.loc 1 457 14
	ld	a5,-24(s0)
	addi	a4,a5,1
	sd	a4,-24(s0)
	.loc 1 457 18
	addi	a5,a5,-16
	add	a5,a5,s0
	li	a4,48
	sb	a4,-80(a5)
.L117:
	.loc 1 456 17
	lwu	a5,-144(s0)
	.loc 1 456 26
	ld	a4,-24(s0)
	bgeu	a4,a5,.L114
	.loc 1 456 26 is_stmt 0 discriminator 1
	ld	a4,-24(s0)
	li	a5,31
	bleu	a4,a5,.L118
.L114:
	.loc 1 461 6 is_stmt 1
	ld	a4,-24(s0)
	li	a5,31
	bgtu	a4,a5,.L119
	.loc 1 462 8
	lbu	a5,-25(s0)
	andi	a5,a5,0xff
	beq	a5,zero,.L120
	.loc 1 463 14
	ld	a5,-24(s0)
	addi	a4,a5,1
	sd	a4,-24(s0)
	.loc 1 463 18
	addi	a5,a5,-16
	add	a5,a5,s0
	li	a4,45
	sb	a4,-80(a5)
	j	.L119
.L120:
	.loc 1 465 20
	lw	a5,-148(s0)
	andi	a5,a5,4
	sext.w	a5,a5
	.loc 1 465 13
	beq	a5,zero,.L121
	.loc 1 466 14
	ld	a5,-24(s0)
	addi	a4,a5,1
	sd	a4,-24(s0)
	.loc 1 466 18
	addi	a5,a5,-16
	add	a5,a5,s0
	li	a4,43
	sb	a4,-80(a5)
	j	.L119
.L121:
	.loc 1 468 20
	lw	a5,-148(s0)
	andi	a5,a5,8
	sext.w	a5,a5
	.loc 1 468 13
	beq	a5,zero,.L119
	.loc 1 469 14
	ld	a5,-24(s0)
	addi	a4,a5,1
	sd	a4,-24(s0)
	.loc 1 469 18
	addi	a5,a5,-16
	add	a5,a5,s0
	li	a4,32
	sb	a4,-80(a5)
.L119:
	.loc 1 473 10
	lw	a3,-148(s0)
	lw	a5,-144(s0)
	addi	a4,s0,-96
	mv	a7,a3
	mv	a6,a5
	ld	a5,-24(s0)
	ld	a3,-128(s0)
	ld	a2,-120(s0)
	ld	a1,-112(s0)
	ld	a0,-104(s0)
	call	_out_rev
	mv	a5,a0
.L122:
	.loc 1 474 1
	mv	a0,a5
	ld	ra,152(sp)
	.cfi_restore 1
	ld	s0,144(sp)
	.cfi_restore 8
	.cfi_def_cfa 2, 160
	addi	sp,sp,160
	.cfi_def_cfa_offset 0
	jr	ra
	.cfi_endproc
.LFE13:
	.size	_ftoa, .-_ftoa
	.align	1
	.type	_etoa, @function
_etoa:
.LFB14:
	.loc 1 480 1
	.cfi_startproc
	addi	sp,sp,-160
	.cfi_def_cfa_offset 160
	sd	ra,152(sp)
	sd	s0,144(sp)
	.cfi_offset 1, -8
	.cfi_offset 8, -16
	addi	s0,sp,160
	.cfi_def_cfa 8, 0
	sd	a0,-88(s0)
	sd	a1,-96(s0)
	sd	a2,-104(s0)
	sd	a3,-112(s0)
	fsd	fa0,-120(s0)
	mv	a2,a4
	mv	a3,a5
	mv	a4,a6
	mv	a5,a2
	sw	a5,-124(s0)
	mv	a5,a3
	sw	a5,-128(s0)
	mv	a5,a4
	sw	a5,-132(s0)
	.loc 1 482 6
	fld	fa4,-120(s0)
	fld	fa5,-120(s0)
	feq.d	a5,fa4,fa5
	beq	a5,zero,.L135
	.loc 1 482 24 discriminator 1
	fld	fa4,-120(s0)
	lla	a5,.LC3
	fld	fa5,0(a5)
	fgt.d	a5,fa4,fa5
	bne	a5,zero,.L135
	.loc 1 482 45 discriminator 2
	fld	fa4,-120(s0)
	lla	a5,.LC1
	fld	fa5,0(a5)
	flt.d	a5,fa4,fa5
	beq	a5,zero,.L166
.L135:
	.loc 1 483 12
	lw	a3,-132(s0)
	lw	a5,-128(s0)
	lw	a4,-124(s0)
	mv	a6,a3
	fld	fa0,-120(s0)
	ld	a3,-112(s0)
	ld	a2,-104(s0)
	ld	a1,-96(s0)
	ld	a0,-88(s0)
	call	_ftoa
	mv	a5,a0
	j	.L162
.L166:
	.loc 1 487 14
	fld	fa5,-120(s0)
	fmv.d.x	fa4,zero
	flt.d	a5,fa5,fa4
	snez	a5,a5
	sb	a5,-29(s0)
	.loc 1 488 6
	lbu	a5,-29(s0)
	andi	a5,a5,0xff
	beq	a5,zero,.L139
	.loc 1 489 11
	fld	fa5,-120(s0)
	fneg.d	fa5,fa5
	fsd	fa5,-120(s0)
.L139:
	.loc 1 493 15
	lw	a5,-132(s0)
	andi	a5,a5,1024
	sext.w	a5,a5
	.loc 1 493 6
	bne	a5,zero,.L140
	.loc 1 494 10
	li	a5,6
	sw	a5,-124(s0)
.L140:
	.loc 1 504 10
	fld	fa5,-120(s0)
	fsd	fa5,-72(s0)
	.loc 1 505 25
	ld	a5,-72(s0)
	.loc 1 505 28
	srli	a5,a5,52
	.loc 1 505 36
	sext.w	a5,a5
	.loc 1 505 14
	andi	a5,a5,2047
	sext.w	a5,a5
	.loc 1 505 7
	addiw	a5,a5,-1023
	sw	a5,-36(s0)
	.loc 1 506 17
	ld	a4,-72(s0)
	.loc 1 506 20
	li	a5,-1
	srli	a5,a5,12
	and	a4,a4,a5
	.loc 1 506 44
	li	a5,1023
	slli	a5,a5,52
	or	a5,a4,a5
	.loc 1 506 10
	sd	a5,-72(s0)
	.loc 1 508 45
	lw	a5,-36(s0)
	fcvt.d.w	fa4,a5
	lla	a5,.LC9
	fld	fa5,0(a5)
	fmul.d	fa4,fa4,fa5
	.loc 1 508 38
	lla	a5,.LC10
	fld	fa5,0(a5)
	fadd.d	fa4,fa4,fa5
	.loc 1 508 72
	fld	fa3,-72(s0)
	.loc 1 508 75
	lla	a5,.LC11
	fld	fa5,0(a5)
	fsub.d	fa3,fa3,fa5
	.loc 1 508 82
	lla	a5,.LC12
	fld	fa5,0(a5)
	fmul.d	fa5,fa3,fa5
	.loc 1 508 65
	fadd.d	fa5,fa4,fa5
	.loc 1 508 7
	fcvt.w.d a5,fa5,rtz
	sw	a5,-20(s0)
	.loc 1 510 23
	lw	a5,-20(s0)
	fcvt.d.w	fa4,a5
	lla	a5,.LC13
	fld	fa5,0(a5)
	fmul.d	fa4,fa4,fa5
	.loc 1 510 43
	lla	a5,.LC8
	fld	fa5,0(a5)
	fadd.d	fa5,fa4,fa5
	.loc 1 510 8
	fcvt.w.d a5,fa5,rtz
	sw	a5,-36(s0)
	.loc 1 511 28
	lw	a5,-20(s0)
	fcvt.d.w	fa4,a5
	lla	a5,.LC14
	fld	fa5,0(a5)
	fmul.d	fa4,fa4,fa5
	.loc 1 511 55
	lw	a5,-36(s0)
	fcvt.d.w	fa3,a5
	lla	a5,.LC15
	fld	fa5,0(a5)
	fmul.d	fa5,fa3,fa5
	.loc 1 511 16
	fsub.d	fa5,fa4,fa5
	fsd	fa5,-48(s0)
	.loc 1 512 16
	fld	fa5,-48(s0)
	fmul.d	fa5,fa5,fa5
	fsd	fa5,-56(s0)
	.loc 1 513 28
	lw	a5,-36(s0)
	addiw	a5,a5,1023
	sext.w	a5,a5
	.loc 1 513 36
	slli	a5,a5,52
	.loc 1 513 10
	sd	a5,-72(s0)
	.loc 1 515 7
	fld	fa4,-72(s0)
	.loc 1 515 19
	fld	fa5,-48(s0)
	fadd.d	fa3,fa5,fa5
	.loc 1 515 28
	lla	a5,.LC16
	fld	fa2,0(a5)
	fld	fa5,-48(s0)
	fsub.d	fa2,fa2,fa5
	.loc 1 515 60
	fld	fa1,-56(s0)
	lla	a5,.LC17
	fld	fa5,0(a5)
	fdiv.d	fa1,fa1,fa5
	.loc 1 515 55
	lla	a5,.LC18
	fld	fa5,0(a5)
	fadd.d	fa5,fa1,fa5
	.loc 1 515 49
	fld	fa1,-56(s0)
	fdiv.d	fa1,fa1,fa5
	.loc 1 515 43
	lla	a5,.LC19
	fld	fa5,0(a5)
	fadd.d	fa5,fa1,fa5
	.loc 1 515 38
	fld	fa1,-56(s0)
	fdiv.d	fa5,fa1,fa5
	.loc 1 515 32
	fadd.d	fa5,fa2,fa5
	.loc 1 515 23
	fdiv.d	fa3,fa3,fa5
	.loc 1 515 15
	lla	a5,.LC20
	fld	fa5,0(a5)
	fadd.d	fa5,fa3,fa5
	.loc 1 515 10
	fmul.d	fa5,fa4,fa5
	fsd	fa5,-72(s0)
	.loc 1 517 19
	fld	fa5,-72(s0)
	.loc 1 517 6
	fld	fa4,-120(s0)
	flt.d	a5,fa4,fa5
	beq	a5,zero,.L141
	.loc 1 518 11
	lw	a5,-20(s0)
	addiw	a5,a5,-1
	sw	a5,-20(s0)
	.loc 1 519 9
	fld	fa4,-72(s0)
	.loc 1 519 12
	lla	a5,.LC18
	fld	fa5,0(a5)
	fdiv.d	fa5,fa4,fa5
	fsd	fa5,-72(s0)
.L141:
	.loc 1 523 68
	lw	a5,-20(s0)
	sext.w	a4,a5
	li	a5,99
	bgt	a4,a5,.L143
	.loc 1 523 43 discriminator 1
	lw	a5,-20(s0)
	sext.w	a4,a5
	li	a5,-99
	blt	a4,a5,.L143
	.loc 1 523 68 discriminator 3
	li	a5,4
	.loc 1 523 68 is_stmt 0
	j	.L144
.L143:
	.loc 1 523 68 discriminator 4
	li	a5,5
.L144:
	.loc 1 523 16 is_stmt 1 discriminator 6
	sw	a5,-24(s0)
	.loc 1 526 13
	lw	a5,-132(s0)
	mv	a4,a5
	li	a5,4096
	addi	a5,a5,-2048
	and	a5,a4,a5
	sext.w	a5,a5
	.loc 1 526 6
	beq	a5,zero,.L145
	.loc 1 528 8
	fld	fa4,-120(s0)
	lla	a5,.LC21
	fld	fa5,0(a5)
	fge.d	a5,fa4,fa5
	beq	a5,zero,.L146
	.loc 1 528 25 discriminator 1
	fld	fa4,-120(s0)
	lla	a5,.LC22
	fld	fa5,0(a5)
	flt.d	a5,fa4,fa5
	beq	a5,zero,.L146
	.loc 1 529 11
	lw	a4,-124(s0)
	.loc 1 529 10
	lw	a5,-20(s0)
	sext.w	a5,a5
	bge	a5,a4,.L149
	.loc 1 530 27
	lw	a5,-124(s0)
	.loc 1 530 37
	lw	a4,-20(s0)
	subw	a5,a5,a4
	sext.w	a5,a5
	.loc 1 530 46
	addiw	a5,a5,-1
	sext.w	a5,a5
	.loc 1 530 14
	sw	a5,-124(s0)
	j	.L150
.L149:
	.loc 1 533 14
	sw	zero,-124(s0)
.L150:
	.loc 1 535 13
	lw	a5,-132(s0)
	ori	a5,a5,1024
	sw	a5,-132(s0)
	.loc 1 537 16
	sw	zero,-24(s0)
	.loc 1 538 16
	sw	zero,-20(s0)
	j	.L145
.L146:
	.loc 1 542 10
	lw	a5,-124(s0)
	sext.w	a5,a5
	beq	a5,zero,.L145
	.loc 1 542 32 discriminator 1
	lw	a5,-132(s0)
	andi	a5,a5,1024
	sext.w	a5,a5
	.loc 1 542 22 discriminator 1
	beq	a5,zero,.L145
	.loc 1 543 9
	lw	a5,-124(s0)
	addiw	a5,a5,-1
	sw	a5,-124(s0)
.L145:
	.loc 1 549 16
	lw	a5,-128(s0)
	sw	a5,-28(s0)
	.loc 1 550 6
	lw	a5,-128(s0)
	mv	a4,a5
	lw	a5,-24(s0)
	sext.w	a4,a4
	sext.w	a5,a5
	bleu	a4,a5,.L151
	.loc 1 552 12
	lw	a5,-28(s0)
	mv	a4,a5
	lw	a5,-24(s0)
	subw	a5,a4,a5
	sw	a5,-28(s0)
	j	.L152
.L151:
	.loc 1 555 12
	sw	zero,-28(s0)
.L152:
	.loc 1 557 14
	lw	a5,-132(s0)
	andi	a5,a5,2
	sext.w	a5,a5
	.loc 1 557 6
	beq	a5,zero,.L153
	.loc 1 557 28 discriminator 1
	lw	a5,-24(s0)
	sext.w	a5,a5
	beq	a5,zero,.L153
	.loc 1 559 12
	sw	zero,-28(s0)
.L153:
	.loc 1 563 6
	lw	a5,-20(s0)
	sext.w	a5,a5
	beq	a5,zero,.L154
	.loc 1 564 18
	fld	fa5,-72(s0)
	.loc 1 564 11
	fld	fa4,-120(s0)
	fdiv.d	fa5,fa4,fa5
	fsd	fa5,-120(s0)
.L154:
	.loc 1 568 16
	ld	a5,-104(s0)
	sd	a5,-64(s0)
	.loc 1 569 9
	lbu	a5,-29(s0)
	andi	a5,a5,0xff
	beq	a5,zero,.L155
	.loc 1 569 9 is_stmt 0 discriminator 1
	fld	fa5,-120(s0)
	fneg.d	fa5,fa5
	j	.L156
.L155:
	.loc 1 569 9 discriminator 2
	fld	fa5,-120(s0)
.L156:
	.loc 1 569 9 discriminator 4
	lw	a5,-132(s0)
	mv	a4,a5
	li	a5,-4096
	addi	a5,a5,2047
	and	a5,a4,a5
	sext.w	a3,a5
	lw	a5,-28(s0)
	lw	a4,-124(s0)
	mv	a6,a3
	fmv.d	fa0,fa5
	ld	a3,-112(s0)
	ld	a2,-104(s0)
	ld	a1,-96(s0)
	ld	a0,-88(s0)
	call	_ftoa
	sd	a0,-104(s0)
	.loc 1 572 6 is_stmt 1
	lw	a5,-24(s0)
	sext.w	a5,a5
	beq	a5,zero,.L157
	.loc 1 574 16
	lw	a5,-132(s0)
	andi	a5,a5,32
	sext.w	a5,a5
	.loc 1 574 5
	beq	a5,zero,.L158
	.loc 1 574 5 is_stmt 0 discriminator 1
	li	a5,69
	j	.L159
.L158:
	.loc 1 574 5 discriminator 2
	li	a5,101
.L159:
	.loc 1 574 5 discriminator 4
	ld	a4,-104(s0)
	addi	a3,a4,1
	sd	a3,-104(s0)
	ld	a6,-88(s0)
	ld	a3,-112(s0)
	mv	a2,a4
	ld	a1,-96(s0)
	mv	a0,a5
	jalr	a6
.LVL4:
	.loc 1 576 71 is_stmt 1
	lw	a5,-20(s0)
	sraiw	a5,a5,31
	lw	a4,-20(s0)
	xor	a4,a5,a4
	subw	a5,a4,a5
	sext.w	a5,a5
	.loc 1 576 11
	mv	a2,a5
	lw	a5,-20(s0)
	srliw	a5,a5,31
	andi	a3,a5,0xff
	lw	a5,-24(s0)
	addiw	a5,a5,-1
	sext.w	a5,a5
	li	a4,5
	sd	a4,8(sp)
	sd	a5,0(sp)
	li	a7,0
	li	a6,10
	mv	a5,a3
	mv	a4,a2
	ld	a3,-112(s0)
	ld	a2,-104(s0)
	ld	a1,-96(s0)
	ld	a0,-88(s0)
	call	_ntoa_long
	sd	a0,-104(s0)
	.loc 1 578 15
	lw	a5,-132(s0)
	andi	a5,a5,2
	sext.w	a5,a5
	.loc 1 578 8
	beq	a5,zero,.L157
	.loc 1 579 13
	j	.L160
.L161:
	.loc 1 579 39 discriminator 2
	ld	a5,-104(s0)
	addi	a4,a5,1
	sd	a4,-104(s0)
	ld	a4,-88(s0)
	ld	a3,-112(s0)
	mv	a2,a5
	ld	a1,-96(s0)
	li	a0,32
	jalr	a4
.LVL5:
.L160:
	.loc 1 579 18 discriminator 1
	ld	a4,-104(s0)
	ld	a5,-64(s0)
	sub	a4,a4,a5
	.loc 1 579 30 discriminator 1
	lwu	a5,-128(s0)
	bltu	a4,a5,.L161
.L157:
	.loc 1 582 10
	ld	a5,-104(s0)
.L162:
	.loc 1 583 1
	mv	a0,a5
	ld	ra,152(sp)
	.cfi_restore 1
	ld	s0,144(sp)
	.cfi_restore 8
	.cfi_def_cfa 2, 160
	addi	sp,sp,160
	.cfi_def_cfa_offset 0
	jr	ra
	.cfi_endproc
.LFE14:
	.size	_etoa, .-_etoa
	.align	1
	.type	_vsnprintf, @function
_vsnprintf:
.LFB15:
	.loc 1 590 1
	.cfi_startproc
	addi	sp,sp,-160
	.cfi_def_cfa_offset 160
	sd	ra,152(sp)
	sd	s0,144(sp)
	.cfi_offset 1, -8
	.cfi_offset 8, -16
	addi	s0,sp,160
	.cfi_def_cfa 8, 0
	sd	a0,-104(s0)
	sd	a1,-112(s0)
	sd	a2,-120(s0)
	sd	a3,-128(s0)
	sd	a4,-136(s0)
	.loc 1 592 10
	sd	zero,-40(s0)
	.loc 1 594 6
	ld	a5,-112(s0)
	bne	a5,zero,.L169
	.loc 1 596 9
	lla	a5,_out_null
	sd	a5,-104(s0)
	.loc 1 599 9
	j	.L169
.L259:
	.loc 1 602 9
	ld	a5,-128(s0)
	lbu	a5,0(a5)
	.loc 1 602 8
	mv	a4,a5
	li	a5,37
	beq	a4,a5,.L170
	.loc 1 604 7
	ld	a5,-128(s0)
	lbu	a0,0(a5)
	ld	a5,-40(s0)
	addi	a4,a5,1
	sd	a4,-40(s0)
	ld	a4,-104(s0)
	ld	a3,-120(s0)
	mv	a2,a5
	ld	a1,-112(s0)
	jalr	a4
.LVL6:
	.loc 1 605 13
	ld	a5,-128(s0)
	addi	a5,a5,1
	sd	a5,-128(s0)
	.loc 1 606 7
	j	.L169
.L170:
	.loc 1 610 13
	ld	a5,-128(s0)
	addi	a5,a5,1
	sd	a5,-128(s0)
	.loc 1 614 11
	sw	zero,-20(s0)
.L179:
	.loc 1 616 15
	ld	a5,-128(s0)
	lbu	a5,0(a5)
	sext.w	a5,a5
	.loc 1 616 7
	addiw	a3,a5,-32
	sext.w	a4,a3
	li	a5,16
	bgtu	a4,a5,.L171
	slli	a5,a3,32
	srli	a5,a5,32
	slli	a4,a5,2
	lla	a5,.L173
	add	a5,a4,a5
	lw	a5,0(a5)
	sext.w	a4,a5
	lla	a5,.L173
	add	a5,a4,a5
	jr	a5
	.section	.rodata
	.align	2
	.align	2
.L173:
	.word	.L177-.L173
	.word	.L171-.L173
	.word	.L171-.L173
	.word	.L176-.L173
	.word	.L171-.L173
	.word	.L171-.L173
	.word	.L171-.L173
	.word	.L171-.L173
	.word	.L171-.L173
	.word	.L171-.L173
	.word	.L171-.L173
	.word	.L175-.L173
	.word	.L171-.L173
	.word	.L174-.L173
	.word	.L171-.L173
	.word	.L171-.L173
	.word	.L172-.L173
	.text
.L172:
	.loc 1 617 25
	lw	a5,-20(s0)
	ori	a5,a5,1
	sw	a5,-20(s0)
	.loc 1 617 49
	ld	a5,-128(s0)
	addi	a5,a5,1
	sd	a5,-128(s0)
	.loc 1 617 55
	li	a5,1
	sw	a5,-32(s0)
	.loc 1 617 61
	j	.L178
.L174:
	.loc 1 618 25
	lw	a5,-20(s0)
	ori	a5,a5,2
	sw	a5,-20(s0)
	.loc 1 618 49
	ld	a5,-128(s0)
	addi	a5,a5,1
	sd	a5,-128(s0)
	.loc 1 618 55
	li	a5,1
	sw	a5,-32(s0)
	.loc 1 618 61
	j	.L178
.L175:
	.loc 1 619 25
	lw	a5,-20(s0)
	ori	a5,a5,4
	sw	a5,-20(s0)
	.loc 1 619 49
	ld	a5,-128(s0)
	addi	a5,a5,1
	sd	a5,-128(s0)
	.loc 1 619 55
	li	a5,1
	sw	a5,-32(s0)
	.loc 1 619 61
	j	.L178
.L177:
	.loc 1 620 25
	lw	a5,-20(s0)
	ori	a5,a5,8
	sw	a5,-20(s0)
	.loc 1 620 49
	ld	a5,-128(s0)
	addi	a5,a5,1
	sd	a5,-128(s0)
	.loc 1 620 55
	li	a5,1
	sw	a5,-32(s0)
	.loc 1 620 61
	j	.L178
.L176:
	.loc 1 621 25
	lw	a5,-20(s0)
	ori	a5,a5,16
	sw	a5,-20(s0)
	.loc 1 621 49
	ld	a5,-128(s0)
	addi	a5,a5,1
	sd	a5,-128(s0)
	.loc 1 621 55
	li	a5,1
	sw	a5,-32(s0)
	.loc 1 621 61
	j	.L178
.L171:
	.loc 1 622 55
	sw	zero,-32(s0)
	.loc 1 622 61
	nop
.L178:
	.loc 1 624 14
	lw	a5,-32(s0)
	sext.w	a5,a5
	bne	a5,zero,.L179
	.loc 1 627 11
	sw	zero,-24(s0)
	.loc 1 628 9
	ld	a5,-128(s0)
	lbu	a5,0(a5)
	mv	a0,a5
	call	_is_digit
	mv	a5,a0
	.loc 1 628 8 discriminator 1
	beq	a5,zero,.L180
	.loc 1 629 15
	addi	a5,s0,-128
	mv	a0,a5
	call	_atoi
	mv	a5,a0
	sw	a5,-24(s0)
	j	.L181
.L180:
	.loc 1 631 14
	ld	a5,-128(s0)
	lbu	a5,0(a5)
	.loc 1 631 13
	mv	a4,a5
	li	a5,42
	bne	a4,a5,.L181
.LBB6:
	.loc 1 632 17
	ld	a5,-136(s0)
	addi	a4,a5,8
	sd	a4,-136(s0)
	lw	a5,0(a5)
	sw	a5,-64(s0)
	.loc 1 633 10
	lw	a5,-64(s0)
	sext.w	a5,a5
	bge	a5,zero,.L182
	.loc 1 634 15
	lw	a5,-20(s0)
	ori	a5,a5,2
	sw	a5,-20(s0)
	.loc 1 635 31
	lw	a5,-64(s0)
	negw	a5,a5
	sext.w	a5,a5
	.loc 1 635 15
	sw	a5,-24(s0)
	j	.L183
.L182:
	.loc 1 638 15
	lw	a5,-64(s0)
	sw	a5,-24(s0)
.L183:
	.loc 1 640 13
	ld	a5,-128(s0)
	addi	a5,a5,1
	sd	a5,-128(s0)
.L181:
.LBE6:
	.loc 1 644 15
	sw	zero,-28(s0)
	.loc 1 645 9
	ld	a5,-128(s0)
	lbu	a5,0(a5)
	.loc 1 645 8
	mv	a4,a5
	li	a5,46
	bne	a4,a5,.L184
	.loc 1 646 13
	lw	a5,-20(s0)
	ori	a5,a5,1024
	sw	a5,-20(s0)
	.loc 1 647 13
	ld	a5,-128(s0)
	addi	a5,a5,1
	sd	a5,-128(s0)
	.loc 1 648 11
	ld	a5,-128(s0)
	lbu	a5,0(a5)
	mv	a0,a5
	call	_is_digit
	mv	a5,a0
	.loc 1 648 10 discriminator 1
	beq	a5,zero,.L185
	.loc 1 649 21
	addi	a5,s0,-128
	mv	a0,a5
	call	_atoi
	mv	a5,a0
	sw	a5,-28(s0)
	j	.L184
.L185:
	.loc 1 651 16
	ld	a5,-128(s0)
	lbu	a5,0(a5)
	.loc 1 651 15
	mv	a4,a5
	li	a5,42
	bne	a4,a5,.L184
.LBB7:
	.loc 1 652 19
	ld	a5,-136(s0)
	addi	a4,a5,8
	sd	a4,-136(s0)
	lw	a5,0(a5)
	sw	a5,-68(s0)
	.loc 1 653 51
	lw	a5,-68(s0)
	mv	a4,a5
	sext.w	a5,a4
	bge	a5,zero,.L186
	li	a4,0
.L186:
	sext.w	a5,a4
	.loc 1 653 19
	sw	a5,-28(s0)
	.loc 1 654 15
	ld	a5,-128(s0)
	addi	a5,a5,1
	sd	a5,-128(s0)
.L184:
.LBE7:
	.loc 1 659 13
	ld	a5,-128(s0)
	lbu	a5,0(a5)
	sext.w	a5,a5
	.loc 1 659 5
	addiw	a3,a5,-104
	sext.w	a4,a3
	li	a5,18
	bgtu	a4,a5,.L263
	slli	a5,a3,32
	srli	a5,a5,32
	slli	a4,a5,2
	lla	a5,.L189
	add	a5,a4,a5
	lw	a5,0(a5)
	sext.w	a4,a5
	lla	a5,.L189
	add	a5,a4,a5
	jr	a5
	.section	.rodata
	.align	2
	.align	2
.L189:
	.word	.L193-.L189
	.word	.L263-.L189
	.word	.L192-.L189
	.word	.L263-.L189
	.word	.L191-.L189
	.word	.L263-.L189
	.word	.L263-.L189
	.word	.L263-.L189
	.word	.L263-.L189
	.word	.L263-.L189
	.word	.L263-.L189
	.word	.L263-.L189
	.word	.L190-.L189
	.word	.L263-.L189
	.word	.L263-.L189
	.word	.L263-.L189
	.word	.L263-.L189
	.word	.L263-.L189
	.word	.L188-.L189
	.text
.L191:
	.loc 1 661 15
	lw	a5,-20(s0)
	ori	a5,a5,256
	sw	a5,-20(s0)
	.loc 1 662 15
	ld	a5,-128(s0)
	addi	a5,a5,1
	sd	a5,-128(s0)
	.loc 1 663 13
	ld	a5,-128(s0)
	lbu	a5,0(a5)
	.loc 1 663 12
	mv	a4,a5
	li	a5,108
	bne	a4,a5,.L264
	.loc 1 664 17
	lw	a5,-20(s0)
	ori	a5,a5,512
	sw	a5,-20(s0)
	.loc 1 665 17
	ld	a5,-128(s0)
	addi	a5,a5,1
	sd	a5,-128(s0)
	.loc 1 667 9
	j	.L264
.L193:
	.loc 1 669 15
	lw	a5,-20(s0)
	ori	a5,a5,128
	sw	a5,-20(s0)
	.loc 1 670 15
	ld	a5,-128(s0)
	addi	a5,a5,1
	sd	a5,-128(s0)
	.loc 1 671 13
	ld	a5,-128(s0)
	lbu	a5,0(a5)
	.loc 1 671 12
	mv	a4,a5
	li	a5,104
	bne	a4,a5,.L265
	.loc 1 672 17
	lw	a5,-20(s0)
	ori	a5,a5,64
	sw	a5,-20(s0)
	.loc 1 673 17
	ld	a5,-128(s0)
	addi	a5,a5,1
	sd	a5,-128(s0)
	.loc 1 675 9
	j	.L265
.L190:
	.loc 1 678 15
	lw	a5,-20(s0)
	ori	a5,a5,256
	sw	a5,-20(s0)
	.loc 1 679 15
	ld	a5,-128(s0)
	addi	a5,a5,1
	sd	a5,-128(s0)
	.loc 1 680 9
	j	.L195
.L192:
	.loc 1 683 15
	lw	a5,-20(s0)
	ori	a5,a5,256
	sw	a5,-20(s0)
	.loc 1 684 15
	ld	a5,-128(s0)
	addi	a5,a5,1
	sd	a5,-128(s0)
	.loc 1 685 9
	j	.L195
.L188:
	.loc 1 687 15
	lw	a5,-20(s0)
	ori	a5,a5,256
	sw	a5,-20(s0)
	.loc 1 688 15
	ld	a5,-128(s0)
	addi	a5,a5,1
	sd	a5,-128(s0)
	.loc 1 689 9
	j	.L195
.L263:
	.loc 1 691 9
	nop
	j	.L195
.L264:
	.loc 1 667 9
	nop
	j	.L195
.L265:
	.loc 1 675 9
	nop
.L195:
	.loc 1 695 13
	ld	a5,-128(s0)
	lbu	a5,0(a5)
	sext.w	a5,a5
	.loc 1 695 5
	mv	a3,a5
	li	a4,103
	bgt	a3,a4,.L197
	mv	a3,a5
	li	a4,37
	bge	a3,a4,.L198
	j	.L199
.L208:
	sext.w	a5,a5
	addiw	a5,a5,-105
	sext.w	a5,a5
	mv	a4,a5
	li	a5,1
	sll	a5,a5,a4
	li	a4,36864
	addi	a4,a4,65
	and	a4,a5,a4
	snez	a4,a4
	andi	a4,a4,0xff
	bne	a4,zero,.L200
	andi	a4,a5,128
	snez	a4,a4
	andi	a4,a4,0xff
	bne	a4,zero,.L201
	andi	a5,a5,1024
	snez	a5,a5
	andi	a5,a5,0xff
	bne	a5,zero,.L202
	j	.L199
.L198:
	addiw	a3,a5,-37
	sext.w	a4,a3
	li	a5,66
	bgtu	a4,a5,.L199
	slli	a5,a3,32
	srli	a5,a5,32
	slli	a4,a5,2
	lla	a5,.L204
	add	a5,a4,a5
	lw	a5,0(a5)
	sext.w	a4,a5
	lla	a5,.L204
	add	a5,a4,a5
	jr	a5
	.section	.rodata
	.align	2
	.align	2
.L204:
	.word	.L207-.L204
	.word	.L199-.L204
	.word	.L199-.L204
	.word	.L199-.L204
	.word	.L199-.L204
	.word	.L199-.L204
	.word	.L199-.L204
	.word	.L199-.L204
	.word	.L199-.L204
	.word	.L199-.L204
	.word	.L199-.L204
	.word	.L199-.L204
	.word	.L199-.L204
	.word	.L199-.L204
	.word	.L199-.L204
	.word	.L199-.L204
	.word	.L199-.L204
	.word	.L199-.L204
	.word	.L199-.L204
	.word	.L199-.L204
	.word	.L199-.L204
	.word	.L199-.L204
	.word	.L199-.L204
	.word	.L199-.L204
	.word	.L199-.L204
	.word	.L199-.L204
	.word	.L199-.L204
	.word	.L199-.L204
	.word	.L199-.L204
	.word	.L199-.L204
	.word	.L199-.L204
	.word	.L199-.L204
	.word	.L203-.L204
	.word	.L205-.L204
	.word	.L203-.L204
	.word	.L199-.L204
	.word	.L199-.L204
	.word	.L199-.L204
	.word	.L199-.L204
	.word	.L199-.L204
	.word	.L199-.L204
	.word	.L199-.L204
	.word	.L199-.L204
	.word	.L199-.L204
	.word	.L199-.L204
	.word	.L199-.L204
	.word	.L199-.L204
	.word	.L199-.L204
	.word	.L199-.L204
	.word	.L199-.L204
	.word	.L199-.L204
	.word	.L200-.L204
	.word	.L199-.L204
	.word	.L199-.L204
	.word	.L199-.L204
	.word	.L199-.L204
	.word	.L199-.L204
	.word	.L199-.L204
	.word	.L199-.L204
	.word	.L199-.L204
	.word	.L199-.L204
	.word	.L200-.L204
	.word	.L206-.L204
	.word	.L200-.L204
	.word	.L203-.L204
	.word	.L205-.L204
	.word	.L203-.L204
	.text
.L197:
	mv	a3,a5
	li	a4,120
	bgt	a3,a4,.L199
	mv	a3,a5
	li	a4,105
	bge	a3,a4,.L208
	j	.L199
.L200:
.LBB8:
	.loc 1 705 13
	ld	a5,-128(s0)
	lbu	a5,0(a5)
	.loc 1 705 12
	mv	a4,a5
	li	a5,120
	beq	a4,a5,.L209
	.loc 1 705 31 discriminator 1
	ld	a5,-128(s0)
	lbu	a5,0(a5)
	.loc 1 705 28 discriminator 1
	mv	a4,a5
	li	a5,88
	bne	a4,a5,.L210
.L209:
	.loc 1 706 16
	li	a5,16
	sw	a5,-44(s0)
	j	.L211
.L210:
	.loc 1 708 18
	ld	a5,-128(s0)
	lbu	a5,0(a5)
	.loc 1 708 17
	mv	a4,a5
	li	a5,111
	bne	a4,a5,.L212
	.loc 1 709 16
	li	a5,8
	sw	a5,-44(s0)
	j	.L211
.L212:
	.loc 1 711 18
	ld	a5,-128(s0)
	lbu	a5,0(a5)
	.loc 1 711 17
	mv	a4,a5
	li	a5,98
	bne	a4,a5,.L213
	.loc 1 712 16
	li	a5,2
	sw	a5,-44(s0)
	j	.L211
.L213:
	.loc 1 715 16
	li	a5,10
	sw	a5,-44(s0)
	.loc 1 716 17
	lw	a5,-20(s0)
	andi	a5,a5,-17
	sw	a5,-20(s0)
.L211:
	.loc 1 719 13
	ld	a5,-128(s0)
	lbu	a5,0(a5)
	.loc 1 719 12
	mv	a4,a5
	li	a5,88
	bne	a4,a5,.L214
	.loc 1 720 17
	lw	a5,-20(s0)
	ori	a5,a5,32
	sw	a5,-20(s0)
.L214:
	.loc 1 724 14
	ld	a5,-128(s0)
	lbu	a5,0(a5)
	.loc 1 724 12
	mv	a4,a5
	li	a5,105
	beq	a4,a5,.L215
	.loc 1 724 34 discriminator 1
	ld	a5,-128(s0)
	lbu	a5,0(a5)
	.loc 1 724 30 discriminator 1
	mv	a4,a5
	li	a5,100
	beq	a4,a5,.L215
	.loc 1 725 17
	lw	a5,-20(s0)
	andi	a5,a5,-13
	sw	a5,-20(s0)
.L215:
	.loc 1 729 19
	lw	a5,-20(s0)
	andi	a5,a5,1024
	sext.w	a5,a5
	.loc 1 729 12
	beq	a5,zero,.L216
	.loc 1 730 17
	lw	a5,-20(s0)
	andi	a5,a5,-2
	sw	a5,-20(s0)
.L216:
	.loc 1 734 14
	ld	a5,-128(s0)
	lbu	a5,0(a5)
	.loc 1 734 12
	mv	a4,a5
	li	a5,105
	beq	a4,a5,.L217
	.loc 1 734 34 discriminator 1
	ld	a5,-128(s0)
	lbu	a5,0(a5)
	.loc 1 734 30 discriminator 1
	mv	a4,a5
	li	a5,100
	bne	a4,a5,.L218
.L217:
	.loc 1 736 21
	lw	a5,-20(s0)
	andi	a5,a5,512
	sext.w	a5,a5
	.loc 1 736 14
	beq	a5,zero,.L219
.LBB9:
	.loc 1 738 29
	ld	a5,-136(s0)
	addi	a4,a5,8
	sd	a4,-136(s0)
	ld	a5,0(a5)
	sd	a5,-96(s0)
	.loc 1 739 61
	ld	a5,-96(s0)
	srai	a4,a5,63
	ld	a5,-96(s0)
	xor	a5,a4,a5
	sub	a5,a5,a4
	.loc 1 739 19
	mv	a1,a5
	ld	a5,-96(s0)
	srli	a5,a5,63
	andi	a4,a5,0xff
	lwu	a3,-44(s0)
	lw	a2,-28(s0)
	lw	a5,-20(s0)
	sd	a5,8(sp)
	lw	a5,-24(s0)
	sd	a5,0(sp)
	mv	a7,a2
	mv	a6,a3
	mv	a5,a4
	mv	a4,a1
	ld	a3,-120(s0)
	ld	a2,-40(s0)
	ld	a1,-112(s0)
	ld	a0,-104(s0)
	call	_ntoa_long_long
	sd	a0,-40(s0)
.LBE9:
	.loc 1 736 14
	j	.L226
.L219:
	.loc 1 742 26
	lw	a5,-20(s0)
	andi	a5,a5,256
	sext.w	a5,a5
	.loc 1 742 19
	beq	a5,zero,.L221
.LBB10:
	.loc 1 743 24
	ld	a5,-136(s0)
	addi	a4,a5,8
	sd	a4,-136(s0)
	ld	a5,0(a5)
	sd	a5,-88(s0)
	.loc 1 744 56
	ld	a5,-88(s0)
	srai	a4,a5,63
	ld	a5,-88(s0)
	xor	a5,a4,a5
	sub	a5,a5,a4
	.loc 1 744 19
	mv	a1,a5
	ld	a5,-88(s0)
	srli	a5,a5,63
	andi	a4,a5,0xff
	lwu	a3,-44(s0)
	lw	a2,-28(s0)
	lw	a5,-20(s0)
	sd	a5,8(sp)
	lw	a5,-24(s0)
	sd	a5,0(sp)
	mv	a7,a2
	mv	a6,a3
	mv	a5,a4
	mv	a4,a1
	ld	a3,-120(s0)
	ld	a2,-40(s0)
	ld	a1,-112(s0)
	ld	a0,-104(s0)
	call	_ntoa_long
	sd	a0,-40(s0)
.LBE10:
	.loc 1 736 14
	j	.L226
.L221:
.LBB11:
	.loc 1 747 38
	lw	a5,-20(s0)
	andi	a5,a5,64
	sext.w	a5,a5
	.loc 1 747 76
	beq	a5,zero,.L222
	.loc 1 747 60 discriminator 1
	ld	a5,-136(s0)
	addi	a4,a5,8
	sd	a4,-136(s0)
	lw	a5,0(a5)
	.loc 1 747 54 discriminator 1
	andi	a5,a5,0xff
	.loc 1 747 76 discriminator 1
	sext.w	a5,a5
	j	.L223
.L222:
	.loc 1 747 85 discriminator 2
	lw	a5,-20(s0)
	andi	a5,a5,128
	sext.w	a5,a5
	.loc 1 747 129 discriminator 2
	beq	a5,zero,.L224
	.loc 1 747 113 discriminator 4
	ld	a5,-136(s0)
	addi	a4,a5,8
	sd	a4,-136(s0)
	lw	a5,0(a5)
	.loc 1 747 102 discriminator 1
	slliw	a5,a5,16
	sraiw	a5,a5,16
	j	.L223
.L224:
	.loc 1 747 129 discriminator 5
	ld	a5,-136(s0)
	addi	a4,a5,8
	sd	a4,-136(s0)
	lw	a5,0(a5)
.L223:
	.loc 1 747 23 discriminator 8
	sw	a5,-80(s0)
	.loc 1 748 56
	lw	a5,-80(s0)
	sraiw	a5,a5,31
	lw	a4,-80(s0)
	xor	a4,a5,a4
	subw	a5,a4,a5
	sext.w	a5,a5
	sext.w	a5,a5
	.loc 1 748 19
	slli	a4,a5,32
	srli	a4,a4,32
	lw	a5,-80(s0)
	srliw	a5,a5,31
	andi	a3,a5,0xff
	lwu	a2,-44(s0)
	lw	a1,-28(s0)
	lw	a5,-20(s0)
	sd	a5,8(sp)
	lw	a5,-24(s0)
	sd	a5,0(sp)
	mv	a7,a1
	mv	a6,a2
	mv	a5,a3
	ld	a3,-120(s0)
	ld	a2,-40(s0)
	ld	a1,-112(s0)
	ld	a0,-104(s0)
	call	_ntoa_long
	sd	a0,-40(s0)
.LBE11:
	.loc 1 736 14
	j	.L226
.L218:
	.loc 1 753 21
	lw	a5,-20(s0)
	andi	a5,a5,512
	sext.w	a5,a5
	.loc 1 753 14
	beq	a5,zero,.L227
	.loc 1 755 19
	ld	a5,-136(s0)
	addi	a4,a5,8
	sd	a4,-136(s0)
	ld	a4,0(a5)
	.loc 1 755 19 is_stmt 0 discriminator 1
	lwu	a3,-44(s0)
	lw	a2,-28(s0)
	lw	a5,-20(s0)
	sd	a5,8(sp)
	lw	a5,-24(s0)
	sd	a5,0(sp)
	mv	a7,a2
	mv	a6,a3
	li	a5,0
	ld	a3,-120(s0)
	ld	a2,-40(s0)
	ld	a1,-112(s0)
	ld	a0,-104(s0)
	call	_ntoa_long_long
	sd	a0,-40(s0)
	j	.L226
.L227:
	.loc 1 758 26 is_stmt 1
	lw	a5,-20(s0)
	andi	a5,a5,256
	sext.w	a5,a5
	.loc 1 758 19
	beq	a5,zero,.L228
	.loc 1 759 19
	ld	a5,-136(s0)
	addi	a4,a5,8
	sd	a4,-136(s0)
	ld	a4,0(a5)
	.loc 1 759 19 is_stmt 0 discriminator 1
	lwu	a3,-44(s0)
	lw	a2,-28(s0)
	lw	a5,-20(s0)
	sd	a5,8(sp)
	lw	a5,-24(s0)
	sd	a5,0(sp)
	mv	a7,a2
	mv	a6,a3
	li	a5,0
	ld	a3,-120(s0)
	ld	a2,-40(s0)
	ld	a1,-112(s0)
	ld	a0,-104(s0)
	call	_ntoa_long
	sd	a0,-40(s0)
	j	.L226
.L228:
.LBB12:
	.loc 1 762 47 is_stmt 1
	lw	a5,-20(s0)
	andi	a5,a5,64
	sext.w	a5,a5
	.loc 1 762 103
	beq	a5,zero,.L229
	.loc 1 762 78 discriminator 1
	ld	a5,-136(s0)
	addi	a4,a5,8
	sd	a4,-136(s0)
	lw	a5,0(a5)
	.loc 1 762 63 discriminator 1
	andi	a5,a5,0xff
	.loc 1 762 103 discriminator 1
	sext.w	a5,a5
	j	.L230
.L229:
	.loc 1 762 112 discriminator 2
	lw	a5,-20(s0)
	andi	a5,a5,128
	sext.w	a5,a5
	.loc 1 762 174 discriminator 2
	beq	a5,zero,.L231
	.loc 1 762 149 discriminator 4
	ld	a5,-136(s0)
	addi	a4,a5,8
	sd	a4,-136(s0)
	lw	a5,0(a5)
	.loc 1 762 129 discriminator 1
	slli	a5,a5,48
	srli	a5,a5,48
	.loc 1 762 174 discriminator 1
	sext.w	a5,a5
	j	.L232
.L231:
	.loc 1 762 174 is_stmt 0 discriminator 5
	ld	a5,-136(s0)
	addi	a4,a5,8
	sd	a4,-136(s0)
	lw	a5,0(a5)
.L232:
	.loc 1 762 103 is_stmt 1 discriminator 7
	sext.w	a5,a5
.L230:
	.loc 1 762 32 discriminator 8
	sw	a5,-76(s0)
	.loc 1 763 19
	lwu	a4,-76(s0)
	lwu	a3,-44(s0)
	lw	a2,-28(s0)
	lw	a5,-20(s0)
	sd	a5,8(sp)
	lw	a5,-24(s0)
	sd	a5,0(sp)
	mv	a7,a2
	mv	a6,a3
	li	a5,0
	ld	a3,-120(s0)
	ld	a2,-40(s0)
	ld	a1,-112(s0)
	ld	a0,-104(s0)
	call	_ntoa_long
	sd	a0,-40(s0)
.L226:
.LBE12:
	.loc 1 766 15
	ld	a5,-128(s0)
	addi	a5,a5,1
	sd	a5,-128(s0)
	.loc 1 767 9
	j	.L169
.L205:
.LBE8:
	.loc 1 772 13
	ld	a5,-128(s0)
	lbu	a5,0(a5)
	.loc 1 772 12
	mv	a4,a5
	li	a5,70
	bne	a4,a5,.L233
	.loc 1 772 35 discriminator 1
	lw	a5,-20(s0)
	ori	a5,a5,32
	sw	a5,-20(s0)
.L233:
	.loc 1 773 15
	ld	a5,-136(s0)
	addi	a4,a5,8
	sd	a4,-136(s0)
	fld	fa5,0(a5)
	.loc 1 773 15 is_stmt 0 discriminator 1
	lw	a3,-20(s0)
	lw	a5,-24(s0)
	lw	a4,-28(s0)
	mv	a6,a3
	fmv.d	fa0,fa5
	ld	a3,-120(s0)
	ld	a2,-40(s0)
	ld	a1,-112(s0)
	ld	a0,-104(s0)
	call	_ftoa
	sd	a0,-40(s0)
	.loc 1 774 15 is_stmt 1
	ld	a5,-128(s0)
	addi	a5,a5,1
	sd	a5,-128(s0)
	.loc 1 775 9
	j	.L169
.L203:
	.loc 1 781 14
	ld	a5,-128(s0)
	lbu	a5,0(a5)
	.loc 1 781 12
	mv	a4,a5
	li	a5,103
	beq	a4,a5,.L234
	.loc 1 781 32 discriminator 2
	ld	a5,-128(s0)
	lbu	a5,0(a5)
	.loc 1 781 29 discriminator 2
	mv	a4,a5
	li	a5,71
	bne	a4,a5,.L235
.L234:
	.loc 1 781 55 discriminator 3
	lw	a5,-20(s0)
	mv	a4,a5
	li	a5,4096
	addi	a5,a5,-2048
	or	a5,a4,a5
	sw	a5,-20(s0)
.L235:
	.loc 1 782 14
	ld	a5,-128(s0)
	lbu	a5,0(a5)
	.loc 1 782 12
	mv	a4,a5
	li	a5,69
	beq	a4,a5,.L236
	.loc 1 782 32 discriminator 2
	ld	a5,-128(s0)
	lbu	a5,0(a5)
	.loc 1 782 29 discriminator 2
	mv	a4,a5
	li	a5,71
	bne	a4,a5,.L237
.L236:
	.loc 1 782 55 discriminator 3
	lw	a5,-20(s0)
	ori	a5,a5,32
	sw	a5,-20(s0)
.L237:
	.loc 1 783 15
	ld	a5,-136(s0)
	addi	a4,a5,8
	sd	a4,-136(s0)
	fld	fa5,0(a5)
	.loc 1 783 15 is_stmt 0 discriminator 1
	lw	a3,-20(s0)
	lw	a5,-24(s0)
	lw	a4,-28(s0)
	mv	a6,a3
	fmv.d	fa0,fa5
	ld	a3,-120(s0)
	ld	a2,-40(s0)
	ld	a1,-112(s0)
	ld	a0,-104(s0)
	call	_etoa
	sd	a0,-40(s0)
	.loc 1 784 15 is_stmt 1
	ld	a5,-128(s0)
	addi	a5,a5,1
	sd	a5,-128(s0)
	.loc 1 785 9
	j	.L169
.L206:
.LBB13:
	.loc 1 789 22
	li	a5,1
	sw	a5,-48(s0)
	.loc 1 791 21
	lw	a5,-20(s0)
	andi	a5,a5,2
	sext.w	a5,a5
	.loc 1 791 12
	bne	a5,zero,.L238
	.loc 1 792 17
	j	.L239
.L240:
	.loc 1 793 13
	ld	a5,-40(s0)
	addi	a4,a5,1
	sd	a4,-40(s0)
	ld	a4,-104(s0)
	ld	a3,-120(s0)
	mv	a2,a5
	ld	a1,-112(s0)
	li	a0,32
	jalr	a4
.LVL7:
.L239:
	.loc 1 792 19
	lw	a5,-48(s0)
	addiw	a4,a5,1
	sw	a4,-48(s0)
	.loc 1 792 22
	lw	a4,-24(s0)
	sext.w	a4,a4
	bgtu	a4,a5,.L240
.L238:
	.loc 1 797 19
	ld	a5,-136(s0)
	addi	a4,a5,8
	sd	a4,-136(s0)
	lw	a5,0(a5)
	.loc 1 797 9 discriminator 1
	andi	a0,a5,0xff
	ld	a5,-40(s0)
	addi	a4,a5,1
	sd	a4,-40(s0)
	ld	a4,-104(s0)
	ld	a3,-120(s0)
	mv	a2,a5
	ld	a1,-112(s0)
	jalr	a4
.LVL8:
	.loc 1 799 19
	lw	a5,-20(s0)
	andi	a5,a5,2
	sext.w	a5,a5
	.loc 1 799 12
	beq	a5,zero,.L241
	.loc 1 800 17
	j	.L242
.L243:
	.loc 1 801 13
	ld	a5,-40(s0)
	addi	a4,a5,1
	sd	a4,-40(s0)
	ld	a4,-104(s0)
	ld	a3,-120(s0)
	mv	a2,a5
	ld	a1,-112(s0)
	li	a0,32
	jalr	a4
.LVL9:
.L242:
	.loc 1 800 19
	lw	a5,-48(s0)
	addiw	a4,a5,1
	sw	a4,-48(s0)
	.loc 1 800 22
	lw	a4,-24(s0)
	sext.w	a4,a4
	bgtu	a4,a5,.L243
.L241:
	.loc 1 804 15
	ld	a5,-128(s0)
	addi	a5,a5,1
	sd	a5,-128(s0)
	.loc 1 805 9
	j	.L169
.L202:
.LBE13:
.LBB14:
	.loc 1 809 21
	ld	a5,-136(s0)
	addi	a4,a5,8
	sd	a4,-136(s0)
	ld	a5,0(a5)
	sd	a5,-56(s0)
	.loc 1 810 26
	lw	a5,-28(s0)
	sext.w	a5,a5
	beq	a5,zero,.L244
	.loc 1 810 26 is_stmt 0 discriminator 1
	lwu	a5,-28(s0)
	j	.L245
.L244:
	.loc 1 810 26 discriminator 2
	li	a5,-1
.L245:
	.loc 1 810 26 discriminator 4
	mv	a1,a5
	ld	a0,-56(s0)
	call	_strnlen_s
	mv	a5,a0
	sw	a5,-60(s0)
	.loc 1 812 19 is_stmt 1
	lw	a5,-20(s0)
	andi	a5,a5,1024
	sext.w	a5,a5
	.loc 1 812 12
	beq	a5,zero,.L246
	.loc 1 813 13
	lw	a5,-60(s0)
	mv	a2,a5
	lw	a5,-28(s0)
	sext.w	a3,a5
	sext.w	a4,a2
	bleu	a3,a4,.L247
	mv	a5,a2
.L247:
	sw	a5,-60(s0)
.L246:
	.loc 1 815 21
	lw	a5,-20(s0)
	andi	a5,a5,2
	sext.w	a5,a5
	.loc 1 815 12
	bne	a5,zero,.L251
	.loc 1 816 17
	j	.L249
.L250:
	.loc 1 817 13
	ld	a5,-40(s0)
	addi	a4,a5,1
	sd	a4,-40(s0)
	ld	a4,-104(s0)
	ld	a3,-120(s0)
	mv	a2,a5
	ld	a1,-112(s0)
	li	a0,32
	jalr	a4
.LVL10:
.L249:
	.loc 1 816 19
	lw	a5,-60(s0)
	addiw	a4,a5,1
	sw	a4,-60(s0)
	.loc 1 816 22
	lw	a4,-24(s0)
	sext.w	a4,a4
	bgtu	a4,a5,.L250
	.loc 1 821 15
	j	.L251
.L253:
	.loc 1 822 18
	ld	a5,-56(s0)
	addi	a4,a5,1
	sd	a4,-56(s0)
	.loc 1 822 11
	lbu	a0,0(a5)
	ld	a5,-40(s0)
	addi	a4,a5,1
	sd	a4,-40(s0)
	ld	a4,-104(s0)
	ld	a3,-120(s0)
	mv	a2,a5
	ld	a1,-112(s0)
	jalr	a4
.LVL11:
.L251:
	.loc 1 821 17
	ld	a5,-56(s0)
	lbu	a5,0(a5)
	.loc 1 821 26
	beq	a5,zero,.L252
	.loc 1 821 38 discriminator 1
	lw	a5,-20(s0)
	andi	a5,a5,1024
	sext.w	a5,a5
	.loc 1 821 26 discriminator 1
	beq	a5,zero,.L253
	.loc 1 821 69 discriminator 2
	lw	a5,-28(s0)
	addiw	a4,a5,-1
	sw	a4,-28(s0)
	.loc 1 821 57 discriminator 2
	bne	a5,zero,.L253
.L252:
	.loc 1 825 19
	lw	a5,-20(s0)
	andi	a5,a5,2
	sext.w	a5,a5
	.loc 1 825 12
	beq	a5,zero,.L254
	.loc 1 826 17
	j	.L255
.L256:
	.loc 1 827 13
	ld	a5,-40(s0)
	addi	a4,a5,1
	sd	a4,-40(s0)
	ld	a4,-104(s0)
	ld	a3,-120(s0)
	mv	a2,a5
	ld	a1,-112(s0)
	li	a0,32
	jalr	a4
.LVL12:
.L255:
	.loc 1 826 19
	lw	a5,-60(s0)
	addiw	a4,a5,1
	sw	a4,-60(s0)
	.loc 1 826 22
	lw	a4,-24(s0)
	sext.w	a4,a4
	bgtu	a4,a5,.L256
.L254:
	.loc 1 830 15
	ld	a5,-128(s0)
	addi	a5,a5,1
	sd	a5,-128(s0)
	.loc 1 831 9
	j	.L169
.L201:
.LBE14:
.LBB15:
	.loc 1 835 15
	li	a5,16
	sw	a5,-24(s0)
	.loc 1 836 15
	lw	a5,-20(s0)
	ori	a5,a5,33
	sw	a5,-20(s0)
	.loc 1 838 20
	li	a5,1
	sb	a5,-69(s0)
	.loc 1 839 12
	lbu	a5,-69(s0)
	andi	a5,a5,0xff
	beq	a5,zero,.L257
	.loc 1 840 70
	ld	a5,-136(s0)
	addi	a4,a5,8
	sd	a4,-136(s0)
	ld	a5,0(a5)
	.loc 1 840 17 discriminator 1
	mv	a3,a5
	lw	a4,-28(s0)
	lw	a5,-20(s0)
	sd	a5,8(sp)
	lw	a5,-24(s0)
	sd	a5,0(sp)
	mv	a7,a4
	li	a6,16
	li	a5,0
	mv	a4,a3
	ld	a3,-120(s0)
	ld	a2,-40(s0)
	ld	a1,-112(s0)
	ld	a0,-104(s0)
	call	_ntoa_long_long
	sd	a0,-40(s0)
	j	.L258
.L257:
	.loc 1 844 81
	ld	a5,-136(s0)
	addi	a4,a5,8
	sd	a4,-136(s0)
	ld	a5,0(a5)
	.loc 1 844 17 discriminator 1
	mv	a3,a5
	lw	a4,-28(s0)
	lw	a5,-20(s0)
	sd	a5,8(sp)
	lw	a5,-24(s0)
	sd	a5,0(sp)
	mv	a7,a4
	li	a6,16
	li	a5,0
	mv	a4,a3
	ld	a3,-120(s0)
	ld	a2,-40(s0)
	ld	a1,-112(s0)
	ld	a0,-104(s0)
	call	_ntoa_long
	sd	a0,-40(s0)
.L258:
	.loc 1 848 15
	ld	a5,-128(s0)
	addi	a5,a5,1
	sd	a5,-128(s0)
	.loc 1 849 9
	j	.L169
.L207:
.LBE15:
	.loc 1 853 9
	ld	a5,-40(s0)
	addi	a4,a5,1
	sd	a4,-40(s0)
	ld	a4,-104(s0)
	ld	a3,-120(s0)
	mv	a2,a5
	ld	a1,-112(s0)
	li	a0,37
	jalr	a4
.LVL13:
	.loc 1 854 15
	ld	a5,-128(s0)
	addi	a5,a5,1
	sd	a5,-128(s0)
	.loc 1 855 9
	j	.L169
.L199:
	.loc 1 858 9
	ld	a5,-128(s0)
	lbu	a0,0(a5)
	ld	a5,-40(s0)
	addi	a4,a5,1
	sd	a4,-40(s0)
	ld	a4,-104(s0)
	ld	a3,-120(s0)
	mv	a2,a5
	ld	a1,-112(s0)
	jalr	a4
.LVL14:
	.loc 1 859 15
	ld	a5,-128(s0)
	addi	a5,a5,1
	sd	a5,-128(s0)
	.loc 1 860 9
	nop
.L169:
	.loc 1 599 10
	ld	a5,-128(s0)
	lbu	a5,0(a5)
	bne	a5,zero,.L259
	.loc 1 865 3
	ld	a4,-40(s0)
	ld	a5,-120(s0)
	bltu	a4,a5,.L260
	.loc 1 865 3 is_stmt 0 discriminator 1
	ld	a5,-120(s0)
	addi	a5,a5,-1
	j	.L261
.L260:
	.loc 1 865 3 discriminator 2
	ld	a5,-40(s0)
.L261:
	.loc 1 865 3 discriminator 4
	ld	a4,-104(s0)
	ld	a3,-120(s0)
	mv	a2,a5
	ld	a1,-112(s0)
	li	a0,0
	jalr	a4
.LVL15:
	.loc 1 868 10 is_stmt 1
	ld	a5,-40(s0)
	sext.w	a5,a5
	.loc 1 869 1
	mv	a0,a5
	ld	ra,152(sp)
	.cfi_restore 1
	ld	s0,144(sp)
	.cfi_restore 8
	.cfi_def_cfa 2, 160
	addi	sp,sp,160
	.cfi_def_cfa_offset 0
	jr	ra
	.cfi_endproc
.LFE15:
	.size	_vsnprintf, .-_vsnprintf
	.align	1
	.globl	printf
	.type	printf, @function
printf:
.LFB16:
	.loc 1 875 1
	.cfi_startproc
	addi	sp,sp,-128
	.cfi_def_cfa_offset 128
	sd	ra,56(sp)
	sd	s0,48(sp)
	.cfi_offset 1, -72
	.cfi_offset 8, -80
	addi	s0,sp,64
	.cfi_def_cfa 8, 64
	sd	a0,-56(s0)
	sd	a1,8(s0)
	sd	a2,16(s0)
	sd	a3,24(s0)
	sd	a4,32(s0)
	sd	a5,40(s0)
	sd	a6,48(s0)
	sd	a7,56(s0)
	.loc 1 877 3
	addi	a5,s0,64
	sd	a5,-64(s0)
	ld	a5,-64(s0)
	addi	a5,a5,-56
	sd	a5,-32(s0)
	.loc 1 879 19
	ld	a4,-32(s0)
	addi	a5,s0,-40
	ld	a3,-56(s0)
	li	a2,-1
	mv	a1,a5
	lla	a0,_out_char
	call	_vsnprintf
	mv	a5,a0
	sw	a5,-20(s0)
	.loc 1 881 10
	lw	a5,-20(s0)
	.loc 1 882 1
	mv	a0,a5
	ld	ra,56(sp)
	.cfi_restore 1
	ld	s0,48(sp)
	.cfi_restore 8
	.cfi_def_cfa 2, 128
	addi	sp,sp,128
	.cfi_def_cfa_offset 0
	jr	ra
	.cfi_endproc
.LFE16:
	.size	printf, .-printf
	.section	.rodata
	.align	3
.LC23:
	.string	"%s\n"
	.text
	.align	1
	.globl	puts
	.type	puts, @function
puts:
.LFB17:
	.loc 1 885 1
	.cfi_startproc
	addi	sp,sp,-32
	.cfi_def_cfa_offset 32
	sd	ra,24(sp)
	sd	s0,16(sp)
	.cfi_offset 1, -8
	.cfi_offset 8, -16
	addi	s0,sp,32
	.cfi_def_cfa 8, 0
	sd	a0,-24(s0)
	.loc 1 886 12
	ld	a1,-24(s0)
	lla	a0,.LC23
	call	printf
	mv	a5,a0
	.loc 1 887 1
	mv	a0,a5
	ld	ra,24(sp)
	.cfi_restore 1
	ld	s0,16(sp)
	.cfi_restore 8
	.cfi_def_cfa 2, 32
	addi	sp,sp,32
	.cfi_def_cfa_offset 0
	jr	ra
	.cfi_endproc
.LFE17:
	.size	puts, .-puts
	.align	1
	.globl	sprintf
	.type	sprintf, @function
sprintf:
.LFB18:
	.loc 1 890 1
	.cfi_startproc
	addi	sp,sp,-112
	.cfi_def_cfa_offset 112
	sd	ra,56(sp)
	sd	s0,48(sp)
	.cfi_offset 1, -56
	.cfi_offset 8, -64
	addi	s0,sp,64
	.cfi_def_cfa 8, 48
	sd	a0,-40(s0)
	sd	a1,-48(s0)
	sd	a2,0(s0)
	sd	a3,8(s0)
	sd	a4,16(s0)
	sd	a5,24(s0)
	sd	a6,32(s0)
	sd	a7,40(s0)
	.loc 1 892 3
	addi	a5,s0,48
	sd	a5,-56(s0)
	ld	a5,-56(s0)
	addi	a5,a5,-48
	sd	a5,-32(s0)
	.loc 1 893 19
	ld	a5,-32(s0)
	mv	a4,a5
	ld	a3,-48(s0)
	li	a2,-1
	ld	a1,-40(s0)
	lla	a0,_out_buffer
	call	_vsnprintf
	mv	a5,a0
	sw	a5,-20(s0)
	.loc 1 895 10
	lw	a5,-20(s0)
	.loc 1 896 1
	mv	a0,a5
	ld	ra,56(sp)
	.cfi_restore 1
	ld	s0,48(sp)
	.cfi_restore 8
	.cfi_def_cfa 2, 112
	addi	sp,sp,112
	.cfi_def_cfa_offset 0
	jr	ra
	.cfi_endproc
.LFE18:
	.size	sprintf, .-sprintf
	.align	1
	.globl	snprintf
	.type	snprintf, @function
snprintf:
.LFB19:
	.loc 1 900 1
	.cfi_startproc
	addi	sp,sp,-112
	.cfi_def_cfa_offset 112
	sd	ra,56(sp)
	sd	s0,48(sp)
	.cfi_offset 1, -56
	.cfi_offset 8, -64
	addi	s0,sp,64
	.cfi_def_cfa 8, 48
	sd	a0,-40(s0)
	sd	a1,-48(s0)
	sd	a2,-56(s0)
	sd	a3,8(s0)
	sd	a4,16(s0)
	sd	a5,24(s0)
	sd	a6,32(s0)
	sd	a7,40(s0)
	.loc 1 902 3
	addi	a5,s0,48
	sd	a5,-64(s0)
	ld	a5,-64(s0)
	addi	a5,a5,-40
	sd	a5,-32(s0)
	.loc 1 903 19
	ld	a5,-32(s0)
	mv	a4,a5
	ld	a3,-56(s0)
	ld	a2,-48(s0)
	ld	a1,-40(s0)
	lla	a0,_out_buffer
	call	_vsnprintf
	mv	a5,a0
	sw	a5,-20(s0)
	.loc 1 905 10
	lw	a5,-20(s0)
	.loc 1 906 1
	mv	a0,a5
	ld	ra,56(sp)
	.cfi_restore 1
	ld	s0,48(sp)
	.cfi_restore 8
	.cfi_def_cfa 2, 112
	addi	sp,sp,112
	.cfi_def_cfa_offset 0
	jr	ra
	.cfi_endproc
.LFE19:
	.size	snprintf, .-snprintf
	.align	1
	.globl	vprintf
	.type	vprintf, @function
vprintf:
.LFB20:
	.loc 1 910 1
	.cfi_startproc
	addi	sp,sp,-48
	.cfi_def_cfa_offset 48
	sd	ra,40(sp)
	sd	s0,32(sp)
	.cfi_offset 1, -8
	.cfi_offset 8, -16
	addi	s0,sp,48
	.cfi_def_cfa 8, 0
	sd	a0,-40(s0)
	sd	a1,-48(s0)
	.loc 1 912 10
	addi	a5,s0,-24
	ld	a4,-48(s0)
	ld	a3,-40(s0)
	li	a2,-1
	mv	a1,a5
	lla	a0,_out_char
	call	_vsnprintf
	mv	a5,a0
	.loc 1 913 1
	mv	a0,a5
	ld	ra,40(sp)
	.cfi_restore 1
	ld	s0,32(sp)
	.cfi_restore 8
	.cfi_def_cfa 2, 48
	addi	sp,sp,48
	.cfi_def_cfa_offset 0
	jr	ra
	.cfi_endproc
.LFE20:
	.size	vprintf, .-vprintf
	.align	1
	.globl	vsnprintf
	.type	vsnprintf, @function
vsnprintf:
.LFB21:
	.loc 1 917 1
	.cfi_startproc
	addi	sp,sp,-48
	.cfi_def_cfa_offset 48
	sd	ra,40(sp)
	sd	s0,32(sp)
	.cfi_offset 1, -8
	.cfi_offset 8, -16
	addi	s0,sp,48
	.cfi_def_cfa 8, 0
	sd	a0,-24(s0)
	sd	a1,-32(s0)
	sd	a2,-40(s0)
	sd	a3,-48(s0)
	.loc 1 918 10
	ld	a4,-48(s0)
	ld	a3,-40(s0)
	ld	a2,-32(s0)
	ld	a1,-24(s0)
	lla	a0,_out_buffer
	call	_vsnprintf
	mv	a5,a0
	.loc 1 919 1
	mv	a0,a5
	ld	ra,40(sp)
	.cfi_restore 1
	ld	s0,32(sp)
	.cfi_restore 8
	.cfi_def_cfa 2, 48
	addi	sp,sp,48
	.cfi_def_cfa_offset 0
	jr	ra
	.cfi_endproc
.LFE21:
	.size	vsnprintf, .-vsnprintf
	.align	1
	.globl	fctprintf
	.type	fctprintf, @function
fctprintf:
.LFB22:
	.loc 1 923 1
	.cfi_startproc
	addi	sp,sp,-128
	.cfi_def_cfa_offset 128
	sd	ra,72(sp)
	sd	s0,64(sp)
	.cfi_offset 1, -56
	.cfi_offset 8, -64
	addi	s0,sp,80
	.cfi_def_cfa 8, 48
	sd	a0,-56(s0)
	sd	a1,-64(s0)
	sd	a2,-72(s0)
	sd	a3,8(s0)
	sd	a4,16(s0)
	sd	a5,24(s0)
	sd	a6,32(s0)
	sd	a7,40(s0)
	.loc 1 925 3
	addi	a5,s0,48
	sd	a5,-80(s0)
	ld	a5,-80(s0)
	addi	a5,a5,-40
	sd	a5,-32(s0)
	.loc 1 926 27
	ld	a5,-56(s0)
	sd	a5,-48(s0)
	ld	a5,-64(s0)
	sd	a5,-40(s0)
	.loc 1 927 19
	ld	a4,-32(s0)
	addi	a5,s0,-48
	ld	a3,-72(s0)
	li	a2,-1
	mv	a1,a5
	lla	a0,_out_fct
	call	_vsnprintf
	mv	a5,a0
	sw	a5,-20(s0)
	.loc 1 929 10
	lw	a5,-20(s0)
	.loc 1 930 1
	mv	a0,a5
	ld	ra,72(sp)
	.cfi_restore 1
	ld	s0,64(sp)
	.cfi_restore 8
	.cfi_def_cfa 2, 128
	addi	sp,sp,128
	.cfi_def_cfa_offset 0
	jr	ra
	.cfi_endproc
.LFE22:
	.size	fctprintf, .-fctprintf
	.section	.rodata
	.align	3
	.type	pow10.0, @object
	.size	pow10.0, 80
pow10.0:
	.word	0
	.word	1072693248
	.word	0
	.word	1076101120
	.word	0
	.word	1079574528
	.word	0
	.word	1083129856
	.word	0
	.word	1086556160
	.word	0
	.word	1090021888
	.word	0
	.word	1093567616
	.word	0
	.word	1097011920
	.word	0
	.word	1100470148
	.word	0
	.word	1104006501
	.align	3
.LC1:
	.word	-1
	.word	-1048577
	.align	3
.LC3:
	.word	-1
	.word	2146435071
	.align	3
.LC6:
	.word	0
	.word	1104006501
	.align	3
.LC7:
	.word	0
	.word	-1043477147
	.align	3
.LC8:
	.word	0
	.word	1071644672
	.align	3
.LC9:
	.word	1352628731
	.word	1070810131
	.align	3
.LC10:
	.word	-1956591437
	.word	1069976104
	.align	3
.LC11:
	.word	0
	.word	1073217536
	.align	3
.LC12:
	.word	1668236129
	.word	1070761895
	.align	3
.LC13:
	.word	158966641
	.word	1074434895
	.align	3
.LC14:
	.word	-1145744106
	.word	1073900465
	.align	3
.LC15:
	.word	-17155601
	.word	1072049730
	.align	3
.LC16:
	.word	0
	.word	1073741824
	.align	3
.LC17:
	.word	0
	.word	1076625408
	.align	3
.LC18:
	.word	0
	.word	1076101120
	.align	3
.LC19:
	.word	0
	.word	1075314688
	.align	3
.LC20:
	.word	0
	.word	1072693248
	.align	3
.LC21:
	.word	-350469331
	.word	1058682594
	.align	3
.LC22:
	.word	0
	.word	1093567616
	.text
.Letext0:
	.file 2 "/usr/lib/gcc/riscv64-unknown-elf/13.2.0/include/stdint.h"
	.file 3 "/usr/lib/gcc/riscv64-unknown-elf/13.2.0/include/stdarg.h"
	.file 4 "/usr/lib/gcc/riscv64-unknown-elf/13.2.0/include/stddef.h"
	.section	.debug_info,"",@progbits
.Ldebug_info0:
	.4byte	0xedd
	.2byte	0x5
	.byte	0x1
	.byte	0x8
	.4byte	.Ldebug_abbrev0
	.uleb128 0x1b
	.4byte	.LASF70
	.byte	0x1d
	.4byte	.LASF0
	.4byte	.LASF1
	.8byte	.Ltext0
	.8byte	.Letext0-.Ltext0
	.4byte	.Ldebug_line0
	.uleb128 0x7
	.byte	0x1
	.byte	0x6
	.4byte	.LASF2
	.uleb128 0x7
	.byte	0x2
	.byte	0x5
	.4byte	.LASF3
	.uleb128 0x1c
	.byte	0x4
	.byte	0x5
	.string	"int"
	.uleb128 0x8
	.4byte	0x3c
	.uleb128 0x7
	.byte	0x8
	.byte	0x5
	.4byte	.LASF4
	.uleb128 0x8
	.4byte	0x48
	.uleb128 0x7
	.byte	0x1
	.byte	0x8
	.4byte	.LASF5
	.uleb128 0x7
	.byte	0x2
	.byte	0x7
	.4byte	.LASF6
	.uleb128 0x7
	.byte	0x4
	.byte	0x7
	.4byte	.LASF7
	.uleb128 0x8
	.4byte	0x62
	.uleb128 0xa
	.4byte	.LASF9
	.byte	0x2
	.byte	0x37
	.byte	0x19
	.4byte	0x7a
	.uleb128 0x7
	.byte	0x8
	.byte	0x7
	.4byte	.LASF8
	.uleb128 0xa
	.4byte	.LASF10
	.byte	0x2
	.byte	0x56
	.byte	0x1a
	.4byte	0x7a
	.uleb128 0xa
	.4byte	.LASF11
	.byte	0x3
	.byte	0x28
	.byte	0x1b
	.4byte	0x99
	.uleb128 0x1d
	.byte	0x8
	.4byte	.LASF71
	.uleb128 0xa
	.4byte	.LASF12
	.byte	0x3
	.byte	0x67
	.byte	0x18
	.4byte	0x8d
	.uleb128 0xa
	.4byte	.LASF13
	.byte	0x4
	.byte	0xd6
	.byte	0x17
	.4byte	0x7a
	.uleb128 0x8
	.4byte	0xab
	.uleb128 0x7
	.byte	0x8
	.byte	0x5
	.4byte	.LASF14
	.uleb128 0x8
	.4byte	0xbc
	.uleb128 0x7
	.byte	0x10
	.byte	0x4
	.4byte	.LASF15
	.uleb128 0xa
	.4byte	.LASF16
	.byte	0x1
	.byte	0x7a
	.byte	0x10
	.4byte	0xdb
	.uleb128 0xe
	.4byte	0xe0
	.uleb128 0x15
	.4byte	0xfa
	.uleb128 0xc
	.4byte	0xfa
	.uleb128 0xc
	.4byte	0x106
	.uleb128 0xc
	.4byte	0xab
	.uleb128 0xc
	.4byte	0xab
	.byte	0
	.uleb128 0x7
	.byte	0x1
	.byte	0x8
	.4byte	.LASF17
	.uleb128 0x8
	.4byte	0xfa
	.uleb128 0x1e
	.byte	0x8
	.uleb128 0x1f
	.byte	0x10
	.byte	0x1
	.byte	0x7e
	.byte	0x9
	.4byte	0x12a
	.uleb128 0x16
	.string	"fct"
	.byte	0x7f
	.byte	0xb
	.4byte	0x13a
	.byte	0
	.uleb128 0x16
	.string	"arg"
	.byte	0x80
	.byte	0x9
	.4byte	0x106
	.byte	0x8
	.byte	0
	.uleb128 0x15
	.4byte	0x13a
	.uleb128 0xc
	.4byte	0xfa
	.uleb128 0xc
	.4byte	0x106
	.byte	0
	.uleb128 0xe
	.4byte	0x12a
	.uleb128 0xa
	.4byte	.LASF18
	.byte	0x1
	.byte	0x81
	.byte	0x3
	.4byte	0x108
	.uleb128 0x8
	.4byte	0x13f
	.uleb128 0xb
	.4byte	.LASF21
	.2byte	0x39a
	.4byte	0x3c
	.8byte	.LFB22
	.8byte	.LFE22-.LFB22
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x1d2
	.uleb128 0x6
	.string	"out"
	.2byte	0x39a
	.byte	0x16
	.4byte	0x13a
	.uleb128 0x3
	.byte	0x91
	.sleb128 -104
	.uleb128 0x6
	.string	"arg"
	.2byte	0x39a
	.byte	0x3d
	.4byte	0x106
	.uleb128 0x3
	.byte	0x91
	.sleb128 -112
	.uleb128 0x1
	.4byte	.LASF19
	.2byte	0x39a
	.byte	0x4e
	.4byte	0x1d2
	.uleb128 0x3
	.byte	0x91
	.sleb128 -120
	.uleb128 0x10
	.uleb128 0x4
	.string	"va"
	.2byte	0x39c
	.byte	0xb
	.4byte	0x9f
	.uleb128 0x3
	.byte	0x91
	.sleb128 -80
	.uleb128 0x2
	.4byte	.LASF20
	.2byte	0x39e
	.byte	0x1b
	.4byte	0x14b
	.uleb128 0x3
	.byte	0x91
	.sleb128 -96
	.uleb128 0x4
	.string	"ret"
	.2byte	0x39f
	.byte	0xd
	.4byte	0x43
	.uleb128 0x3
	.byte	0x91
	.sleb128 -68
	.byte	0
	.uleb128 0xe
	.4byte	0x101
	.uleb128 0xb
	.4byte	.LASF22
	.2byte	0x394
	.4byte	0x3c
	.8byte	.LFB21
	.8byte	.LFE21-.LFB21
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x234
	.uleb128 0x1
	.4byte	.LASF23
	.2byte	0x394
	.byte	0x15
	.4byte	0x234
	.uleb128 0x2
	.byte	0x91
	.sleb128 -24
	.uleb128 0x1
	.4byte	.LASF24
	.2byte	0x394
	.byte	0x24
	.4byte	0xab
	.uleb128 0x2
	.byte	0x91
	.sleb128 -32
	.uleb128 0x1
	.4byte	.LASF19
	.2byte	0x394
	.byte	0x37
	.4byte	0x1d2
	.uleb128 0x2
	.byte	0x91
	.sleb128 -40
	.uleb128 0x6
	.string	"va"
	.2byte	0x394
	.byte	0x47
	.4byte	0x9f
	.uleb128 0x2
	.byte	0x91
	.sleb128 -48
	.byte	0
	.uleb128 0xe
	.4byte	0xfa
	.uleb128 0xb
	.4byte	.LASF25
	.2byte	0x38d
	.4byte	0x3c
	.8byte	.LFB20
	.8byte	.LFE20-.LFB20
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x287
	.uleb128 0x1
	.4byte	.LASF19
	.2byte	0x38d
	.byte	0x19
	.4byte	0x1d2
	.uleb128 0x2
	.byte	0x91
	.sleb128 -40
	.uleb128 0x6
	.string	"va"
	.2byte	0x38d
	.byte	0x29
	.4byte	0x9f
	.uleb128 0x2
	.byte	0x91
	.sleb128 -48
	.uleb128 0x2
	.4byte	.LASF23
	.2byte	0x38f
	.byte	0x8
	.4byte	0x287
	.uleb128 0x2
	.byte	0x91
	.sleb128 -24
	.byte	0
	.uleb128 0x11
	.4byte	0xfa
	.4byte	0x297
	.uleb128 0x12
	.4byte	0x7a
	.byte	0
	.byte	0
	.uleb128 0xb
	.4byte	.LASF26
	.2byte	0x383
	.4byte	0x3c
	.8byte	.LFB19
	.8byte	.LFE19-.LFB19
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x309
	.uleb128 0x1
	.4byte	.LASF23
	.2byte	0x383
	.byte	0x14
	.4byte	0x234
	.uleb128 0x3
	.byte	0x91
	.sleb128 -88
	.uleb128 0x1
	.4byte	.LASF24
	.2byte	0x383
	.byte	0x23
	.4byte	0xab
	.uleb128 0x3
	.byte	0x91
	.sleb128 -96
	.uleb128 0x1
	.4byte	.LASF19
	.2byte	0x383
	.byte	0x36
	.4byte	0x1d2
	.uleb128 0x3
	.byte	0x91
	.sleb128 -104
	.uleb128 0x10
	.uleb128 0x4
	.string	"va"
	.2byte	0x385
	.byte	0xb
	.4byte	0x9f
	.uleb128 0x3
	.byte	0x91
	.sleb128 -80
	.uleb128 0x4
	.string	"ret"
	.2byte	0x387
	.byte	0xd
	.4byte	0x43
	.uleb128 0x3
	.byte	0x91
	.sleb128 -68
	.byte	0
	.uleb128 0xb
	.4byte	.LASF27
	.2byte	0x379
	.4byte	0x3c
	.8byte	.LFB18
	.8byte	.LFE18-.LFB18
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x36b
	.uleb128 0x1
	.4byte	.LASF23
	.2byte	0x379
	.byte	0x13
	.4byte	0x234
	.uleb128 0x3
	.byte	0x91
	.sleb128 -88
	.uleb128 0x1
	.4byte	.LASF19
	.2byte	0x379
	.byte	0x27
	.4byte	0x1d2
	.uleb128 0x3
	.byte	0x91
	.sleb128 -96
	.uleb128 0x10
	.uleb128 0x4
	.string	"va"
	.2byte	0x37b
	.byte	0xb
	.4byte	0x9f
	.uleb128 0x3
	.byte	0x91
	.sleb128 -80
	.uleb128 0x4
	.string	"ret"
	.2byte	0x37d
	.byte	0xd
	.4byte	0x43
	.uleb128 0x3
	.byte	0x91
	.sleb128 -68
	.byte	0
	.uleb128 0xb
	.4byte	.LASF28
	.2byte	0x374
	.4byte	0x3c
	.8byte	.LFB17
	.8byte	.LFE17-.LFB17
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x39a
	.uleb128 0x6
	.string	"s"
	.2byte	0x374
	.byte	0x10
	.4byte	0x234
	.uleb128 0x2
	.byte	0x91
	.sleb128 -24
	.byte	0
	.uleb128 0xb
	.4byte	.LASF29
	.2byte	0x36a
	.4byte	0x3c
	.8byte	.LFB16
	.8byte	.LFE16-.LFB16
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x3fc
	.uleb128 0x1
	.4byte	.LASF19
	.2byte	0x36a
	.byte	0x18
	.4byte	0x1d2
	.uleb128 0x3
	.byte	0x91
	.sleb128 -120
	.uleb128 0x10
	.uleb128 0x4
	.string	"va"
	.2byte	0x36c
	.byte	0xb
	.4byte	0x9f
	.uleb128 0x3
	.byte	0x91
	.sleb128 -96
	.uleb128 0x2
	.4byte	.LASF23
	.2byte	0x36e
	.byte	0x8
	.4byte	0x287
	.uleb128 0x3
	.byte	0x91
	.sleb128 -104
	.uleb128 0x4
	.string	"ret"
	.2byte	0x36f
	.byte	0xd
	.4byte	0x43
	.uleb128 0x3
	.byte	0x91
	.sleb128 -84
	.byte	0
	.uleb128 0xf
	.4byte	.LASF39
	.2byte	0x24d
	.byte	0xc
	.4byte	0x3c
	.8byte	.LFB15
	.8byte	.LFE15-.LFB15
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x62e
	.uleb128 0x6
	.string	"out"
	.2byte	0x24d
	.byte	0x24
	.4byte	0xcf
	.uleb128 0x3
	.byte	0x91
	.sleb128 -104
	.uleb128 0x1
	.4byte	.LASF23
	.2byte	0x24d
	.byte	0x2f
	.4byte	0x234
	.uleb128 0x3
	.byte	0x91
	.sleb128 -112
	.uleb128 0x1
	.4byte	.LASF30
	.2byte	0x24d
	.byte	0x44
	.4byte	0xb7
	.uleb128 0x3
	.byte	0x91
	.sleb128 -120
	.uleb128 0x1
	.4byte	.LASF19
	.2byte	0x24d
	.byte	0x58
	.4byte	0x1d2
	.uleb128 0x3
	.byte	0x91
	.sleb128 -128
	.uleb128 0x6
	.string	"va"
	.2byte	0x24d
	.byte	0x68
	.4byte	0x9f
	.uleb128 0x3
	.byte	0x91
	.sleb128 -136
	.uleb128 0x2
	.4byte	.LASF31
	.2byte	0x24f
	.byte	0x10
	.4byte	0x62
	.uleb128 0x2
	.byte	0x91
	.sleb128 -20
	.uleb128 0x2
	.4byte	.LASF32
	.2byte	0x24f
	.byte	0x17
	.4byte	0x62
	.uleb128 0x2
	.byte	0x91
	.sleb128 -24
	.uleb128 0x2
	.4byte	.LASF33
	.2byte	0x24f
	.byte	0x1e
	.4byte	0x62
	.uleb128 0x2
	.byte	0x91
	.sleb128 -28
	.uleb128 0x4
	.string	"n"
	.2byte	0x24f
	.byte	0x29
	.4byte	0x62
	.uleb128 0x2
	.byte	0x91
	.sleb128 -32
	.uleb128 0x4
	.string	"idx"
	.2byte	0x250
	.byte	0xa
	.4byte	0xab
	.uleb128 0x2
	.byte	0x91
	.sleb128 -40
	.uleb128 0x9
	.8byte	.LBB6
	.8byte	.LBE6-.LBB6
	.4byte	0x4d9
	.uleb128 0x4
	.string	"w"
	.2byte	0x278
	.byte	0x11
	.4byte	0x43
	.uleb128 0x2
	.byte	0x91
	.sleb128 -64
	.byte	0
	.uleb128 0x9
	.8byte	.LBB7
	.8byte	.LBE7-.LBB7
	.4byte	0x4ff
	.uleb128 0x2
	.4byte	.LASF34
	.2byte	0x28c
	.byte	0x13
	.4byte	0x43
	.uleb128 0x3
	.byte	0x91
	.sleb128 -68
	.byte	0
	.uleb128 0x9
	.8byte	.LBB8
	.8byte	.LBE8-.LBB8
	.4byte	0x5b8
	.uleb128 0x2
	.4byte	.LASF35
	.2byte	0x2c0
	.byte	0x16
	.4byte	0x62
	.uleb128 0x2
	.byte	0x91
	.sleb128 -44
	.uleb128 0x9
	.8byte	.LBB9
	.8byte	.LBE9-.LBB9
	.4byte	0x549
	.uleb128 0x2
	.4byte	.LASF36
	.2byte	0x2e2
	.byte	0x1d
	.4byte	0xc3
	.uleb128 0x3
	.byte	0x91
	.sleb128 -96
	.byte	0
	.uleb128 0x9
	.8byte	.LBB10
	.8byte	.LBE10-.LBB10
	.4byte	0x56f
	.uleb128 0x2
	.4byte	.LASF36
	.2byte	0x2e7
	.byte	0x18
	.4byte	0x4f
	.uleb128 0x3
	.byte	0x91
	.sleb128 -88
	.byte	0
	.uleb128 0x9
	.8byte	.LBB11
	.8byte	.LBE11-.LBB11
	.4byte	0x595
	.uleb128 0x2
	.4byte	.LASF36
	.2byte	0x2eb
	.byte	0x17
	.4byte	0x43
	.uleb128 0x3
	.byte	0x91
	.sleb128 -80
	.byte	0
	.uleb128 0xd
	.8byte	.LBB12
	.8byte	.LBE12-.LBB12
	.uleb128 0x2
	.4byte	.LASF36
	.2byte	0x2fa
	.byte	0x20
	.4byte	0x69
	.uleb128 0x3
	.byte	0x91
	.sleb128 -76
	.byte	0
	.byte	0
	.uleb128 0x9
	.8byte	.LBB13
	.8byte	.LBE13-.LBB13
	.4byte	0x5db
	.uleb128 0x4
	.string	"l"
	.2byte	0x315
	.byte	0x16
	.4byte	0x62
	.uleb128 0x2
	.byte	0x91
	.sleb128 -48
	.byte	0
	.uleb128 0x9
	.8byte	.LBB14
	.8byte	.LBE14-.LBB14
	.4byte	0x60b
	.uleb128 0x4
	.string	"p"
	.2byte	0x329
	.byte	0x15
	.4byte	0x1d2
	.uleb128 0x2
	.byte	0x91
	.sleb128 -56
	.uleb128 0x4
	.string	"l"
	.2byte	0x32a
	.byte	0x16
	.4byte	0x62
	.uleb128 0x2
	.byte	0x91
	.sleb128 -60
	.byte	0
	.uleb128 0xd
	.8byte	.LBB15
	.8byte	.LBE15-.LBB15
	.uleb128 0x2
	.4byte	.LASF37
	.2byte	0x346
	.byte	0x14
	.4byte	0x635
	.uleb128 0x3
	.byte	0x91
	.sleb128 -69
	.byte	0
	.byte	0
	.uleb128 0x7
	.byte	0x1
	.byte	0x2
	.4byte	.LASF38
	.uleb128 0x8
	.4byte	0x62e
	.uleb128 0xf
	.4byte	.LASF40
	.2byte	0x1df
	.byte	0xf
	.4byte	0xab
	.8byte	.LFB14
	.8byte	.LFE14-.LFB14
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x77f
	.uleb128 0x6
	.string	"out"
	.2byte	0x1df
	.byte	0x22
	.4byte	0xcf
	.uleb128 0x3
	.byte	0x91
	.sleb128 -88
	.uleb128 0x1
	.4byte	.LASF23
	.2byte	0x1df
	.byte	0x2d
	.4byte	0x234
	.uleb128 0x3
	.byte	0x91
	.sleb128 -96
	.uleb128 0x6
	.string	"idx"
	.2byte	0x1df
	.byte	0x3c
	.4byte	0xab
	.uleb128 0x3
	.byte	0x91
	.sleb128 -104
	.uleb128 0x1
	.4byte	.LASF30
	.2byte	0x1df
	.byte	0x48
	.4byte	0xab
	.uleb128 0x3
	.byte	0x91
	.sleb128 -112
	.uleb128 0x1
	.4byte	.LASF36
	.2byte	0x1df
	.byte	0x57
	.4byte	0x77f
	.uleb128 0x3
	.byte	0x91
	.sleb128 -120
	.uleb128 0x1
	.4byte	.LASF34
	.2byte	0x1df
	.byte	0x6b
	.4byte	0x62
	.uleb128 0x3
	.byte	0x91
	.sleb128 -124
	.uleb128 0x1
	.4byte	.LASF32
	.2byte	0x1df
	.byte	0x7e
	.4byte	0x62
	.uleb128 0x3
	.byte	0x91
	.sleb128 -128
	.uleb128 0x1
	.4byte	.LASF31
	.2byte	0x1df
	.byte	0x92
	.4byte	0x62
	.uleb128 0x3
	.byte	0x91
	.sleb128 -132
	.uleb128 0x2
	.4byte	.LASF41
	.2byte	0x1e7
	.byte	0xe
	.4byte	0x635
	.uleb128 0x2
	.byte	0x91
	.sleb128 -29
	.uleb128 0x20
	.byte	0x8
	.byte	0x1
	.2byte	0x1f3
	.byte	0x3
	.4byte	0x708
	.uleb128 0x17
	.string	"U"
	.2byte	0x1f4
	.4byte	0x6e
	.uleb128 0x17
	.string	"F"
	.2byte	0x1f5
	.4byte	0x77f
	.byte	0
	.uleb128 0x2
	.4byte	.LASF42
	.2byte	0x1f6
	.byte	0x5
	.4byte	0x6eb
	.uleb128 0x3
	.byte	0x91
	.sleb128 -72
	.uleb128 0x2
	.4byte	.LASF43
	.2byte	0x1f9
	.byte	0x7
	.4byte	0x3c
	.uleb128 0x2
	.byte	0x91
	.sleb128 -36
	.uleb128 0x2
	.4byte	.LASF44
	.2byte	0x1fc
	.byte	0x7
	.4byte	0x3c
	.uleb128 0x2
	.byte	0x91
	.sleb128 -20
	.uleb128 0x4
	.string	"z"
	.2byte	0x1ff
	.byte	0x10
	.4byte	0x786
	.uleb128 0x2
	.byte	0x91
	.sleb128 -48
	.uleb128 0x4
	.string	"z2"
	.2byte	0x200
	.byte	0x10
	.4byte	0x786
	.uleb128 0x2
	.byte	0x91
	.sleb128 -56
	.uleb128 0x2
	.4byte	.LASF45
	.2byte	0x20b
	.byte	0x10
	.4byte	0x62
	.uleb128 0x2
	.byte	0x91
	.sleb128 -24
	.uleb128 0x2
	.4byte	.LASF46
	.2byte	0x225
	.byte	0x10
	.4byte	0x62
	.uleb128 0x2
	.byte	0x91
	.sleb128 -28
	.uleb128 0x2
	.4byte	.LASF47
	.2byte	0x238
	.byte	0x10
	.4byte	0xb7
	.uleb128 0x2
	.byte	0x91
	.sleb128 -64
	.byte	0
	.uleb128 0x7
	.byte	0x8
	.byte	0x4
	.4byte	.LASF48
	.uleb128 0x8
	.4byte	0x77f
	.uleb128 0xf
	.4byte	.LASF49
	.2byte	0x15f
	.byte	0xf
	.4byte	0xab
	.8byte	.LFB13
	.8byte	.LFE13-.LFB13
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x8cf
	.uleb128 0x6
	.string	"out"
	.2byte	0x15f
	.byte	0x22
	.4byte	0xcf
	.uleb128 0x3
	.byte	0x91
	.sleb128 -104
	.uleb128 0x1
	.4byte	.LASF23
	.2byte	0x15f
	.byte	0x2d
	.4byte	0x234
	.uleb128 0x3
	.byte	0x91
	.sleb128 -112
	.uleb128 0x6
	.string	"idx"
	.2byte	0x15f
	.byte	0x3c
	.4byte	0xab
	.uleb128 0x3
	.byte	0x91
	.sleb128 -120
	.uleb128 0x1
	.4byte	.LASF30
	.2byte	0x15f
	.byte	0x48
	.4byte	0xab
	.uleb128 0x3
	.byte	0x91
	.sleb128 -128
	.uleb128 0x1
	.4byte	.LASF36
	.2byte	0x15f
	.byte	0x57
	.4byte	0x77f
	.uleb128 0x3
	.byte	0x91
	.sleb128 -136
	.uleb128 0x1
	.4byte	.LASF34
	.2byte	0x15f
	.byte	0x6b
	.4byte	0x62
	.uleb128 0x3
	.byte	0x91
	.sleb128 -140
	.uleb128 0x1
	.4byte	.LASF32
	.2byte	0x15f
	.byte	0x7e
	.4byte	0x62
	.uleb128 0x3
	.byte	0x91
	.sleb128 -144
	.uleb128 0x1
	.4byte	.LASF31
	.2byte	0x15f
	.byte	0x92
	.4byte	0x62
	.uleb128 0x3
	.byte	0x91
	.sleb128 -148
	.uleb128 0x4
	.string	"buf"
	.2byte	0x161
	.byte	0x8
	.4byte	0x8cf
	.uleb128 0x3
	.byte	0x91
	.sleb128 -96
	.uleb128 0x4
	.string	"len"
	.2byte	0x162
	.byte	0xa
	.4byte	0xab
	.uleb128 0x2
	.byte	0x91
	.sleb128 -24
	.uleb128 0x2
	.4byte	.LASF50
	.2byte	0x163
	.byte	0xa
	.4byte	0x77f
	.uleb128 0x2
	.byte	0x91
	.sleb128 -56
	.uleb128 0x2
	.4byte	.LASF51
	.2byte	0x166
	.byte	0x17
	.4byte	0x8ef
	.uleb128 0x9
	.byte	0x3
	.8byte	pow10.0
	.uleb128 0x2
	.4byte	.LASF41
	.2byte	0x17b
	.byte	0x8
	.4byte	0x62e
	.uleb128 0x2
	.byte	0x91
	.sleb128 -25
	.uleb128 0x2
	.4byte	.LASF52
	.2byte	0x18b
	.byte	0x7
	.4byte	0x3c
	.uleb128 0x2
	.byte	0x91
	.sleb128 -32
	.uleb128 0x4
	.string	"tmp"
	.2byte	0x18c
	.byte	0xa
	.4byte	0x77f
	.uleb128 0x2
	.byte	0x91
	.sleb128 -64
	.uleb128 0x2
	.4byte	.LASF53
	.2byte	0x18d
	.byte	0x11
	.4byte	0x7a
	.uleb128 0x2
	.byte	0x91
	.sleb128 -40
	.uleb128 0xd
	.8byte	.LBB5
	.8byte	.LBE5-.LBB5
	.uleb128 0x2
	.4byte	.LASF24
	.2byte	0x1a8
	.byte	0x12
	.4byte	0x62
	.uleb128 0x2
	.byte	0x91
	.sleb128 -44
	.byte	0
	.byte	0
	.uleb128 0x11
	.4byte	0xfa
	.4byte	0x8df
	.uleb128 0x12
	.4byte	0x7a
	.byte	0x1f
	.byte	0
	.uleb128 0x11
	.4byte	0x786
	.4byte	0x8ef
	.uleb128 0x12
	.4byte	0x7a
	.byte	0x9
	.byte	0
	.uleb128 0x8
	.4byte	0x8df
	.uleb128 0xf
	.4byte	.LASF54
	.2byte	0x13e
	.byte	0xf
	.4byte	0xab
	.8byte	.LFB12
	.8byte	.LFE12-.LFB12
	.uleb128 0x1
	.byte	0x9c
	.4byte	0x9f4
	.uleb128 0x6
	.string	"out"
	.2byte	0x13e
	.byte	0x2c
	.4byte	0xcf
	.uleb128 0x3
	.byte	0x91
	.sleb128 -72
	.uleb128 0x1
	.4byte	.LASF23
	.2byte	0x13e
	.byte	0x37
	.4byte	0x234
	.uleb128 0x3
	.byte	0x91
	.sleb128 -80
	.uleb128 0x6
	.string	"idx"
	.2byte	0x13e
	.byte	0x46
	.4byte	0xab
	.uleb128 0x3
	.byte	0x91
	.sleb128 -88
	.uleb128 0x1
	.4byte	.LASF30
	.2byte	0x13e
	.byte	0x52
	.4byte	0xab
	.uleb128 0x3
	.byte	0x91
	.sleb128 -96
	.uleb128 0x1
	.4byte	.LASF36
	.2byte	0x13e
	.byte	0x6d
	.4byte	0x9f4
	.uleb128 0x3
	.byte	0x91
	.sleb128 -104
	.uleb128 0x1
	.4byte	.LASF41
	.2byte	0x13e
	.byte	0x79
	.4byte	0x62e
	.uleb128 0x3
	.byte	0x91
	.sleb128 -105
	.uleb128 0x1
	.4byte	.LASF35
	.2byte	0x13e
	.byte	0x96
	.4byte	0x9f4
	.uleb128 0x3
	.byte	0x91
	.sleb128 -120
	.uleb128 0x1
	.4byte	.LASF34
	.2byte	0x13e
	.byte	0xa9
	.4byte	0x62
	.uleb128 0x3
	.byte	0x91
	.sleb128 -112
	.uleb128 0x1
	.4byte	.LASF32
	.2byte	0x13e
	.byte	0xbc
	.4byte	0x62
	.uleb128 0x2
	.byte	0x91
	.sleb128 0
	.uleb128 0x1
	.4byte	.LASF31
	.2byte	0x13e
	.byte	0xd0
	.4byte	0x62
	.uleb128 0x2
	.byte	0x91
	.sleb128 8
	.uleb128 0x4
	.string	"buf"
	.2byte	0x140
	.byte	0x8
	.4byte	0x8cf
	.uleb128 0x2
	.byte	0x91
	.sleb128 -64
	.uleb128 0x4
	.string	"len"
	.2byte	0x141
	.byte	0xa
	.4byte	0xab
	.uleb128 0x2
	.byte	0x91
	.sleb128 -24
	.uleb128 0xd
	.8byte	.LBB4
	.8byte	.LBE4-.LBB4
	.uleb128 0x2
	.4byte	.LASF55
	.2byte	0x14b
	.byte	0x12
	.4byte	0x101
	.uleb128 0x2
	.byte	0x91
	.sleb128 -25
	.byte	0
	.byte	0
	.uleb128 0x7
	.byte	0x8
	.byte	0x7
	.4byte	.LASF56
	.uleb128 0xf
	.4byte	.LASF57
	.2byte	0x125
	.byte	0xf
	.4byte	0xab
	.8byte	.LFB11
	.8byte	.LFE11-.LFB11
	.uleb128 0x1
	.byte	0x9c
	.4byte	0xafb
	.uleb128 0x6
	.string	"out"
	.2byte	0x125
	.byte	0x27
	.4byte	0xcf
	.uleb128 0x3
	.byte	0x91
	.sleb128 -72
	.uleb128 0x1
	.4byte	.LASF23
	.2byte	0x125
	.byte	0x32
	.4byte	0x234
	.uleb128 0x3
	.byte	0x91
	.sleb128 -80
	.uleb128 0x6
	.string	"idx"
	.2byte	0x125
	.byte	0x41
	.4byte	0xab
	.uleb128 0x3
	.byte	0x91
	.sleb128 -88
	.uleb128 0x1
	.4byte	.LASF30
	.2byte	0x125
	.byte	0x4d
	.4byte	0xab
	.uleb128 0x3
	.byte	0x91
	.sleb128 -96
	.uleb128 0x1
	.4byte	.LASF36
	.2byte	0x125
	.byte	0x63
	.4byte	0x7a
	.uleb128 0x3
	.byte	0x91
	.sleb128 -104
	.uleb128 0x1
	.4byte	.LASF41
	.2byte	0x125
	.byte	0x6f
	.4byte	0x62e
	.uleb128 0x3
	.byte	0x91
	.sleb128 -105
	.uleb128 0x1
	.4byte	.LASF35
	.2byte	0x125
	.byte	0x87
	.4byte	0x7a
	.uleb128 0x3
	.byte	0x91
	.sleb128 -120
	.uleb128 0x1
	.4byte	.LASF34
	.2byte	0x125
	.byte	0x9a
	.4byte	0x62
	.uleb128 0x3
	.byte	0x91
	.sleb128 -112
	.uleb128 0x1
	.4byte	.LASF32
	.2byte	0x125
	.byte	0xad
	.4byte	0x62
	.uleb128 0x2
	.byte	0x91
	.sleb128 0
	.uleb128 0x1
	.4byte	.LASF31
	.2byte	0x125
	.byte	0xc1
	.4byte	0x62
	.uleb128 0x2
	.byte	0x91
	.sleb128 8
	.uleb128 0x4
	.string	"buf"
	.2byte	0x127
	.byte	0x8
	.4byte	0x8cf
	.uleb128 0x2
	.byte	0x91
	.sleb128 -64
	.uleb128 0x4
	.string	"len"
	.2byte	0x128
	.byte	0xa
	.4byte	0xab
	.uleb128 0x2
	.byte	0x91
	.sleb128 -24
	.uleb128 0xd
	.8byte	.LBB3
	.8byte	.LBE3-.LBB3
	.uleb128 0x2
	.4byte	.LASF55
	.2byte	0x132
	.byte	0x12
	.4byte	0x101
	.uleb128 0x2
	.byte	0x91
	.sleb128 -25
	.byte	0
	.byte	0
	.uleb128 0x13
	.4byte	.LASF58
	.byte	0xef
	.byte	0xf
	.4byte	0xab
	.8byte	.LFB10
	.8byte	.LFE10-.LFB10
	.uleb128 0x1
	.byte	0x9c
	.4byte	0xbb9
	.uleb128 0x5
	.string	"out"
	.byte	0xef
	.byte	0x29
	.4byte	0xcf
	.uleb128 0x2
	.byte	0x91
	.sleb128 -24
	.uleb128 0x3
	.4byte	.LASF23
	.byte	0xef
	.byte	0x34
	.4byte	0x234
	.uleb128 0x2
	.byte	0x91
	.sleb128 -32
	.uleb128 0x5
	.string	"idx"
	.byte	0xef
	.byte	0x43
	.4byte	0xab
	.uleb128 0x2
	.byte	0x91
	.sleb128 -40
	.uleb128 0x3
	.4byte	.LASF30
	.byte	0xef
	.byte	0x4f
	.4byte	0xab
	.uleb128 0x2
	.byte	0x91
	.sleb128 -48
	.uleb128 0x5
	.string	"buf"
	.byte	0xef
	.byte	0x5d
	.4byte	0x234
	.uleb128 0x2
	.byte	0x91
	.sleb128 -56
	.uleb128 0x5
	.string	"len"
	.byte	0xef
	.byte	0x69
	.4byte	0xab
	.uleb128 0x2
	.byte	0x91
	.sleb128 -64
	.uleb128 0x3
	.4byte	.LASF41
	.byte	0xef
	.byte	0x73
	.4byte	0x62e
	.uleb128 0x3
	.byte	0x91
	.sleb128 -65
	.uleb128 0x3
	.4byte	.LASF35
	.byte	0xef
	.byte	0x8a
	.4byte	0x62
	.uleb128 0x3
	.byte	0x91
	.sleb128 -72
	.uleb128 0x3
	.4byte	.LASF34
	.byte	0xef
	.byte	0x9d
	.4byte	0x62
	.uleb128 0x2
	.byte	0x91
	.sleb128 0
	.uleb128 0x3
	.4byte	.LASF32
	.byte	0xef
	.byte	0xb0
	.4byte	0x62
	.uleb128 0x2
	.byte	0x91
	.sleb128 8
	.uleb128 0x3
	.4byte	.LASF31
	.byte	0xef
	.byte	0xc4
	.4byte	0x62
	.uleb128 0x2
	.byte	0x91
	.sleb128 16
	.byte	0
	.uleb128 0x13
	.4byte	.LASF59
	.byte	0xd3
	.byte	0xf
	.4byte	0xab
	.8byte	.LFB9
	.8byte	.LFE9-.LFB9
	.uleb128 0x1
	.byte	0x9c
	.4byte	0xc7c
	.uleb128 0x5
	.string	"out"
	.byte	0xd3
	.byte	0x25
	.4byte	0xcf
	.uleb128 0x2
	.byte	0x91
	.sleb128 -40
	.uleb128 0x3
	.4byte	.LASF23
	.byte	0xd3
	.byte	0x30
	.4byte	0x234
	.uleb128 0x2
	.byte	0x91
	.sleb128 -48
	.uleb128 0x5
	.string	"idx"
	.byte	0xd3
	.byte	0x3f
	.4byte	0xab
	.uleb128 0x2
	.byte	0x91
	.sleb128 -56
	.uleb128 0x3
	.4byte	.LASF30
	.byte	0xd3
	.byte	0x4b
	.4byte	0xab
	.uleb128 0x2
	.byte	0x91
	.sleb128 -64
	.uleb128 0x5
	.string	"buf"
	.byte	0xd3
	.byte	0x5f
	.4byte	0x1d2
	.uleb128 0x3
	.byte	0x91
	.sleb128 -72
	.uleb128 0x5
	.string	"len"
	.byte	0xd3
	.byte	0x6b
	.4byte	0xab
	.uleb128 0x3
	.byte	0x91
	.sleb128 -80
	.uleb128 0x3
	.4byte	.LASF32
	.byte	0xd3
	.byte	0x7d
	.4byte	0x62
	.uleb128 0x3
	.byte	0x91
	.sleb128 -84
	.uleb128 0x3
	.4byte	.LASF31
	.byte	0xd3
	.byte	0x91
	.4byte	0x62
	.uleb128 0x3
	.byte	0x91
	.sleb128 -88
	.uleb128 0x21
	.4byte	.LASF47
	.byte	0x1
	.byte	0xd5
	.byte	0x10
	.4byte	0xb7
	.uleb128 0x2
	.byte	0x91
	.sleb128 -32
	.uleb128 0xd
	.8byte	.LBB2
	.8byte	.LBE2-.LBB2
	.uleb128 0x14
	.string	"i"
	.byte	0xd9
	.byte	0x11
	.4byte	0xab
	.uleb128 0x2
	.byte	0x91
	.sleb128 -24
	.byte	0
	.byte	0
	.uleb128 0x13
	.4byte	.LASF60
	.byte	0xc8
	.byte	0x15
	.4byte	0x62
	.8byte	.LFB8
	.8byte	.LFE8-.LFB8
	.uleb128 0x1
	.byte	0x9c
	.4byte	0xcb8
	.uleb128 0x5
	.string	"str"
	.byte	0xc8
	.byte	0x28
	.4byte	0xcb8
	.uleb128 0x2
	.byte	0x91
	.sleb128 -40
	.uleb128 0x14
	.string	"i"
	.byte	0xca
	.byte	0x10
	.4byte	0x62
	.uleb128 0x2
	.byte	0x91
	.sleb128 -20
	.byte	0
	.uleb128 0xe
	.4byte	0x1d2
	.uleb128 0x18
	.4byte	.LASF61
	.byte	0xc1
	.byte	0x14
	.4byte	0x62e
	.8byte	.LFB7
	.8byte	.LFE7-.LFB7
	.uleb128 0x1
	.byte	0x9c
	.4byte	0xcec
	.uleb128 0x5
	.string	"ch"
	.byte	0xc1
	.byte	0x23
	.4byte	0xfa
	.uleb128 0x2
	.byte	0x91
	.sleb128 -17
	.byte	0
	.uleb128 0x18
	.4byte	.LASF62
	.byte	0xb7
	.byte	0x1c
	.4byte	0x62
	.8byte	.LFB6
	.8byte	.LFE6-.LFB6
	.uleb128 0x1
	.byte	0x9c
	.4byte	0xd36
	.uleb128 0x5
	.string	"str"
	.byte	0xb7
	.byte	0x33
	.4byte	0x1d2
	.uleb128 0x2
	.byte	0x91
	.sleb128 -40
	.uleb128 0x3
	.4byte	.LASF63
	.byte	0xb7
	.byte	0x3f
	.4byte	0xab
	.uleb128 0x2
	.byte	0x91
	.sleb128 -48
	.uleb128 0x14
	.string	"s"
	.byte	0xb9
	.byte	0xf
	.4byte	0x1d2
	.uleb128 0x2
	.byte	0x91
	.sleb128 -24
	.byte	0
	.uleb128 0x19
	.4byte	.LASF65
	.byte	0xab
	.8byte	.LFB5
	.8byte	.LFE5-.LFB5
	.uleb128 0x1
	.byte	0x9c
	.4byte	0xd8b
	.uleb128 0x3
	.4byte	.LASF64
	.byte	0xab
	.byte	0x22
	.4byte	0xfa
	.uleb128 0x2
	.byte	0x91
	.sleb128 -17
	.uleb128 0x3
	.4byte	.LASF23
	.byte	0xab
	.byte	0x33
	.4byte	0x106
	.uleb128 0x2
	.byte	0x91
	.sleb128 -32
	.uleb128 0x5
	.string	"idx"
	.byte	0xab
	.byte	0x42
	.4byte	0xab
	.uleb128 0x2
	.byte	0x91
	.sleb128 -40
	.uleb128 0x3
	.4byte	.LASF30
	.byte	0xab
	.byte	0x4e
	.4byte	0xab
	.uleb128 0x2
	.byte	0x91
	.sleb128 -48
	.byte	0
	.uleb128 0x19
	.4byte	.LASF66
	.byte	0xa1
	.8byte	.LFB4
	.8byte	.LFE4-.LFB4
	.uleb128 0x1
	.byte	0x9c
	.4byte	0xde0
	.uleb128 0x3
	.4byte	.LASF64
	.byte	0xa1
	.byte	0x23
	.4byte	0xfa
	.uleb128 0x2
	.byte	0x91
	.sleb128 -17
	.uleb128 0x3
	.4byte	.LASF23
	.byte	0xa1
	.byte	0x34
	.4byte	0x106
	.uleb128 0x2
	.byte	0x91
	.sleb128 -32
	.uleb128 0x5
	.string	"idx"
	.byte	0xa1
	.byte	0x43
	.4byte	0xab
	.uleb128 0x2
	.byte	0x91
	.sleb128 -40
	.uleb128 0x3
	.4byte	.LASF30
	.byte	0xa1
	.byte	0x4f
	.4byte	0xab
	.uleb128 0x2
	.byte	0x91
	.sleb128 -48
	.byte	0
	.uleb128 0x22
	.4byte	.LASF67
	.byte	0x1
	.byte	0x9b
	.byte	0x5
	.4byte	0x3c
	.8byte	.LFB3
	.8byte	.LFE3-.LFB3
	.uleb128 0x1
	.byte	0x9c
	.4byte	0xe0f
	.uleb128 0x5
	.string	"c"
	.byte	0x9b
	.byte	0x11
	.4byte	0x3c
	.uleb128 0x2
	.byte	0x91
	.sleb128 -20
	.byte	0
	.uleb128 0x1a
	.4byte	.LASF68
	.byte	0x96
	.8byte	.LFB2
	.8byte	.LFE2-.LFB2
	.uleb128 0x1
	.byte	0x9c
	.4byte	0xe38
	.uleb128 0x5
	.string	"c"
	.byte	0x96
	.byte	0x22
	.4byte	0xfa
	.uleb128 0x2
	.byte	0x91
	.sleb128 -17
	.byte	0
	.uleb128 0x1a
	.4byte	.LASF69
	.byte	0x8e
	.8byte	.LFB1
	.8byte	.LFE1-.LFB1
	.uleb128 0x1
	.byte	0x9c
	.4byte	0xe8d
	.uleb128 0x3
	.4byte	.LASF64
	.byte	0x8e
	.byte	0x23
	.4byte	0xfa
	.uleb128 0x2
	.byte	0x91
	.sleb128 -17
	.uleb128 0x3
	.4byte	.LASF23
	.byte	0x8e
	.byte	0x34
	.4byte	0x106
	.uleb128 0x2
	.byte	0x91
	.sleb128 -32
	.uleb128 0x5
	.string	"idx"
	.byte	0x8e
	.byte	0x43
	.4byte	0xab
	.uleb128 0x2
	.byte	0x91
	.sleb128 -40
	.uleb128 0x3
	.4byte	.LASF30
	.byte	0x8e
	.byte	0x4f
	.4byte	0xab
	.uleb128 0x2
	.byte	0x91
	.sleb128 -48
	.byte	0
	.uleb128 0x23
	.4byte	.LASF72
	.byte	0x1
	.byte	0x85
	.byte	0x14
	.8byte	.LFB0
	.8byte	.LFE0-.LFB0
	.uleb128 0x1
	.byte	0x9c
	.uleb128 0x3
	.4byte	.LASF64
	.byte	0x85
	.byte	0x25
	.4byte	0xfa
	.uleb128 0x2
	.byte	0x91
	.sleb128 -17
	.uleb128 0x3
	.4byte	.LASF23
	.byte	0x85
	.byte	0x36
	.4byte	0x106
	.uleb128 0x2
	.byte	0x91
	.sleb128 -32
	.uleb128 0x5
	.string	"idx"
	.byte	0x85
	.byte	0x45
	.4byte	0xab
	.uleb128 0x2
	.byte	0x91
	.sleb128 -40
	.uleb128 0x3
	.4byte	.LASF30
	.byte	0x85
	.byte	0x51
	.4byte	0xab
	.uleb128 0x2
	.byte	0x91
	.sleb128 -48
	.byte	0
	.byte	0
	.section	.debug_abbrev,"",@progbits
.Ldebug_abbrev0:
	.uleb128 0x1
	.uleb128 0x5
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 1
	.uleb128 0x3b
	.uleb128 0x5
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2
	.uleb128 0x18
	.byte	0
	.byte	0
	.uleb128 0x2
	.uleb128 0x34
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 1
	.uleb128 0x3b
	.uleb128 0x5
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2
	.uleb128 0x18
	.byte	0
	.byte	0
	.uleb128 0x3
	.uleb128 0x5
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 1
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2
	.uleb128 0x18
	.byte	0
	.byte	0
	.uleb128 0x4
	.uleb128 0x34
	.byte	0
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 1
	.uleb128 0x3b
	.uleb128 0x5
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2
	.uleb128 0x18
	.byte	0
	.byte	0
	.uleb128 0x5
	.uleb128 0x5
	.byte	0
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 1
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2
	.uleb128 0x18
	.byte	0
	.byte	0
	.uleb128 0x6
	.uleb128 0x5
	.byte	0
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 1
	.uleb128 0x3b
	.uleb128 0x5
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2
	.uleb128 0x18
	.byte	0
	.byte	0
	.uleb128 0x7
	.uleb128 0x24
	.byte	0
	.uleb128 0xb
	.uleb128 0xb
	.uleb128 0x3e
	.uleb128 0xb
	.uleb128 0x3
	.uleb128 0xe
	.byte	0
	.byte	0
	.uleb128 0x8
	.uleb128 0x26
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x9
	.uleb128 0xb
	.byte	0x1
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x7
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0xa
	.uleb128 0x16
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0xb
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 1
	.uleb128 0x3b
	.uleb128 0x5
	.uleb128 0x39
	.uleb128 0x21
	.sleb128 5
	.uleb128 0x27
	.uleb128 0x19
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x7
	.uleb128 0x40
	.uleb128 0x18
	.uleb128 0x7c
	.uleb128 0x19
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0xc
	.uleb128 0x5
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0xd
	.uleb128 0xb
	.byte	0x1
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x7
	.byte	0
	.byte	0
	.uleb128 0xe
	.uleb128 0xf
	.byte	0
	.uleb128 0xb
	.uleb128 0x21
	.sleb128 8
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0xf
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 1
	.uleb128 0x3b
	.uleb128 0x5
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x27
	.uleb128 0x19
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x7
	.uleb128 0x40
	.uleb128 0x18
	.uleb128 0x7c
	.uleb128 0x19
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x10
	.uleb128 0x18
	.byte	0
	.byte	0
	.byte	0
	.uleb128 0x11
	.uleb128 0x1
	.byte	0x1
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x12
	.uleb128 0x21
	.byte	0
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2f
	.uleb128 0xb
	.byte	0
	.byte	0
	.uleb128 0x13
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 1
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x27
	.uleb128 0x19
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x7
	.uleb128 0x40
	.uleb128 0x18
	.uleb128 0x7c
	.uleb128 0x19
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x14
	.uleb128 0x34
	.byte	0
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 1
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2
	.uleb128 0x18
	.byte	0
	.byte	0
	.uleb128 0x15
	.uleb128 0x15
	.byte	0x1
	.uleb128 0x27
	.uleb128 0x19
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x16
	.uleb128 0xd
	.byte	0
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 1
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x38
	.uleb128 0xb
	.byte	0
	.byte	0
	.uleb128 0x17
	.uleb128 0xd
	.byte	0
	.uleb128 0x3
	.uleb128 0x8
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 1
	.uleb128 0x3b
	.uleb128 0x5
	.uleb128 0x39
	.uleb128 0x21
	.sleb128 14
	.uleb128 0x49
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x18
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 1
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x27
	.uleb128 0x19
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x7
	.uleb128 0x40
	.uleb128 0x18
	.uleb128 0x7a
	.uleb128 0x19
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x19
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 1
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0x21
	.sleb128 20
	.uleb128 0x27
	.uleb128 0x19
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x7
	.uleb128 0x40
	.uleb128 0x18
	.uleb128 0x7c
	.uleb128 0x19
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x1a
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0x21
	.sleb128 1
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0x21
	.sleb128 20
	.uleb128 0x27
	.uleb128 0x19
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x7
	.uleb128 0x40
	.uleb128 0x18
	.uleb128 0x7a
	.uleb128 0x19
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x1b
	.uleb128 0x11
	.byte	0x1
	.uleb128 0x25
	.uleb128 0xe
	.uleb128 0x13
	.uleb128 0xb
	.uleb128 0x3
	.uleb128 0x1f
	.uleb128 0x1b
	.uleb128 0x1f
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x7
	.uleb128 0x10
	.uleb128 0x17
	.byte	0
	.byte	0
	.uleb128 0x1c
	.uleb128 0x24
	.byte	0
	.uleb128 0xb
	.uleb128 0xb
	.uleb128 0x3e
	.uleb128 0xb
	.uleb128 0x3
	.uleb128 0x8
	.byte	0
	.byte	0
	.uleb128 0x1d
	.uleb128 0xf
	.byte	0
	.uleb128 0xb
	.uleb128 0xb
	.uleb128 0x3
	.uleb128 0xe
	.byte	0
	.byte	0
	.uleb128 0x1e
	.uleb128 0xf
	.byte	0
	.uleb128 0xb
	.uleb128 0xb
	.byte	0
	.byte	0
	.uleb128 0x1f
	.uleb128 0x13
	.byte	0x1
	.uleb128 0xb
	.uleb128 0xb
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x20
	.uleb128 0x17
	.byte	0x1
	.uleb128 0xb
	.uleb128 0xb
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0x5
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x21
	.uleb128 0x34
	.byte	0
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x2
	.uleb128 0x18
	.byte	0
	.byte	0
	.uleb128 0x22
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x3f
	.uleb128 0x19
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x27
	.uleb128 0x19
	.uleb128 0x49
	.uleb128 0x13
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x7
	.uleb128 0x40
	.uleb128 0x18
	.uleb128 0x7c
	.uleb128 0x19
	.uleb128 0x1
	.uleb128 0x13
	.byte	0
	.byte	0
	.uleb128 0x23
	.uleb128 0x2e
	.byte	0x1
	.uleb128 0x3
	.uleb128 0xe
	.uleb128 0x3a
	.uleb128 0xb
	.uleb128 0x3b
	.uleb128 0xb
	.uleb128 0x39
	.uleb128 0xb
	.uleb128 0x27
	.uleb128 0x19
	.uleb128 0x11
	.uleb128 0x1
	.uleb128 0x12
	.uleb128 0x7
	.uleb128 0x40
	.uleb128 0x18
	.uleb128 0x7a
	.uleb128 0x19
	.byte	0
	.byte	0
	.byte	0
	.section	.debug_aranges,"",@progbits
	.4byte	0x2c
	.2byte	0x2
	.4byte	.Ldebug_info0
	.byte	0x8
	.byte	0
	.2byte	0
	.2byte	0
	.8byte	.Ltext0
	.8byte	.Letext0-.Ltext0
	.8byte	0
	.8byte	0
	.section	.debug_line,"",@progbits
.Ldebug_line0:
	.section	.debug_str,"MS",@progbits,1
.LASF67:
	.string	"putchar"
.LASF51:
	.string	"pow10"
.LASF43:
	.string	"exp2"
.LASF20:
	.string	"out_fct_wrap"
.LASF44:
	.string	"expval"
.LASF72:
	.string	"_out_buffer"
.LASF9:
	.string	"uint64_t"
.LASF25:
	.string	"vprintf"
.LASF3:
	.string	"short int"
.LASF13:
	.string	"size_t"
.LASF45:
	.string	"minwidth"
.LASF40:
	.string	"_etoa"
.LASF66:
	.string	"_out_char"
.LASF63:
	.string	"maxsize"
.LASF52:
	.string	"whole"
.LASF12:
	.string	"va_list"
.LASF53:
	.string	"frac"
.LASF36:
	.string	"value"
.LASF65:
	.string	"_out_fct"
.LASF10:
	.string	"uintptr_t"
.LASF47:
	.string	"start_idx"
.LASF32:
	.string	"width"
.LASF21:
	.string	"fctprintf"
.LASF41:
	.string	"negative"
.LASF14:
	.string	"long long int"
.LASF4:
	.string	"long int"
.LASF58:
	.string	"_ntoa_format"
.LASF29:
	.string	"printf"
.LASF49:
	.string	"_ftoa"
.LASF39:
	.string	"_vsnprintf"
.LASF69:
	.string	"_out_null"
.LASF70:
	.string	"GNU C17 13.2.0 -mcmodel=medany -mabi=lp64d -misa-spec=20191213 -march=rv64imafdc_zicsr -g"
.LASF16:
	.string	"out_fct_type"
.LASF26:
	.string	"snprintf"
.LASF15:
	.string	"long double"
.LASF5:
	.string	"unsigned char"
.LASF57:
	.string	"_ntoa_long"
.LASF27:
	.string	"sprintf"
.LASF2:
	.string	"signed char"
.LASF31:
	.string	"flags"
.LASF56:
	.string	"long long unsigned int"
.LASF7:
	.string	"unsigned int"
.LASF28:
	.string	"puts"
.LASF30:
	.string	"maxlen"
.LASF60:
	.string	"_atoi"
.LASF6:
	.string	"short unsigned int"
.LASF62:
	.string	"_strnlen_s"
.LASF22:
	.string	"vsnprintf"
.LASF17:
	.string	"char"
.LASF38:
	.string	"_Bool"
.LASF61:
	.string	"_is_digit"
.LASF23:
	.string	"buffer"
.LASF42:
	.string	"conv"
.LASF8:
	.string	"long unsigned int"
.LASF71:
	.string	"__builtin_va_list"
.LASF48:
	.string	"double"
.LASF64:
	.string	"character"
.LASF59:
	.string	"_out_rev"
.LASF24:
	.string	"count"
.LASF68:
	.string	"_putchar"
.LASF18:
	.string	"out_fct_wrap_type"
.LASF34:
	.string	"prec"
.LASF46:
	.string	"fwidth"
.LASF11:
	.string	"__gnuc_va_list"
.LASF55:
	.string	"digit"
.LASF54:
	.string	"_ntoa_long_long"
.LASF37:
	.string	"is_ll"
.LASF35:
	.string	"base"
.LASF19:
	.string	"format"
.LASF33:
	.string	"precision"
.LASF50:
	.string	"diff"
	.section	.debug_line_str,"MS",@progbits,1
.LASF1:
	.string	"/home/petrot/tmp/ex_compil_n_qemu/libasm"
.LASF0:
	.string	"printf.c"
	.ident	"GCC: (13.2.0-11ubuntu1+12) 13.2.0"
