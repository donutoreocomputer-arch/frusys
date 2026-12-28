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

; =================================
; Why is this a whole subsystem?!
; String Printing subsystem v1.1
; =================================
_puts_f:
    push ax
    push si

_puts_f_loop:
    mov al, [si]
    cmp al, 0
    je _puts_f_done
    mov ah, 0x0E
    int 0x10
    inc si
    jmp _puts_f_loop

_puts_f_done:
    pop si
    pop ax
    ret

_mesg_d: db "Boot sector loaded", 0

times 510-($-$$) db 0x00
dw 0xAA55
