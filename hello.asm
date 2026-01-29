
section .data
    msg db "Hello, Hero!", 10
    len equ $ - msg

section .text
    global _start

_start:
    ; syscall: write(1, msg, len)
    mov rax, 1       ; sys_write
    mov rdi, 1       ; fd: stdout
    mov rsi, msg     ; buffer
    mov rdx, len     ; length
    syscall

    ; syscall: exit(0)
    mov rax, 60      ; sys_exit
    xor rdi, rdi     ; error code 0
    syscall
                    
