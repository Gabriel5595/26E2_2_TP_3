.global _start

.section .data
massa_f32: .float  0.1
veloc_f32: .float  30000.0
massa_f64: .double 0.1
veloc_f64: .double 30000.0

.section .text

_start:
    ldr x0, =massa_f32
    ldr s0, [x0]
    ldr x1, =veloc_f32
    ldr s1, [x1]
    bl ke_f32

    ldr x0, =massa_f64
    ldr d0, [x0]
    ldr x1, =veloc_f64
    ldr d1, [x1]
    bl ke_f64

    mov x8, #93
    mov x0, #0
    svc #0
