	.file	"tinyalloc.c"
	.option nopic
	.attribute arch, "rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0"
	.attribute unaligned_access, 0
	.attribute stack_align, 16
	.text
	.local	heap
	.comm	heap,8,8
	.local	heap_limit
	.comm	heap_limit,8,8
	.local	heap_split_thresh
	.comm	heap_split_thresh,8,8
	.local	heap_alignment
	.comm	heap_alignment,8,8
	.local	heap_max_blocks
	.comm	heap_max_blocks,8,8
	.align	1
	.type	insert_block, @function
insert_block:
	addi	sp,sp,-48
	sd	s0,40(sp)
	addi	s0,sp,48
	sd	a0,-40(s0)
	lla	a5,heap
	ld	a5,0(a5)
	ld	a5,0(a5)
	sd	a5,-24(s0)
	sd	zero,-32(s0)
	j	.L2
.L5:
	ld	a5,-40(s0)
	ld	a5,0(a5)
	mv	a4,a5
	ld	a5,-24(s0)
	ld	a5,0(a5)
	bleu	a4,a5,.L8
	ld	a5,-24(s0)
	sd	a5,-32(s0)
	ld	a5,-24(s0)
	ld	a5,8(a5)
	sd	a5,-24(s0)
.L2:
	ld	a5,-24(s0)
	bne	a5,zero,.L5
	j	.L4
.L8:
	nop
.L4:
	ld	a5,-32(s0)
	beq	a5,zero,.L6
	ld	a5,-32(s0)
	ld	a4,-40(s0)
	sd	a4,8(a5)
	j	.L7
.L6:
	lla	a5,heap
	ld	a5,0(a5)
	ld	a4,-40(s0)
	sd	a4,0(a5)
.L7:
	ld	a5,-40(s0)
	ld	a4,-24(s0)
	sd	a4,8(a5)
	nop
	ld	s0,40(sp)
	addi	sp,sp,48
	jr	ra
	.size	insert_block, .-insert_block
	.align	1
	.type	release_blocks, @function
release_blocks:
	addi	sp,sp,-48
	sd	s0,40(sp)
	addi	s0,sp,48
	sd	a0,-40(s0)
	sd	a1,-48(s0)
	j	.L10
.L11:
	ld	a5,-40(s0)
	ld	a5,8(a5)
	sd	a5,-24(s0)
	lla	a5,heap
	ld	a5,0(a5)
	ld	a4,16(a5)
	ld	a5,-40(s0)
	sd	a4,8(a5)
	lla	a5,heap
	ld	a5,0(a5)
	ld	a4,-40(s0)
	sd	a4,16(a5)
	ld	a5,-40(s0)
	sd	zero,0(a5)
	ld	a5,-40(s0)
	sd	zero,16(a5)
	ld	a5,-24(s0)
	sd	a5,-40(s0)
.L10:
	ld	a4,-40(s0)
	ld	a5,-48(s0)
	bne	a4,a5,.L11
	nop
	nop
	ld	s0,40(sp)
	addi	sp,sp,48
	jr	ra
	.size	release_blocks, .-release_blocks
	.align	1
	.type	compact, @function
compact:
	addi	sp,sp,-64
	sd	ra,56(sp)
	sd	s0,48(sp)
	addi	s0,sp,64
	lla	a5,heap
	ld	a5,0(a5)
	ld	a5,0(a5)
	sd	a5,-24(s0)
	j	.L13
.L18:
	ld	a5,-24(s0)
	sd	a5,-32(s0)
	ld	a5,-24(s0)
	ld	a5,8(a5)
	sd	a5,-40(s0)
	j	.L14
.L16:
	ld	a5,-40(s0)
	sd	a5,-32(s0)
	ld	a5,-40(s0)
	ld	a5,8(a5)
	sd	a5,-40(s0)
.L14:
	ld	a5,-40(s0)
	beq	a5,zero,.L15
	ld	a5,-32(s0)
	ld	a5,0(a5)
	mv	a4,a5
	ld	a5,-32(s0)
	ld	a5,16(a5)
	add	a5,a4,a5
	ld	a4,-40(s0)
	ld	a4,0(a4)
	beq	a5,a4,.L16
.L15:
	ld	a4,-32(s0)
	ld	a5,-24(s0)
	beq	a4,a5,.L17
	ld	a5,-32(s0)
	ld	a5,0(a5)
	mv	a4,a5
	ld	a5,-24(s0)
	ld	a5,0(a5)
	sub	a4,a4,a5
	ld	a5,-32(s0)
	ld	a5,16(a5)
	add	a5,a4,a5
	sd	a5,-48(s0)
	ld	a5,-24(s0)
	ld	a4,-48(s0)
	sd	a4,16(a5)
	ld	a5,-32(s0)
	ld	a5,8(a5)
	sd	a5,-56(s0)
	ld	a5,-24(s0)
	ld	a4,8(a5)
	ld	a5,-32(s0)
	ld	a5,8(a5)
	mv	a1,a5
	mv	a0,a4
	call	release_blocks
	ld	a5,-24(s0)
	ld	a4,-56(s0)
	sd	a4,8(a5)
.L17:
	ld	a5,-24(s0)
	ld	a5,8(a5)
	sd	a5,-24(s0)
.L13:
	ld	a5,-24(s0)
	bne	a5,zero,.L18
	nop
	nop
	ld	ra,56(sp)
	ld	s0,48(sp)
	addi	sp,sp,64
	jr	ra
	.size	compact, .-compact
	.align	1
	.globl	ta_init
	.type	ta_init, @function
ta_init:
	addi	sp,sp,-80
	sd	s0,72(sp)
	addi	s0,sp,80
	sd	a0,-40(s0)
	sd	a1,-48(s0)
	sd	a2,-56(s0)
	sd	a3,-64(s0)
	sd	a4,-72(s0)
	lla	a5,heap
	ld	a4,-40(s0)
	sd	a4,0(a5)
	lla	a5,heap_limit
	ld	a4,-48(s0)
	sd	a4,0(a5)
	lla	a5,heap_split_thresh
	ld	a4,-64(s0)
	sd	a4,0(a5)
	lla	a5,heap_alignment
	ld	a4,-72(s0)
	sd	a4,0(a5)
	lla	a5,heap_max_blocks
	ld	a4,-56(s0)
	sd	a4,0(a5)
	lla	a5,heap
	ld	a5,0(a5)
	sd	zero,0(a5)
	lla	a5,heap
	ld	a5,0(a5)
	sd	zero,8(a5)
	lla	a5,heap
	ld	a4,0(a5)
	lla	a5,heap
	ld	a5,0(a5)
	addi	a4,a4,32
	sd	a4,16(a5)
	lla	a5,heap
	ld	a5,0(a5)
	ld	a3,16(a5)
	ld	a4,-56(s0)
	mv	a5,a4
	slli	a5,a5,1
	add	a5,a5,a4
	slli	a5,a5,3
	add	a4,a3,a5
	lla	a5,heap
	ld	a5,0(a5)
	sd	a4,24(a5)
	lla	a5,heap
	ld	a5,0(a5)
	ld	a5,16(a5)
	sd	a5,-24(s0)
	lla	a5,heap_max_blocks
	ld	a5,0(a5)
	addi	a5,a5,-1
	sd	a5,-32(s0)
	j	.L20
.L21:
	ld	a5,-24(s0)
	addi	a4,a5,24
	ld	a5,-24(s0)
	sd	a4,8(a5)
	ld	a5,-24(s0)
	addi	a5,a5,24
	sd	a5,-24(s0)
.L20:
	ld	a5,-32(s0)
	addi	a4,a5,-1
	sd	a4,-32(s0)
	bne	a5,zero,.L21
	ld	a5,-24(s0)
	sd	zero,8(a5)
	li	a5,1
	mv	a0,a5
	ld	s0,72(sp)
	addi	sp,sp,80
	jr	ra
	.size	ta_init, .-ta_init
	.align	1
	.globl	ta_free
	.type	ta_free, @function
ta_free:
	addi	sp,sp,-48
	sd	ra,40(sp)
	sd	s0,32(sp)
	addi	s0,sp,48
	sd	a0,-40(s0)
	lla	a5,heap
	ld	a5,0(a5)
	ld	a5,8(a5)
	sd	a5,-24(s0)
	sd	zero,-32(s0)
	j	.L24
.L29:
	ld	a5,-24(s0)
	ld	a5,0(a5)
	ld	a4,-40(s0)
	bne	a4,a5,.L25
	ld	a5,-32(s0)
	beq	a5,zero,.L26
	ld	a5,-24(s0)
	ld	a4,8(a5)
	ld	a5,-32(s0)
	sd	a4,8(a5)
	j	.L27
.L26:
	lla	a5,heap
	ld	a5,0(a5)
	ld	a4,-24(s0)
	ld	a4,8(a4)
	sd	a4,8(a5)
.L27:
	ld	a0,-24(s0)
	call	insert_block
	call	compact
	li	a5,1
	j	.L28
.L25:
	ld	a5,-24(s0)
	sd	a5,-32(s0)
	ld	a5,-24(s0)
	ld	a5,8(a5)
	sd	a5,-24(s0)
.L24:
	ld	a5,-24(s0)
	bne	a5,zero,.L29
	li	a5,0
.L28:
	mv	a0,a5
	ld	ra,40(sp)
	ld	s0,32(sp)
	addi	sp,sp,48
	jr	ra
	.size	ta_free, .-ta_free
	.align	1
	.type	alloc_block, @function
alloc_block:
	addi	sp,sp,-96
	sd	ra,88(sp)
	sd	s0,80(sp)
	addi	s0,sp,96
	sd	a0,-88(s0)
	lla	a5,heap
	ld	a5,0(a5)
	ld	a5,0(a5)
	sd	a5,-24(s0)
	sd	zero,-32(s0)
	lla	a5,heap
	ld	a5,0(a5)
	ld	a5,24(a5)
	sd	a5,-40(s0)
	lla	a5,heap_alignment
	ld	a4,0(a5)
	ld	a5,-88(s0)
	add	a5,a4,a5
	addi	a4,a5,-1
	lla	a5,heap_alignment
	ld	a5,0(a5)
	neg	a5,a5
	and	a5,a4,a5
	sd	a5,-88(s0)
	j	.L31
.L41:
	ld	a5,-24(s0)
	ld	a5,0(a5)
	mv	a4,a5
	ld	a5,-24(s0)
	ld	a5,16(a5)
	add	a5,a4,a5
	ld	a4,-40(s0)
	bgtu	a4,a5,.L32
	ld	a5,-24(s0)
	ld	a5,0(a5)
	mv	a4,a5
	ld	a5,-88(s0)
	add	a5,a4,a5
	lla	a4,heap_limit
	ld	a4,0(a4)
	bgtu	a5,a4,.L32
	li	a5,1
	j	.L33
.L32:
	li	a5,0
.L33:
	sw	a5,-52(s0)
	lw	a5,-52(s0)
	sext.w	a5,a5
	bne	a5,zero,.L34
	ld	a5,-24(s0)
	ld	a5,16(a5)
	ld	a4,-88(s0)
	bgtu	a4,a5,.L35
.L34:
	ld	a5,-32(s0)
	beq	a5,zero,.L36
	ld	a5,-24(s0)
	ld	a4,8(a5)
	ld	a5,-32(s0)
	sd	a4,8(a5)
	j	.L37
.L36:
	lla	a5,heap
	ld	a5,0(a5)
	ld	a4,-24(s0)
	ld	a4,8(a4)
	sd	a4,0(a5)
.L37:
	lla	a5,heap
	ld	a5,0(a5)
	ld	a4,8(a5)
	ld	a5,-24(s0)
	sd	a4,8(a5)
	lla	a5,heap
	ld	a5,0(a5)
	ld	a4,-24(s0)
	sd	a4,8(a5)
	lw	a5,-52(s0)
	sext.w	a5,a5
	beq	a5,zero,.L38
	ld	a5,-24(s0)
	ld	a4,-88(s0)
	sd	a4,16(a5)
	ld	a5,-24(s0)
	ld	a5,0(a5)
	mv	a3,a5
	lla	a5,heap
	ld	a5,0(a5)
	ld	a4,-88(s0)
	add	a4,a3,a4
	sd	a4,24(a5)
	j	.L39
.L38:
	lla	a5,heap
	ld	a5,0(a5)
	ld	a5,16(a5)
	beq	a5,zero,.L39
	ld	a5,-24(s0)
	ld	a4,16(a5)
	ld	a5,-88(s0)
	sub	a5,a4,a5
	sd	a5,-64(s0)
	lla	a5,heap_split_thresh
	ld	a5,0(a5)
	ld	a4,-64(s0)
	bltu	a4,a5,.L39
	ld	a5,-24(s0)
	ld	a4,-88(s0)
	sd	a4,16(a5)
	lla	a5,heap
	ld	a5,0(a5)
	ld	a5,16(a5)
	sd	a5,-72(s0)
	lla	a5,heap
	ld	a5,0(a5)
	ld	a4,-72(s0)
	ld	a4,8(a4)
	sd	a4,16(a5)
	ld	a5,-24(s0)
	ld	a5,0(a5)
	mv	a4,a5
	ld	a5,-88(s0)
	add	a5,a4,a5
	mv	a4,a5
	ld	a5,-72(s0)
	sd	a4,0(a5)
	ld	a5,-72(s0)
	ld	a4,-64(s0)
	sd	a4,16(a5)
	ld	a0,-72(s0)
	call	insert_block
	call	compact
.L39:
	ld	a5,-24(s0)
	j	.L40
.L35:
	ld	a5,-24(s0)
	sd	a5,-32(s0)
	ld	a5,-24(s0)
	ld	a5,8(a5)
	sd	a5,-24(s0)
.L31:
	ld	a5,-24(s0)
	bne	a5,zero,.L41
	ld	a4,-40(s0)
	ld	a5,-88(s0)
	add	a5,a4,a5
	sd	a5,-48(s0)
	lla	a5,heap
	ld	a5,0(a5)
	ld	a5,16(a5)
	beq	a5,zero,.L42
	lla	a5,heap_limit
	ld	a5,0(a5)
	mv	a4,a5
	ld	a5,-48(s0)
	bgtu	a5,a4,.L42
	lla	a5,heap
	ld	a5,0(a5)
	ld	a5,16(a5)
	sd	a5,-24(s0)
	lla	a5,heap
	ld	a5,0(a5)
	ld	a4,-24(s0)
	ld	a4,8(a4)
	sd	a4,16(a5)
	ld	a4,-40(s0)
	ld	a5,-24(s0)
	sd	a4,0(a5)
	lla	a5,heap
	ld	a5,0(a5)
	ld	a4,8(a5)
	ld	a5,-24(s0)
	sd	a4,8(a5)
	ld	a5,-24(s0)
	ld	a4,-88(s0)
	sd	a4,16(a5)
	lla	a5,heap
	ld	a5,0(a5)
	ld	a4,-24(s0)
	sd	a4,8(a5)
	lla	a5,heap
	ld	a5,0(a5)
	ld	a4,-48(s0)
	sd	a4,24(a5)
	ld	a5,-24(s0)
	j	.L40
.L42:
	li	a5,0
.L40:
	mv	a0,a5
	ld	ra,88(sp)
	ld	s0,80(sp)
	addi	sp,sp,96
	jr	ra
	.size	alloc_block, .-alloc_block
	.align	1
	.globl	ta_alloc
	.type	ta_alloc, @function
ta_alloc:
	addi	sp,sp,-48
	sd	ra,40(sp)
	sd	s0,32(sp)
	addi	s0,sp,48
	sd	a0,-40(s0)
	ld	a0,-40(s0)
	call	alloc_block
	sd	a0,-24(s0)
	ld	a5,-24(s0)
	beq	a5,zero,.L44
	ld	a5,-24(s0)
	ld	a5,0(a5)
	j	.L45
.L44:
	li	a5,0
.L45:
	mv	a0,a5
	ld	ra,40(sp)
	ld	s0,32(sp)
	addi	sp,sp,48
	jr	ra
	.size	ta_alloc, .-ta_alloc
	.align	1
	.type	memclear, @function
memclear:
	addi	sp,sp,-64
	sd	s0,56(sp)
	addi	s0,sp,64
	sd	a0,-56(s0)
	sd	a1,-64(s0)
	ld	a5,-56(s0)
	sd	a5,-24(s0)
	ld	a5,-64(s0)
	srli	a5,a5,3
	sd	a5,-32(s0)
	j	.L47
.L48:
	ld	a5,-24(s0)
	addi	a4,a5,8
	sd	a4,-24(s0)
	sd	zero,0(a5)
.L47:
	ld	a5,-32(s0)
	addi	a4,a5,-1
	sd	a4,-32(s0)
	bne	a5,zero,.L48
	ld	a5,-64(s0)
	andi	a5,a5,7
	sd	a5,-64(s0)
	ld	a5,-24(s0)
	sd	a5,-40(s0)
	j	.L49
.L50:
	ld	a5,-40(s0)
	addi	a4,a5,1
	sd	a4,-40(s0)
	sb	zero,0(a5)
.L49:
	ld	a5,-64(s0)
	addi	a4,a5,-1
	sd	a4,-64(s0)
	bne	a5,zero,.L50
	nop
	nop
	ld	s0,56(sp)
	addi	sp,sp,64
	jr	ra
	.size	memclear, .-memclear
	.align	1
	.globl	ta_calloc
	.type	ta_calloc, @function
ta_calloc:
	addi	sp,sp,-48
	sd	ra,40(sp)
	sd	s0,32(sp)
	addi	s0,sp,48
	sd	a0,-40(s0)
	sd	a1,-48(s0)
	ld	a4,-40(s0)
	ld	a5,-48(s0)
	mul	a5,a4,a5
	sd	a5,-40(s0)
	ld	a0,-40(s0)
	call	alloc_block
	sd	a0,-24(s0)
	ld	a5,-24(s0)
	beq	a5,zero,.L52
	ld	a5,-24(s0)
	ld	a5,0(a5)
	ld	a1,-40(s0)
	mv	a0,a5
	call	memclear
	ld	a5,-24(s0)
	ld	a5,0(a5)
	j	.L53
.L52:
	li	a5,0
.L53:
	mv	a0,a5
	ld	ra,40(sp)
	ld	s0,32(sp)
	addi	sp,sp,48
	jr	ra
	.size	ta_calloc, .-ta_calloc
	.align	1
	.type	count_blocks, @function
count_blocks:
	addi	sp,sp,-48
	sd	s0,40(sp)
	addi	s0,sp,48
	sd	a0,-40(s0)
	sd	zero,-24(s0)
	j	.L55
.L56:
	ld	a5,-24(s0)
	addi	a5,a5,1
	sd	a5,-24(s0)
	ld	a5,-40(s0)
	ld	a5,8(a5)
	sd	a5,-40(s0)
.L55:
	ld	a5,-40(s0)
	bne	a5,zero,.L56
	ld	a5,-24(s0)
	mv	a0,a5
	ld	s0,40(sp)
	addi	sp,sp,48
	jr	ra
	.size	count_blocks, .-count_blocks
	.align	1
	.globl	ta_num_free
	.type	ta_num_free, @function
ta_num_free:
	addi	sp,sp,-16
	sd	ra,8(sp)
	sd	s0,0(sp)
	addi	s0,sp,16
	lla	a5,heap
	ld	a5,0(a5)
	ld	a5,0(a5)
	mv	a0,a5
	call	count_blocks
	mv	a5,a0
	mv	a0,a5
	ld	ra,8(sp)
	ld	s0,0(sp)
	addi	sp,sp,16
	jr	ra
	.size	ta_num_free, .-ta_num_free
	.align	1
	.globl	ta_num_used
	.type	ta_num_used, @function
ta_num_used:
	addi	sp,sp,-16
	sd	ra,8(sp)
	sd	s0,0(sp)
	addi	s0,sp,16
	lla	a5,heap
	ld	a5,0(a5)
	ld	a5,8(a5)
	mv	a0,a5
	call	count_blocks
	mv	a5,a0
	mv	a0,a5
	ld	ra,8(sp)
	ld	s0,0(sp)
	addi	sp,sp,16
	jr	ra
	.size	ta_num_used, .-ta_num_used
	.align	1
	.globl	ta_num_fresh
	.type	ta_num_fresh, @function
ta_num_fresh:
	addi	sp,sp,-16
	sd	ra,8(sp)
	sd	s0,0(sp)
	addi	s0,sp,16
	lla	a5,heap
	ld	a5,0(a5)
	ld	a5,16(a5)
	mv	a0,a5
	call	count_blocks
	mv	a5,a0
	mv	a0,a5
	ld	ra,8(sp)
	ld	s0,0(sp)
	addi	sp,sp,16
	jr	ra
	.size	ta_num_fresh, .-ta_num_fresh
	.align	1
	.globl	ta_check
	.type	ta_check, @function
ta_check:
	addi	sp,sp,-32
	sd	ra,24(sp)
	sd	s0,16(sp)
	sd	s1,8(sp)
	addi	s0,sp,32
	call	ta_num_free
	mv	s1,a0
	call	ta_num_used
	mv	a5,a0
	add	s1,s1,a5
	call	ta_num_fresh
	mv	a5,a0
	add	a4,s1,a5
	lla	a5,heap_max_blocks
	ld	a5,0(a5)
	sub	a5,a4,a5
	seqz	a5,a5
	andi	a5,a5,0xff
	mv	a0,a5
	ld	ra,24(sp)
	ld	s0,16(sp)
	ld	s1,8(sp)
	addi	sp,sp,32
	jr	ra
	.size	ta_check, .-ta_check
	.align	1
	.globl	free
	.type	free, @function
free:
	addi	sp,sp,-32
	sd	ra,24(sp)
	sd	s0,16(sp)
	addi	s0,sp,32
	sd	a0,-24(s0)
	ld	a0,-24(s0)
	call	ta_free
	nop
	ld	ra,24(sp)
	ld	s0,16(sp)
	addi	sp,sp,32
	jr	ra
	.size	free, .-free
	.align	1
	.globl	malloc
	.type	malloc, @function
malloc:
	addi	sp,sp,-32
	sd	ra,24(sp)
	sd	s0,16(sp)
	addi	s0,sp,32
	sd	a0,-24(s0)
	lla	a5,heap
	ld	a5,0(a5)
	bne	a5,zero,.L68
	li	a4,8
	li	a3,16
	li	a2,256
	lla	a1,_heap_end
	lla	a0,_heap_start
	call	ta_init
.L68:
	ld	a0,-24(s0)
	call	ta_alloc
	mv	a5,a0
	mv	a0,a5
	ld	ra,24(sp)
	ld	s0,16(sp)
	addi	sp,sp,32
	jr	ra
	.size	malloc, .-malloc
	.align	1
	.globl	calloc
	.type	calloc, @function
calloc:
	addi	sp,sp,-32
	sd	ra,24(sp)
	sd	s0,16(sp)
	addi	s0,sp,32
	sd	a0,-24(s0)
	sd	a1,-32(s0)
	lla	a5,heap
	ld	a5,0(a5)
	bne	a5,zero,.L71
	li	a4,8
	li	a3,16
	li	a2,256
	lla	a1,_heap_end
	lla	a0,_heap_start
	call	ta_init
.L71:
	ld	a1,-32(s0)
	ld	a0,-24(s0)
	call	ta_calloc
	mv	a5,a0
	mv	a0,a5
	ld	ra,24(sp)
	ld	s0,16(sp)
	addi	sp,sp,32
	jr	ra
	.size	calloc, .-calloc
	.ident	"GCC: (13.2.0-11ubuntu1+12) 13.2.0"
