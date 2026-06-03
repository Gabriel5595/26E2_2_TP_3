.global _start

.section .data
valor_a: .float 10.0
valor_b: .float 0.0

.section .text

_start:
    ldr x0, =valor_a
    ldr s0, [x0]

    ldr x1, =valor_b
    ldr s1, [x1]

    bl mixSinais

    mov x8, #93
    mov x0, #0
    svc #0
