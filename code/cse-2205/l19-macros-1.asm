PUTCH  MACRO CHR
       PUSH AX
       PUSH DX
       MOV  AH,2
       MOV  DL,CHR
       INT  21h
       POP  DX
       POP  AX
       ENDM
