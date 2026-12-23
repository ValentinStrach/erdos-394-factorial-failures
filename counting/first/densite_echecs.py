"""Erdos 394 (variante n!) : part exacte des n en echec, lue modulo M!.

t_k(N) = plus petit m >= 1 tel que N divise m(m+1)...(m+k-1).
n est en echec si t_k(n!) = t_(k-1)(n!) - 1 pour un k, 2 <= k < n.
Formule de queue : t_(n-j)(n!) = j + 1 + S(j), S(j) = plus petit s >= 0 tel que
(j+s)! divise Q_s = (n+1)...(n+s). Echec <=> S(j) = S(j+1) pour un j >= 2, j + 2 <= n.
L'egalite S(j) = S(j+1) = s ne depend que de n modulo (j+s+1)!.

exact(M)  : compte par le theoreme chinois (loi des vecteurs D_s premier par premier, minimum).
direct(M) : enumeration naive des residus modulo M!, sans rien partager avec exact(M).
"""
import sys
from fractions import Fraction
from math import factorial


def echec(D):
    """D[s-1] = plus grand d <= M tel que d! divise Q_s."""
    vus = 1  # S(1) = 0
    for s, d in enumerate(D, 1):
        haut = d - s  # S(j) <= s pour j <= haut
        if haut - max(vus + 1, 2) >= 1:
            return True
        vus = max(vus, haut)
    return False


def exact(M):
    L = M - 3
    etat = {tuple([M] * L): 1}
    for p in [q for q in range(2, M + 1) if all(q % r for r in range(2, q))]:
        v = [0] * (M + 1)  # v[d] = exposant de p dans d!
        for d in range(1, M + 1):
            x, e = d, 0
            while x % p == 0:
                x //= p
                e += 1
            v[d] = v[d - 1] + e
        A = v[M]
        plus = [max(d for d in range(M + 1) if v[d] <= a) for a in range(A + 1)]
        q = p ** A
        loi = {}
        for r in range(q):
            a, D = 0, []
            for s in range(1, L + 1):
                x = (r + s) % q
                if x == 0:
                    a = A
                else:
                    while x % p == 0 and a < A:
                        x //= p
                        a += 1
                D.append(plus[a])
            D = tuple(D)
            loi[D] = loi.get(D, 0) + 1
        neuf = {}
        for a, na in etat.items():
            for b, nb in loi.items():
                c = tuple(map(min, a, b))
                neuf[c] = neuf.get(c, 0) + na * nb
        etat = neuf
    assert sum(etat.values()) == factorial(M)
    return sum(c for D, c in etat.items() if echec(D))


def direct(M):
    F = [factorial(i) for i in range(M + 1)]
    total = 0
    for n in range(F[M]):
        ok, avant = False, None
        for j in range(2, M):
            S, Q = None, 1
            for s in range(1, M - j + 1):
                Q *= n + s
                if Q % F[j + s] == 0:
                    S = s
                    break
            if S is not None and S == avant:
                ok = True
                break
            avant = S
        total += ok
    return total


if __name__ == "__main__":
    for M in range(4, int(sys.argv[1]) + 1):
        c = exact(M)
        print(f"M = {M} : {c} / {factorial(M)} = {Fraction(c, factorial(M))} = {c / factorial(M):.6f}", flush=True)
    for M in range(4, 10):
        assert exact(M) == direct(M), M
        print("enumeration directe identique, M =", M, flush=True)
