       XOR  AX,AX     ; sum = 0
       LEA  SI,W      ; SI points to W
       MOV  CX,4      ; four elements
NEXT:  ADD  AX,[SI]   ; add the element
       ADD  SI,2      ; a word is 2 bytes
       LOOP NEXT
