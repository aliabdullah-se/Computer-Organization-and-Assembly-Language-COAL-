[org 0x0100]

jmp start

newline: db 13, 10, '$'

; printNumber: prints the number in ax in decimal
; followed by a new line. Preserves all registers.
printNumber:
    push ax
    push bx
    push cx
    push dx

    mov bx, 10
    xor cx, cx              ; digit counter
nextDigit:
    ; DIV uses DX:AX. The previous remainder would become the next dividend's high word if DX
    ; were left intact.
    xor dx, dx
    div bx                  ; ax = ax / 10, dx = remainder
    add dl, '0'
    push dx                 ; save digit
    inc cx
    cmp ax, 0
    jnz nextDigit

; Division finds digits from right to left. Popping them prints most significant first.
printDigits:
    pop dx
    mov ah, 2
    int 21h                 ; print digit in dl
    loop printDigits

    mov dx, newline
    mov ah, 9
    int 21h                 ; go to next line

    pop dx
    pop cx
    pop bx
    pop ax
    ret

; printNumbers: numbers are pushed first, count is pushed last
;   [bp+4]  = count
;   [bp+6]  = number at end of stack (printed first)
;   [bp+8]  = next number, and so on
printNumbers:
    push bp
    mov bp, sp

    mov cx, [bp+4]          ; cx = how many numbers
    lea si, [bp+6]          ; si -> first number to print
    ; Check before reading through SI. With zero arguments BP+6 is already outside the
    ; argument list.
    cmp cx, 0
    je finish

printLoop:
    mov ax, [si]
    call printNumber
    add si, 2
    loop printLoop

finish:
    ; With three arguments the return address moves to BP+10. RET then
    ; leaves SP at BP+12, just beyond the entire argument block.
    mov bx, [bp+4]
    shl bx, 1               ; bx = count * 2
    add bx, bp
    add bx, 4               ; bx -> last (first pushed) number slot
    mov ax, [bp+2]          ; return address
    mov [bx], ax            ; put return address in that slot
    mov sp, bp
    pop bp
    mov sp, bx              ; sp -> return address, everything above removed
    ret

; The last number pushed is nearest the count, so output starts with 156.
start:
    push 134                ; Printed last.
    push 189                ; second number to be printed
    push 156                ; Printed first.
    push 3                  ; total numbers to be printed
    call printNumbers

    mov ax, 0x4c00
    int 21h
