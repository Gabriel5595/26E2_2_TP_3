.global _start

.section .text

_start:
    mov x0, #100
    mov x1, #4
    mov x2, #0
    bl safeDiv

    mov x8, #93
    svc #0

safeDiv:
    stp x29, x30, [sp, -16]!
    mov x29, sp

    cbz x1, divisao_por_zero

    cmp x2, #1
    beq usar_sdiv

usar_udiv:
    udiv x0, x0, x1
    mov w1, #0
    ldp x29, x30, [sp], 16
    ret

usar_sdiv:
    sdiv x0, x0, x1
    mov w1, #0
    ldp x29, x30, [sp], 16
    ret

divisao_por_zero:
    mov x0, #0
    mov w1, #1
    ldp x29, x30, [sp], 16
    ret
