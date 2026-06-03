.global _start

.section .data
buffer: .ascii "InfNET-DR3!\n\0"

.section .text

_start:
    ldr x0, =buffer
    bl toLowerCase

    mov x8, #93
    mov x0, #0
    svc #0
