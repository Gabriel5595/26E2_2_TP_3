.global toLowerCase
.global isAlnum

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

isAlnum:
    stp x29, x30, [sp, -16]!
    mov x29, sp

    cmp w0, #48
    blt nao_alnum
    cmp w0, #57
    ble eh_alnum

    cmp w0, #65
    blt nao_alnum
    cmp w0, #90
    ble eh_alnum

    cmp w0, #97
    blt nao_alnum
    cmp w0, #122
    ble eh_alnum

nao_alnum:
    mov w0, #0
    ldp x29, x30, [sp], 16
    ret

eh_alnum:
    mov w0, #1
    ldp x29, x30, [sp], 16
    ret
