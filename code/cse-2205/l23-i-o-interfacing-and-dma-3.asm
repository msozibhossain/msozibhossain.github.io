        MOV  AL, 06h
        OUT  0Ah, AL      ; mask (stop) channel 2
        MOV  AL, 46h
        OUT  0Bh, AL      ; single, write memory, channel 2
        OUT  0Ch, AL      ; clear the byte flip-flop (any value)
        MOV  AL, 90h
        OUT  04h, AL      ; address, low byte
        MOV  AL, 2Dh
        OUT  04h, AL      ; address, high byte
        MOV  AL, 0FFh
        OUT  05h, AL      ; count, low byte
        MOV  AL, 01h
        OUT  05h, AL      ; count, high byte
        OUT  81h, AL      ; page register of channel 2 = 01h
        MOV  AL, 02h
        OUT  0Ah, AL      ; unmask channel 2: ready for DREQ
