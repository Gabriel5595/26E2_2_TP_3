.global celsiusParaFahrenheit
.global mixSinais

.section .data
peso_a:        .float 0.7
peso_b:        .float 0.3

.section .text

mixSinais:
    stp x29, x30, [sp, -16]!
    mov x29, sp

    ldr x2, =peso_a
    ldr s2, [x2]

    ldr x3, =peso_b
    ldr s3, [x3]

    fmul s4, s0, s2
    fmul s5, s1, s3
    fadd s0, s4, s5

    ldp x29, x30, [sp], 16
    ret
