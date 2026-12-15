MAXW   MACRO A,B      ; AX = larger of A, B
       LOCAL OK
       MOV  AX,A
       CMP  AX,B
       JGE  OK
       MOV  AX,B
OK:
       ENDM
