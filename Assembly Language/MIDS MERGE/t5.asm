; Routine template. The frame leaves a first word argument at [bp+4].
Fib:
    push bp
    mov bp, sp

    ; Get parameter from stack

    ; Check base cases
    ; If base case, return its value

    ; Otherwise call Fib recursively
    ; Calculate and return the result

    pop bp
    ret