;Task1

[org 0x0100]

; AX copies two bytes at the given DS offset.
    ; In a DOS COM process, offsets below 0100h lie in the program segment prefix.
    ; The byte store at 002Fh therefore modifies DOS metadata.
    mov ax, [0x0025]    ;copied the content in ax
    ; The two destination bytes are at 0FFFh and 1000h. The second byte remains in the same
    ; data segment.
    mov [0x0FFF], ax    ;Moved the contents of ax

; BL copies a single byte, leaving its neighboring byte untouched.
    mov bl, [0x0010]    ;Moved the contents of the memory location
    mov [0x002F], bl

    mov ax, 0x4c00
    int 0x21