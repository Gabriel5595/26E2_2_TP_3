.global toLowerCase

.section .text

toLowerCase:
    stp x29, x30, [sp, -16]!
    mov x29, sp
    sub sp, sp, #16
    str x19, [x29, #-8]
    str x0,  [x29, #-16]

    mov x19, x0

percorrer:
    ldrb w1, [x19]
    cbz w1, fim

    cmp w1, #65
    blt proximo
    cmp w1, #90
    bgt proximo

    add w1, w1, #32
    strb w1, [x19]

proximo:
    add x19, x19, #1
    b percorrer

fim:
    ldr x0,  [x29, #-16]
    ldr x19, [x29, #-8]
    add sp, sp, #16
    ldp x29, x30, [sp], 16
    ret
