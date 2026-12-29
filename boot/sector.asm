bits 16
org 0x7C00

; Frusys - Free Dumb System
; Copyright (c) 2026 Donut Oreo Computer
; 
; All rights reserved

_start:
    ; === Setup ===
    mov ax, 0          ; To registers that can't be directly written to
    mov ds, ax
    mov es, ax
    mov ss, ax
    mov sp, 0x7C00     ; Stack grows downwards
    mov si, _log_boot  ; This loads _mesg_boot into SI for _sout
    call _sout         ; Call because this will fall into _halt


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

_log_boot: db "Boot sector loaded", 0 ; 0 because of the null terminator

; Boot signature
times 510-($-$$) db 0x00
dw 0xAA55
