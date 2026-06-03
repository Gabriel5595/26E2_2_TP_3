.global sinAproximado

.section .data
seis:        .double 6.0
cento_vinte: .double 120.0

.section .text

sinAproximado:
    stp x29, x30, [sp, -16]!
    mov x29, sp

    ldr x1, =seis
    ldr d1, [x1]

    ldr x2, =cento_vinte
    ldr d2, [x2]

    fmul d3, d0, d0
    fmul d3, d3, d0

    fmul d4, d3, d0
    fmul d4, d4, d0

    fdiv d5, d3, d1
    fdiv d6, d4, d2

    fsub d7, d0, d5
    fadd d0, d7, d6

    ldp x29, x30, [sp], 16
    ret
