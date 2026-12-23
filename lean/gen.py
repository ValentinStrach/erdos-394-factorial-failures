import sys
from math import factorial as F
M=int(sys.argv[1]); CH=int(sys.argv[2])
pairs=[(j,s) for j in range(M) for s in range(M) if j>=2 and s>=1 and j+s+1<=M]
def Qc(s,a):
    q=1
    for i in range(s): q*=a+1+i
    return q
def ok(j,s,a): return Qc(s,a)%F(j+s+1)==0 and all(Qc(t,a)%F(j+t)!=0 for t in range(s))
cert=lambda a:any(ok(j,s,a%F(j+s+1)) for j,s in pairs)
N=F(M); cs=[sum(cert(a) for a in range(lo,min(lo+CH,N))) for lo in range(0,N,CH)]
print(sum(cs),len(cs),cs)
