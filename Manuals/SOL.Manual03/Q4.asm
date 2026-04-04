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

; INC changes the word in memory. AX still contains the original num1, so inspect memory to
; see the updated 51.
increment:
    inc word [num1]
    jmp done

decrement:
    dec word [num1]

done:
    mov ax, 0x4c00
    int 0x21
