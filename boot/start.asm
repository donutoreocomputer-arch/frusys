bits 16
org 0x7C00

_start:
    ; === Setup ===
    mov ax, 0      ; To registers that can't be directly written to
    mov ds, ax
    mov es, ax
    mov ss, ax
    mov sp, 0x7C00 ; Stack grows downwards
    mov si, _mesg_d
    call _puts_f


; Basic halt loop
_alto_f:
    cli
    hlt
    jmp _alto_f

_puts_f:
    mov al, [si]
    cmp al, 0
    je _alto_f   ; XXX: Should back to after it was called in start
    mov ah, 0x0E
    int 0x10
    inc si
    jmp _puts_f

_mesg_d: db "Boot sector loaded", 0

times 510-($-$$) db 0x00
dw 0xAA55
