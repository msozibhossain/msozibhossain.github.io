.MODEL SMALL
.STACK 100H
.CODE
MAIN  PROC
      MOV  AX,50
      PUSH AX         ; A
      MOV  AX,20
      PUSH AX         ; B
      CALL DIFF       ; AX = A - B
      MOV  AH,4Ch
      INT  21h
MAIN  ENDP
DIFF  PROC
      PUSH BP
      MOV  BP,SP
      MOV  AX,[BP+6]  ; A
      SUB  AX,[BP+4]  ; B
      POP  BP
      RET  4
DIFF  ENDP
      END  MAIN
