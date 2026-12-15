TXT    DB 'RAJSHAHI'
LEN    EQU 8
       LEA  DI,TXT     ; ES:DI = text
       MOV  AL,'S'     ; look for S
       MOV  CX,LEN
       CLD
       REPNE SCASB     ; until ZF = 1 or CX = 0
       JNE  ABSENT     ; all 8 were different
       DEC  DI         ; back to the match
