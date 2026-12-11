# A quantitative one-sided multiplicative test for twin primes

**Status.** This note proves a reduction and an unconditional evaluation of its comparison model. The remaining signed estimate (6) is open in this investigation. The reduction gives no new unconditional prime gap bound. Its analytic inputs are the classical prime number theorem, Mertens' product theorem, the Siegel–Walfisz and Bombieri–Vinogradov theorems, and the dimension-one linear sieve. An optional stronger constant uses Bombieri–Friedlander–Iwaniec. The finite inequality has a Lean proof. The analytic arguments are on paper.

## 1. The test

Write \(I=(X/2,X]\), \(L=\log X\), and
\[
\mathfrak S=2\prod_{q>2}\left(1-\frac{1}{(q-1)^2}\right),\qquad
N=\frac{\mathfrak S X}{2 L^2},
\]
where \(q\) always denotes a prime. Fix \(\alpha=1/5,\ \beta=9/20\).
Define the completely multiplicative function \(f_X\) by
\[
 f_X(q)=
 \begin{cases}
 0 & q\le X^\alpha,\\
 \exp(3\pi i/5)& X^\alpha<q\le X^\beta,\\
 -1 & q>X^\beta .
 \end{cases}
\]
Set \(c=(\sqrt5-1)/4\) and \(d=(\sqrt5+1)/4\).
For \(n\in I\) with \(f_X(n)\ne0\), write \(k=\Omega(n)\) counting multiplicity and let \(j\) count factors exceeding \(X^\beta\), again with multiplicity. The following table is exact for large \(X\).

| \(k\) | \(j\) | \(\Re f_X(n)\) |
|---|---|---|
| 1 | 1 | \(-1\) |
| 2 | 1 | \(c\) |
| 2 | 2 | \(1\) |
| 3 | 0 or 1 | \(d\) |
| 4 | 0 | \(c\) |

Indeed \(5\alpha=1\) excludes five or more factors. Two factors at most \(X^\beta\) have product at most \(X^{9/10}<X/2\). Two large and one small factor would give exponent exceeding \(2\beta+\alpha>1\), and one large and three small would exceed \(\beta+3\alpha>1\). The table now follows from \((-1)^j\cos(3\pi(k-j)/5)\).

Let \(R\) count primes \(p\) with \(p+2\in I\) and \(P^-(p+2)>X^\alpha\), and \(T\) count those with \(p+2\) prime. Write
\[
 A_X=\sum_{p+2\in I} \Re f_X(p+2).
\]
Then
\[
 (1+c)T\ \ge\ cR-A_X. \tag{1}
\]
In particular this test can tolerate a positive bias at the scale \(N\), provided we can bound that bias.

The [Lean file](../ProofWork/Parity.lean) proves a finite version on \(x<p\le 2x\), with \(z\) the least allowed prime factor and \(y\) the last small factor. For example take \(B=2x+2,\ z=\lfloor B^{1/5}\rfloor+1,\ y=\lfloor B^{9/20}\rfloor\). Then eventually \(z\le y,\ z\le x,\ y^2\le x\) and \(B<\min(y^2z,yz^3,z^5)\), exactly the size assumptions of the finite theorem. The change from \(I\) at \(X=B\) affects at most one endpoint. The file uses the cosine of \((3k+2j)\pi/5\) on the rough set and proves its lower bound for composites. It applies the trivial lower bound \(-1\) to primes. The finite inequality and cofinal implication have been checked with Lean 4.36.0. Their axiom reports contain only the standard propositional extensionality, classical choice and quotient soundness axioms.

## 2. An unconditional supply of rough shifted primes

For odd squarefree \(a\), divisibility of \(p+2\) by \(a\) means \(p\equiv-2\bmod a\), a reduced residue class. With total initial mass \(Y=\pi(X-2)-\pi(X/2-2)\), the sieve density is \(g(a)=1/\varphi(a)\). The factor at 2 can be omitted since all primes under consideration are odd. The local product is
\[
 V(z)=\prod_{2<q\le z}\left(1-\frac1{q-1}\right)
 \sim\frac{e^{-\gamma}\mathfrak S}{\log z},
\]
by Mertens' theorem, using the quotient by \(1-1/q\) at each odd prime. The same product on subintervals gives the linear sieve's dimension-one hypothesis. Bombieri–Vinogradov applied at the two endpoints bounds the sum of absolute progression errors through \(D=X^{1/2}L^{-B}\) by \(O(XL^{-4})\) for large enough fixed \(B\). Taking \(z=X^\alpha\) gives \(s=\log D/\log z\to5/2\). The linear lower sieve function is \(2e^\gamma\log(s-1)/s\) for \(2\le s\le4\), hence
\[
 R\ge [4\log(3/2)+o(1)] N .\tag{2}
\]
The corresponding upper sieve bound gives \(R\ll N\). These arguments use only classical estimates at level \(1/2-o(1)\).

## 3. Evaluation of the shifted comparison model

Fix \(B_0>0\), \(w=L^{B_0}\) and use
\[
 \Lambda_w(m)=\prod_{q\le w}\frac{q}{q-1}\,\mathbf 1_{(m,\prod_{q\le w}q)=1},
 \qquad M_X=\sum_{n\in I}\Lambda_w(n-2)\Re f_X(n).
\]
Here the indicator appears once. We claim
\[
 M_X=(M+o(1))LN,\qquad
 M=-1+c\log4+(1-c)\log(11/9)+d I_3+cI_4. \tag{3}
\]

**Local transfer.** Split \(n\) into the five rows of the table. On a row with \(k\) factors one may first count ordered prime tuples and divide by \(k!\). Tuples with a repeated prime contribute \(O(X^{1-\alpha})\) in the unweighted count by \(\sum_{q>X^\alpha}X/q^2\), and the model weight is \(O(\log w)\). Let \(U\) count ordered tuples in a row, with repeats allowed. For odd \(a\mid\prod_{q\le w}q\) with \(a\le L^A\), the number satisfying \(a\mid n-2\) is
\[
 U/\varphi(a)+O_{A,C,B_0}(XL^{-C})
\]
for every fixed \(C>0\). Indeed the product \(r\) of the first \(k-1\) factors is coprime to \(a\). The last prime must lie in a union of at most two intervals in \([X^\alpha,X/r]\), in the reduced class \(2r^{-1}\bmod a\). Apply Siegel–Walfisz at their endpoints, noting that \(\log X^\alpha\asymp L\), and sum the errors using \(\sum_r1/r\le(\sum_{X^\alpha<q\le X}1/q)^{k-1}\ll1\), counting ordered prefixes. For \(k=1\) use the empty prefix.

Apply the upper and lower dimension-one sieve to these tuples with cutoff \(w\) and level \(L^A\), taking \(C>A+4\). At any fixed large \(A\), the sieve parameter is \(A/B_0\), and the two limiting sieve functions tend to 1 as \(A\to\infty\). First let \(X\to\infty\), then let \(A\to\infty\). The row counts below have order \(X/L\), so the relative error vanishes. Multiplying by the model's normalization leaves
\[
 \prod_{q\le w}\frac q{q-1}
 \prod_{2<q\le w}\left(1-\frac1{q-1}\right)\longrightarrow \mathfrak S.
\]
In particular the factor at 2 contributes exactly 2. This argument requires only logarithmic powers of \(X\) in the model cutoff.

**Continuous masses.** Relative to \(X/(2L)\), the prime row has limiting mass 1. For fixed \(k=2,3,4\), the limiting mass of all \(k\)-factor products is
\[
 I_k=\frac1{k!}\int_{\substack{t_1,\ldots,t_{k-1}>\alpha\\
 t_k=1-\sum_{i<k}t_i>\alpha}}
 \frac{dt_1\cdots dt_{k-1}}{t_1\cdots t_k}.
\]
To see this, fix the first \(k-1\) primes with exponents \(t_i=\log q_i/L\). The last prime is in \((X/(2r),X/r]\), whose prime count is asymptotic to \(X/(2rLt_k)\) uniformly when the interval is above the cutoff. The reciprocal-prime measures on the other coordinates converge to \(dt/t\) on \([\alpha,1]\). The boundary strips of width \(O(1/L)\) where a cutoff bisects the final interval have limiting mass zero, by first enclosing them in fixed thin strips and using the uniform upper bound \(O(X/(rL))\). This also permits additional fixed exponent cutoffs such as \(\beta\).

Thus \(I_2=\log4\), and the mass with both factors exceeding \(X^\beta\) is \(\log((1-\beta)/\beta)=\log(11/9)\). Integration over one variable for \(I_3\), or grouping the factors into two pairs with partial exponent sum \(s\) for \(I_4\), gives
\[
 I_3=\frac13\int_{1/5}^{3/5}\frac{\log(4-5t)}{t(1-t)}\,dt,\qquad
 I_4=\frac16\int_{2/5}^{3/5}
  \frac{\log(5s-1)\log(4-5s)}{s(1-s)}\,ds.
\]
Combining these masses with the table and the local factor proves (3).

## 4. Remaining one-sided estimate

Define the signed discrepancy, including one logarithmic weight,
\[
 E_X=\sum_{p+2\in I}(\log p)\Re f_X(p+2)-M_X. \tag{4}
\]
Because \(R\ll N\), replacing \(\log p\) by \(L\) in (4) costs only \(O(N)\). By (1)–(3),
\[
 \frac{(1+c)T}{N}
 \ \ge\ K-\frac{E_X}{LN}+o(1),\qquad
 K=4c\log(3/2)-M. \tag{5}
\]
Consequently a sufficient condition for the original conjecture is
\[
 \boxed{\liminf_{X\to\infty} E_X/(LN)< K.} \tag{6}
\]
The strict inequality matters. Any fixed positive slack gives a lower bound of order \(X/\log^2 X\) along an unbounded sequence. Conversely, finitely many twins would force \(\liminf E_X/(LN)\ge K\). Condition (6) is weaker than requiring an absolute discrepancy \(o(X/L)\), but remains unproved and might be stronger than mere infinitude.

**Optional strengthening.** As in the [reverse calculation, §1](reverse.md), use Iwaniec's lower linear sieve with well-factorable error terms and the Bombieri–Friedlander–Iwaniec theorem for fixed residue \(-2\) at the two endpoints. Here \(D=X^\theta,\ 1/2<\theta<4/7\), and \(s=5\theta\) is still between 2 and 4. Taking \(X\to\infty\) for fixed sieve parameters first, then removing the approximation error and letting \(\theta\uparrow4/7\), gives
\[
\liminf R/N\ge\lim_{\theta\uparrow4/7}(2/\theta)\log(5\theta-1)=\tfrac72\log(13/7).
\]
Thus in both (5) and (6) one may replace \(K\) by the larger \(K_{\rm BFI}=\tfrac72 c\log(13/7)-M\). No level above \(4/7\) for lower sieve weights is needed.

The numerical enclosures below come from [the rational computation](../experiments/parity_constants.py) and its [saved output](../certificates/parity-constants.txt).

| Constant | Lower endpoint | Upper endpoint |
|---|---:|---:|
| \(I_3\) | 0.406091633495022238 | 0.406091633495022239 |
| \(I_4\) | 0.014886346727370786 | 0.014886346727370787 |
| \(M\) | −0.099816276022615548 | −0.099816276022615547 |
| \(4c\log(3/2)\) | 0.501182436125992328 | 0.501182436125992329 |
| \(K\) | 0.600998712148607875 | 0.600998712148607876 |
| \(K_{\rm BFI}\) | 0.769344000559398029 | 0.769344000559398030 |

**Truncation proof.** In \(I_3\) put \(t=(2+u)/5\), and in \(I_4\) put \(s=(5+u)/10\), with \(-1\le u\le1\). The respective rational kernels become \(1/(2+u)+1/(3-u)\) and \(1/(5+u)+1/(5-u)\). The logarithms become \(\log(2-u)\) and \(\log((3\pm u)/2)\). For \(m=90,\ \delta=2^{-m}\), truncating the geometric kernels below degree \(m\) costs at most \(2\delta\) each in sup norm. For \(\log x\) at \(x=2,3/2,11/9\), the first \(m\) terms of \(2\operatorname{arctanh}((x-1)/(x+1))\) cost less than \(\delta\). Each full logarithm, including the variable part expanded below degree \(m\) with argument of magnitude at most \(1/2\), therefore costs at most \(3\delta\). All kernel and logarithm factors, exact or truncated, have sup norm below 3. Telescoping the two or three factors, integrating over length 2 and dividing by 3 or 6 respectively costs less than \(30\delta\) per integral. Integer square root gives \(c,d\) to within \(\delta\). Since \(I_3,I_4<2\) (the exact kernels and logs are individually bounded by 2, with the second kernel at most 1), the combined error of every reported quantity is less than \(1024\delta\), the padding used before outward decimal rounding. Replay with `python3 experiments/parity_constants.py`.

## 5. Why the current comparison methods stop short

* [Lü–Wang–Wu, arXiv:2610.20242v2](https://arxiv.org/abs/2610.20242v2) announce cancellation of \(\mu(p+2)\) on the full set of primes. [Lichtman, arXiv:2611.28392v1](https://arxiv.org/abs/2611.28392v1), Theorem 1.2, states a bound \(\pi(X)L^{-1/2+\varepsilon}\). Both the change to \(f_X\) and the required scale matter here.
* [Hughes, arXiv:2612.15815v1](https://arxiv.org/abs/2612.15815v1), Theorem 3, reports a comparison uniform over multiplicative functions of modulus at most 1. Its stated \(O(XL^{-1/2+\varepsilon})\) error exceeds \(LN\asymp X/L\). To compare two endpoints use the same \(f_X\) and the same \(w=L^{B_0}\) with \(B_0\) strictly larger than the minimum exponent in that theorem. Proposition 4 rules out a uniform absolute improvement to \(o(X/L)\) for arbitrary tests. It says nothing decisive about (6) for this specific function. Theorem 7 gives no fixed positive density parameter for \(|f_X|\) because it vanishes on every prime up through \(X^{1/5}\). The high savings of Theorem 12 require marked small factors in the shifted number. Every nonzero term of this test has **none** of the marked factors for large \(X\), since the bands end below \(\exp(L^{1/2})\). The paper's Remarks 41–42 discuss the same loss. Its [Lean development](https://github.com/scottdhughes/chowla-shifted-primes-lean) uses explicit analytic inputs and does not establish (6).
* [Matomäki–Merikoski, arXiv:2112.11412v2](https://arxiv.org/abs/2112.11412v2), Corollary 1.1(i), independently rules out the combination of finitely many twins and a sequence of primitive quadratic real zeros \(1-1/(\eta\log q)\) with \(\eta\to\infty\). Take \(h=2,\ X=q^{10}\). The correlation \(\sum_{n\le X}\Lambda(n)\Lambda(n+2)\) has main term \(\mathfrak S X\) and error \(o(X)\) on that sequence. Terms involving prime powers of exponent at least two contribute \(O(\sqrt X\log^3 X)=o(X)\). This implication leaves the case with no such sequence unresolved.

No recent preprint claim is used to prove (1)–(5). An improvement in (6) must address the unmarked terms, or use a method which bypasses their estimation entirely.
