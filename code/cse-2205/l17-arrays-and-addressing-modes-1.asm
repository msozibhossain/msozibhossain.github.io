MSG    DB 'RUET'          ; 4 bytes
MARKS  DW 40 DUP (?)      ; 40 words, no value yet
ZERO   DB 100 DUP (0)     ; 100 bytes of 0
G      DB 2 DUP (1, 3 DUP (0), 7)
W      DW 15, -4, 30, 9
N      EQU 4              ; elements in W
