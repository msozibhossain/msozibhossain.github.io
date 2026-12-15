MAXC  MACRO P1,P2
      LOCAL OK
      CMP  P1,P2
      JAE  OK
      MOV  P1,P2
OK:
      ENDM
.MODEL SMALL
.STACK 100H
.CODE
MAIN  PROC
      MOV  BL,'C'
      MAXC BL,'S'     ; BL = 'S'
      MAXC BL,'E'     ; BL = 'S'
      MOV  DL,BL
      MOV  AH,2
      INT  21h
      MOV  AH,4Ch
      INT  21h
MAIN  ENDP
      END  MAIN
