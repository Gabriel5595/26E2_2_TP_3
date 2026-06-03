.global _start

.section .data
vetor_a: .word 1, 2, 3, 4
vetor_b: .word 10, 20, 30, 40

.section .text

_start:
    ldr x0, =vetor_a
    ldr x1, =vetor_b
    mov x2, #4
    bl dotProduct

    mov x8, #93
    svc #0

dotProduct:
    stp x29, x30, [sp, -16]!
    mov x29, sp
    sub sp, sp, #16
    str x19, [x29, #-8]
    str x20, [x29, #-16]

    mov x19, x0
    mov x20, x1

    mov x0, #0
    mov x3, #0

loop_dot:
    cmp x3, x2
    bge fim_dot

    ldr w4, [x19]
    ldr w5, [x20]

    madd x0, x4, x5, x0

    add x19, x19, #4
    add x20, x20, #4
    add x3, x3, #1
    b loop_dot

fim_dot:
    ldr x19, [x29, #-8]
    ldr x20, [x29, #-16]
    add sp, sp, #16
    ldp x29, x30, [sp], 16
    ret
