[org 0x0100]

jmp start

; show: draws A at column si and B at column bx (row 0)
; Multiply each column by two to address its character and attribute word.
show:
    mov di, si
    shl di, 1
    mov word [es:di], 0x0741        ; 'A'
    mov di, bx
    shl di, 1
    mov word [es:di], 0x0742        ; 'B'
    ret

; hide: erases A and B from their current columns
hide:
    mov di, si
    shl di, 1
    mov word [es:di], 0x0720        ; space
    mov di, bx
    shl di, 1
    mov word [es:di], 0x0720
    ret

; delay: two empty nested loops
; increase the outer counter to slow down, decrease to speed up
delay:
    push cx
    push dx
    mov cx, 4               ; outer counter
outer:
    ; Reload DX on each outer pass. The delay depends on emulated CPU speed because it counts
    ; instructions.
    mov dx, 0xFFFF          ; inner counter
inner:
    dec dx
    jnz inner
    loop outer
    pop dx
    pop cx
    ret

start:
    mov ax, 0xb800
    mov es, ax

    ; clear the screen
    xor di, di
    mov ax, 0x0720
    mov cx, 2000
    ; REP STOSW must advance from offset zero. Leaving DF set would wrap the next store below
    ; the screen buffer.
    cld
    rep stosw


    ; The two columns move by opposite steps to stay mirrored across the screen.
    xor si, si              ; A starts at column 0
    mov bx, 79              ; B starts at column 79

forward:                    ; moving towards the center
    call show
    call delay
    call hide
    cmp si, 39              ; A at column 39, B at column 40 = center
    je backward
    inc si
    dec bx
    jmp forward

backward:                   ; moving back to the corners
    dec si
    inc bx
    call show
    call delay
    call hide
    cmp si, 0
    jne backward
    ; The backward pass just displayed columns 0 and 79. Start the next
    ; frame one cell inward so the endpoints do not linger for two delays.
    inc si                  ; start the forward trip again
    dec bx
    jmp forward
