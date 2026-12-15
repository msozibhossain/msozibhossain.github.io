       MOV  AX,HRS      ; 23
       MOV  BX,60
       MUL  BX          ; hours to minutes
       ADD  AX,MINS     ; 1380 + 59 = 1439
       MUL  BX          ; DX:AX = 86340
       ADD  AX,SECS     ; low word + 59
       ADC  DX,0        ; carry into high word
       MOV  TOTAL,AX    ; 517Fh
       MOV  TOTAL+2,DX  ; 0001h
