        .INCLUDE "M32DEF.INC"
        .ORG  0
        LDI   R16, $B7
        LDI   R17, $49
        ADD   R16, R17
        DEC   R16
        LDI   R18, $5C
        LDI   R19, $3D
        ADD   R18, R19
        LDI   R20, $39
        LDI   R21, $5A
        SUB   R20, R21
HERE:   JMP   HERE
