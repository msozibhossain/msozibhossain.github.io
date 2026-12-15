       MOV  AX,@DATA
       MOV  DS,AX      ; source segment
       MOV  ES,AX      ; destination segment
       LEA  SI,SRC
       LEA  DI,DST
       CLD             ; move upward
