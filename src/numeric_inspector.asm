section .data
    byte_value  db 0x2A
    word_value  dw 0x1234
    dword_value dd 0x12345678
    qword_value dq 0x1122334455667788

    first_number dq 125
    second_number dq 8
    signed_number dq -37

    MULTIPLIER equ 3

section .bss
    byte_copy   resq 1
    word_copy   resq 1
    dword_copy  resq 1
    qword_copy  resq 1

    first_copy resq 1
    second_copy resq 1
section .text
    global main

main:
    ;load values from memory into registers
    movzx rax, byte [byte_value]
    movzx rcx, word [word_value]
    movzx edx, dword [dword_value]
    movzx r8, qword [qword_value]
    mov r9, [first_number]
    mov r10, [second_number]
    ;store register values in memory
    mov [byte_copy], rax
    mov [word_copy], rcx
    mov [dword_copy], rdx
    mov [qword_copy], r8
    mov [first_copy], r9
    mov [second_copy], r10

    xor eax, eax
    ret