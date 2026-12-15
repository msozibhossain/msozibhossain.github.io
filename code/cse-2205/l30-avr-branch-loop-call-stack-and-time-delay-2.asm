        ; SP is set as before
        SBI  DDRB, 0
AGAIN:  SBI  PORTB, 0
        CALL DELAY
        CBI  PORTB, 0
        CALL DELAY
        RJMP AGAIN
DELAY:  LDI  R22, 20
L3:     LDI  R21, 200
L2:     LDI  R20, 250
L1:     NOP
        DEC  R20
        BRNE L1
        DEC  R21
        BRNE L2
        DEC  R22
        BRNE L3
        RET
