        .INCLUDE "M32DEF.INC"
        .ORG  0
        LDI   ZL, LOW(SQR << 1)
        LDI   ZH, HIGH(SQR << 1)
        LDI   R16, 5      ; want 5 squared
        ADD   ZL, R16
        LPM   R17, Z      ; 3 cycles
HERE:   RJMP  HERE
        .ORG  $0100
SQR:    .DB   0, 1, 4, 9
        .DB   16, 25, 36, 49
