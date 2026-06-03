.global _start

.section .data
celsius_teste: .double 100.0

.section .text

_start:
    ldr x0, =celsius_teste
    ldr d0, [x0]
    bl celsiusParaFahrenheit

    mov x8, #93
    mov x0, #0
    svc #0
