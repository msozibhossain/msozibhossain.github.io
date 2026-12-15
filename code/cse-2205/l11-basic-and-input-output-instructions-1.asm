LEA DX, ASK
MOV AH, 9
INT 21h        ; prompt
MOV AH, 1
INT 21h        ; first digit
MOV BL, AL
INT 21h        ; second digit
ADD BL, AL
SUB BL, '0'    ; code of the sum
LEA DX, ANS
MOV AH, 9
INT 21h
MOV AH, 2
MOV DL, BL
INT 21h        ; show the sum
