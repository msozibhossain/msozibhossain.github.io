delta = {('q0','0'): {'q0'}, ('q0','1'): {'q0','q1'},
         ('q1','0'): {'q2'}, ('q1','1'): {'q2'},
         ('q2','0'): {'q3'}, ('q2','1'): {'q3'}}

def accepts(w):
    S = {'q0'}
    for a in w:
        S = set().union(*[delta.get((q, a), set()) for q in S])
    return 'q3' in S

print(accepts('01101'), accepts('0011'))
