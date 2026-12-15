        LDI  R16, $FF
        OUT  DDRB, R16   ; B = output
        OUT  PORTC, R16  ; pull-ups on
        LDI  R16, $00
        OUT  DDRC, R16   ; C = input
        NOP
AGAIN:  IN   R17, PINC   ; read pins
        OUT  PORTB, R17  ; show them
        RJMP AGAIN
