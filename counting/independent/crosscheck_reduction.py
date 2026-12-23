#!/usr/bin/env python3
"""Cross-check of the reduction on actual n, against per_n logs (t_k computed directly).
For each n, compute A(r) = max{s : s! | (n+1)...(n+r)} exactly for r <= L by p-adic
valuations, deduce r_j = min{r : A(r) - r >= j} for every j whose r_j <= L, and check
  (i)  t_{n-j}(n!) == 1 + j + r_j        (Lemma 3)
  (ii) the failing k with j = n-k, r_{j+1} <= L, are exactly those with r_j == r_{j+1}.
Also check: n mod M! in R_M (certificate on truncated A) implies n fails, for M <= n.
Usage: crosscheck_reduction.py logfile [L]"""
import sys, re
from math import factorial

def primes_upto(M):
    return [p for p in range(2, M + 1) if all(p % q for q in range(2, int(p ** 0.5) + 1))]

def vp(x, p):
    c = 0
    while x % p == 0:
        x //= p; c += 1
    return c

def vp_fact(s, p):
    c, q = 0, p
    while q <= s:
        c += s // q; q *= p
    return c

sys.path.insert(0, '/tmp/indep394')
from density import certificate

def A_list(n, L):
    # A(r) <= n + r (since P_r | (n+r)!/n!, and A(r)! | P_r <= (n+r)!) ; check primes up to n+L
    ps = primes_upto(n + L + 1)
    v = {p: 0 for p in ps}
    out = []
    for r in range(1, L + 1):
        x = n + r
        for p in ps:
            if p > x: break
            if x % p == 0: v[p] += vp(x, p)
        # largest s with v_p(s!) <= v[p] for all p
        s = r  # r! | P_r always
        while all(vp_fact(s + 1, p) <= v.get(p, 0) for p in ps if p <= s + 1):
            s += 1
        out.append(s)
    return out

def main():
    log, L = sys.argv[1], int(sys.argv[2]) if len(sys.argv) > 2 else 3000
    for line in open(log):
        m = re.match(r"n=(\d+) (\S+) failing_k=\[([^\]]*)\] t=\[([^\]]*)\]", line)
        if not m: continue
        n = int(m.group(1)); fk = set(int(x) for x in m.group(3).split(',') if x.strip())
        t = [None] + [int(x) for x in m.group(4).split(',')]
        A = A_list(n, L)
        rj = {}
        for j in range(2, n):
            for r in range(1, L + 1):
                if A[r - 1] - r >= j:
                    rj[j] = r; break
        bad = []
        for j, r in rj.items():
            if t[n - j] != 1 + j + r: bad.append(('lemma3', j))
        for j in range(2, n - 1):
            if j in rj and j + 1 in rj:
                if (rj[j] == rj[j + 1]) != ((n - j) in fk): bad.append(('fail', j))
        certM = []
        for M in range(4, n + 1):
            vec = [min(a, M) for a in A[:M - 3]]
            if certificate(vec, M):
                certM.append(M)
                if not fk: bad.append(('cert', M))
        print(f"n={n} j_checked={sorted(rj)} certificate_for_M={certM[:1]}..  problems={bad}")

main()
