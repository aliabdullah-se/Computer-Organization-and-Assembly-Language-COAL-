[org 0x0100]

jmp start

temp: dw 45
; Decode category as 1 below zero, 2 from 0 through 24,
; 3 from 25 through 69, and 4 from 70 upward.
category: dw 0

start:
    mov ax, [temp]

    ; Check the signed upper bounds in ascending order so each branch covers its own range.
    cmp ax, 0
    jl freezing
    cmp ax, 24
    jle cold
    ; Temperatures through 24 have already branched away. The sample 45 therefore selects
    ; category 3.
    cmp ax, 69
    jle moderate
    jmp hot

freezing:
    mov word [category], 1
    jmp done

cold:
    mov word [category], 2
    jmp done

moderate:
    mov word [category], 3
    jmp done

hot:
    mov word [category], 4

done:
    mov ax, 0x4c00
    int 0x21
