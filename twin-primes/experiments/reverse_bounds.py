"""Exact rational enclosures for the reverse Chen-switch constants in notes/reverse.md."""
from fractions import Fraction as F
from math import comb


def enclose(b, terms=36):
    assert F(1, 4) < b < F(2, 7) and terms % 2 == 0
    y = 1 - F(7, 2) * b
    z = (1 - 3*b) / b
    # L = 7 atanh(y). Bound remainder by a geometric series.
    L_lo = 7 * sum(y**(2*j+1)/(2*j+1) for j in range(terms))
    L_hi = L_lo + 7*y**(2*terms+1)/((2*terms+1)*(1-y*y))
    # T = 2 z^2 integral over u,v>=0, u+v<=1 of 1/((1+zu)(1+zv)).
    # Even total-degree truncations are upper bounds, odd ones lower bounds.
    T_lo = F(0)
    for k in range(terms+1):
        moment = sum(F(1, comb(k, i)) for i in range(k+1)) / ((k+1)*(k+2))
        partial = T_lo + 2*z*z*(-z)**k*moment
        if k == terms:
            T_hi = partial
        else:
            T_lo = partial
    return L_lo - T_hi, L_hi - T_lo


if __name__ == '__main__':
    scale = 10**9
    for value in ('0.255', '0.26', '0.27', '0.2736757', '0.2736758'):
        lo, hi = enclose(F(value))
        print(value, 'lower floor, upper ceiling in units 1e-9:', int(lo*scale//1), int(-(-hi*scale//1)))
