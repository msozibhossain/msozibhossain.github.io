        LDI  R16, 0     ; sum
        LDI  R17, 7
        LDI  R18, 6     ; counter
AGAIN:  ADD  R16, R17
        OUT  PORTB, R16 ; show it
        DEC  R18
        BRNE AGAIN
HERE:   RJMP HERE       ; R16 = 42
