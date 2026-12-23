import random, sys, bisect
CAP=int(sys.argv[5]) if len(sys.argv)>5 else 10**9
P=int(sys.argv[2]); J=int(sys.argv[3]); N=int(sys.argv[1]); random.seed(int(sys.argv[4]))
pr=[p for p in range(2,P+1) if all(p%q for q in range(2,int(p**.5)+1))]
def vfact(d,p):
    e=0
    while d: d//=p; e+=d
    return e
# table: for p, list of v_p(d!) for d=0..P
tab={p:[vfact(d,p) for d in range(P+1)] for p in pr}
def maxd(p,e): return bisect.bisect_right(tab[p],e)-1
fails=0; firstj={}
for it in range(N):
    n=random.getrandbits(400)
    e={p:0 for p in pr}; H=1; fj=None; s=0
    while H < J and s < P:
        s+=1; x=n+s
        for p in pr:
            if p> s+J+2 and x%p: continue
            while x%p==0: x//=p; e[p]+=1
        D=min(maxd(p,e[p]) for p in pr)
        h=D-s
        jj=max(H+1,2)
        if h-jj>=1 and jj+1+s<=CAP: fj=jj; break
        H=max(H,h)
    if fj is not None: fails+=1; firstj[fj]=firstj.get(fj,0)+1
print(N,fails,fails/N,sorted(firstj.items())[:30])
