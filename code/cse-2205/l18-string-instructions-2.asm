.MODEL SMALL
.STACK 100H
.DATA
SRC   DB 'MACHINE'
DST   DB 7 DUP (?),'$'
.CODE
MAIN  PROC
      MOV  AX,@DATA
      MOV  DS,AX
      MOV  ES,AX
      CLD
      LEA  SI,SRC
      LEA  DI,DST
      MOV  CX,7
      REP  MOVSB
      LEA  DX,DST
      MOV  AH,9
      INT  21h        ; print the copy
      MOV  AH,4Ch
      INT  21h
MAIN  ENDP
      END  MAIN
