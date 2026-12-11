"""Rational lower bounds for notes/angular-transfer.md using angular.py's simplex bounds."""
from fractions import Fraction as F

from angular import fmt, lower_log, volume


def certificate(d, c):
    assert 5 <= d <= 6
    e = 4*c**3 - 3*c
    g = 16*c**5 - 20*c**3 + 5*c
    assert 0 <= c <= 1 and e < 0 and g <= c
    # L = (7/2) log 3 - 4 log(6/(d-1)).
    # By the atanh series the positive tail for log(s) starts at power 81.
    s = 6/(d-1)
    z = (s-1)/(s+1)
    upper = lower_log(s) + 2*z**81/(81*(1-z*z))
    L = F(7, 2)*lower_log(F(3)) - 4*upper
    I = {k: volume(d, k, N=100) for k in (2, 3, 4, 5)}
    H = c*L - F(10, 3)*((c-e)*I[4][1]+(c-g)*I[5][1])
    M = e*(1+I[4][0]) + c*(I[2][1]+I[3][1]) + g*I[5][int(g >= 0)]
    return L, H, M, H-M


if __name__ == '__main__':
    for d, c in [(F(16, 3), F(27, 50)), (F(134, 25), F(271, 500))]:
        L, H, M, K = certificate(d, c)
        print(d, c, 'L >=', fmt(L), 'H >=', fmt(H), 'M <=', fmt(M, True), 'K >=', fmt(K))
        assert K > F(11801, 10000)
        if d == F(134, 25):
            assert K > F(118021, 100000)
