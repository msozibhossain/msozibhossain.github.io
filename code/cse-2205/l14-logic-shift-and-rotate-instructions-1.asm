    XOR BX, BX
    MOV AH, 1
    INT 21h
WHILE_:
    CMP AL, 0Dh
    JE  END_WHILE
    AND AL, 0Fh
    SHL BX, 1
    OR  BL, AL
    INT 21h
    JMP WHILE_
END_WHILE:
