OUTDEC PROC            ; print AX, unsigned
       XOR  CX,CX      ; CX counts the digits
       MOV  BX,10
NEXT:  XOR  DX,DX      ; dividend is DX:AX
       DIV  BX         ; AX = quotient, DX = digit
       PUSH DX         ; keep the digit
       INC  CX
       OR   AX,AX      ; quotient zero yet?
       JNE  NEXT
PRINT: POP  DX         ; last digit found comes first
       OR   DL,30h     ; 5 becomes '5'
       MOV  AH,2
       INT  21h
       LOOP PRINT
       RET
OUTDEC ENDP
