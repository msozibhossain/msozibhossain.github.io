TEXT   DB 'PERMITTED'    ; 9 letters
PART   DB 'MIT'          ; 3 letters
       LEA  BX,TEXT      ; first place to try
       MOV  DX,7         ; 9 - 3 + 1 places
TRY:   LEA  SI,PART
       MOV  DI,BX
       MOV  CX,3
       REPE CMPSB
       JE   FOUND
       INC  BX           ; one place further
       DEC  DX
       JNE  TRY
       ; not found
