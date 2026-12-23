%include "io64.inc"

section .data
    value_a   dq 100
    value_b   dq 250
    value_c   dq 500
    byte_data db 0x3A
    word_data dw 0x1234
    numbers   dq 10, 20, 30, 40, 50
    bit_a     db 0x3C
    bit_b     db 0x0F

section .bss
    direct_result   resq 1
    indirect_result resq 1
    indexed_result  resq 1
    second_element  resq 1
    third_element   resq 1
    fifth_element   resq 1
    and_result      resb 1
    or_result       resb 1
    xor_result      resb 1
    not_result      resb 1

section .text
global CMAIN
CMAIN:
    mov rbp, rsp
    push rbx

    mov rax, [value_a]
    mov rbx, [value_b]
    mov rcx, [value_c]
    mov al, [byte_data]
    mov dx, [word_data]

    mov rax, 0x123456789ABCDEF0
    mov al, 0x55
    mov ax, 0x1122
    mov eax, 0xAABBCCDD

    mov rbx, 0x123456789ABCDEF0
    mov bl, 0x55
    mov bh, 0x77
    mov bx, 0x1122
    mov ebx, 0xAABBCCDD

    mov rcx, 0x123456789ABCDEF0
    mov cl, 0x55
    mov ch, 0x77
    mov cx, 0x1122
    mov ecx, 0xAABBCCDD

    mov rdx, 0x123456789ABCDEF0
    mov dl, 0x55
    mov dh, 0x77
    mov dx, 0x1122
    mov edx, 0xAABBCCDD

    mov rax, rbx
    mov rcx, 100
    mov rdx, 0x1234

    mov rax, [numbers]
    mov [direct_result], rax

    lea rbx, [numbers]
    mov rax, [rbx]
    mov [indirect_result], rax

    mov rcx, 2
    mov rax, [rbx + rcx*8]
    mov [indexed_result], rax

    mov rax, [rbx + 8]
    mov [second_element], rax
    mov rsi, 1
    mov rax, [rbx + rsi*8 + 8]
    mov [third_element], rax
    mov rax, [rbx + rsi*8 + 24]
    mov [fifth_element], rax

    mov rax, 25
    sub rax, 25

    mov ax, 3
    sub ax, 5

    mov al, 127
    add al, 1

    mov al, [bit_a]
    and al, [bit_b]
    mov [and_result], al

    mov al, [bit_a]
    or al, [bit_b]
    mov [or_result], al

    mov al, [bit_a]
    xor al, [bit_b]
    mov [xor_result], al

    mov al, [bit_a]
    not al
    mov [not_result], al

    pop rbx
    xor rax, rax
    ret
