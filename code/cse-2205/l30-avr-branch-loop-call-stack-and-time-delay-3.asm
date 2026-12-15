        .INCLUDE "M32DEF.INC"
        .ORG  0
        LDI   R16, HIGH(RAMEND)
        OUT   SPH, R16
        LDI   R16, LOW(RAMEND)
        OUT   SPL, R16
        CALL  DELAY
HERE:   JMP   HERE
DELAY:  LDI   R20, 200
L1:     NOP
        DEC   R20
        BRNE  L1
        RET
