.global _start

.section .data
entrada: .double 0.1

.section .text

_start:
    ldr x0, =entrada
    ldr d0, [x0]
    bl sinAproximado

    mov x8, #93
    mov x0, #0
    svc #0
