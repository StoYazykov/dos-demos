org 100h
mov al, 13h
int 10h
mov es, [seed]
a:
mov ax, [seed]
rol ax, 1
add ax, 0ABCDh
mov [seed], ax
xor dx, dx
mov cx, 141h
div cx
mov di, dx
mov ax, [seed]
shr ax, 1
xor dx, dx
mov bx, 00C8h
div bx
xchg ax, dx
mov bx, 140h
mul bx
add di, ax
in al, 40h
shr al, 7
stosb
jmp a
seed dw 0A000h
color db 0Eh
