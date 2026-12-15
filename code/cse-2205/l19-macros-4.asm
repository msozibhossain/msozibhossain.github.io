; file MYMACROS.TXT: PUTCH and these
NEWLN  MACRO
       PUTCH 0Dh
       PUTCH 0Ah
       ENDM

EXIT   MACRO
       MOV  AH,4Ch
       INT  21h
       ENDM

; at the top of every program
       INCLUDE MYMACROS.TXT
