bits 16
org 0x7C00

; Frusys - Free Dumb System
; Copyright (c) 2026 Donut Oreo Computer
; 
; All rights reserved

_start:
    ; === Setup ===
    mov ax, 0      ; To registers that can't be directly written to
    mov ds, ax
    mov es, ax
    mov ss, ax
    mov sp, 0x7C00 ; Stack grows downwards
    mov si, _mesg_boot
    call _sout


; Basic halt loop
_halt:
    cli
    hlt
    jmp _halt

; String Output (sout) functions
_sout:
    push ax
    push si

_sout_loop:
    mov al, [si]
    cmp al, 0
    je _sout_done
    mov ah, 0x0E
    int 0x10
    inc si
    jmp _sout_loop

_sout_done:
    pop si
    pop ax
    ret

_log_boot: db "Boot sector loaded", 0

times 510-($-$$) db 0x00
dw 0xAA55
