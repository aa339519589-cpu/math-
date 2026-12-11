"""Exact 37-dimensional lower score for the conditional EH calculation.
Requires python-flint for the convolution step. No floating point operations.
"""
from fractions import Fraction as F
from math import isqrt
from weights_exact import energies, K

N = 131072
R = F(28339,100000)
X = F(2593,10000)
theta = F(53167,100000)
cap = F(49999,100000)


def fine(I, D, N=N, theta=theta, X=X, require=True):
    assert I > 0 and len(D)==N and min(D)>=0 and 2*X<theta and R<cap
    h=R/N
    # Grid indices here are the UPPER endpoints (cell index sum plus K-1).
    def mass(j):
        assert K-1<=j<=N
        return D[j-(K-1)]
    assert sum(mass(j) for j in range(K-1,N+1))==sum(D)
    H=theta//h
    x0=H-N
    last=X//h
    assert x0 < last and H-last>last
    scale=10**12
    # Accumulate a lower bound on the score by rounding down each summand.
    net=scale*sum(mass(j) for j in range(K-1,x0+1))
    dp=1
    unit=10**8
    for j in range(x0+1,last+1):
        y=H-j+1
        assert y>last
        s=mass(j)
        cost=(1-cap+X)*mass(y)/(cap-h*y)
        if s:
            dp=max(dp,min(unit,isqrt((unit**2*cost)//s)))
        else:
            dp=unit
        delta=F(dp,unit)
        gain=(1-delta)*(s-cost/delta)
        net+=(scale*gain)//1
    print('N',N,'threshold',theta,'layers',last-x0,'radius',R,'max test',X)
    q=K*h*net/(I*scale)
    print('floor(10^12 score)',(10**12*q)//1)
    if require:
        assert q>1
    return q

if __name__=='__main__':
    _,I,D=energies(N)
    fine(I,D)
