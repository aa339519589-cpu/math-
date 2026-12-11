#!/usr/bin/env python3
"""Rational enclosures for notes/parity.md. Python 3 standard library."""

from fractions import Fraction as F
from math import isqrt

N = 90


def logapprox(x):
    # 1 <= x <= 2. The omitted tail is at most
    # 2 * 3^(-2N-1) / (1 - 1/9) < 2^(-N).
    assert 1 <= x <= 2
    u = (x - 1) / (x + 1)
    return 2 * sum(u ** (2*i+1) / (2*i+1) for i in range(N))


def polynomial_log(x, u):
    # log(x) + log(1+u*t) for |t| <= 1, |u| <= 1/2
    return [logapprox(x)] + [-(-u) ** i / i for i in range(1, N)]


def kernel(a, b):
    # 1/(a+t)+1/(b-t)
    return [F((-1)**i, a**(i+1)) + F(1, b**(i+1)) for i in range(N)]


def integrate(*factors):
    coeff = [F(1)]
    for poly in factors:
        product = [F(0)] * (len(coeff) + len(poly) - 1)
        for i, a in enumerate(coeff):
            for j, b in enumerate(poly):
                product[i+j] += a*b
        coeff = product
    return 2 * sum(coeff[i] / (i+1) for i in range(0, len(coeff), 2))


def display(label, value):
    # Error proof in notes/parity.md. Integer floors and ceilings only.
    unit = 10**18
    radius = F(1024, 2**N)
    def fmt(i):
        return ('-' if i < 0 else '') + f'{abs(i)//unit}.{abs(i)%unit:018d}'
    lower = ((value - radius)*unit) // 1
    upper = -(((-value - radius)*unit) // 1)
    print(f'{label:12s} [{fmt(lower)}, {fmt(upper)}]')


def main():
    c = (F(isqrt(5 * 2**(2*N)), 2**N) - 1) / 4
    d = c + F(1, 2)
    l2 = logapprox(F(2))
    l32 = logapprox(F(3, 2))
    balanced = logapprox(F(11, 9))
    i3 = integrate(kernel(2, 3), polynomial_log(F(2), F(-1, 2))) / 3
    i4 = integrate(kernel(5, 5), polynomial_log(F(3, 2), F(1, 3)),
                   polynomial_log(F(3, 2), F(-1, 3))) / 6
    model = -1 + c*2*l2 + (1-c)*balanced + d*i3 + c*i4
    margin = c * 4*l32
    bfi_margin = c * F(7, 2) * logapprox(F(13, 7))
    for label, value in [
        ('c', c), ('d', d), ('I2', 2*l2), ('balanced', balanced),
        ('I3', i3), ('I4', i4), ('model', model),
        ('cS', margin), ('cS - model', margin - model),
        ('cS_BFI', bfi_margin), ('K_BFI', bfi_margin - model)
    ]:
        display(label, value)


if __name__ == '__main__':
    main()
