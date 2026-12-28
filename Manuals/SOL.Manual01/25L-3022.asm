;This is our First Assembly Language Program
;This Program adds 3 numbers in the registers
[org 0x0100] ;Org Directive
    mov ax, 5       ;AX = 5
    mov bx, 10      ;BX = 10
    add ax, bx      ;AX = AX + BX
    ; The first ADD leaves 000Fh in AX. Replacing BX now preserves
    ; that partial sum and the next ADD doubles it to 001Eh.
    mov bx, 15      ;BX = 15
    add ax, bx      ; AX = AX + BX.

; Inspect AX here for the sum before loading the DOS exit function.
    mov ax, 0x4c00  ;terminate the program
    int 0x21
