[org 0x100]
jmp start

arr: db 7,4,8,2,7,7,9,5,6,1

start:
    mov  si, arr
    ; The first byte initializes both candidates, leaving nine unread elements in this
    ; ten-byte sample.
    mov  cx, 9            ; 10 elements, first one is the seed
    mov  bl, [si]         ; BL = max
    mov  bh, bl           ; BH = min
    inc  si

; BL and BH retain the unsigned extrema of the prefix already scanned.
next:
    mov  al, [si]
    ; A byte such as FFh would outrank every sample digit here. JBE reads it as 255.
    cmp  al, bl
    jbe  notmax           ; al <= max, skip
    mov  bl, al
notmax:
    cmp  al, bh
    jae  notmin           ; al >= min, skip
    mov  bh, al
notmin:
    inc  si
    loop next
    ; The debugger shows BX as 0109h because the minimum occupies the
    ; high byte and the maximum occupies the low byte.
    mov  ax, 0x4c00       ; BL = 9, BH = 1
    int  0x21