[org 0x0100]

jmp start

x: dw 25
y: dw 40
result: dw 0

start:
    mov ax, [x]
    mov bx, [y]

    ; Compare as signed words to choose which operand is the larger one.
    cmp ax, bx
    jg x_greater

    ; else branch: result = y - x
    mov ax, bx
    sub ax, [x]
    jmp store

x_greater:
    ; if branch: result = x - y
    sub ax, bx

store:
    ; A signed difference can have magnitude above 32767. Inspect the result as an unsigned
    ; word.
    mov [result], ax

    mov ax, 0x4c00
    int 0x21
