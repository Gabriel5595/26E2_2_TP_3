.global _start

.section .data
valor_grande: .quad 0x4000000000000000

.section .text

_start:
    mov x0, #5
    mov x1, #3
    mov x2, #10
    mov x3, #0
    bl maddOuMsub

    mov x0, #5
    mov x1, #3
    mov x2, #10
    mov x3, #1
    bl maddOuMsub

    ldr x0, =valor_grande
    ldr x0, [x0]
    mov x1, #4
    mov x2, #0
    mov x3, #0
    bl maddOuMsub

    mov x8, #93
    svc #0

maddOuMsub:
    stp x29, x30, [sp, -16]!
    mov x29, sp

    cmp x3, #1
    beq usar_msub

usar_madd:
    madd x0, x0, x1, x2
    ldp x29, x30, [sp], 16
    ret

usar_msub:
    msub x0, x0, x1, x2
    ldp x29, x30, [sp], 16
    ret
