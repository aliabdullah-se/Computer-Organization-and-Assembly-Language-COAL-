[org 0x0100]

jmp start

num1: dw 50
num2: dw 30

start:
    mov ax, [num1]
    mov bx, [num2]

    ; JG requires a strictly greater signed value. Equal inputs take the decrement branch.
    cmp ax, bx
    jg increment
    jmp decrement

increment:
    inc word [num1]
    jmp done

decrement:
    ; Equality reaches this path too. Identical inputs of 30 leave num1 at 29 and num2
    ; unchanged.
    dec word [num1]

done:
    mov ax, 0x4c00
    int 0x21
