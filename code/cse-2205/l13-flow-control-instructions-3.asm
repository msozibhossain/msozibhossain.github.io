    CMP AX, 0
    JL  NEGATIVE
    JE  ZERO
    MOV BL, '+'    ; AX > 0
    JMP END_CASE
NEGATIVE:
    MOV BL, '-'
    JMP END_CASE
ZERO:
    MOV BL, '0'
END_CASE:
