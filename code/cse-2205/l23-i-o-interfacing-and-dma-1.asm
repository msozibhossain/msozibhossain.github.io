; 8255 at ports 300h-303h
; switches on A, LEDs on B
        MOV  DX, 303h   ; control
        MOV  AL, 98h
        OUT  DX, AL
AGAIN:  MOV  DX, 300h   ; port A
        IN   AL, DX
        INC  DX         ; port B
        OUT  DX, AL
        JMP  AGAIN
