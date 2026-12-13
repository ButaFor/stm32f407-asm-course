.syntax unified
.cpu cortex-m4
.thumb
.global main

.data
values:
    .byte 13, -10, 0, 14, -18, -9, 12, -19, 16

.text
.type main, %function
.thumb_func
main:
    ldr r0, =values
    mov r1, #9
    mov r3, #0            @ Sum of values above 10
    mov r4, #0            @ Count of values below -10
    mov r5, #10
    rsb r5, r5, #0        @ Lower bound = -10

loop:
    ldrsb r2, [r0]
    cmp r2, #10
    bgt high
    cmp r2, r5
    bge next_element      @ Skip the inclusive range [-10, 10]
    add r4, r4, #1
    b next_element

high:
    add r3, r3, r2

next_element:
    add r0, r0, #1
    subs r1, r1, #1
    bne loop

calculate:
    sub r3, r3, r4, lsl #2  @ result = sum_high - 4 * count_low

stop:
    nop
    b stop
.size main, .-main
