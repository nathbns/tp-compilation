	.file	"string.c"
	.option nopic
	.attribute arch, "rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0"
	.attribute unaligned_access, 0
	.attribute stack_align, 16
	.text
	.align	1
	.globl	memccpy
	.type	memccpy, @function
memccpy:
	addi	sp,sp,-80
	sd	s0,72(sp)
	addi	s0,sp,80
	sd	a0,-56(s0)
	sd	a1,-64(s0)
	mv	a5,a2
	sd	a3,-80(s0)
	sw	a5,-68(s0)
	ld	a5,-56(s0)
	sd	a5,-24(s0)
	ld	a5,-64(s0)
	sd	a5,-32(s0)
	j	.L2
.L4:
	ld	a5,-32(s0)
	addi	a4,a5,1
	sd	a4,-32(s0)
	lbu	a5,0(a5)
	sb	a5,-33(s0)
	ld	a5,-24(s0)
	addi	a4,a5,1
	sd	a4,-24(s0)
	lbu	a4,-33(s0)
	sb	a4,0(a5)
	lw	a5,-68(s0)
	andi	a4,a5,0xff
	lbu	a5,-33(s0)
	andi	a5,a5,0xff
	bne	a5,a4,.L2
	ld	a5,-24(s0)
	j	.L3
.L2:
	ld	a5,-80(s0)
	addi	a4,a5,-1
	sd	a4,-80(s0)
	bne	a5,zero,.L4
	li	a5,0
.L3:
	mv	a0,a5
	ld	s0,72(sp)
	addi	sp,sp,80
	jr	ra
	.size	memccpy, .-memccpy
	.align	1
	.globl	memchr
	.type	memchr, @function
memchr:
	addi	sp,sp,-64
	sd	s0,56(sp)
	addi	s0,sp,64
	sd	a0,-40(s0)
	mv	a5,a1
	sd	a2,-56(s0)
	sw	a5,-44(s0)
	ld	a5,-40(s0)
	sd	a5,-24(s0)
	j	.L6
.L9:
	ld	a5,-24(s0)
	lbu	a4,0(a5)
	lw	a5,-44(s0)
	andi	a5,a5,0xff
	bne	a4,a5,.L7
	ld	a5,-24(s0)
	j	.L8
.L7:
	ld	a5,-24(s0)
	addi	a5,a5,1
	sd	a5,-24(s0)
.L6:
	ld	a5,-56(s0)
	addi	a4,a5,-1
	sd	a4,-56(s0)
	bne	a5,zero,.L9
	li	a5,0
.L8:
	mv	a0,a5
	ld	s0,56(sp)
	addi	sp,sp,64
	jr	ra
	.size	memchr, .-memchr
	.align	1
	.globl	memrchr
	.type	memrchr, @function
memrchr:
	addi	sp,sp,-64
	sd	s0,56(sp)
	addi	s0,sp,64
	sd	a0,-40(s0)
	mv	a5,a1
	sd	a2,-56(s0)
	sw	a5,-44(s0)
	ld	a5,-56(s0)
	addi	a5,a5,-1
	ld	a4,-40(s0)
	add	a5,a4,a5
	sd	a5,-24(s0)
	j	.L11
.L14:
	ld	a5,-24(s0)
	lbu	a4,0(a5)
	lw	a5,-44(s0)
	andi	a5,a5,0xff
	bne	a4,a5,.L12
	ld	a5,-24(s0)
	j	.L13
.L12:
	ld	a5,-24(s0)
	addi	a5,a5,-1
	sd	a5,-24(s0)
.L11:
	ld	a5,-56(s0)
	addi	a4,a5,-1
	sd	a4,-56(s0)
	bne	a5,zero,.L14
	li	a5,0
.L13:
	mv	a0,a5
	ld	s0,56(sp)
	addi	sp,sp,64
	jr	ra
	.size	memrchr, .-memrchr
	.align	1
	.globl	memcmp
	.type	memcmp, @function
memcmp:
	addi	sp,sp,-80
	sd	s0,72(sp)
	addi	s0,sp,80
	sd	a0,-56(s0)
	sd	a1,-64(s0)
	sd	a2,-72(s0)
	ld	a5,-56(s0)
	sd	a5,-24(s0)
	ld	a5,-64(s0)
	sd	a5,-32(s0)
	sw	zero,-36(s0)
	j	.L16
.L18:
	ld	a5,-24(s0)
	addi	a4,a5,1
	sd	a4,-24(s0)
	lbu	a5,0(a5)
	sext.w	a4,a5
	ld	a5,-32(s0)
	addi	a3,a5,1
	sd	a3,-32(s0)
	lbu	a5,0(a5)
	sext.w	a5,a5
	subw	a5,a4,a5
	sw	a5,-36(s0)
	lw	a5,-36(s0)
	sext.w	a5,a5
	bne	a5,zero,.L20
.L16:
	ld	a5,-72(s0)
	addi	a4,a5,-1
	sd	a4,-72(s0)
	bne	a5,zero,.L18
	j	.L17
.L20:
	nop
.L17:
	lw	a5,-36(s0)
	mv	a0,a5
	ld	s0,72(sp)
	addi	sp,sp,80
	jr	ra
	.size	memcmp, .-memcmp
	.align	1
	.globl	memcpy
	.type	memcpy, @function
memcpy:
	addi	sp,sp,-64
	sd	s0,56(sp)
	addi	s0,sp,64
	sd	a0,-40(s0)
	sd	a1,-48(s0)
	sd	a2,-56(s0)
	ld	a5,-48(s0)
	sd	a5,-24(s0)
	ld	a5,-40(s0)
	sd	a5,-32(s0)
	j	.L22
.L23:
	ld	a4,-24(s0)
	addi	a5,a4,1
	sd	a5,-24(s0)
	ld	a5,-32(s0)
	addi	a3,a5,1
	sd	a3,-32(s0)
	lbu	a4,0(a4)
	sb	a4,0(a5)
.L22:
	ld	a5,-56(s0)
	addi	a4,a5,-1
	sd	a4,-56(s0)
	bne	a5,zero,.L23
	ld	a5,-40(s0)
	mv	a0,a5
	ld	s0,56(sp)
	addi	sp,sp,64
	jr	ra
	.size	memcpy, .-memcpy
	.align	1
	.globl	memmove
	.type	memmove, @function
memmove:
	addi	sp,sp,-64
	sd	s0,56(sp)
	addi	s0,sp,64
	sd	a0,-40(s0)
	sd	a1,-48(s0)
	sd	a2,-56(s0)
	ld	a5,-48(s0)
	sd	a5,-24(s0)
	ld	a5,-40(s0)
	sd	a5,-32(s0)
	ld	a4,-32(s0)
	ld	a5,-24(s0)
	bgeu	a4,a5,.L26
	j	.L27
.L28:
	ld	a4,-24(s0)
	addi	a5,a4,1
	sd	a5,-24(s0)
	ld	a5,-32(s0)
	addi	a3,a5,1
	sd	a3,-32(s0)
	lbu	a4,0(a4)
	sb	a4,0(a5)
.L27:
	ld	a5,-56(s0)
	addi	a4,a5,-1
	sd	a4,-56(s0)
	bne	a5,zero,.L28
	j	.L29
.L26:
	ld	a4,-24(s0)
	ld	a5,-56(s0)
	add	a5,a4,a5
	sd	a5,-24(s0)
	ld	a4,-32(s0)
	ld	a5,-56(s0)
	add	a5,a4,a5
	sd	a5,-32(s0)
	j	.L30
.L31:
	ld	a5,-24(s0)
	addi	a5,a5,-1
	sd	a5,-24(s0)
	ld	a5,-32(s0)
	addi	a5,a5,-1
	sd	a5,-32(s0)
	ld	a5,-24(s0)
	lbu	a4,0(a5)
	ld	a5,-32(s0)
	sb	a4,0(a5)
.L30:
	ld	a5,-56(s0)
	addi	a4,a5,-1
	sd	a4,-56(s0)
	bne	a5,zero,.L31
.L29:
	ld	a5,-40(s0)
	mv	a0,a5
	ld	s0,56(sp)
	addi	sp,sp,64
	jr	ra
	.size	memmove, .-memmove
	.align	1
	.globl	memset
	.type	memset, @function
memset:
	addi	sp,sp,-64
	sd	s0,56(sp)
	addi	s0,sp,64
	sd	a0,-40(s0)
	mv	a5,a1
	sd	a2,-56(s0)
	sw	a5,-44(s0)
	ld	a5,-40(s0)
	sd	a5,-24(s0)
	j	.L34
.L35:
	ld	a5,-24(s0)
	addi	a4,a5,1
	sd	a4,-24(s0)
	lw	a4,-44(s0)
	andi	a4,a4,0xff
	sb	a4,0(a5)
.L34:
	ld	a5,-56(s0)
	addi	a4,a5,-1
	sd	a4,-56(s0)
	bne	a5,zero,.L35
	ld	a5,-40(s0)
	mv	a0,a5
	ld	s0,56(sp)
	addi	sp,sp,64
	jr	ra
	.size	memset, .-memset
	.align	1
	.globl	__strxspn
	.type	__strxspn, @function
__strxspn:
	addi	sp,sp,-320
	sd	ra,312(sp)
	sd	s0,304(sp)
	addi	s0,sp,320
	sd	a0,-296(s0)
	sd	a1,-304(s0)
	mv	a5,a2
	sw	a5,-308(s0)
	sd	zero,-24(s0)
	addi	a5,s0,-280
	li	a2,256
	li	a1,0
	mv	a0,a5
	call	memset
	j	.L38
.L39:
	ld	a5,-304(s0)
	addi	a4,a5,1
	sd	a4,-304(s0)
	lbu	a5,0(a5)
	sext.w	a5,a5
	addi	a5,a5,-16
	add	a5,a5,s0
	li	a4,1
	sb	a4,-264(a5)
.L38:
	ld	a5,-304(s0)
	lbu	a5,0(a5)
	bne	a5,zero,.L39
	lw	a5,-308(s0)
	andi	a5,a5,0xff
	sb	a5,-280(s0)
	j	.L40
.L41:
	ld	a5,-24(s0)
	addi	a5,a5,1
	sd	a5,-24(s0)
.L40:
	ld	a5,-296(s0)
	addi	a4,a5,1
	sd	a4,-296(s0)
	lbu	a5,0(a5)
	sext.w	a5,a5
	addi	a5,a5,-16
	add	a5,a5,s0
	lbu	a5,-264(a5)
	sext.w	a4,a5
	lw	a5,-308(s0)
	sext.w	a5,a5
	bne	a5,a4,.L41
	ld	a5,-24(s0)
	mv	a0,a5
	ld	ra,312(sp)
	ld	s0,304(sp)
	addi	sp,sp,320
	jr	ra
	.size	__strxspn, .-__strxspn
	.align	1
	.globl	memmem
	.type	memmem, @function
memmem:
	addi	sp,sp,-96
	sd	ra,88(sp)
	sd	s0,80(sp)
	addi	s0,sp,96
	sd	a0,-72(s0)
	sd	a1,-80(s0)
	sd	a2,-88(s0)
	sd	a3,-96(s0)
	ld	a5,-72(s0)
	sd	a5,-24(s0)
	ld	a5,-88(s0)
	sd	a5,-56(s0)
	ld	a4,-96(s0)
	ld	a5,-80(s0)
	bgtu	a4,a5,.L44
	ld	a5,-96(s0)
	beq	a5,zero,.L44
	ld	a5,-80(s0)
	bne	a5,zero,.L45
.L44:
	li	a5,0
	j	.L46
.L45:
	ld	a4,-96(s0)
	li	a5,1
	beq	a4,a5,.L47
	ld	a5,-56(s0)
	lbu	a4,0(a5)
	ld	a5,-56(s0)
	addi	a5,a5,1
	lbu	a5,0(a5)
	bne	a4,a5,.L48
	li	a5,2
	sd	a5,-40(s0)
	li	a5,1
	sd	a5,-48(s0)
	j	.L49
.L48:
	li	a5,1
	sd	a5,-40(s0)
	li	a5,2
	sd	a5,-48(s0)
.L49:
	sd	zero,-32(s0)
	j	.L50
.L53:
	ld	a5,-56(s0)
	addi	a5,a5,1
	lbu	a3,0(a5)
	ld	a5,-32(s0)
	addi	a5,a5,1
	ld	a4,-24(s0)
	add	a5,a4,a5
	lbu	a5,0(a5)
	mv	a4,a3
	beq	a4,a5,.L51
	ld	a4,-32(s0)
	ld	a5,-40(s0)
	add	a5,a4,a5
	sd	a5,-32(s0)
	j	.L50
.L51:
	ld	a5,-56(s0)
	addi	a3,a5,2
	ld	a5,-32(s0)
	addi	a5,a5,2
	ld	a4,-24(s0)
	add	a4,a4,a5
	ld	a5,-96(s0)
	addi	a5,a5,-2
	mv	a2,a5
	mv	a1,a4
	mv	a0,a3
	call	memcmp
	mv	a5,a0
	bne	a5,zero,.L52
	ld	a5,-56(s0)
	lbu	a3,0(a5)
	ld	a4,-24(s0)
	ld	a5,-32(s0)
	add	a5,a4,a5
	lbu	a5,0(a5)
	mv	a4,a3
	bne	a4,a5,.L52
	ld	a4,-24(s0)
	ld	a5,-32(s0)
	add	a5,a4,a5
	j	.L46
.L52:
	ld	a4,-32(s0)
	ld	a5,-48(s0)
	add	a5,a4,a5
	sd	a5,-32(s0)
.L50:
	ld	a4,-80(s0)
	ld	a5,-96(s0)
	sub	a5,a4,a5
	ld	a4,-32(s0)
	bleu	a4,a5,.L53
	j	.L54
.L47:
	ld	a5,-24(s0)
	lbu	a4,0(a5)
	ld	a5,-56(s0)
	lbu	a5,0(a5)
	bne	a4,a5,.L55
	ld	a5,-24(s0)
	j	.L46
.L55:
	ld	a5,-24(s0)
	addi	a5,a5,1
	sd	a5,-24(s0)
	ld	a5,-80(s0)
	addi	a5,a5,-1
	sd	a5,-80(s0)
	ld	a5,-80(s0)
	bne	a5,zero,.L47
.L54:
	li	a5,0
.L46:
	mv	a0,a5
	ld	ra,88(sp)
	ld	s0,80(sp)
	addi	sp,sp,96
	jr	ra
	.size	memmem, .-memmem
	.align	1
	.globl	memswap
	.type	memswap, @function
memswap:
	addi	sp,sp,-80
	sd	s0,72(sp)
	addi	s0,sp,80
	sd	a0,-56(s0)
	sd	a1,-64(s0)
	sd	a2,-72(s0)
	ld	a5,-56(s0)
	sd	a5,-24(s0)
	ld	a5,-64(s0)
	sd	a5,-32(s0)
	j	.L57
.L58:
	ld	a5,-24(s0)
	lbu	a5,0(a5)
	sb	a5,-33(s0)
	ld	a5,-32(s0)
	lbu	a4,0(a5)
	ld	a5,-24(s0)
	sb	a4,0(a5)
	ld	a5,-32(s0)
	lbu	a4,-33(s0)
	sb	a4,0(a5)
	ld	a5,-24(s0)
	addi	a5,a5,1
	sd	a5,-24(s0)
	ld	a5,-32(s0)
	addi	a5,a5,1
	sd	a5,-32(s0)
.L57:
	ld	a5,-72(s0)
	addi	a4,a5,-1
	sd	a4,-72(s0)
	bne	a5,zero,.L58
	nop
	nop
	ld	s0,72(sp)
	addi	sp,sp,80
	jr	ra
	.size	memswap, .-memswap
	.align	1
	.globl	strcat
	.type	strcat, @function
strcat:
	addi	sp,sp,-32
	sd	ra,24(sp)
	sd	s0,16(sp)
	addi	s0,sp,32
	sd	a0,-24(s0)
	sd	a1,-32(s0)
	ld	a0,-24(s0)
	call	strlen
	mv	a5,a0
	mv	a4,a5
	ld	a5,-24(s0)
	add	a5,a5,a4
	ld	a1,-32(s0)
	mv	a0,a5
	call	strcpy
	ld	a5,-24(s0)
	mv	a0,a5
	ld	ra,24(sp)
	ld	s0,16(sp)
	addi	sp,sp,32
	jr	ra
	.size	strcat, .-strcat
	.align	1
	.globl	strchr
	.type	strchr, @function
strchr:
	addi	sp,sp,-32
	sd	s0,24(sp)
	addi	s0,sp,32
	sd	a0,-24(s0)
	mv	a5,a1
	sw	a5,-28(s0)
	j	.L62
.L65:
	ld	a5,-24(s0)
	lbu	a5,0(a5)
	bne	a5,zero,.L63
	li	a5,0
	j	.L64
.L63:
	ld	a5,-24(s0)
	addi	a5,a5,1
	sd	a5,-24(s0)
.L62:
	ld	a5,-24(s0)
	lbu	a4,0(a5)
	lw	a5,-28(s0)
	andi	a5,a5,0xff
	bne	a4,a5,.L65
	ld	a5,-24(s0)
.L64:
	mv	a0,a5
	ld	s0,24(sp)
	addi	sp,sp,32
	jr	ra
	.size	strchr, .-strchr
	.align	1
	.globl	strrchr
	.type	strrchr, @function
strrchr:
	addi	sp,sp,-48
	sd	s0,40(sp)
	addi	s0,sp,48
	sd	a0,-40(s0)
	mv	a5,a1
	sw	a5,-44(s0)
	sd	zero,-24(s0)
	j	.L67
.L69:
	ld	a5,-40(s0)
	lbu	a4,0(a5)
	lw	a5,-44(s0)
	andi	a5,a5,0xff
	bne	a4,a5,.L68
	ld	a5,-40(s0)
	sd	a5,-24(s0)
.L68:
	ld	a5,-40(s0)
	addi	a5,a5,1
	sd	a5,-40(s0)
.L67:
	ld	a5,-40(s0)
	lbu	a5,0(a5)
	bne	a5,zero,.L69
	ld	a5,-24(s0)
	mv	a0,a5
	ld	s0,40(sp)
	addi	sp,sp,48
	jr	ra
	.size	strrchr, .-strrchr
	.align	1
	.globl	strcmp
	.type	strcmp, @function
strcmp:
	addi	sp,sp,-64
	sd	s0,56(sp)
	addi	s0,sp,64
	sd	a0,-56(s0)
	sd	a1,-64(s0)
	ld	a5,-56(s0)
	sd	a5,-24(s0)
	ld	a5,-64(s0)
	sd	a5,-32(s0)
	sw	zero,-36(s0)
.L73:
	ld	a5,-24(s0)
	addi	a4,a5,1
	sd	a4,-24(s0)
	lbu	a5,0(a5)
	sb	a5,-37(s0)
	lbu	a5,-37(s0)
	sext.w	a4,a5
	ld	a5,-32(s0)
	addi	a3,a5,1
	sd	a3,-32(s0)
	lbu	a5,0(a5)
	sext.w	a5,a5
	subw	a5,a4,a5
	sw	a5,-36(s0)
	lw	a5,-36(s0)
	sext.w	a5,a5
	bne	a5,zero,.L72
	lbu	a5,-37(s0)
	andi	a5,a5,0xff
	beq	a5,zero,.L72
	j	.L73
.L72:
	lw	a5,-36(s0)
	mv	a0,a5
	ld	s0,56(sp)
	addi	sp,sp,64
	jr	ra
	.size	strcmp, .-strcmp
	.align	1
	.globl	strcpy
	.type	strcpy, @function
strcpy:
	addi	sp,sp,-64
	sd	s0,56(sp)
	addi	s0,sp,64
	sd	a0,-56(s0)
	sd	a1,-64(s0)
	ld	a5,-56(s0)
	sd	a5,-24(s0)
	ld	a5,-64(s0)
	sd	a5,-32(s0)
.L76:
	ld	a5,-32(s0)
	addi	a4,a5,1
	sd	a4,-32(s0)
	lbu	a5,0(a5)
	sb	a5,-33(s0)
	ld	a5,-24(s0)
	addi	a4,a5,1
	sd	a4,-24(s0)
	lbu	a4,-33(s0)
	sb	a4,0(a5)
	lbu	a5,-33(s0)
	andi	a5,a5,0xff
	bne	a5,zero,.L76
	ld	a5,-56(s0)
	mv	a0,a5
	ld	s0,56(sp)
	addi	sp,sp,64
	jr	ra
	.size	strcpy, .-strcpy
	.align	1
	.globl	strcspn
	.type	strcspn, @function
strcspn:
	addi	sp,sp,-32
	sd	ra,24(sp)
	sd	s0,16(sp)
	addi	s0,sp,32
	sd	a0,-24(s0)
	sd	a1,-32(s0)
	li	a2,1
	ld	a1,-32(s0)
	ld	a0,-24(s0)
	call	__strxspn
	mv	a5,a0
	mv	a0,a5
	ld	ra,24(sp)
	ld	s0,16(sp)
	addi	sp,sp,32
	jr	ra
	.size	strcspn, .-strcspn
	.align	1
	.globl	strlen
	.type	strlen, @function
strlen:
	addi	sp,sp,-48
	sd	s0,40(sp)
	addi	s0,sp,48
	sd	a0,-40(s0)
	ld	a5,-40(s0)
	sd	a5,-24(s0)
	j	.L81
.L82:
	ld	a5,-24(s0)
	addi	a5,a5,1
	sd	a5,-24(s0)
.L81:
	ld	a5,-24(s0)
	lbu	a5,0(a5)
	bne	a5,zero,.L82
	ld	a4,-24(s0)
	ld	a5,-40(s0)
	sub	a5,a4,a5
	mv	a0,a5
	ld	s0,40(sp)
	addi	sp,sp,48
	jr	ra
	.size	strlen, .-strlen
	.align	1
	.globl	strnlen
	.type	strnlen, @function
strnlen:
	addi	sp,sp,-48
	sd	s0,40(sp)
	addi	s0,sp,48
	sd	a0,-40(s0)
	sd	a1,-48(s0)
	ld	a5,-40(s0)
	sd	a5,-24(s0)
	j	.L85
.L87:
	ld	a5,-24(s0)
	addi	a5,a5,1
	sd	a5,-24(s0)
	ld	a5,-48(s0)
	addi	a5,a5,-1
	sd	a5,-48(s0)
.L85:
	ld	a5,-48(s0)
	beq	a5,zero,.L86
	ld	a5,-24(s0)
	lbu	a5,0(a5)
	bne	a5,zero,.L87
.L86:
	ld	a4,-24(s0)
	ld	a5,-40(s0)
	sub	a5,a4,a5
	mv	a0,a5
	ld	s0,40(sp)
	addi	sp,sp,48
	jr	ra
	.size	strnlen, .-strnlen
	.align	1
	.globl	strncat
	.type	strncat, @function
strncat:
	addi	sp,sp,-80
	sd	ra,72(sp)
	sd	s0,64(sp)
	addi	s0,sp,80
	sd	a0,-56(s0)
	sd	a1,-64(s0)
	sd	a2,-72(s0)
	ld	a0,-56(s0)
	call	strlen
	mv	a5,a0
	mv	a4,a5
	ld	a5,-56(s0)
	add	a5,a5,a4
	sd	a5,-24(s0)
	ld	a5,-64(s0)
	sd	a5,-32(s0)
	j	.L90
.L92:
	ld	a5,-32(s0)
	addi	a4,a5,1
	sd	a4,-32(s0)
	lbu	a5,0(a5)
	sb	a5,-33(s0)
	ld	a5,-24(s0)
	addi	a4,a5,1
	sd	a4,-24(s0)
	lbu	a4,-33(s0)
	sb	a4,0(a5)
	lbu	a5,-33(s0)
	andi	a5,a5,0xff
	bne	a5,zero,.L90
	ld	a5,-56(s0)
	j	.L91
.L90:
	ld	a5,-72(s0)
	addi	a4,a5,-1
	sd	a4,-72(s0)
	bne	a5,zero,.L92
	ld	a5,-24(s0)
	sb	zero,0(a5)
	ld	a5,-56(s0)
.L91:
	mv	a0,a5
	ld	ra,72(sp)
	ld	s0,64(sp)
	addi	sp,sp,80
	jr	ra
	.size	strncat, .-strncat
	.align	1
	.globl	strlcat
	.type	strlcat, @function
strlcat:
	addi	sp,sp,-80
	sd	ra,72(sp)
	sd	s0,64(sp)
	addi	s0,sp,80
	sd	a0,-56(s0)
	sd	a1,-64(s0)
	sd	a2,-72(s0)
	sd	zero,-24(s0)
	ld	a5,-56(s0)
	sd	a5,-32(s0)
	ld	a5,-64(s0)
	sd	a5,-40(s0)
	j	.L94
.L96:
	ld	a5,-32(s0)
	addi	a5,a5,1
	sd	a5,-32(s0)
	ld	a5,-24(s0)
	addi	a5,a5,1
	sd	a5,-24(s0)
.L94:
	ld	a4,-24(s0)
	ld	a5,-72(s0)
	bgeu	a4,a5,.L95
	ld	a5,-32(s0)
	lbu	a5,0(a5)
	bne	a5,zero,.L96
.L95:
	ld	a4,-24(s0)
	ld	a5,-72(s0)
	bne	a4,a5,.L99
	ld	a0,-64(s0)
	call	strlen
	mv	a4,a0
	ld	a5,-24(s0)
	add	a5,a4,a5
	j	.L98
.L101:
	ld	a5,-24(s0)
	addi	a5,a5,1
	ld	a4,-72(s0)
	bleu	a4,a5,.L100
	ld	a5,-32(s0)
	addi	a4,a5,1
	sd	a4,-32(s0)
	lbu	a4,-41(s0)
	sb	a4,0(a5)
.L100:
	ld	a5,-24(s0)
	addi	a5,a5,1
	sd	a5,-24(s0)
.L99:
	ld	a5,-40(s0)
	addi	a4,a5,1
	sd	a4,-40(s0)
	lbu	a5,0(a5)
	sb	a5,-41(s0)
	lbu	a5,-41(s0)
	andi	a5,a5,0xff
	bne	a5,zero,.L101
	ld	a5,-32(s0)
	sb	zero,0(a5)
	ld	a5,-24(s0)
.L98:
	mv	a0,a5
	ld	ra,72(sp)
	ld	s0,64(sp)
	addi	sp,sp,80
	jr	ra
	.size	strlcat, .-strlcat
	.align	1
	.globl	strncmp
	.type	strncmp, @function
strncmp:
	addi	sp,sp,-80
	sd	s0,72(sp)
	addi	s0,sp,80
	sd	a0,-56(s0)
	sd	a1,-64(s0)
	sd	a2,-72(s0)
	ld	a5,-56(s0)
	sd	a5,-24(s0)
	ld	a5,-64(s0)
	sd	a5,-32(s0)
	sw	zero,-36(s0)
	j	.L103
.L105:
	ld	a5,-24(s0)
	addi	a4,a5,1
	sd	a4,-24(s0)
	lbu	a5,0(a5)
	sb	a5,-37(s0)
	lbu	a5,-37(s0)
	sext.w	a4,a5
	ld	a5,-32(s0)
	addi	a3,a5,1
	sd	a3,-32(s0)
	lbu	a5,0(a5)
	sext.w	a5,a5
	subw	a5,a4,a5
	sw	a5,-36(s0)
	lw	a5,-36(s0)
	sext.w	a5,a5
	bne	a5,zero,.L104
	lbu	a5,-37(s0)
	andi	a5,a5,0xff
	beq	a5,zero,.L104
.L103:
	ld	a5,-72(s0)
	addi	a4,a5,-1
	sd	a4,-72(s0)
	bne	a5,zero,.L105
.L104:
	lw	a5,-36(s0)
	mv	a0,a5
	ld	s0,72(sp)
	addi	sp,sp,80
	jr	ra
	.size	strncmp, .-strncmp
	.align	1
	.globl	strncpy
	.type	strncpy, @function
strncpy:
	addi	sp,sp,-80
	sd	ra,72(sp)
	sd	s0,64(sp)
	addi	s0,sp,80
	sd	a0,-56(s0)
	sd	a1,-64(s0)
	sd	a2,-72(s0)
	ld	a5,-56(s0)
	sd	a5,-24(s0)
	ld	a5,-64(s0)
	sd	a5,-32(s0)
	j	.L108
.L110:
	ld	a5,-72(s0)
	addi	a5,a5,-1
	sd	a5,-72(s0)
	ld	a5,-32(s0)
	addi	a4,a5,1
	sd	a4,-32(s0)
	lbu	a5,0(a5)
	sb	a5,-33(s0)
	ld	a5,-24(s0)
	addi	a4,a5,1
	sd	a4,-24(s0)
	lbu	a4,-33(s0)
	sb	a4,0(a5)
	lbu	a5,-33(s0)
	andi	a5,a5,0xff
	beq	a5,zero,.L112
.L108:
	ld	a5,-72(s0)
	bne	a5,zero,.L110
	j	.L109
.L112:
	nop
.L109:
	ld	a2,-72(s0)
	li	a1,0
	ld	a0,-24(s0)
	call	memset
	ld	a5,-56(s0)
	mv	a0,a5
	ld	ra,72(sp)
	ld	s0,64(sp)
	addi	sp,sp,80
	jr	ra
	.size	strncpy, .-strncpy
	.align	1
	.globl	strpbrk
	.type	strpbrk, @function
strpbrk:
	addi	sp,sp,-48
	sd	ra,40(sp)
	sd	s0,32(sp)
	addi	s0,sp,48
	sd	a0,-40(s0)
	sd	a1,-48(s0)
	li	a2,1
	ld	a1,-48(s0)
	ld	a0,-40(s0)
	call	__strxspn
	mv	a4,a0
	ld	a5,-40(s0)
	add	a5,a5,a4
	sd	a5,-24(s0)
	ld	a5,-24(s0)
	lbu	a5,0(a5)
	beq	a5,zero,.L114
	ld	a5,-24(s0)
	j	.L116
.L114:
	li	a5,0
.L116:
	mv	a0,a5
	ld	ra,40(sp)
	ld	s0,32(sp)
	addi	sp,sp,48
	jr	ra
	.size	strpbrk, .-strpbrk
	.align	1
	.globl	strsep
	.type	strsep, @function
strsep:
	addi	sp,sp,-48
	sd	ra,40(sp)
	sd	s0,32(sp)
	addi	s0,sp,48
	sd	a0,-40(s0)
	sd	a1,-48(s0)
	ld	a5,-40(s0)
	ld	a5,0(a5)
	sd	a5,-32(s0)
	ld	a5,-32(s0)
	bne	a5,zero,.L118
	li	a5,0
	j	.L119
.L118:
	ld	a1,-48(s0)
	ld	a0,-32(s0)
	call	strpbrk
	sd	a0,-24(s0)
	ld	a5,-24(s0)
	beq	a5,zero,.L120
	ld	a5,-24(s0)
	addi	a4,a5,1
	sd	a4,-24(s0)
	sb	zero,0(a5)
.L120:
	ld	a5,-40(s0)
	ld	a4,-24(s0)
	sd	a4,0(a5)
	ld	a5,-32(s0)
.L119:
	mv	a0,a5
	ld	ra,40(sp)
	ld	s0,32(sp)
	addi	sp,sp,48
	jr	ra
	.size	strsep, .-strsep
	.align	1
	.globl	strspn
	.type	strspn, @function
strspn:
	addi	sp,sp,-32
	sd	ra,24(sp)
	sd	s0,16(sp)
	addi	s0,sp,32
	sd	a0,-24(s0)
	sd	a1,-32(s0)
	li	a2,0
	ld	a1,-32(s0)
	ld	a0,-24(s0)
	call	__strxspn
	mv	a5,a0
	mv	a0,a5
	ld	ra,24(sp)
	ld	s0,16(sp)
	addi	sp,sp,32
	jr	ra
	.size	strspn, .-strspn
	.align	1
	.globl	strstr
	.type	strstr, @function
strstr:
	addi	sp,sp,-48
	sd	ra,40(sp)
	sd	s0,32(sp)
	sd	s1,24(sp)
	addi	s0,sp,48
	sd	a0,-40(s0)
	sd	a1,-48(s0)
	ld	a0,-40(s0)
	call	strlen
	mv	s1,a0
	ld	a0,-48(s0)
	call	strlen
	mv	a5,a0
	mv	a3,a5
	ld	a2,-48(s0)
	mv	a1,s1
	ld	a0,-40(s0)
	call	memmem
	mv	a5,a0
	mv	a0,a5
	ld	ra,40(sp)
	ld	s0,32(sp)
	ld	s1,24(sp)
	addi	sp,sp,48
	jr	ra
	.size	strstr, .-strstr
	.align	1
	.globl	strtok
	.type	strtok, @function
strtok:
	addi	sp,sp,-32
	sd	ra,24(sp)
	sd	s0,16(sp)
	addi	s0,sp,32
	sd	a0,-24(s0)
	sd	a1,-32(s0)
	ld	a5,-24(s0)
	beq	a5,zero,.L126
	lla	a5,holder.0
	ld	a4,-24(s0)
	sd	a4,0(a5)
.L126:
	ld	a1,-32(s0)
	lla	a0,holder.0
	call	strsep
	mv	a5,a0
	mv	a0,a5
	ld	ra,24(sp)
	ld	s0,16(sp)
	addi	sp,sp,32
	jr	ra
	.size	strtok, .-strtok
	.align	1
	.globl	strdup
	.type	strdup, @function
strdup:
	addi	sp,sp,-48
	sd	ra,40(sp)
	sd	s0,32(sp)
	addi	s0,sp,48
	sd	a0,-40(s0)
	ld	a0,-40(s0)
	call	strlen
	mv	a5,a0
	sext.w	a5,a5
	addiw	a5,a5,1
	sext.w	a5,a5
	sw	a5,-20(s0)
	lw	a5,-20(s0)
	mv	a0,a5
	call	malloc
	mv	a5,a0
	sd	a5,-32(s0)
	ld	a5,-32(s0)
	beq	a5,zero,.L129
	lw	a5,-20(s0)
	mv	a2,a5
	ld	a1,-40(s0)
	ld	a0,-32(s0)
	call	memcpy
.L129:
	ld	a5,-32(s0)
	mv	a0,a5
	ld	ra,40(sp)
	ld	s0,32(sp)
	addi	sp,sp,48
	jr	ra
	.size	strdup, .-strdup
	.local	holder.0
	.comm	holder.0,8,8
	.ident	"GCC: (13.2.0-11ubuntu1+12) 13.2.0"
