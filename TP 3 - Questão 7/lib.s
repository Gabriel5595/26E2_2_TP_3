.global celsiusParaFahrenheit

.section .data
nove:          .double 9.0
cinco:         .double 5.0
trinta_e_dois: .double 32.0

.section .text

celsiusParaFahrenheit:
    stp x29, x30, [sp, -16]!
    mov x29, sp

    ldr x1, =nove
    ldr d1, [x1]

    ldr x2, =cinco
    ldr d2, [x2]

    ldr x3, =trinta_e_dois
    ldr d3, [x3]

    fmul d0, d0, d1
    fdiv d0, d0, d2
    fadd d0, d0, d3

    ldp x29, x30, [sp], 16
    ret
