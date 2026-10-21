    .equ STACK_SIZE,   4096
    .section .text.init,"ax",@progbits
# Point d'entrée du programme
_start:
    li t0, 1 << 13    # Activation de la FPU
    csrw mstatus, t0

    la sp, stacks + STACK_SIZE
    jal main

# Extinction des feux !
# Peut-être appelé directement si nécessaire
    .globl power_off
power_off:
    li a0,0x100000
    li a1,0x5555
    sw a1,0(a0)
    j power_off

# Réservation d'une pile pour les apples
# de fonction
    .bss
    .align 8
    .global stacks
stacks:
    .skip STACK_SIZE
