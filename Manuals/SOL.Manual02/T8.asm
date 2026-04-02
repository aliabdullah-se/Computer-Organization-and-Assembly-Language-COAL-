;Task 6


[org 0x0100]
jmp start

array: dw 2, 4, 2, 8, 2, 1, 3, 2, 9, 2
target: dw 2
freq: dw 0

start:
    mov cx, 10        ; Array size for loop counter
    mov bx, 0         ; BX will act as the array index offset
    mov dx, 0         ; DX will be the frequency counter
    mov ax, [target]  ; Loading target number into AX for comparison

; AX remains the search key throughout. BX advances by bytes while CX counts elements.
freq_loop:
    cmp ax, [array + bx] ; Comparing target with current array element
    jne skip_inc         ; If not equal, skip the increment
    inc dx               ; If equal, increment frequency counter

; Both the hit and miss paths must advance BX. Skipping the step on a match would count the
; same word again.
skip_inc:
    add bx, 2         ; Moving to the next word (2 bytes forward)
    loop freq_loop    ; Repeating for all elements

    ; For target 2 the matching byte offsets are 0, 4, 8, 14 and 18.
    ; At this store DX should be 5 and BX should be 20.
    mov [freq], dx    ; Storing final frequency

    mov ax, 0x4c00
    int 0x21