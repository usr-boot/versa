use16
org 0x7c00

mov ax, 0x03
int 0x10

xor ax, ax
mov es, ax
mov ss, ax

mov ax, 0x7c00
mov sp, ax
mov bp, sp

mov  si, .info_msg
call .print

mov ah, 0x02
mov al, 63
mov cx, 0x0002
mov dh, 0x0

mov bx, 0x7e00
int 0x13

jnc .in

mov  si, .ERR
call .print

hlt
jmp $

.in:
    mov  si, .OK
    call .print
    
    jmp 0x7e00
    
.print:
    mov ah, 0x0e
    lodsb
    test al, al
    jz  .end_print
    int 0x10
    jmp .print
.end_print:
        ret

.info_msg db "Reading disk...", 0x0
.ERR      db " ERROR", 0x0
.OK       db " OK", 0x0
     
times 510 - ($ - $$) db 0x0
dw 0xaa55
