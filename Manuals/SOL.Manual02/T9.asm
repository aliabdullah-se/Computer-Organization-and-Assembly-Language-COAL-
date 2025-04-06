;Task 7

[org 0x0100]
jmp start

num: dw 5
square: dw 0

start:
    mov cx, [num]     ; Looping counter set to num
    mov bx, [num]     ; Number to add set to num
    mov ax, 0         ; Clearing accumulator

; BX is the fixed addend and CX is the number of additions.
sq_loop:
    ; The body executes before the counter test. Zero input returns zero but takes 65536
    ; iterations.
    add ax, bx        ; Adding num to AX
    loop sq_loop      ; Repeating 'num' times

    ; Only the low word survives. 255 squared fits, while 256 squared
    ; wraps to zero even though every addition uses a positive addend.
    mov [square], ax  ; Storing the squared result

    mov ax, 0x4c00
    int 0x21