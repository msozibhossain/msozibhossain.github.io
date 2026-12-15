        .INCLUDE "M32DEF.INC"
        .ORG  0
        LDI   R16, $3A
        STS   $0130, R16
        LDI   R16, $0F
        STS   $0131, R16
        LDS   R0, $0130
        LDS   R1, $0131
        ADD   R0, R1
        STS   $0132, R0
        LDI   R16, $FF
        OUT   DDRB, R16
        OUT   PORTB, R0
        COM   R0
        OUT   PORTB, R0
HERE:   JMP   HERE
