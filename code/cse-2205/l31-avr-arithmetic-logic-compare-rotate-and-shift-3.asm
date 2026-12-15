        LDI  XL, $00
        LDI  XH, $01     ; X = $0100
        LDI  R18, 5      ; count
        LDI  R20, 0      ; maximum
NEXT:   LD   R16, X+
        CP   R20, R16
        BRSH SKIP        ; R20 >= R16
        MOV  R20, R16    ; new maximum
SKIP:   DEC  R18
        BRNE NEXT
