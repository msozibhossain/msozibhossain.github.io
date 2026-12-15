def prime(p):
    return p > 1 and all(p % d for d in range(2, p))

n = 4
while True:
    if not any(prime(p) and prime(n - p)
               for p in range(2, n)):
        print("hello, world")
        break
    n += 2
