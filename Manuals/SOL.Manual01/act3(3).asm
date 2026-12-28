;This is the program for the rotation of three registers

[org 0x0100]

    mov ax, 5     ;pushing 5 to ax
    mov bx, 15    ;pushing 15 to bx
    mov cx, 25    ;pushing 25 to cx

; Save the original CX in DX before overwriting any of the three values.
    mov dx, cx    ; saving the cx
    mov cx, ax    ; pushing ax to cx
    mov ax, bx    ; pushing bx to ax
    mov bx, dx    ; Restore the original CX into BX.

; Check the rotated AX, BX, and CX before setting up DOS termination.
    ; After rotation the hexadecimal register view reads AX=000F,
    ; BX=0019 and CX=0005. DX still contains the saved copy of CX's old value.
    add ax, 0x4c00 ; program termination
    int 0x21


;the rotation of three registers is done using a temporary register