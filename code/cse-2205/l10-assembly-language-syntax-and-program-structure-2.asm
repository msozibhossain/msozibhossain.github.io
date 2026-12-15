section .data
msg:    db  "Hello, CSE", 10      ; 10 = new line
len:    equ $ - msg               ; length: 11 bytes
section .text
global  _start
_start:
    mov   eax, 1                  ; service 1: write
    mov   edi, 1                  ; to the screen
    lea   rsi, [rel msg]          ; address, 64 bits
    mov   edx, len                ; how many bytes
    syscall                       ; ask Linux
    mov   eax, 60                 ; service 60: exit
    xor   edi, edi                ; exit code 0
    syscall
