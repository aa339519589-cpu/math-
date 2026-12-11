"""Integer-only certificate replay using python-flint 0.9.0.
This certifies a finite variational inequality. There is no arithmetic transfer here.
"""
import argparse
import json
from fractions import Fraction as F
from pathlib import Path
from flint import fmpz_poly as P

K = 37
R = F(284,1000)
X = F(259,1000)
M = 10**6
z = F(49999,100000)-X


def trial(N, keep=None):
    data=json.loads(Path("certificates/weights_exact_trial.json").read_text())
    coef=data["coefficients"]
    ds=[F(a,M) for a in data["prices"]]
    assert len(coef)==1025 and len(ds)==16 and 0<ds[0]<=ds[-1]<1 and ds==sorted(ds)
    # Integer envelope and angular variable, with t=(j+1/2)/N.
    G=[2*N*M//(2*N+178*(2*j+1)) for j in range(N)]
    if keep is not None:
        assert 0 < keep <= N
        G[keep:] = [0]*(N-keep)
    Z=[50*(2*j+1)*M//(82*N+50*(2*j+1)) for j in range(N)]
    out=[]
    for r in range(N):
        if r+K>N:
            out.append((0,0,0))
            continue
        a,b=divmod(1024*(2*r+K),2*N)
        u,v,w=((2*N-b)*x+b*y for x,y in zip(coef[a],coef[a+1]))
        out.append((u*M**3,v*M,w))
    return ds,G,Z,list(zip(*out))


def energies(N, keep=None):
    ds,G,Z,c=trial(N, keep)
    A={p:P([g*g*t**p for g,t in zip(G,Z)]) for p in (0,2,3,4,5,6)}
    small={p:P([g*t**p for g,t in zip(G,Z)]) for p in (0,2,3)}
    def cross(u,v):
        c=P(list(reversed(u))).mul_low(v,N)
        return [int(c[N-1-r]) for r in range(N)]
    # Erasure coefficients, omitting the common factor h.
    d0=[sum(row) for row in zip(*(cross(u,v) for u,v in zip(c,small.values())))]
    d=[d0,cross(c[1],small[0]),cross(c[2],small[0])]
    base=A[0].pow_trunc(K-3,N)
    def quadratic(k,b,t):
        p=b.mul_low(A[0],N)
        q=p.mul_low(A[0],N)
        L={a:p.mul_low(A[a],N)*k for a in (2,3)}
        def pair(a,v):
            return (p.mul_low(A[a+v],N)*k+
                    b.mul_low(A[a]*A[v],N)*(k*(k-1)))
        L22,L23,L33=pair(2,2),pair(2,3),pair(3,3)
        val=[int(q[r])*u*u+2*int(L[2][r])*u*v+2*int(L[3][r])*u*w+
             int(L22[r])*v*v+2*int(L23[r])*v*w+int(L33[r])*w*w
             for r,(u,v,w) in enumerate(zip(*t))]
        assert min(val)>=0
        return p,val
    p,D=quadratic(K-1,base,d)
    _,I=quadratic(K,p,c)
    return ds,sum(I),D


def score(N,theta,ds,I,D):
    h=R/N
    assert I>0 and 2*X<theta<X+R and max(R,X)<F(49999,100000)
    m=len(ds)
    cuts=[theta-R+(X-theta+R)*i/m for i in range(m+1)]
    # A retained cell with index sum r has upper total (r+K-1)h.
    prefix=[0]
    for d in D:
        prefix.append(prefix[-1]+d)
    def cum(Y):
        stop=max(0,min(N,Y//h-(K-1)+1))
        return prefix[stop]
    q=F(cum(cuts[0]))
    for a,b,delta in zip(cuts,cuts[1:],ds):
        signal=cum(b)-cum(a)
        tail=cum(theta-a)-cum(theta-b)
        aux=F(49999,100000)-(theta-a)
        q+=(1-delta)*signal-(1-z)*(1/delta-1)*tail/aux
    assert cum(R)==sum(D)
    return K*h*q/I


if __name__=="__main__":
    ap=argparse.ArgumentParser()
    ap.add_argument('--n',type=int,default=16384)
    a=ap.parse_args()
    data=energies(a.n)
    for numerator in [53100,53150,53200,53225,53250,53275,53300,53350,53365,53400]:
        t=F(numerator,100000)
        v=score(a.n,t,*data)
        print('N',a.n,'theta',t,'floor(10^12 score)',(10**12*v)//1,'over_one',v>1)
