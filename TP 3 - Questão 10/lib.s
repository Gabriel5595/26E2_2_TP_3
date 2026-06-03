.global safeInv

.section .data
um:   .double 1.0
zero: .double 0.0

.section .text

safeInv:
    stp x29, x30, [sp, -16]!
    mov x29, sp

    fcmp d0, d0
    bne eh_nan

    fcmp d0, #0.0
    beq eh_zero

    ldr x1, =um
    ldr d1, [x1]
    fdiv d0, d1, d0
    mov w0, #0
    ldp x29, x30, [sp], 16
    ret

eh_zero:
    ldr x1, =um
    ldr d1, [x1]
    ldr x2, =zero
    ldr d2, [x2]
    fdiv d0, d1, d2
    mov w0, #1
    ldp x29, x30, [sp], 16
    ret

eh_nan:
    mov w0, #2
    ldp x29, x30, [sp], 16
    ret
