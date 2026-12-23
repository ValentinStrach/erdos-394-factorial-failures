import sys
sys.argv=['x','3','2']
exec(open('indep43.py').read().split("n=int(sys.argv[1])")[0])
from math import factorial
from math import prod
good=[]
for n in range(3,int(sys.argv_lim) if False else 31):
    T={1:factorial(n)}
    for k in range(2,n): T[k]=tk(n,k)[0]
    if all(T[k]<T[k-1]-1 for k in range(2,n)): good.append(n)
print(good)
