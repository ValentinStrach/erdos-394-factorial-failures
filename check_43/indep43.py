# Independent check of t_k(n!) by nested windows (our own derivation), Python only.
import sys, re
from math import factorial, prod
def vfact(n,p):
    s=0
    while n: n//=p; s+=n
    return s
def primes(n): return [p for p in range(2,n+1) if all(p%d for d in range(2,int(p**.5)+1))]
def classes(n,k,p):
    """good x=m-1: v_p((x+k)!/x!) >= v_p(n!). Return list of (res, mod), disjoint."""
    e=vfact(n,p); L=1
    while p**L<=k: L+=1            # p^L > k >= p^(L-1)
    B=p**(L-1); out=[]
    for r in range(B):
        base=sum(k//p**i + ((r%p**i)+(k%p**i)>=p**i) for i in range(1,L))
        need=e-base
        if need<=0: out.append((r,B)); continue
        P=p**(L+need-1)            # need levels i=L..L+need-1, nested: only the top one matters
        for y in range(P-k,P):
            if y%B==r: out.append((y,P))
    return out
def tk(n,k):
    C=[classes(n,k,p) for p in primes(n)]
    C=[sorted(c) for c in C]; C.sort(key=lambda c: sum(1/q for r,q in c))
    best=[None]
    def dfs(i,res,mod):
        if best[0] is not None and res>=best[0]:
            return
        if i==len(C):
            if best[0] is None or res<best[0]: best[0]=res
            return
        for r,q in C[i]:
            # combine x=res mod mod, x=r mod q (coprime)
            inv=pow(mod,-1,q); x=res+mod*((r-res)*inv%q)
            dfs(i+1,x,mod*q)
    dfs(0,0,1)
    return best[0]+1, prod(len(c) for c in C)
n=int(sys.argv[1]); ks=range(2,n) if len(sys.argv)<3 else [int(a) for a in sys.argv[2:]]
for k in ks:
    t,c=tk(n,k); print(k,t,c,flush=True)
