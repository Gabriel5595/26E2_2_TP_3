.global ke_f32
.global ke_f64

.section .data
meio_f32: .float 0.5
meio_f64: .double 0.5

.section .text

ke_f32:
    stp x29, x30, [sp, -16]!
    mov x29, sp

    ldr x2, =meio_f32
    ldr s2, [x2]

    fmul s3, s1, s1
    fmul s3, s0, s3
    fmul s0, s2, s3

    ldp x29, x30, [sp], 16
    ret

ke_f64:
    stp x29, x30, [sp, -16]!
    mov x29, sp

    ldr x2, =meio_f64
    ldr d2, [x2]

    fmul d3, d1, d1
    fmul d3, d0, d3
    fmul d0, d2, d3

    ldp x29, x30, [sp], 16
    ret
