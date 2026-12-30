bits 16
org 0x7C00

; Frusys - Free Dumb System
; Copyright (c) 2026 Donut Oreo Computer
; 
; All rights reserved

_start:
    mov ax, 0          ; To registers that can't be directly written to
    mov [_drive], dl    ; Save boot drive (DL -> drive label)
    mov ds, ax
    mov es, ax
    mov ss, ax
    mov sp, 0x7C00     ; Stack grows downwards
    mov si, _log_boot  ; This loads _mesg_boot into SI for _sout
    call _sout         ; Call because this will fall into _halt
    jmp _jump          ; Now after printing that we in fact exist we will jump


; Basic halt loop
_halt:
    cli
    hlt
    jmp _halt

; String Output (sout) functions
_sout:
    push ax
    push si

; This is the main loop (Obviously...)
_sout_loop:
    mov al, [si]  ; Dereferences SI to move the ONE character to AL
    cmp al, 0     ; Null terminator check
    je _sout_done
    mov ah, 0x0E
    int 0x10
    inc si
    jmp _sout_loop

; Now we can get our registers from the stack back and return
_sout_done:
    pop si
    pop ax
    ret

_jump:
    mov ah, 0x42
    mov dl, [_drive]
    mov si, _dap
    int 0x13
    jc _err
    jmp 0x1000:0x0000

_panic:
    mov si, _err
    call _sout
    jmp _halt

; Disk Address Packet (DAP)
_dap:
    db 0x10
    db 0x00
    dw 0x0001
    dw 0x0000
    dw 0x1000
    dq 0x0001

_log_boot: db "Boot sector loaded", 0 ; 0 because of the null terminator
_err: db "Error!", 0
_drive: db 0                          ; Boot drive placeholder

; Boot signature
times 510-($-$$) db 0x00
dw 0xAA55
