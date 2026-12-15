; IF AX >= 40
    CMP AX, 40
    JNGE ELSE_     ; opposite of >=
; THEN
    MOV DL, 'P'
    JMP END_IF
ELSE_:
    MOV DL, 'F'
END_IF:
