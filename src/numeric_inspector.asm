%include "io64.inc"  
section .data            ; I created variables and gave them values 
    byte_value db 0x2A      ; Byte_value variable have a space or reserves 1 byte into itself, because command db means 1 byte
    word_value dw 0x1234     ; Word_value variable have a space or reserves 2 byte into itself, because command dw means 2 byte
    dword_value dd 0x12345678        ; Dword_value variable have a space or reserves 4 byte into itself, because command dd means 4 byte
    qword_value dq 0x1122334455667788       ;qword_value variable have a space or reserves 8 byte into itself, because command dq means 8 byte
    first_number dq 125            ; I stored a number 125
    second_number dq 8            ; I stored a number 8
    signed_number dq -37           ; I stored a number -37
    MULTIPLER equ 3               ; created a constant with a value 3
section .bss           ; I created variables but without specific value so we can store new value when we need it, in other words we reserves memory 8 bytes
    stored_byte resq 1       
    stored_word resq 1
    stored_dword resq 1
    stored_qword resq 1
    stored_first resq 1
    stored_second resq 1
    sum_result resq 1
    sub_result resq 1
    imul_result resq 1
    quotient_result resq 1
    remainder_result resq 1
    signed_result resq 1
section .text 
global main                    ; main code we write here
main:
    mov rbp, rsp
    movzx rax, byte [byte_value]                ; Loads 1 byte and extends it to 64 bits
    movzx rbx, word [word_value]             ; Loads 2 bytes and extends them to 64 bits
    mov ecx, [dword_value]                   ; Loads 4 bytes into ECX
    mov rsi, [qword_value]                    ; Loads 8 bytes into RSI
    mov r8, [first_number]                      ; Loads 125 into R8
    mov r9, [second_number]                  ; Loads 8 into R9 
    mov [stored_byte], rax          ; Stores RAX in memory
    mov [stored_word], rbx          ; Stores RBX in memory
    mov [stored_dword], ecx         ; Stores ECX in memory
    mov [stored_qword], rsi         ; Stores RSI in memory
    mov [stored_first], r8          ; Stores 125 in memory
    mov [stored_second], r9         ; Stores 8 in memory
    
    mov rax, [first_number]         ; stores to rax the value of the first_number: 125
    add rax, [second_number]        ; adds 8 to :rax 125 + 8 = 133
    mov [sum_result], rax           ; stores the result (133) to the varibale sum_result
    
    mov rax, [first_number]         ; stores to rax the value of the first_number: 125
    sub rax, [second_number]        ; subs 8 to rax: 125 - 8 = 117
    mov [sub_result], rax           ; stores the result (117) to the varibale sub_result
    
    mov rax, [first_number]         ; stores to rax the value of the first_number: 125
    imul rax, [second_number]       ; multiplaing 8 to a rax: 125 * 8 = 1000
    mov [imul_result], rax          ; stores the result (1000) to the varibale imul_result
    
    mov rax, [first_number]         ; stores to rax the value of the first_number: 125
    xor rdx, rdx                    ; Sets RDX to zero before division
    mov r10, [second_number]        ; stores to r10 the value of the second_number: 8
    div r10                         ; Divides RDX:RAX by R10
                                    ; RAX = quotient (15)
                                    ; RDX = remainder (5)
    mov [quotient_result], rax      ; stores the result 15 quotient
    mov [remainder_result], rdx     ; stores the result 5 remainder 

    mov rax, [signed_number]        ; stores to rax the value of the signed_number: -37
    add rax, [second_number]        ; adds rax to a second_number 8: -37 + 8 = -29
    mov [signed_result], rax        ; stores the result (-29) to the varibale signed_result
    
    xor rax, rax
    ret
