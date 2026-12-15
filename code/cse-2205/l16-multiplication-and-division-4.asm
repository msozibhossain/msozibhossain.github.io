.MODEL SMALL
.STACK 100H
.DATA
CELS  DW 37
FAHR  DW ?
.CODE
MAIN  PROC
      MOV  AX,@DATA
      MOV  DS,AX
      MOV  AX,CELS
      MOV  BX,9
      IMUL BX         ; DX:AX = 333
      MOV  BX,5
      IDIV BX         ; AX = 66
      ADD  AX,32
      MOV  FAHR,AX    ; 98
      MOV  AH,4Ch
      INT  21h
MAIN  ENDP
      END  MAIN
