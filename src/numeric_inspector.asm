bits 64
default rel
global main

section .data
    byte_value      db 0x2A                ; 1 byte
    word_value      dw 0x1234              ; 2 bytes
    dword_value     dd 0x12345678          ; 4 bytes
    qword_value     dq 0x1122334455667788  ; 8 bytes
    first_number    dq 125                 ; 8 bytes
    second_number   dq 8                   ; 8 bytes
    signed_number   dq -37                 ; 8 bytes
    MULTIPLIER      equ 3                  ; assembly-time constant

section .bss
    copy_byte       resq 1
    copy_word       resq 1
    copy_dword      resq 1
    copy_qword      resq 1
    copy_first      resq 1
    copy_second     resq 1
    copy_signed     resq 1
    sum_result      resq 1
    diff_result     resq 1
    product_result  resq 1
    quotient        resq 1
    remainder       resq 1
    signed_result   resq 1

section .text
main:
    movzx rax, byte [byte_value]
    movzx rcx, word [word_value]
    mov edx, [dword_value]       ; Writing EDX clears the upper half of RDX.
    mov r8, [qword_value]
    mov r9, [first_number]
    mov r10, [second_number]
    mov r11, [signed_number]

    mov [copy_byte], rax
    mov [copy_word], rcx
    mov [copy_dword], rdx
    mov [copy_qword], r8
    mov [copy_first], r9
    mov [copy_second], r10
    mov [copy_signed], r11

    mov rax, r9
    add rax, r10
    mov [sum_result], rax

    mov rax, r9
    sub rax, r10
    mov [diff_result], rax

    mov rax, r9
    imul rax, r10
    mov [product_result], rax

    mov rax, r9
    xor edx, edx
    div r10
    mov [quotient], rax
    mov [remainder], rdx

    add r11, r10
    mov [signed_result], r11
    xor eax, eax
    ret
