.syntax unified
.cpu cortex-m4
.thumb
.global main

.data
.balign 4
A:
    .space 4
B:
    .space 4
C:
    .space 4

.text
.type main, %function
.thumb_func
main:
    ldr r0, =A
    movs r1, #85
    str r1, [r0]       @ A = 85

    ldr r0, =B
    movs r2, #27
    str r2, [r0]       @ B = 27

    ldr r0, =A
    ldr r1, [r0]       @ Read A from RAM
    ldr r0, =B
    ldr r2, [r0]       @ Read B from RAM

    add r3, r1, r2
    ldr r0, =C
    str r3, [r0]       @ C = 112

stop:
    nop
    b stop
.size main, .-main
