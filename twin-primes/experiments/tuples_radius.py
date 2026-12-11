"""Rational check for the radius-two gain in notes/tuples.md."""
from fractions import Fraction as Q


def log_bounds(x):
    """Rigorous bounds via log(x)=a log(2)+log(x/2^a), x>=1."""
    def unit(t):
        assert 1 <= t <= 2
        b = (t-1)/(t+1)
        s = sum(2*b**(2*j+1)/(2*j+1) for j in range(16))
        return s, s+2*b**33/(33*(1-b*b))
    assert x >= 1
    a = 0
    while x >= 2:
        x /= 2
        a += 1
    return tuple(a*v + w for v, w in zip(unit(Q(2)), unit(x)))


n = 37
M = Q(3712,1000)
assert Q(n,n-1) * log_bounds(Q(n))[1] < M
delta = Q(1,1000000)
T, e = Q(1,50), Q(3,10000000)
Llo,Lhi = log_bounds(1+T/e)
Alo,Ahi = ((1+e/T)*L-1 for L in (Llo,Lhi))
Blo,Bhi = T/2-e*Ahi, T/2-e*Alo
Clo,Chi = ((1+e/T)**2*(1/e-1/(e+T))-2*(1+e/T)*L/T+1/T for L in (Lhi,Llo))
Dhi = Ahi-Blo/T-e*Clo
K = 2*(M/n)/(1+M/n)**2
assert Alo-19*Bhi > 0 and Dhi > 0
margin = (Alo-19*Bhi)**2 - M*Dhi - (M+delta)*K*Ahi**2 - delta*Chi
assert margin > Q(22,100)
print("M_37 <= 3.712, radius-two variational gain > 1/1000000, margin > 22/100")
