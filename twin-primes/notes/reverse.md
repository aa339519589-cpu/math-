# Consequences of a last twin prime

This is a backward attack. Section 1 quantifies a class of factorizations forced in *every* sufficiently large dyadic interval if the twins stop. Sections 2–4 isolate a signed correlation that would then have an exact nonzero limiting value. Neither calculation contradicts that hypothesis. No novelty claim is made.

Throughout,
\[
 C_2=\prod_{\ell>2}\left(1-\frac{1}{(\ell-1)^2}\right),
 \quad \mathfrak S=2C_2,\qquad M(x)=\mathfrak S x/(\log x)^2
\]
with products over primes. Write \(P^-(m)\) for the least prime factor of \(m>1\).

## 1. Forcing a balanced semiprime

Let \(1/4<b<2/7\), \(z=x^b\). Let \(N_1(x)\) count primes \(x<p\le 2x\) with \(p+2\) prime. Let \(N_2(x,b)\) count those with \(p+2=qr\), \(z\le q<r\) primes. Then
\[
 \liminf_{x\to\infty}\frac{N_1(x)+N_2(x,b)}{M(x)}
 \ \ge\ L(b)-T(b),\quad
 L(b)=\frac72\log\frac{4-7b}{7b},\quad
 T(b)=\frac23\iint_{u,v,w\ge b,\ w=1-u-v}\frac{du\,dv}{uvw}.
 \tag{1}
\]
Thus if the twins stop, the liminf for \(N_2/M\) alone exceeds 0.05179 at \(b=0.27\) and exceeds \(9.9\cdot10^{-7}\) at \(b=0.2736757\). In particular this constrains the two factors individually, as the larger one is at most \((2x+2)x^{-b}\). The same proof works for \(p-2\). The two one-sided counts do not imply simultaneous factorizations of both neighbors.

**Lower sieve.** On the sequence \(p+2\) use the dimension-one lower linear sieve in Iwaniec's well-factorable form, sifting out primes below \(z\). The local density for an odd prime \(\ell\) is \(1/(\ell-1)\), and at 2 it is zero. The product of the local survival factors is asymptotic to \(\mathfrak S e^{-\gamma}/\log z\) by Mertens' theorem. The progression errors have fixed residue \(-2\). Use level \(D=x^\theta\) with fixed \(2b<\theta<4/7\), by Bombieri–Friedlander–Iwaniec for well-factorable weights at the two endpoints. For the precise scope see [Maynard, Theorem B](https://arxiv.org/abs/2006.06572) and [Pascadi, Definition 5.1 and start of §5.2](https://arxiv.org/abs/2505.00653), which explicitly distinguish the lower weights from the upper weights. Here we use the standard linear sieve theorem with well-factorable error term (Iwaniec, *A new form of the error term in the linear sieve*, Acta Arith. 37 (1980), 307–320). First let \(x\to\infty\) for fixed sieve approximation parameters, then let the approximation error tend to zero. With \(s=\theta/b\in(2,4)\), the lower function is \(f(s)=2e^\gamma\log(s-1)/s\). The lower liminf of the sifted count divided by \(M(x)\) is at least
\[
  e^{-\gamma} f(\theta/b)/b = (2/\theta)\log(\theta/b-1).
\]
Taking \(\theta\uparrow 4/7\) gives \(L(b)\). The exponent \(4/7\) itself need not be admissible.

**Switch.** For sufficiently large \(x\), \(z^4>2x+2\), so at most three factors survive. Repeated factors cost \(O(\sum_{z\le j\le\sqrt{2x+2}}(2x+2)/j^2)=o(M(x))\). To upper-bound the contribution from three distinct primes, switch to ordered triples \(q,r,t\ge z\) with \(x+2<qrt\le 2x+2\) and sieve \(qrt-2\) for primality. Divide by six. The total unsifted ordered mass is
\[
 (1+o(1))\frac{x}{\log x}
 \iint_{u,v,w\ge b,\ w=1-u-v}\frac{du\,dv}{uvw}.
\]
Indeed, for the first two primes use the harmonic prime measures \(du/u,dv/v\) in log-base-\(x\) coordinates, and apply the prime number theorem to the last interval of length \(x/(qr)\), giving the remaining \(1/(w\log x)\). The region boundary has measure zero, and a strip of width \(O(1/\log x)\) has negligible contribution by the prime number theorem or a fixed-width sandwich.

The same local densities apply. Use the upper linear sieve at level \(D'=x^{1/2-\epsilon}\) and sifting limit \((D')^{1/2}\). Every prime output under consideration survives. Here \(F(2)=e^\gamma\), giving a factor \((2/(1/2-\epsilon)+o(1))\mathfrak S/\log x\) on the unsifted mass. Taking \(\epsilon\downarrow0\) gives \(4/6\) times the integral in (1) after normalization.

**Distribution for the switch.** The following details justify the use of level \(1/2-\epsilon\). Enlarge the ordered region to a disjoint union of all multiplicative grid boxes of ratio \(1+(\log x)^{-2}\) meeting it, starting at \(z\). This changes the total mass by \(o(x/\log x)\), by the same integral or a fixed-width sandwich. The number of boxes is \(O((\log x)^9)\). In each box single out \(q\asymp U\) and put \(rt\asymp V\). Then \(UV\asymp x\), \(U,V\gg x^b\), and each sequence has coefficients bounded by two. Uniformly in the box, the sum over odd \(d\le D'\) of absolute progression errors at 2 saves any fixed log power over \(x\), as follows.

* Expand by characters. In the principal term, replacing the mass coprime to \(d\) by the total costs \(O(x^{1-b}(\log x)^{O(1)})\) summed with \(1/\varphi(d)\), since for each triple the missing moduli are multiples of one of its three prime factors, all at least \(x^b\).
* Write \(d=hc\) with \(c>1\) the primitive conductor. Factor out \(1/\varphi(h)\) using \(\varphi(hc)\ge\varphi(h)\varphi(c)\), retaining the coprimality restriction to \(h\) in the two coefficients. For \(c\le(\log x)^K\), Siegel–Walfisz on the single prime gives arbitrary log savings. Removing the primes dividing \(h\) from that interval costs \(O(\log x)\) per character before multiplying by the other mass. The conductor range and the sum of \(1/\varphi(h)\) cost only powers of log.
* For fixed \(h\) and primitive conductors \(c\asymp R>(\log x)^K/2\), Cauchy–Schwarz and the multiplicative large sieve give, before the \(1/\varphi(h)\) factor, a bound
\[
 \ll R^{-1}\sqrt{(U+R^2)(V+R^2)UV}
 \ll x/R+x^{1-b/2}+R\sqrt x.
\]
Here the character weight \(1/\varphi(c)\) is bounded by \(O(1/R)\) times the large sieve weight \(c/\varphi(c)\). Sum over dyadic blocks and \(h\) using \(\sum_{h\le x}1/\varphi(h)\ll\log x\). Since \(R\le D'\), taking \(K\) large suffices.

All boxes can therefore be summed before the sieve is applied. This completes the derivation of (1).

**Certificate.** Put \(y=1-7b/2\), \(a=(1-3b)/b\). Since \(u+v+w=1\), symmetry replaces \(1/(uvw)\) under the integral by \(3/(uv)\). Hence
\[
 L=7\operatorname{atanh}(y),\qquad
 T=2a^2\int_{s,t\ge0,\ s+t\le1}\frac{ds\,dt}{(1+as)(1+at)}.
\]
The terms of total degree \(k\) in the integrand alternate, with absolute values decreasing pointwise since \(a(s+t)<1\). The moment of \(s^it^{k-i}\) is \(i!(k-i)!/(k+2)!\). [The rational computation](../experiments/reverse_bounds.py) bounds both remainders without floating point. For \(b=0.2736758\) the resulting difference is already negative. This numerical sign change limits this particular lower bound, not the actual factorization count.

## 2. An exact complementary divisor transform

Write \(\lambda(n)=(-1)^{\Omega(n)}\), and \(\omega(n)\) for the number of distinct prime factors. For \(n>1\) and \(e\mid n\), set
\[
 w_n(e)=\lambda(e)2^{\omega((e,n/e))},\qquad
 D_Y(n)=\sum_{e\mid n}w_n(e)\log^+(Y/e),\qquad
 R_Y(n)=\lambda(n)D_{n/Y}(n),
\]
where \(\log^+u=\max(\log u,0)\) and \((a,b)=\gcd(a,b)\). Then for every positive \(Y\),
\[
 D_Y(n)-R_Y(n)=P(n):=
 \begin{cases}
 \log \ell & n=\ell^{2j+1},\ \ell\text{ prime},\ j\ge0,\\
 0 & \text{otherwise}.
 \end{cases} \tag{2}
\]
Indeed, complementing the divisor uses \(w_n(n/e)=\lambda(n)w_n(e)\), leaving \(\sum_{e\mid n}w_n(e)\log(Y/e)\). The generating polynomial \(\sum_{e\mid n}w_n(e)e^{-s}\), where \(e^{-s}\) means the divisor raised to the power \(-s\), factors over \(\ell^a\Vert n\) with factors
\[
 1+2\sum_{j=1}^{a-1}(-t)^j+(-t)^a
 =(1-t)\sum_{j=0}^{a-1}(-t)^j,\qquad t=\ell^{-s}.
\]
The product vanishes at zero and its derivative there is \(P(n)\). Even powers must be omitted. A second useful expansion is
\[
 D_Y(n)=\sum_{bd\le Y}\mu(b)\lambda(d)
 1_{b^2d\mid n}\log(Y/(bd)). \tag{3}
\]
Indeed at fixed \(e=bd\) the sum of \(\mu(b)\lambda(e/b)\) over \(b\mid(e,n/e)\) is \(w_n(e)\). This square correction is essential for complete multiplicativity in the complement.

## 3. What the unsigned and mixed averages determine

Use \(\langle G\rangle=x^{-1}\sum_{x<n\le2x}G(n)\) and let a prime on a function mean evaluation at \(n+2\), not differentiation. Fix \(0<\eta<1/2\). For sufficiently large fixed \(B=B(\eta)\) and
\[
 x^\eta\le Y,Z\le \sqrt x/(\log x)^B,
\]
one has
\[
 \langle D_Y D_Z'\rangle=\mathfrak S+o(1),\qquad
 \langle P D_Z'\rangle=\mathfrak S+o(1),\qquad
 \langle D_Y P'\rangle=\mathfrak S+o(1). \tag{4}
\]

**Counting the divisibility conditions.** In the first average insert (3) twice. For moduli \(q=b^2d, r=c^2f\), the joint density by CRT is \(1_{(q,r)\mid2}/[q,r]\), where brackets denote lcm. The total error after division by \(x\) is \(O(YZ\log^4 x/x)\).

For the second and third averages, replacing \(P\) by the logarithmic prime weight costs \(o(1)\) by the divisor bound, since \(|D_Y(n)|\le \tau(n)^2\log Y\) and the prime powers with exponent at least three are sparse. A modulus \(q=b^2d\) then has expected density \(1_{(q,2)=1}/\varphi(q)\) for either sign of the shift. First truncate \(b\le H=(\log x)^{10}\). The discarded actual contribution is bounded by
\[
 \ll x^{-1}\log^2 x\sum_{H<b\le Y}\sum_{d\le Y/b}\big(x/(b^2d)+1\big)
 \ll (\log x)^3/H+Y(\log x)^3/x,
\]
and similarly for the expected contribution by \(q/\varphi(q)\ll\log(2q)\). The remaining moduli are \(\le HY\) with multiplicities at most \(H\). Apply the usual Bombieri–Vinogradov theorem with a log saving exponent of 20, and choose \(B\) larger than the corresponding level loss plus 11 (and at least 12). This justifies the density substitution, including for the translated interval. The argument with \(Z\) is identical.

**Evaluation of the densities.** For each side carrying a divisor weight, first replace \(\log^+(Y/(bd))\) by the Dirichlet variable \((bd)^{-s}\), summing over all \(b,d\ge1\), and similarly for \(t\) on the other side. Initially take the real parts positive. In the one-variable density sum, factor out \(1/\zeta(1+s)\). In the two-variable sum factor out \(1/(\zeta(1+s)\zeta(1+t))\). The residual series is absolutely convergent in a neighborhood of zero, even with absolute coefficient weights \((bd)^{1/8}\) and \((cf)^{1/8}\). Indeed, at each odd prime \(\ell\), the first-order terms are \(-\ell^{-1-s}\) and, when present, \(-\ell^{-1-t}\), up to terms with total absolute local weight \(O(\ell^{-2+2/8})\). This follows from (3), since \(b\) costs a square in the density, \(1/(\ell-1)=1/\ell+O(\ell^{-2})\), and odd primes cannot divide both shifted integers. Division by the corresponding Euler factors cancels those first-order terms. At 2 the compatible exponents have minimum at most one, so the two local series still converge absolutely there.

To compute the unfactored local values at zero, use the polynomial in §2. At each prime its value is the indicator that the argument is a unit. Equivalently one averages the local divisibility indicators in (3) over uniformly chosen residues modulo growing prime powers. In the two-variable case this gives the probability that both \(n,n+2\) are units, namely \(1-2/\ell\) at odd primes and \(1/2\) at 2. In the one-variable case condition on the prime-weighted argument being a unit, giving \((\ell-2)/(\ell-1)\) at odd primes and 1 at 2. Dividing by the factored Euler terms at zero gives in both cases 2 at 2 and \(1-(\ell-1)^{-2}\) elsewhere.

Finally restore the original logarithmic cutoffs by coefficient convolution. Each inverse zeta factor supplies a copy of
\[
 J(T)=\sum_{j\le T}\frac{\mu(j)}{j}\log(T/j)\longrightarrow1,
\]
bounded uniformly in \(T>0\), with value zero below 1. This is the ordinary prime number theorem with classical zero-free-region error, by partial summation or differentiation of \(1/\zeta(1+s)\) at zero. Indeed the error gives convergence of both \(\sum\mu(j)/j\) and \(\sum\mu(j)\log(j)/j\) with tails smaller than every inverse log power, and their values are 0 and \(-1\). For example the one-variable result is \(\sum_h c_h J(Y/h)\) for residual coefficients \(c_h\). Absolute convergence and dominated convergence prove (4).

## 4. A forced signed determinant sum

Combining (2) and (4) gives the unconditional identity with asymptotic error
\[
 \langle R_Y R_Z'\rangle
   =\frac{(\log x)^2}{x}N_1(x)-\mathfrak S+o(1). \tag{5}
\]
Here prime powers again cost \(o(1)\) and \(N_1(x)\ll x/(\log x)^2\) by the ordinary upper-bound sieve, justifying the replacement of log weights. The same expansion gives \(\langle P R_Z'\rangle=\mathfrak S-\langle PP'\rangle+o(1)\).

In particular, a last twin forces, uniformly in the displayed range of cutoffs,
\[
 \frac1x
 \sum_{\substack{x<dm\le2x,\ ek-dm=2\\m>Y,\ k>Z}}
 \lambda(m)\lambda(k)\,
 2^{\omega((m,d))+\omega((k,e))}
 \log(m/Y)\log(k/Z)
 \longrightarrow -\mathfrak S. \tag{6}
\]
All variables here are positive integers. This follows by complementing in \(R_Y\). The left side has no primality condition. If it exceeded \(-\mathfrak S+\delta\) along an unbounded sequence for any fixed \(\delta>0\), (5) would prove a positive lower proportion of the predicted twins along that sequence. This sufficient target is stronger than infinitude alone.

**Where the attempted contradiction fails.** In the sector \(mk\ll x/(\log x)^A\), counting \(d,e\) by CRT after resolving the gcd factors is tempting. At the largest permitted cutoffs, however, even the basic congruences \(m\mid n, k\mid n+2\) typically have period comparable to or larger than the averaging interval. One cannot sum a unit endpoint error over all such pairs. In the opposite parametrization, fixing \(d,e\) gives two affine arguments for Liouville with divisor-dependent weights. A logarithmic two-point correlation theorem for fixed affine arguments supplies neither the uniformity across these coefficients nor the natural-density weighted error in (6). Ordinary cancellation for the unweighted pair also cannot be substituted for this weighted statement.

A useful check on localization is that if \(Y_1,Y_2,Z_1,Z_2\) are all in the range of (4), then
\[
 \langle(R_{Y_1}-R_{Y_2})(R_{Z_1}'-R_{Z_2}')\rangle=o(1)
\]
unconditionally. Both differences are differences of short divisor sums by (2). More generally the same holds for fixed positive power cutoffs with \(\max Y_i\max Z_j\le x/(\log x)^6\), by the CRT part alone. Thus differences supported on the accessible side cannot by themselves give the needed lower bound for the absolute level in (6). Neither the forced semiprime count in (1) nor this cancellation controls the remaining large-divisor correlation.
