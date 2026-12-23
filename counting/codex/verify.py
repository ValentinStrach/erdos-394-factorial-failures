from math import factorial, prod
from fractions import Fraction


def start(n, k, lower):
    N = factorial(n)
    if k == 1:
        return N
    for m in range(lower, 100001):
        if prod(range(m, m + k)) % N == 0:
            return m
    # CRT for small k. local roots of polynomial modulo p^e by lifting
    xs = [0]
    mod = 1
    for p in range(2, n + 1):
        if N % p:
            continue
        q = 1
        roots = [0]
        while N % p == 0:
            N //= p
            roots = [
                r + d * q
                for r in roots
                for d in range(p)
                if prod(range(r + d * q, r + d * q + k)) % (q * p) == 0
            ]
            q *= p
        inv = pow(mod, -1, q)
        xs = [x + mod * ((y - x) * inv % q) for x in xs for y in roots]
        mod *= q
    return min(x or mod for x in xs)


for n in range(3, 26):
    prev = 1
    for k in range(n - 1, 0, -1):
        m = start(n, k, prev)
        if k < n - 1 and m <= prev + 1:
            print(n, "fail", k + 1, prev, m)
            break
        prev = m
    else:
        print(n, "ok")
for M in range(3, 10):
    good = 0
    for n in range(factorial(M)):
        earliest = [None] * M
        for h in range(0, M - 1):
            b = prod(range(n + 1, n + 1 + h))
            for j in range(1, M - h + 1):
                if b % factorial(h + j) == 0 and earliest[j] is None:
                    earliest[j] = h
        if any(
            earliest[j] != None and earliest[j] == earliest[j - 1] for j in range(2, M)
        ):
            good += 1
    print(M, good, Fraction(good, factorial(M)))
