A      DW 12,7,31,4
       DW 25,60,18,9
       DW 40,15,22,35
; add up row 2
       MOV  BX,8        ; start of row 2
       XOR  SI,SI       ; column offset
       XOR  AX,AX       ; sum
       MOV  CX,4        ; four columns
COL:   ADD  AX,A[BX][SI]
       ADD  SI,2        ; next column
       LOOP COL
