.global _start

.section .data
buffer: .ascii "InfNET-DR3!\n\0"

.section .text

_start:
    ldr x0, =buffer
    bl normalizeThenHashStub

    mov x8, #93
    svc #0
