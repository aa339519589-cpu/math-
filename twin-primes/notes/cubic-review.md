# Independent audit of the cubic phase on rough shifted primes

The switching and convolution estimate below use the ordinary large sieve, the prime number theorem in progressions for logarithmic moduli, Bombieri–Vinogradov, and the dimension-one linear sieve. They do **not** estimate the cubic phase from above. The conclusion is a necessary bias under finiteness of twins and a conditional criterion, with no claim of an unconditional solution.

## Statement

Write \(B=2X+2\), \(d=5\) or \(6\), \(a=1/d\), and \(z=\lfloor B^a\rfloor+1\).
Let \(R\) comprise primes \(X<p\le2X\) with \(P^-(p+2)\ge z\), where \(P^-\)
is the smallest prime divisor. Let \(A\) count twin starts in \((X,2X]\)
and \(Q\) count \(p\in R\) with \(\Omega(p+2)=4\), including prime factors
with multiplicity. Put
\[
 C_2=\prod_{\ell>2,\ \ell\ {\rm prime}} (1-(\ell-1)^{-2}),\qquad
 U=\frac{2 C_2 X}{\log^2 X},\qquad
 W_d=\sum_{p\in R}-\Re \exp\!\left(\frac{2\pi i}{3}(\Omega(p+2)-1)\right).
\]
For sufficiently large \(X\), \(z\le X\) and \(z^d>B\).
Since \(\Omega(p+2)\in\{1,\ldots,d-1\}\), the phase is \(-1\) on
1 and 4 and \(1/2\) on all other possible values, including 5. Hence
\[
 W_d+\tfrac32 A=\tfrac12\#R-\tfrac32 Q.
\]
The analysis gives
\[
 \liminf_{X\to\infty}\frac{W_d+\tfrac32 A}{U}
 \ \ge\ 2\log(d/2-1)-6I_4(1/d)
 \ >\ \begin{cases}0.7216121358&d=5,\\0.9377116833&d=6.\end{cases} \tag{1}
\]
Thus a strict upper estimate \(W_6<0.9377\,U\) at arbitrarily large \(X\)
would imply infinitely many twins. This upper estimate is **not proved**.
In the fifth-root version, \(0.7218\) is above the established constant
and must not be inferred from (1).

## Lower bound for the rough set

Use the linear sieve on the sequence \(p+2\) for \(X<p\le 2X\) with local
densities \(g(\ell)=1/(\ell-1)\) at odd primes and \(g(2)=0\).
By Mertens,
\[
 V(y)=\prod_{\ell<y}(1-g(\ell))\sim 2e^{-\gamma} C_2/\log y.
\]
At level \(D=X^{1/2-\varepsilon}\) with fixed sufficiently small
\(\varepsilon>0\), the sum of absolute remainders is \(o(U)\) by
Bombieri–Vinogradov at both endpoints for residue \(-2\) and odd squarefree
moduli. For \(s=\log D/\log z\in(2,4)\) the lower function is
\(f(s)=2e^\gamma\log(s-1)/s\). Taking first \(X\to\infty\) and then
\(\varepsilon\downarrow0\) gives
\[
 \liminf\#R/U\ \ge\ 4\log(d/2-1).
\]
For example, the unweighted absolute-remainder formulation of the linear
sieve is stated in [Matomäki and Zuniga Alterman, Lemma 2.5](https://arxiv.org/abs/2405.19063).
Only this ordinary form of the sieve is needed.

## Switching and the volume coefficient

Each counted \(p\) with \(\Omega(p+2)=4\) has \(p+2=q_1q_2q_3q_4\)
with all \(q_i\) prime and at least \(z\). The number of products with a
repeated factor is
\[
 \ll \sum_{z\le q\le\sqrt B} X/q^2\ll X^{1-a}=o(U).
\]
For the other products use all ordered tuples divided by \(4!\).
Sift \(q_1q_2q_3q_4-2\) by the odd primes below \(w=X^{1/6}\).
They are all strictly smaller than \(z\) in either case. The actual prime
\(p>X\) always survives. Let \(Y\) be the number of ordered tuples with
product in \((X+2,2X+2]\), divided by \(4!\). Then
\[
 Y\sim I_4(a)\frac X{\log X},\qquad
 I_4(a)=\frac1{24}\int_{t_i\ge a,\ \sum_{i=1}^4t_i=1}
       \frac{dt_1\,dt_2\,dt_3}{t_1t_2t_3t_4},\quad
 t_4=1-t_1-t_2-t_3.
\]
Here the measure is in the first three coordinates. To see this, sum over
the fourth prime by the PNT with the first three fixed. If their product
is \(m\le (X+2)/z\), the count is uniformly
\((1+o(1))X/(m\log(X/m))\). In the remaining strip
\((X+2)/z<m\le B/z\) it is \(O(X/(m\log X))\), and the reciprocal mass of the
strip is \(o(1)\) by Mertens in the third prime with the first two fixed.
For the interior, reciprocal prime sums converge on fixed logarithmic
intervals to \(dt/t\). All exponents are bounded away from zero.
Replacing \(z\) by its logarithmic limit \(a\) introduces no boundary mass.

## Convolution estimate with endpoint control

This is a direct derivation so that no blanket assertion of
Bombieri–Vinogradov for arbitrary almost-prime sequences is needed.

Partition each \(q_i\) into consecutive intervals, starting at \(z\), of
multiplicative ratio \(1+\log^{-K}X\), say \(K=6\). Retain all boxes meeting
the product interval. Their union overcounts only products within
\(O(X\log^{-K}X)\) of its endpoints. An integer has at most 24 ordered
representations, by unique factorization. Thus the new mass is
\(Y+O(X\log^{-K}X)\), and it suffices to upper-sieve this enlarged sequence.
This avoids a remainder estimate with a sharp product restriction.

Fix a box. Write \(m=q_1q_2,\ n=q_3q_4\) and \(\alpha_m,\beta_n\) for
the numbers of ordered representations in the two pairs of intervals.
Then \(|\alpha_m|,|\beta_n|\le 2\), with dyadic lengths \(M,N\) satisfying
\(MN\asymp X\) and \(X^{1/3}\ll M,N\ll X^{2/3}\). For any odd modulus
\(h\le D\) with all prime factors below \(w\), all such \(mn\) are
coprime to \(h\). The discrepancy for \(mn\equiv 2\bmod h\) from the box
mass divided by \(\varphi(h)\) is bounded by
\[
 \frac1{\varphi(h)}
 \sum_{\substack{\chi\bmod h\\\chi\ne\chi_0}}
 |A(\chi)B(\chi)|,\qquad
 A(\chi)=\sum_m\alpha_m\chi(m),\quad B(\chi)=\sum_n\beta_n\chi(n).
\]
An induced character agrees **on this support** with its primitive
character. Summing first over \(h\) of conductor divisor \(r\) costs at most
\[
 \sum_{h\le D,\ r\mid h}\varphi(h)^{-1}
 \le \varphi(r)^{-1}\sum_{j\le D/r}\varphi(j)^{-1}
 \ll \log X/\varphi(r).
\]
The last estimate follows by expanding \(j/\varphi(j)=\sum_{k\mid j}\mu^2(k)/\varphi(k)\).
Enlarging the primitive conductor sum to all \(1<r\le D\) is permitted
after taking absolute values.

For any prescribed \(H\), split at \(r=\log^J X\) for \(J>H+4\).
At small conductors each of \(A,B\) factors into two sums over primes.
For nonprincipal primitive characters, Siegel–Walfisz and subtraction
of endpoint estimates bound even one of these sums by its coordinate
scale times \((\log X)^{-L}\) for every fixed \(L\), uniformly since each
coordinate is \(\gg X^{1/6}\). The sum over the small conductors is then
\(O_H(X\log^{-H}X)\) for \(L\) sufficiently large compared to \(J+H\).

For a large dyadic conductor block \(r\asymp R_0\), Cauchy and the
multiplicative large sieve bound the block by
\[
 \ll\frac{\log X}{R_0}
 \big((M+R_0^2)M(N+R_0^2)N\big)^{1/2}
 \ll(\log X)\left(X/R_0+X^{5/6}+R_0\sqrt X\right).
\]
Here the large sieve is applied with the usual \(r/\varphi(r)\) weight to
primitive characters. The last term is \(O(X^{1-\varepsilon})\), and
summing dyadically still gives \(O_H(X\log^{-H}X)\).
There are only \(O(\log^{4(K+1)}X)\) boxes, so choosing \(H>4(K+1)+3\)
gives \(o(U)\) total absolute remainder. In particular the convolution
argument does not need a theorem for well-factorable moduli beyond \(1/2\).

The same \(V(w)\) now occurs in the upper sieve with
\(s=\log D/\log w=3-6\varepsilon\) and \(F(s)=2e^\gamma/s\).
For fixed small positive \(\varepsilon\) and then \(\varepsilon\downarrow0\)
this yields \(\limsup Q/U\le4I_4(a)\), proving (1) up to arithmetic.

## Reproducible rational bounds

On the standard simplex \(\sum u_i=1\), \(u_i\ge0\), put
\(c=d-4\), \(t_i=(1+cu_i)/d\). The prefactor becomes \(d c^3/24\).
Each reciprocal is expanded as
\[
 (1+cu)^{-1}=\frac1{1+c}\sum_{j=0}^K
      \left(\frac{c}{1+c}(1-u)\right)^j+\text{error},
 \qquad 0\le\text{error}\le(c/(1+c))^{K+1}.
\]
All four truncated factors are in \([0,1]\), so telescope the product error.
The monomial integral is \(\prod i_j!/(\sum i_j+3)!\), allowing ordinary
polynomial convolution after absorbing factorials. For \(\log(d/2-1)\)
use the positive series \(2\operatorname{atanh}((d-4)/d)\).

~~~python
from fractions import Fraction as F
from math import comb, factorial

def bounds(d, K=72):
    c = d-4
    rho = F(c, c+1)
    P = [(-1)**i * factorial(i) * sum(comb(j,i)*rho**j for j in range(i,K+1))/(c+1)
         for i in range(K+1)]
    Q = [F(1)]
    for _ in range(4):
        R = [F(0)]*(len(Q)+K)
        for i, a in enumerate(Q):
            for j, b in enumerate(P):
                R[i+j] += a*b
        Q = R
    h = F(d*c**3, 24)
    lo = h*sum(y/factorial(r+3) for r,y in enumerate(Q))
    hi = lo+h*F(4,6)*rho**(K+1)
    v = F(d-4, d)
    L = 2*sum(v**(2*k+1)/(2*k+1) for k in range(K))
    return lo, hi, 2*L-6*hi

for d, num, bias in [(5,148863467,7216121358), (6,747637796,9377116833)]:
    lo, hi, b = bounds(d)
    assert num < 10**10*lo < 10**10*hi < num+1
    assert bias < 10**10*b
~~~

In particular \(I_4(1/5)\approx0.01488634672737\) and
\(I_4(1/6)\approx0.07476377962074\).
These numerical checks do not address the needed upper bound on \(W_d\).

