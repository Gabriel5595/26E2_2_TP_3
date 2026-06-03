.global _start

.section .data
entrada: .double 0.0

.section .text

_start:
    ldr x0, =entrada
    ldr d0, [x0]
    bl safeInv

    mov x8, #93
    svc #0
