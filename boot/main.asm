bits 16
org 0x0000

_start:
    mov ah, 0x0E
    mov al, '!'
    int 0x10

_halt:
    cli
    hlt
    jmp _halt
