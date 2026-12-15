MAIN   PROC
       MOV  AX,30
       MOV  BX,12
       CALL BIGGER      ; AX = larger one
       ; the program goes on here
       MOV  AH,4Ch
       INT  21h
MAIN   ENDP

BIGGER PROC NEAR        ; in: AX, BX  out: AX
       CMP  AX,BX
       JGE  DONE
       MOV  AX,BX
DONE:  RET
BIGGER ENDP
