       XOR  AX,AX
       PUSH AX         ; marker: a word of 0
       MOV  AH,1
READ:  INT  21h        ; next key in AL
       CMP  AL,0Dh     ; Enter?
       JE   SHOW
       PUSH AX         ; keep the letter
       JMP  READ
SHOW:  MOV  AH,2
BACK:  POP  DX         ; last letter first
       OR   DX,DX      ; the marker?
       JE   DONE
       INT  21h
       JMP  BACK
DONE:
