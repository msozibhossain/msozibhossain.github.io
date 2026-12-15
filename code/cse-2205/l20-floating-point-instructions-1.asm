       FLD  X
       FCOMP Y         ; X ? Y, then pop
       FSTSW SW        ; status word to memory
       FWAIT           ; wait for the 8087
       MOV  AX,SW
       SAHF            ; AH to the flags
       JA   X_ABOVE    ; X > Y
       JE   EQUAL
       ; here X < Y
