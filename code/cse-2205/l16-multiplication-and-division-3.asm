       OR   AX,AX
       JGE  POSIT     ; not negative
       PUSH AX        ; INT 21h needs AX
       MOV  DL,'-'
       MOV  AH,2
       INT  21h
       POP  AX
       NEG  AX        ; magnitude
POSIT: CALL OUTDEC
