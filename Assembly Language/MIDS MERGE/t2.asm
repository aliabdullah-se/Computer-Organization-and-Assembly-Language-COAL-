[org 0x0100]

jmp start

; Data Declaration
; Store coefficients from the constant term through the highest power.
Coefficients: dw 3, 4, 5
X:            dw 2
N:            dw 2
Result:       dw 0

; With X = 2 the three terms contribute 3, 8 and 20. Inspect Result for 31 after the call.
start:
    push word [N]
    push word [X]
    push word Coefficients
    call PolyFunc
    ; The near return leaves three word arguments on the caller's stack. Reclaim all six bytes
    ; together.
    add sp, 6

    mov ax, 0x4C00
    int 0x21

PolyFunc:
    push bp
    mov bp, sp

    push si
    push bx
    push cx
    push di

    mov si, [bp+4]     ; Address of coefficients
    mov bx, [bp+6]     ; X
    mov cx, [bp+8]     ; Degree N
    ; Degree zero still has one coefficient. Include the constant term when calculating the
    ; loop count.
    inc cx             ; Number of coefficients = N+1

    mov di, 1          ; Current power = X^0
    mov word [Result], 0

; Each multiplication contributes its low word, so the result wraps at 16 bits.
calculate:
    mov ax, [si]       ; Load current coefficient
    mul di             ; AX * DI -> DX:AX
    add [Result], ax   ; Add current term to result

    ; At entry to iteration k, DI holds X to the power k. Advance it only after adding that
    ; term to the sum.
    mov ax, di
    mul bx             ; Calculate next power
    mov di, ax

    add si, 2          ; Next word in coefficient array
    loop calculate

    pop di
    pop cx
    pop bx
    pop si

    pop bp
    ret