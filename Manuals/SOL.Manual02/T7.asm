;Task 5

[org 0x0100]
jmp start

N: dw 6
sum: dw 0

start:
    ; The body runs before LOOP tests CX. Starting at zero would wrap
    ; the counter to FFFFh on the first decrement and run 65536 additions.
    mov cx, [N]       ; Initializing loop counter with N
    mov ax, 0         ; Clearing AX to act as the accumulator

; ADD sees CX before LOOP decrements it, so a positive N sums from N down to 1.
sum_loop:
    add ax, cx        ; Adding current value of CX to AX
    ; For positive N, 361 is the last count whose triangular sum fits in an unsigned word. At
    ; 362 the sum reaches 65703.
    loop sum_loop     ; Decrementing CX and loop if not zero

    mov [sum], ax     ; Storing the final result in memory

    mov ax, 0x4c00    ; Terminate program
    int 0x21