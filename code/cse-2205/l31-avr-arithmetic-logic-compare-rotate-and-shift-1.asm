        LDI  R16, LOW(8096)   ; $A0
        LDI  R17, HIGH(8096)  ; $1F
        LDI  R18, LOW(3189)   ; $75
        LDI  R19, HIGH(3189)  ; $0C
        ADD  R16, R18
        ADC  R17, R19
; R17:R16 = $2C15
