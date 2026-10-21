	.file	"exit.c"
	.option nopic
	.attribute arch, "rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0"
	.attribute unaligned_access, 0
	.attribute stack_align, 16
	.text
	.align	1
	.globl	exit
	.type	exit, @function
exit:
	addi	sp,sp,-32
	sd	s0,24(sp)
	addi	s0,sp,32
	mv	a5,a0
	sw	a5,-20(s0)
	lw	a5,-20(s0)
	slliw	a5,a5,16
	sext.w	a4,a5
	li	a5,12288
	addi	a5,a5,819
	or	a5,a4,a5
	sext.w	a4,a5
	li	a5,1048576
	sext.w	a4,a4
	sw	a4,0(a5)
.L2:
	j	.L2
	.size	exit, .-exit
	.ident	"GCC: (13.2.0-11ubuntu1+12) 13.2.0"
