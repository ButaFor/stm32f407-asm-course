.syntax unified
.cpu cortex-m4
.thumb
.global main

.data
.balign 4
numbers:
    .word 13, 23, 33, 43, 53
bytes:
    .byte 13, 23, 33, 43, 53

.text
.type main, %function
.thumb_func
main:
    ldr r0, =numbers
    ldr r1, [r0]        @ numbers[0]
    ldr r2, [r0, #8]    @ numbers[2]
    ldr r3, [r0, #16]   @ numbers[4]
    movs r7, #103
    str r7, [r0, #12]   @ numbers[3] = 103

    ldr r0, =bytes
    ldrb r4, [r0]       @ bytes[0]
    ldrb r5, [r0, #2]   @ bytes[2]
    ldrb r6, [r0, #4]   @ bytes[4]
    strb r7, [r0, #3]   @ bytes[3] = 103

    ldr r0, =numbers
    ldr r7, [r0], #4    @ numbers[0]
    ldr r8, [r0], #4    @ numbers[1]
    ldr r9, [r0], #4    @ numbers[2]

stop:
    nop
    b stop
.size main, .-main
