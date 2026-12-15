    MOV BL, '0'        ; counter
    MOV AH, 1
    INT 21h            ; first key
WHILE_:
    CMP AL, 0Dh        ; while key <> Enter
    JE  END_WHILE
    CMP AL, 'A'        ; if key >= 'A'
    JB  END_IF
    CMP AL, 'Z'        ; and key <= 'Z'
    JA  END_IF
    INC BL             ; then count it
END_IF:
    INT 21h            ; next key
    JMP WHILE_
END_WHILE:
    ; show MSG, then BL
