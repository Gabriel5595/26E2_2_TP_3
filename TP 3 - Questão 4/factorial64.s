.global _start

.section .text

_start:
    mov x0, #10
    bl factorial64

    mov x8, #93
    svc #0

factorial64:
    stp x29, x30, [sp, -16]!
    mov x29, sp
    sub sp, sp, #16
    str x19, [x29, #-8]

    mov x19, x0

    cmp x0, #1
    ble caso_base

    sub x0, x0, #1
    bl factorial64

    mul x0, x0, x19

    ldr x19, [x29, #-8]
    add sp, sp, #16
    ldp x29, x30, [sp], 16
    ret

caso_base:
    mov x0, #1
    ldr x19, [x29, #-8]
    add sp, sp, #16
    ldp x29, x30, [sp], 16
    ret
