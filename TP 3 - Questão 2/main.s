.global _start

.section .text

_start:
    mov w0, #65
    bl isAlnum

    mov w0, #57
    bl isAlnum

    mov w0, #95
    bl isAlnum

    mov w0, #127
    bl isAlnum

    mov x8, #93
    mov x0, #0
    svc #0
