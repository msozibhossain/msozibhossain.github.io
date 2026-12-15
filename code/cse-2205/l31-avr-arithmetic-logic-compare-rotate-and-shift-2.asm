        LDI  R16, 187
        LDI  R20, 0      ; hundreds
        LDI  R21, 0      ; tens
HUND:   CPI  R16, 100
        BRLO TENS        ; below 100
        SUBI R16, 100
        INC  R20
        RJMP HUND
TENS:   CPI  R16, 10
        BRLO DONE        ; R16 = ones
        SUBI R16, 10
        INC  R21
        RJMP TENS
DONE:   RJMP DONE
