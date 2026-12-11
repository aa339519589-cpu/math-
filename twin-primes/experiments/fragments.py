"""Exact conditional layered scores with a cap on every prime fragment.
Requires python-flint. No floating point values enter the trial or score.
"""
import argparse
from fractions import Fraction as Q
from flint import fmpz_poly as P
from weights_exact import K,trial
from fine import R,fine

DEN=4096

def masses(n,cut):
    # L_j/P <= Dickman(j/cap) <= U_j/P for integer cap, radius h=R/n.
    cap=int(cut*n/R)
    assert 1<cap<n
    precision=10**15
    lower=[precision]*(cap+1)
    upper=[precision]*(cap+1)
    for j in range(cap,n):
        lower.append(max(0,lower[j]-(upper[j-cap]+j-1)//j))
        upper.append(upper[j]-lower[j+1-cap]//(j+1))
        assert lower[j+1] <= upper[j+1]
    # Keep a subinterval at the left of each cell of measure h*weight/DEN.
    return [DEN*a//precision for a in lower[1:]]


def moments(n,m,inside=None):
    _,g,z,c=trial(n)
    g1=[a*b for a,b in zip(g,m)]
    g2=[a*b for a,b in zip(g,g1)]
    def A(d,arr):
        return P([a*(b**d) for a,b in zip(arr,z)])
    law={i:A(i,g2) for i in [0,2,3,4,5,6]}
    def erase(i,arr):
        poly=P(list(arr)[::-1]).mul_low(A(i,g1),n)
        return [int(poly[n-1-j]) for j in range(n)]
    d0=[sum(v) for v in zip(erase(0,c[0]),erase(2,c[1]),erase(3,c[2]))]
    d=d0,erase(0,c[1]),erase(0,c[2])

    def gram(dim,base,a):
        left=base.mul_low(law[0],n)
        out=[int(t)*u*u for t,u in zip(left.mul_low(law[0],n),a[0])]
        out.extend([0]*(n-len(out)))
        for i,j,L,U in [(2,1,a[1],a[0]),(3,1,a[2],a[0]),
                       (2,2,a[1],a[1]),(2,3,a[1],a[2]),(3,3,a[2],a[2])]:
            poly=left.mul_low(law[i+(0 if j==1 else j)],n)*dim
            if j!=1:
                poly+=base.mul_low(law[i].mul_low(law[j],n),n)*(dim*(dim-1))
            mul=1 if i==j else 2
            for r,t in enumerate(poly):
                out[r]+=mul*int(t)*L[r]*U[r]
        assert len(out)==n and min(out)>=0
        return left,out
    base=law[0].pow_trunc(K-3,n)
    p,D=gram(K-1,base,d)
    _,I=gram(K,p,c)
    # Ordinary polynomial uses DEN^K, erased polynomial uses DEN^(K+1).
    if inside is not None:
        assert all(a<=b for a,b in zip(inside,m))
        g2=[a*a*b for a,b in zip(g,inside)]
        law={i:A(i,g2) for i in (0,2,3,4,5,6)}
        _,small=gram(K-1,law[0].pow_trunc(K-3,n),d)
        assert all(0<=a<=b for a,b in zip(small,D))
        return sum(I)*DEN,D,small
    return sum(I)*DEN,D


def run(n,cut):
    m=masses(n,cut)
    print("N",n,"requested fragment cap",cut,"actual cap",int(cut*n/R)*R/n,
          "last cell weight",m[-1],"denominator",DEN,flush=True)
    I,D=moments(n,m)
    for th,x in [(52500,2540),(52840,2570),(53167,2593),(53200,2595),
                 (53250,2600),(53300,2603),(53360,2608),(53365,2608),(53400,2611)]:
        fine(I,D,n,Q(th,100000),Q(x,10000),False)


if __name__=='__main__':
    ap=argparse.ArgumentParser()
    ap.add_argument('--n',type=int,default=65536)
    ap.add_argument('--cap',type=Q,nargs='+',default=[Q(13,100)])
    args=ap.parse_args()
    for cut in args.cap: run(args.n,cut)
