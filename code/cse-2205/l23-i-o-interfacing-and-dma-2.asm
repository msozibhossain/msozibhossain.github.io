.MODEL SMALL
.STACK 100H
.CODE
MAIN PROC
      MOV  CX, 3       ; three steps
NEXT: IN   AL, 11      ; status port
      TEST AL, 02H     ; bit 1 = busy
      JNZ  NEXT        ; wait
      MOV  AL, 1       ; move forward
      OUT  9, AL       ; command port
      LOOP NEXT
      MOV  AH, 4CH
      INT  21H
MAIN ENDP
     END  MAIN
