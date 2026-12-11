# A parity perturbation invisible to several distribution tests

**Scope.** This is a limitation for weighted surrogate arguments. It does not model every property of primes, and does not assert that a last twin prime exists. It demonstrates why a collection of absolute estimates, including an almost full level of distribution at the shifted divisibility class, cannot by themselves imply the [one-sided test](parity.md) for general nonnegative weights. The argument below is analytic, without a Lean formalization. No novelty is claimed.

## Statement

Use \(I=(X/2,X]\), \(L=\log X\), \(\ell=\log L\),
\(w=\exp(\ell^2)\), \(Y=\exp(\sqrt L)\),
\(R_Y(n)=1_{P^-(n)>Y}\), with \(P^-(1)=\infty\), and \(\lambda(n)=(-1)^{\Omega(n)}\).
All weights are defined on this dyadic block. Put
\[
 C(n)=\Lambda_w(n-2)
 =\prod_{q\le w}\frac{q}{q-1}\ \mathbf 1_{(n-2,\prod_{q\le w}q)=1},
 \qquad b(n)=C(n)\bigl(1+\lambda(n)R_Y(n)\bigr),
\]
where \(q\) is prime. The indicator is taken once. The weight \(b(n)\) represents the proposed logarithmic mass at the first position \(n-2\). In particular \(0\le b\le 2C\ll\ell^2\) and **\(b(n)=0\) for every prime \(n\in I\)** at sufficiently large \(X\).

The following properties hold simultaneously. Let \(\mathfrak S=2\prod_{q>2}(1-1/(q-1)^2)\).

1. The two weights agree pointwise on all \(n\) with even a single prime factor \(\le Y\), hence on every term selected by small divisor bands below \(Y\). Moreover
   \[
   \sup_{|F|\le1}\left|\sum_{n\in I} F(n)(b(n)-C(n))\right|
    =(\mathfrak S e^{-\gamma}+o(1))\frac{X}{2\sqrt L}.
   \tag{A}
   \]
   Here \(F\) need not be multiplicative.
2. For any fixed \(A>0\) one has
   \[
   \sum_{\substack{d\le X\exp(-\sqrt L\,\ell^2)\\ d\ \rm odd}}
    \left|\sum_{\substack{n\in I\\d\mid n}} b(n)-\frac{X}{2\varphi(d)}\right|
     \ll_A X L^{-A}.
   \tag{B}
   \]
   This concerns the single shifted class \(-2\bmod d\) in the variable \(n-2\).
3. For every fixed \(A>0\) and \(0<\varepsilon<1/2\),
   \[
   \sum_{d\le X^{1/2-\varepsilon}}
    \max_{(a-2,d)=1}
    \left|\sum_{\substack{n\in I\\n\equiv a\bmod d}}b(n)
       -\frac{X}{2\varphi(d)}\right|
     \ll_{A,\varepsilon} X L^{-A}.
   \tag{C}
   \]
4. For the specific \(f_X\), \(N=\mathfrak S X/(2L^2)\) and \(I_j\) of [parity.md](parity.md), the signed error has a nonzero limit
   \[
   \frac{\sum_{n\in I}(b(n)-C(n))\Re f_X(n)}{LN}
    \ \longrightarrow\
      1+c\log4+(1-c)\log(11/9)-d_0 I_3+c I_4>1.24,
   \tag{D}
   \]
   where \(c=(\sqrt5-1)/4\), \(d_0=c+1/2\). The threshold of the test, even with its stronger lower sieve input, is less than 0.77.

## Proof of (A) and (D)

The supremum in (A) equals \(\sum_{I} C(n)R_Y(n)\) by taking \(F=\lambda\). The forbidden residues of \(n\) are \(0\bmod 2\), both \(0,2\bmod q\) for \(2<q\le w\), and \(0\bmod q\) for \(w<q\le Y\). The local product including the normalization of \(C\) is
\[
 2\prod_{2<q\le w}(1-1/(q-1)^2)\prod_{q\le Y}(1-1/q).
\]
To justify the product by elementary inclusion-exclusion, truncate the two Bonferroni bounds at consecutive orders \(m,m+1\) with \(m=\lceil K\ell\rceil\). The reciprocal sum of forbidden residues is at most \(2\ell\) for large \(X\), by Mertens. The first omitted elementary symmetric sum is at most \((2\ell)^m/m!\), smaller than any prescribed power \(L^{-A}\) by choosing \(K\) large in terms of \(A\). The rounding errors on counting residue classes total \(O((2Y)^{m+2})=X^{o(1)}\). Mertens' product formula gives (A).

On the support of \(f_X\), \(R_Y(n)=1\) eventually. Thus (D) follows from the row counts in §3 of [parity.md](parity.md) with an additional factor \((-1)^k\) on row \(k\). The proof there uses \(w=L^{B_0}\), so a change of cutoff requires justification. For \(w=\exp(\ell^2)\), use the same final-prime decomposition and the ordinary Bombieri–Vinogradov theorem in place of Siegel–Walfisz. In detail, for each fixed prefix product \(r\), the last prime has interval endpoints at least \(X^{1/5}\) and at most \(X/r\), so all moduli \(a\le\exp(K\ell^3)\) lie below the admissible level at either endpoint. The sum over odd \(a\mid\prod_{q\le w}q\) up to this limit of the absolute progression errors is \(\ll_{A,K} X/(rL^A)\). Sum over prefixes by the bounded reciprocal mass. The same two dimension-one sieve bounds now have parameter \(K\ell\to\infty\). Equivalently, use only \(a\le w^B\) with arbitrarily large fixed \(B\) and take \(B\to\infty\) after \(X\to\infty\). Repeated factors cost \(O(X^{4/5}\ell^2)\). This proves (D), with the numerical inequality following from the rational enclosures there.

## A uniform mean-value lemma

Write \(h(n)=\lambda(n)R_Y(n)\). For all
\(\exp(\sqrt L\,\ell^2)\le M\le X\), for any fixed \(A>0\) and \(0<\eta<1/2\),
\[
 \sum_{v\le M^{1/2-\eta}}\tau(v)
 \max_{(t,v)=1}\left|\sum_{\substack{M/2<m\le M\\m\equiv t\bmod v}} h(m)\right|
 \ll_{A,\eta} M L^{-A}.
 \tag{E}
\]
Here \(h\) depends on \(X\), including when the summation variable is at scale \(M\).

We give details to track this dependence. For any \(M^{1/4}\le U\le M\) and fixed \(A,B>0\),
\[
 \max_{v\le L^B}\ \max_{(t,v)=1}
 \left|\sum_{\substack{m\le U\\m\equiv t\bmod v}} h(m)\right|
 \ll_{A,B} U L^{-A}.
 \tag{F}
\]
Use the exact Dirichlet convolution \(h=\lambda * (\mu^2\,\mathbf 1_{P^+\le Y})\), verified at each prime. For the squarefree smooth factor \(s\le\sqrt U\), apply Siegel–Walfisz for \(\lambda\) to the cofactor in the reduced residue \(ts^{-1}\bmod v\), omitting \((s,v)>1\). This version follows from the classical Siegel–Walfisz estimate for \(\mu\) by \(\lambda=\mu*\mathbf 1_{\rm squares}\), splitting off squares larger than the square root of the summation limit trivially. In this use \(\log(U/s)\gg\sqrt L\), so arbitrary fixed savings in \(L\) are available, and \(\sum_{s\le U}1/s\ll L\). For larger \(s\), a Rankin bound yields
\[
 \sum_{\substack{s>\sqrt U\\P^+(s)\le Y}}\frac{\mu^2(s)}s
 \le U^{-1/(2\log Y)}\prod_{q\le Y}(1+q^{-1+1/\log Y})
 \ll e^{-\ell^2/8}(\log Y)^{e}=O_A(L^{-A}),
\]
where \(q^{1/\log Y}\le e\). This proves (F).

Use [Granville–Shao, Theorem 2.1](https://arxiv.org/abs/1706.05710v1) in its quantitative form. The function \(h\) is 1-bounded and completely multiplicative, hence in their class \(\mathcal C\). Its prime restriction is \(-1_{\mathbb P}\) except at primes \(\le Y\). On scales \(M/2\) and \(M\) the error for those initial primes summed over moduli up to \(\sqrt M\) is \(O(Y\sqrt M)=O_A(ML^{-A})\). For clarity about the parameters of that theorem, take its requested exponent \(A'\) arbitrarily large, \(\gamma>2A'+6\) fixed, and \(B'>A'+5\) sufficiently large that the prime Bombieri–Vinogradov theorem applies through \(\sqrt M/(\log M)^{B'}\) on the entire range from \(M/(\log M)^\gamma\) to \(M\), with additional log savings. This supplies (2.1), including the divisor \(\log(M/y)\) there. The same reasoning works with \(M\) replaced by \(M/2\). Condition (2.2) follows from (F) at logarithmic moduli and the trivial bound \(O(U/v+1)\) on a reduced class for larger moduli. Its subtracted coprime average is also negligible, since imposing \((m,v)=1\) removes at most \(O(U\log v/Y)\) nonzero terms for \(v\le M\), by the support condition. The mean with \(v=1\) in (F) thus also removes the principal term from the resulting Bombieri–Vinogradov estimate, using \(\sum_{v\le M}1/\varphi(v)\ll\log M\).

As \(\log M\gg\sqrt L\), this proves (E) without \(\tau(v)\) with any desired log power. Include the divisor weight by Cauchy–Schwarz using the trivial bound \(O(M/v)\) on each class and \(\sum_{v\le M}\tau(v)^2/v\ll(\log(2M))^4\).

## Distribution of the base model

For both (B) and (C) first treat \(C(n)\) with \((a-2,d)=1\). In (B) take \(a=0\). In the progression \(n\equiv a\bmod d\) primes \(q\le w\) dividing \(d\) never divide \(n-2\). At the remaining primes there is one forbidden residue. Truncate inclusion-exclusion at \(m=\lceil K\ell\rceil\) as before, with \(K\) sufficiently large in terms of the requested savings. For any fixed \(A'>0\) the result is
\[
 \sum_{\substack{n\in I\\ n\equiv a\bmod d}}C(n)
 =\frac{X}{2d}\prod_{\substack{q\mid d\\q\le w}}(1-1/q)^{-1}
  +O_{A'}\left(\frac{X}{dL^{A'}}+\ell^2 w^{m+2}\right).
\]
The primes \(q\mid d\) above \(w\) account for a relative factor \(1+O(L/w)\), which permits replacing the main term by \(X/(2\varphi(d))\). The total errors suffice even for (B), since \(\log(w^{m+2})=O_K(\ell^3)=o(\sqrt L\,\ell^2)\). The same truncation of \(C\) inside sums with an extra factor bounded by 1 costs the same error bound: the absolute pointwise truncation error is bounded by the difference between the two Bonferroni bounds. In particular it suffices to treat \(C(n)h(n)\) by a signed sum over squarefree \(e\mid\prod_{q\le w}q\), \(e\le E=w^{m+2}\), requiring \(n\equiv2\bmod e\), with coefficients of magnitude \(O(\ell^2)\).

## Distribution of the perturbation

For (B), put \(n=dm\). If \(h(d)=0\) there is no contribution. Otherwise \(d\) is coprime to every \(e\) in the expansion. Even \(e\) make \(n\) even so contribute zero. For odd \(e\) sum \(h(m)\) in the reduced class \(2d^{-1}\bmod e\). Applying (E) with \(M=X/d\), for example \(\eta=1/4\), is permitted since \(E\le M^{1/4}\) uniformly. This costs \(O_{A'}(\ell^2 X/(dL^{A'}))\) after summing over all \(e\). Summing over \(d\) proves (B).

For (C), fix a maximizing residue \(a\) at each \(d\), and put \(g=(a,d)\), \(r=d/g\). Write \(n=gm\). Again we may assume \(h(g)\ne0\), so \((g,e)=1\), and \(e\) odd. Also \((e,r)=1\) is necessary by \((a-2,d)=1\). The constraints
\[
 m\equiv a/g\bmod r,\qquad m\equiv 2g^{-1}\bmod e
\]
combine into one reduced class modulo \(v=er\). For fixed \(g\) and \(v\) at most \(\tau(v)\) pairs \((e,r)\) occur. We have \(M=X/g\) and
\[
 v\le E X^{1/2-\varepsilon}/g\le M^{1/2-\varepsilon/2}
\]
for all large \(X\). Apply (E) with \(\eta=\varepsilon/2\), and sum \(O_{A',\varepsilon}(\ell^2 X/(gL^{A'}))\) over \(g\). Taking \(A'\) sufficiently large proves (C).

## A smaller perturbation at a near-full distribution level

Keep \(w\) unchanged but increase \(Y\) to
\[
 Y_1=\exp\left(\frac{L}{100\ell}\right).
\]
Assertions (C), (D) and agreement on marked terms still hold. The new version of (B) holds through
\[
 D_1=X\exp(-L/\sqrt{\log\ell})=X^{1-o(1)},
\]
and the supremum in (A) is now
\[
 (\mathfrak S e^{-\gamma}+o(1))\frac{X}{2\log Y_1}
 =(50\mathfrak S e^{-\gamma}+o(1))\frac{X\log\log X}{\log X}.
\]
This is the order of the lower bound in Hughes, Proposition 4, for the uniform comparison error of actual primes against arbitrary 1-bounded multiplicative functions at this model cutoff.

Here are the changes to the proof. For (A) take \(m=\lceil30\ell\rceil\) in the elementary truncation. Then \((2Y_1)^{m+2}=X^{0.3+o(1)}\) and the elementary symmetric tail is at most \((2e/30)^{30\ell}=o(L^{-10})\). This precision suffices for the asymptotic. The truncations of \(C\) alone continue to permit arbitrarily large \(K\), since their rounding costs involve \(w\), not \(Y_1\). In (D), \(Y_1<X^{1/5}\) eventually.

For (E) and (F), assume \(M\ge X/D_1\). Then \(\log M/\log Y_1\ge 100\ell/\sqrt{\log\ell}\) and \(Y_1=M^{o(1)}\) uniformly. Replace the Rankin exponent by \(\sigma=(\log\ell)/(2\log Y_1)\). Convexity gives
\[
 q^\sigma \le 1+(Y_1^\sigma-1)\frac{\log q}{\log Y_1}\quad(q\le Y_1).
\]
Thus \(\sum_{q\le Y_1}q^{-1+\sigma}\le \log\log Y_1+O(1+\sqrt\ell)=O(\ell)\) by Mertens' estimates for \(\sum 1/q\) and \(\sum(\log q)/q\). For \(U\ge M^{1/4}\) the new smooth tail is at most
\[
 U^{-\sigma/2}\prod_{q\le Y_1}(1+q^{-1+\sigma})
 \le \exp\left(-\tfrac{100}{16}\ell\sqrt{\log\ell}+O(\ell)\right)
 =O_A(L^{-A}).
\]
All other scale comparisons in the proof of (E) remain valid. The proof of (B) uses \(M=X/d\ge X/D_1\), and the proof of (C) uses only \(M\ge\sqrt X\), so both applications of the mean-value lemma hold as asserted.

## Consequence and limit

The comparison in (A) is uniform for **one** cutoff \(w\) in the range of [Hughes, Theorem 3](https://arxiv.org/abs/2612.15815v1). Agreement on marked terms is pointwise for divisors of \(n\), corresponding to the specific shift \(+2\). The surrogate has no asserted simultaneous matching for all affine shifts, no von Mangoldt convolution identity, and no support on actual primes. In particular the example does not obstruct a proof using such additional structure. It does rule out a deduction of (6) in [parity.md](parity.md) from nonnegativity, (A)–(C), and agreement on marked terms alone, since the explicit weights obey all those constraints but violate (6).
