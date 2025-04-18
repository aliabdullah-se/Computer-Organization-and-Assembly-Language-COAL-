[org 0x0100]

; A bare label loads an offset. Brackets load memory at that offset.
    mov ax, num1
    mov ax, 0
    mov ax, [num1]
    mov ax, 0
    mov al, [num1]
    mov ax, 0
    ; Loading num1's low byte into AH with AL cleared yields 0200h even though num1 is 0102h.
    mov ah, [num1]
    mov ax, 0

    mov ax, num2
    mov ax, 0
    ; num2 supplies 03h and the adjacent doubleword starts with 07h. A word load here
    ; therefore yields 0703h.
    mov ax, [num2]
    mov ax, 0
    mov al, [num2]
    mov ax, 0
    mov ah, [num2]
    mov ax, 0

    mov ax, num3
    mov ax, 0
    mov ax, [num3]
    mov ax, 0
    mov al, [num3]
    mov ax, 0
    mov ah, [num3]
    mov ax, 0

; Starting one byte into the doubleword shows how overlapping word reads behave.
    mov ax, num3+1
    mov ax, 0
    mov ax, [num3+1]
    mov ax, 0
    mov al, [num3+1]
    mov ax, 0
    mov ah, [num3+1]
    mov ax, 0

    mov ax, num3+2
    mov ax, 0
    ; The stored bytes are 07 06 05 04 in increasing address order.
    ; Reading the last pair as a little-endian word yields AX = 0405h.
    mov ax, [num3+2]
    mov ax, 0
    mov al, [num3+2]
    mov ax, 0
    mov ah, [num3+2]
    mov ax, 0

    mov ax, 0x4c00 ; terminate program
    int 0x21

num1: dw 0102h
num2: db 03h
num3: dd 04050607h