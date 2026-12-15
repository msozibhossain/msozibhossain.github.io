; IF AL >= '0' AND AL <= '9'
    CMP AL, '0'
    JB  SKIP       ; fails: out
    CMP AL, '9'
    JA  SKIP       ; fails: out
    INC BX         ; count digits
SKIP:

; IF AL = ' ' OR AL = 0Dh
    CMP AL, ' '
    JE  WORD_END   ; holds: in
    CMP AL, 0Dh
    JNE GO_ON
WORD_END:
    INC SI         ; count words
GO_ON:
