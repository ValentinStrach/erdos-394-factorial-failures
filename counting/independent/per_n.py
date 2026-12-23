#!/usr/bin/env python3
"""Compute t_k(n!) for all 1 <= k <= n-1 exactly, and decide success/failure.

t_k(N) = least m >= 1 with N | m(m+1)...(m+k-1).
Method (exact): let Q = prod_{p prime, k <= p <= n} p^{v_p(n!)}.  For p >= k at most
one of k consecutive integers is divisible by p, so p^e | m...(m+k-1) iff
m = -i (mod p^e) for some 0 <= i < k.  Hence every solution m lies in the set S_Q of
CRT combinations (size k^#primes).  We scan m over S_Q + tQ in increasing order and
test the remaining primes p < k by exact p-adic valuations; the first hit is t_k.
Usage: per_n.py n_min n_max
"""
import sys, time
from math import factorial


def primes_upto(M):
    return [p for p in range(2, M + 1) if all(p % q for q in range(2, int(p ** 0.5) + 1))]


def vp(x, p):
    c = 0
    while x % p == 0:
        x //= p
        c += 1
    return c


def vp_fact(s, p):
    c, q = 0, p
    while q <= s:
        c += s // q
        q *= p
    return c


def t_k(n, k):
    ps = primes_upto(n)
    big = [p for p in ps if p >= k]
    small = [(p, vp_fact(n, p)) for p in ps if p < k]
    Q = 1
    res = [0]
    for p in big:
        pe = p ** vp_fact(n, p)
        opts = [(-i) % pe for i in range(k)]
        # CRT merge res (mod Q) with opts (mod pe)
        inv = pow(Q, -1, pe)
        new = []
        for a in res:
            for b in opts:
                # x = a + Q*((b-a)*inv mod pe)
                new.append(a + Q * (((b - a) * inv) % pe))
        res = new
        Q *= pe
    res.sort()
    if res and res[0] == 0:
        res = res[1:] + [Q]  # m ranges over positive integers; residue 0 means m = Q, 2Q, ...
    t = 0
    while True:
        base = t * Q
        for s in res:
            m = base + s
            ok = True
            for p, e in small:
                v = 0
                for i in range(k):
                    v += vp(m + i, p)
                    if v >= e:
                        break
                if v < e:
                    ok = False
                    break
            if ok:
                return m
        t += 1


def analyse(n):
    N = factorial(n)
    ts = {1: N}
    for k in range(2, n):
        ts[k] = t_k(n, k)
    fails = [k for k in range(2, n) if not (ts[k] < ts[k - 1] - 1)]
    return ts, fails


if __name__ == "__main__":
    a, b = int(sys.argv[1]), int(sys.argv[2])
    for n in range(a, b + 1):
        t0 = time.time()
        ts, fails = analyse(n)
        status = "FAILS" if fails else "succeeds"
        print(f"n={n} {status} failing_k={fails} t=[{', '.join(str(ts[k]) for k in range(1, n))}] time={time.time()-t0:.1f}s", flush=True)
