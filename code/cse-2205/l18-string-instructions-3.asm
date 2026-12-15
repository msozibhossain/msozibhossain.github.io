       LEA  SI,NAME1   ; 'Padma',0
       MOV  DI,SI      ; write back in place
       CLD
NEXT:  LODSB           ; AL = next letter
       CMP  AL,'a'
       JB   KEEP
       CMP  AL,'z'
       JA   KEEP
       SUB  AL,20h     ; to a capital
KEEP:  STOSB           ; store it
       OR   AL,AL      ; end mark 0?
       JNE  NEXT
