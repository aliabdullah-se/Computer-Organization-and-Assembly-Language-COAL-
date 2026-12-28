;Sum of First 4 Even Numbers Program
[org 0x0100]
    mov ax, 2    ;ax is made to accumulate the sum
    mov bx, 4    ;bx is storing the current even number
    add ax, bx   ;ax is now the register to accumulate the sum of even numbers

; The sum of 2 and 4 is also the next even addend, 6.
    mov bx, ax    ;now bx is stored with the next even number which is 6 and ax has the sum which is also 6
    add ax, bx    ;now the accumulated sum in ax is 12 and the bx will store the next even number to sum.
    mov bx, 8     ;the bx register is accumulating the next even number so that we can get the sum again of the even numbers
    add ax, bx

; Inspect AX for the final sum of 20 before the exit sequence.
    ; MOV sets AL to zero here. The companion act3(2) version adds
    ; 4C00h instead, so its DOS return code retains the computed sum.
    mov ax, 0x4c00 ;to terminate the program
    int 0x21