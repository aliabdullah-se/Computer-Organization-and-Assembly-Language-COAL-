[org 0x0100]

jmp start

nums: dw 15, 8, 22
smallest: dw 0

start:
    mov ax, [nums]
    mov bx, [nums + 2]
    mov dx, [nums + 4]

    ; JB compares unsigned words. AX carries the smallest value seen so far.
    cmp ax, bx
    jb skip1
    mov ax, bx        ; ax = min(nums[0], nums[1])

skip1:
    ; AX holds the smaller of the first two words. Comparing it with DX completes the minimum
    ; in two comparisons.
    cmp ax, dx
    jb skip2
    mov ax, dx          ; ax = min(ax, nums[2])

skip2:
    mov [smallest], ax

    mov ax, 0x4c00
    int 0x21
