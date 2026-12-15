.8087
.DATA
A    DD  3.0
B    DD  4.0
C    DD  ?
.CODE
     FLD   A
     FMUL  ST, ST(0)
     FLD   B
     FMUL  ST, ST(0)
     FADDP ST(1), ST
     FSQRT
     FSTP  C
     FWAIT        ; C is ready now
