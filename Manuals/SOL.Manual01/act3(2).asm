;This is Approach 2 to the given Program

[org 0x0100]
    mov ax, 2    ; moving 2 using a single ax register
    add ax, 4    ; adding next even number to the register
    add ax, 6    ; adding next even number to ax register
    add ax, 8    ; adding next even number to ax register

; AX contains 20 before the exit setup. Adding 4C00h leaves that sum in AL.
    ; INT 21h function 4Ch returns AL to the parent process. Here the
    ; sum doubles as the exit status, 14h in hexadecimal.
    add ax, 0x4c00  ;program termination
    int 0x21
; This version sums the first four positive even numbers in one register.
