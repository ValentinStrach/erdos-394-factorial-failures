#!/usr/bin/env python3
"""Exact density |R_M|/M! of residues n mod M! carrying a failure certificate.

Reduction (see report): with P_r(n) = (n+1)...(n+r) and
A(r) = max{s : s! | P_r(n)}, B(r) = A(r) - r, n fails as soon as there is
r >= 1 with  B(r) >= max(1, max_{r'<r} B(r')) + 2  and the j used is <= n-3.
Here A is truncated at M: A_M(r) = min(A(r), M) depends only on n mod M!.

Usage: density.py M [--brute]
"""
import sys, time
from fractions import Fraction
from math import factorial
from collections import Counter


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


def certificate(vec, M):
    """vec[r-1] = min(A(r), M) for r = 1..len(vec). True iff a certificate exists."""
    prevmax = None  # max of B(r') over r' < r (exact while all A(r') < M)
    for i, a in enumerate(vec):
        r = i + 1
        b = a - r
        base = 1 if prevmax is None else max(prevmax, 1)
        if b >= base + 2:
            return True
        if a >= M:
            # A(r) truncated: true B(r) unknown (>= M - r); any later r'' has
            # truncated B <= M - r'' < M - r, so no later certificate is possible.
            return False
        prevmax = b if prevmax is None else max(prevmax, b)
    return False


def per_prime_dist(p, M, R):
    e = vp_fact(M, p)
    pe = p ** e
    # smax[v] = max s <= M with v_p(s!) <= v, for v = 0..e
    smax = []
    for v in range(e + 1):
        s = 0
        while s + 1 <= M and vp_fact(s + 1, p) <= v:
            s += 1
        smax.append(s)
    d = Counter()
    for x in range(pe):
        v = 0
        vec = []
        for r in range(1, R + 1):
            y = (x + r) % pe
            v += e if y == 0 else vp(y, p)
            vec.append(smax[min(v, e)])
        d[tuple(vec)] += 1
    return d, pe


def density(M):
    R = M - 3
    if R < 1:
        return Fraction(0), 0
    ps = primes_upto(M)
    dist = Counter({tuple([M] * R): 1})
    total = 1
    for p in sorted(ps, reverse=True):
        d, pe = per_prime_dist(p, M, R)
        total *= pe
        nd = Counter()
        for v1, c1 in dist.items():
            for v2, c2 in d.items():
                nd[tuple(min(a, b) for a, b in zip(v1, v2))] += c1 * c2
        dist = nd
    assert total == factorial(M)
    cnt = sum(c for v, c in dist.items() if certificate(v, M))
    return Fraction(cnt, total), cnt, len(dist)


def brute(M):
    """Enumerate n over a full residue system mod M! with direct divisibility."""
    R = M - 3
    F = factorial(M)
    facts = [factorial(s) for s in range(M + 1)]
    cnt = 0
    base = M + 2
    for n in range(base, base + F):
        vec = []
        P = 1
        for r in range(1, R + 1):
            P *= n + r
            s = 0
            while s + 1 <= M and P % facts[s + 1] == 0:
                s += 1
            vec.append(s)
        if certificate(vec, M):
            cnt += 1
    return Fraction(cnt, F), cnt


if __name__ == "__main__":
    M = int(sys.argv[1])
    t = time.time()
    fr, cnt, ns = density(M)
    print(f"M={M} CRT: |R|={cnt} Q=M!={factorial(M)} density={fr} ~ {float(fr):.10f} states={ns} time={time.time()-t:.1f}s", flush=True)
    if "--brute" in sys.argv:
        t = time.time()
        fb, cb = brute(M)
        print(f"M={M} brute: |R|={cb} density={fb} ~ {float(fb):.10f} agree={fb==fr} time={time.time()-t:.1f}s", flush=True)
