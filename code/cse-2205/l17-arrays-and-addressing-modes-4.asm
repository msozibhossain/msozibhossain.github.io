.MODEL SMALL
.STACK 100H
.DATA
GRADE DB 'FFFFDCBAAAA'
MARK  DB 64
.CODE
MAIN  PROC
      MOV  AX,@DATA
      MOV  DS,AX
      MOV  AL,MARK
      XOR  AH,AH
      MOV  BL,10
      DIV  BL         ; AL = 6
      LEA  BX,GRADE
      XLATB           ; AL = 'B'
      MOV  DL,AL
      MOV  AH,2
      INT  21h
      MOV  AH,4Ch
      INT  21h
MAIN  ENDP
      END  MAIN
