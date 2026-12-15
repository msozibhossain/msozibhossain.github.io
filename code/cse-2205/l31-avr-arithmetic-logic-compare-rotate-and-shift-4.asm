        .INCLUDE "M32DEF.INC"
        .ORG  0
        SBI   DDRC, 3    ; PC3 = output
        LDI   R20, $B2
        LDI   R16, 8     ; 8 bits
AGAIN:  LSL   R20
        BRCS  ONE
        CBI   PORTC, 3   ; send 0
        RJMP  NEXT
ONE:    SBI   PORTC, 3   ; send 1
NEXT:   DEC   R16
        BRNE  AGAIN
HERE:   RJMP  HERE
