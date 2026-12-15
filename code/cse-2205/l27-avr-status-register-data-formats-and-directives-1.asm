        .INCLUDE "M32DEF.INC"
        .EQU  LIMIT = 40
        .SET  STEP  = 5
        .DEF  TEMP  = R16
        .DSEG
SUM:    .BYTE 1
BUF:    .BYTE 10
        .CSEG
        .ORG  0
        LDI   TEMP, LIMIT
        SUBI  TEMP, STEP
        STS   SUM, TEMP
HERE:   RJMP  HERE
MSG:    .DB   "RUET", 0, 0
