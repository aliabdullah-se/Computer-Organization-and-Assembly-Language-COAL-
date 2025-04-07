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
    ; With x = 25 and y = 40 this path reloads the larger value first, leaving 000Fh for the
    ; store.
    mov ax, bx
    sub ax, [x]
    jmp store

x_greater:
    ; if branch: result = x - y
    sub ax, bx

store:
    ; Interpret the magnitude as unsigned. The distance between -32768
    ; and 32767 is FFFFh, which a signed debugger view displays as -1.
    ; For x = 25 and y = 40, inspect result for 000Fh after the smaller operand is subtracted
    ; from 40.
    mov [result], ax

    mov ax, 0x4c00
    int 0x21
