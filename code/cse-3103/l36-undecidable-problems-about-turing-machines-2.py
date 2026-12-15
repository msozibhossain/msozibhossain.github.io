def accepts(M, w):
    if not halts(M, w):
        return False
    return run(M, w)

# run(M, w): the universal machine.
# It is called only when M stops,
# so it surely comes back.
