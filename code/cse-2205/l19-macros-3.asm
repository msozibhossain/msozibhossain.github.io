; MAXW X,Y
       MOV  AX,X
       CMP  AX,Y
       JGE  ??0000
       MOV  AX,Y
??0000:
; MAXW AX,Z
       MOV  AX,AX
       CMP  AX,Z
       JGE  ??0001
       MOV  AX,Z
??0001:
