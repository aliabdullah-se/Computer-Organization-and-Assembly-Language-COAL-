;Task4

[org 0x0100]            ;ZF    CF   SF   OF

; Single-step the ADD instructions and inspect ZF, CF, SF, and OF immediately after each.
    mov ax, 0x1254       ;   0     0     0    0

    mov bx, 0x0FFF       ;   0     0     0    0

    ; MOV preserves the incoming flags. The first ADD yields FFFFh,
    ; then adding 0FFFh wraps to 0FFEh with carry and no signed overflow.
    add ax, 0xEDAB       ;   0     0     1    0

    add ax, bx           ;   0     1     0    0

    ; Adding F001h to 0FFFh produces 10000h. The word result is zero with both carry and zero
    ; flags set.
    add bx, 0xF001       ;   1     1     0    0

    mov ax, 0x4c00
    int 0x21