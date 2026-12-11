# A test at the von Mangoldt argument and a bound for the angular discrepancy

These are paper deductions for review. They use the arithmetic transfer described in [transfer-review.md](transfer-review.md) for the upper bound in §4. The estimates do not settle infinitude and no priority claim is made. The explicit lower estimate for a composite correlation that would suffice for twins is still open.

## 1. Normalization and results

Use \(I=(X/2,X]\), \(m=n-2\), \(L=\log X\), \(\mathfrak S=2\prod_{q>2}(1-(q-1)^{-2})\), \(N=\mathfrak S X/(2L^2)\), and \(J=NL\). Throughout, \(q\) denotes a prime. Take \(d=134/25,\ a=1/d,\ c=271/500,\ e=4c^3-3c,\ g=16c^5-20c^3+5c\). The [angular score](angular.md) \(h(n)\) vanishes unless \(P^-(n)>X^a\), and on that set takes successive values \(e,c,c,e,g\) at \(\Omega(n)=1,2,3,4,5\), with multiplicity. Here \(e<0<g<c\). Write \(I_j\) for the simplex volumes there, including \(I_1=1\), and put
\[
 M_+=c(I_2+I_3)+gI_5,\qquad M_-=e(1+I_4),\qquad M=M_++M_-.
\]
Take \(w=\exp((\log L)^2)\), \(C(n)=\Lambda_w(n-2)\) as in [parity-model.md](parity-model.md). The model sum is \((M+o(1))J\) by its §(D) argument *without* the additional parity sign. The same coefficient holds for the smaller polylogarithmic model cutoff of [angular.md](angular.md), by [parity.md](parity.md), §3. Both proofs work for every fixed number of factors used here. Define
\[
 E_X=J^{-1}\sum_{n\in I}(\Lambda(m)-C(n))h(n).
\]
In the notation of [angular-transfer.md](angular-transfer.md) this is its discrepancy divided by \(U\log X\), up to \(o(1)\) after taking its dyadic lower endpoint \((X-2)/2\). The cutoff agrees, the interval differs by at most one integer, and the normalizations are asymptotic. The rough linear sieve upper bound ensures the normalized quantities are bounded.

* A marker at the **first** argument has limit 0 for \(\Lambda(m)\) and exceeds 0.51144 in the [rounded exclusion model](exclusion.md) if one adds a single bounded test to its concentration step (§2).
* The identity \(\Lambda*1=\log\) gives a bilinear expression \(T_X\) involving only composite \(m\). The estimate \(\limsup T_X>-0.9190594\) would imply infinitely many twins (§3).
* Under the distribution transfer below, \(\limsup E_X\le1.7497568\) (§4). This improves the direct constant-level upper sieve on the same rough set. It leaves a gap to the sufficient threshold \(1.18021\), and alone gives only \(\liminf T_X\ge-1.5297728\). The exclusion model's score around 1.48 is not ruled out by the upper bound alone.

## 2. A marker that distinguishes the model

Put
\[
 P(m)=\frac1L\sum_{\substack{w<q\le X^{1/3}\\q\mid m}}\log q.
\]
It lies in \([0,1]\). For \(m\) prime in this range of \(n\), \(P(m)=0\), and proper prime powers contribute \(o(J)\). Thus \(J^{-1}\sum_{n\in I}\Lambda(m)P(m)h(n)\to0\). On the other hand for the perturbation \(b(n)\) of [parity-model.md](parity-model.md), either cutoff \(Y\) there,
\[
 J^{-1}\sum_{n\in I}b(n)P(m)h(n)
 \ \longrightarrow\ \frac23(c I_2+e I_4)>0.5114476. \tag{1}
\]
Indeed only rows 2 and 4 remain, each doubled. On each of these rows the average marker against \(C\) has factor
\[
 L^{-1}\sum_{w<q\le X^{1/3}}\frac{\log q}{q-1}=\tfrac13+o(1)
\]
by Mertens. Here are details to support the application of mean-value estimates in this assertion.

Expand the presieve on \(m\) to consecutive Bonferroni orders \(\lceil K\log L\rceil\) and one higher. The moduli in that expansion are squarefree odd \(r\le X^{o(1)}\), with all prime factors \(\le w\). The factor at 2 is deterministic on these odd rows. Use the expansion before inserting the marker, bounding its truncation error by the nonnegative difference of the two bounds since \(P\le1\). As in [parity-model.md](parity-model.md), the reciprocal sum of local exclusions is \(O(\log\log L)\), so the omitted main-term tail is smaller than any fixed inverse log power. For \(P\) use moduli \(rq\), class \(2\), with a unique large prime \(q>w\). The local densities therefore give the displayed factor, once the errors are summable.

For the requisite progression errors, use the [box and conductor proof](cubic-review.md#convolution-estimate-with-endpoint-control), grouping factors as one plus one or two plus two. Both lengths are between constant multiples of \(X^a\) and \(X^{1-a}\). The large sieve block bound there becomes \(O(L(X/R+X^{1-a/2}+R\sqrt X))\) at conductor scale \(R\), and here \(rq\le X^{1/3+o(1)}\). Small conductors use Siegel–Walfisz as in that proof. To justify the replacement of induced characters, all factors are already coprime to \(r\). When the conductor includes \(q\), the primitive character also vanishes on multiples of \(q\). Otherwise at most \(\varphi(r)\) characters modulo \(rq\) have conductor dividing \(r\). For each such character the omitted products divisible by \(q\) number \(O(X/q)\) by bounded multiplicity, zero if \(q\le X^a\). After division by \(\varphi(rq)\) and summation the error is at most \(X^{1+o(1)}\sum_{q>X^a}q^{-2}=o(XL^{-A})\) for every fixed \(A\). This includes the principal term. For the sharp product endpoints, boxes of ratio \(1+L^{-K'}\) overcount only a strip of length \(O(XL^{-K'})\). Per modulus their residue count is \(O(XL^{-K'}/(rq)+1)\), by bounded multiplicity. Choosing \(K'\) sufficiently large handles that strip and its principal term. Repetitions can be included through this calculation, then removed at cost \(O(X^{1-a}(\log L)^2)\) in the original weighted sums. This proves (1).

For the rounded weight \(B(n)\), include \(P(n-2)h(n)\) in the independent-sign argument as one extra deterministic bounded test. Its absolute change is \(o(J)\) with probability tending to one by Hoeffding, so (1) can coexist with all stated properties of the rounded weight. This reasoning claims the existence of such a rounding, not that the other tests force (1) in every rounding. The marker is useful because the shift \(n-2\) prevents treating it as an ordinary multiplicative function of \(n\).

## 3. A correlation with a composite first argument only

Define \(y=X^{1/10}\), and
\[
 T_X=\frac1J\sum_{\substack{uv+2\in I\\v>1,\ P^-(uv)>y}}
       \Lambda(u)h(uv+2).
\]
In every nonzero term \(u,v>y\) and \(uv\) is composite. This has no hidden twin term. Proper prime powers at the full argument \(m\) cost \(o(J)\) in a logarithmically weighted sum. Thus summing \(\log m=\sum_{uv=m}\Lambda(u)\) over the rough set and removing \(v=1\) gives
\[
 E_X+T_X=\frac1J\sum_{\substack{n\in I\\P^-(n-2)>y}}(\log(n-2))h(n)-M+o(1).
 \tag{2}
\]
Terms of \(\Lambda(m)\) outside that rough set are supported only on proper prime powers. The proper prime powers in the *variable* \(u\) could also be removed since their total cost is \(O(XL^2/\sqrt y)=o(J)\), by summing \(O(X\log q/q^k)\) over \(k\ge2,\ q>y\).

Sieve \(n-2\) on each product row of \(n\) to level \(X^{1/2-\epsilon}\) by the ordinary linear sieve. The row of primes uses Bombieri–Vinogradov. For products, take one prime and the remaining factors as the two groups in the box and conductor proof above. All moduli now have prime factors at most \(y<X^a\), so the coprimality issue disappears. All coordinate lengths exceed \(X^a\) and the two group lengths are at least a constant times \(X^a\). The same estimates with \(R\le X^{1/2-\epsilon}\) give arbitrary log savings after dyadic summation. The linear sieve has local density \(1/(q-1)\) at odd primes, giving product \(\sim\mathfrak S e^{-\gamma}/\log y\). Send \(\epsilon\downarrow0\). With \(f,F\) the standard linear sieve functions, put \(f_5=10e^{-\gamma} f(5)\), \(F_5=10e^{-\gamma}F(5)\). The row bounds on the number of sifted products, in units \(N\), are \(f_5I_k+o(1)\) below and \(F_5I_k+o(1)\) above. In particular replacing \(\log m\) by \(L\) costs \(o(J)\). Keeping the signs in (2) gives
\[
 \begin{aligned}
 \liminf(E_X+T_X)&\ge(f_5-1)M_+ +(F_5-1)M_-\ \ge 0.2199840,\\
 \limsup(E_X+T_X)&\le(F_5-1)M_+ +(f_5-1)M_-\ \le 0.2611506.
 \end{aligned} \tag{3}
\]
The bounds here use only level \(1/2\) approached from below. Combining the upper estimate with the [necessary discrepancy under a last twin](angular-transfer.md) proves the stated sufficient condition on \(\limsup T_X\). Neither (1) nor the positivity of \(\Lambda\) gives it: the prime and four-factor rows of \(uv+2\) have negative score and still require control.

## 4. Improving the upper bound on \(E_X\)

The following is a separate estimate for the actual primes. Use \(R\) for the number of primes \(m\) with \(n=m+2\in I,\ P^-(n)>X^a\). Then \(E_X\le cR/N-M+o(1)\) since \(h\le c\) on its support. A constant level \(D=X^{3/5-o(1)}\) for the upper linear sieve gives the comparison quantity \(G(3/5,a)\), where
\[
 G(\theta,v)=e^{-\gamma} F(\theta/v)/v,\qquad
 H(\theta,v)=e^{-\gamma} f(\theta/v)/v.
\]
We use the additional level available on some three-factor prefixes of a Buchstab expansion. Write \(\theta_0=3/5,\ b_0=1/25\). With \(S_Q(t)\) denoting the count of primes \(m\) in question subject to \(Q\mid n\) and no prime below \(X^t\) dividing \(n\), the three Buchstab steps give
\[
 R=S_1(b_0)-\sum_{q} S_q(b_0)+\sum_{q>r} S_{qr}(b_0)
       -\sum_{q>r>l} S_{qrl}(\log_X l).
 \tag{4}
\]
Here \(X^{b_0}\le l,r,q\le X^a\) are primes, and the sifting variable stays \(n=m+2\). The inclusion of a boundary prime at one endpoint of the ranges is immaterial, costing \(O(X^{1-b_0})\) up to log factors. In the last term one may allow a repeated factor at \(l\), consistently with the strict lower cutoff.

Write \(t,u,v\) for the decreasing exponents of \(q,r,l\). The usual upper or lower sieve estimate, after removing a prefix of total exponent \(s\), has integrand \(G(\theta_0-s,b_0)\) or \(H(\theta_0-s,b_0)\) with harmonic measures \(dt/t,du/u,dv/v\) for the prefix factors. In the final term use \(H(\theta_0-t-u-v,v)\); regions with parameter \(\le2\) use the zero lower bound. With no change of level, (4) gives exactly the original \(G(\theta_0,a)\). This follows by integrating the linear sieve differential equations
\[
 \partial_v G(\theta,v)=-H(\theta-v,v)/v,\qquad
 \partial_v H(\theta,v)=-G(\theta-v,v)/v
\]
in the ranges used here. More explicitly the first derivative is applied with parameter \(\theta_0/t>3\), the second with \((\theta_0-t)/u>2\). For the third, \(G\) is constant at parameter \(\le3\) and the right hand side then vanishes. Prefix factors contribute \(1/(q-1)\) and so forth, giving these integrals by Mertens.

**Distribution input.** Apply [Pascadi, Propositions 5.2 and 5.5](https://arxiv.org/abs/2505.00653) with the coefficient decomposition and prime transfer in [transfer-review.md, §§1–3](transfer-review.md). Here are the support checks and the change for lower sifting.

* For the baseline, a prefix of length \(0,1,2,3\) is followed by upper, lower, upper, lower linear sieve weights respectively. The concatenated medium modulus belongs to the upper support \(\mathcal D^+\): \(3t<3/5\), and if there are three prefixed primes only \(t+u+3v<\theta_0\) is needed because we drop the other lower terms. The remaining odd-index restrictions are precisely the residual sieve restrictions, with parity flipped after odd prefix length. Thus Proposition 5.2 applies. For any level and any lower term, discard cells with residual parameter \(\le2\), or arbitrarily close to 2 before passing to the limit.
* When the total level on a three-prime cell is increased to \(\theta\), the same condition \(t+u+3v<\theta\) ensures membership of \(\mathcal D^+\subset\mathcal D^{\rm well}\). The first three prime factors are exactly the prefix, with \(t<1/4\). For \(x\ge0\) use \(\Theta(x)=\min((1+x)/2,1-3x/2)\). By Proposition 5.5, formula (5.8), we may approach the largest of the following eligible levels from below:
\[
 \Theta(t+u),\quad \Theta(t+u+v),\quad
 (5-3v)/8,\quad
 \Theta(t+v)\ \text{if } \Theta(t+v)>t+2u+v,\quad
 \Theta(u+v)\ \text{if } \Theta(u+v)>2t+u+v.
\]
Only levels exceeding \(3/5\) are used. For the third option \(1-2u\ge1-2a>5/8\) and \((1+t)/2<3/5\), so the auxiliary minimum and gate in the definition of \(w(t,u,v)\) there are satisfied with slack.
* As in the transfer note, take tiny-prime sieve weights at level \(X^{\delta/4}\) on primes below \(X^\nu\), \(0<\nu\ll\delta\) fixed initially. For upper terms multiply the upper sums. For lower terms, writing \(U_s,L_s\) for the tiny-prime upper and lower sums, \(L_m\) for the medium lower sum, use \(U_s L_m-(U_s-L_s)\). Indeed if \(I_s,I_m\in\{0,1\}\) are the two indicators then \(U_sL_m\le U_sI_m\le I_sI_m+U_s-L_s\). The correction has only the prefix and the tiny part. Its normalized main term costs at most \(O((F(\delta/(4\nu))-f(\delta/(4\nu)))/\nu)\) times a bounded prefix integral, tending to zero as \(\nu\downarrow0\) by the fundamental lemma. The medium sieve main term uses the ordinary linear sieve bounds with the same dimension condition on the restricted range of primes, using the **lower** bound when needed.
* For each coarse cell reduce the chosen level by \(50\delta\), subtract the sum of the upper endpoints of the prefix to give the residual medium level, and stay off the parameter-2 boundary for nonzero lower terms. Refining cells takes care of the difference between actual and endpoint exponents. Impose the actual last cutoff \(l\) in the divisor coefficients, with the same frozen level. Then the first three factors are the prefix as needed. The grid decomposition of the transfer note separates this ordering except when two primes occupy a common fine interval. Patterns with a repeated fine interval or an ambiguous boundary in the lower support (now an even-index cube or an initial square) are discarded in the discrepancy as in §2 of that note. The remaining sign and group factorization, absorption of the tiny prime factor, and the reduction for the prime sequence are unchanged. The correction \(U_s-L_s\) uses the same prefix alone as its medium modulus. If there are no other medium primes, the marked prefix still has the required length in Proposition 5.5. Send \(X\to\infty\) first, then \(\nu\downarrow0\), \(\delta\downarrow0\), and refine the partition for the integral. All level choices are under strict inequalities before these limits.

**Quantified saving.** On a selected triple cell replace the final subtracted integrand by \(H(\theta-t-u-v,v)\). For \(k=\theta-t-u-v,\ 2<k/v\le4\),
\[
 \frac{\partial H(k,v)}{\partial k}
 =\frac{2}{k^2}\left(\frac{k/v}{k/v-1}-\log(k/v-1)\right)>0.
\]
The bracket decreases on this interval. The computation inserts a level increment only in this range, retaining the baseline outside selected cells.

For clarity, let \(D=2000\) be the grid denominator, and \(T,U,V\) the three lower endpoint indices of unit-width boxes in scaled coordinates. Take \(T>U>V\ge D/25\), \(T+1\le Da\). Put \(R_0=T+U+V\). The script takes \(P/D\) as a common lower bound on an eligible level, by minimizing each affine branch over the cell, rounding down and imposing the two strict gates against the largest possible right side. Write
\[
 k_0=P-R_0,\qquad
 \Delta=P-\max(3D/5,R_0+3+2(V+1)).
\]
Retain only \(\Delta>0,\ k_0/V\le4\). The whole final interval of length \(\Delta/D\) lies above both the baseline and the zero cutoff for the lower sieve, and \(k\le k_0/D\). Thus the saving contributed by this box is at least
\[
 \frac{2D\Delta}{k_0^2(T+1)(U+1)(V+1)}
 \left(\frac{s}{s-1}-\log(s-1)\right),\qquad
 s=\frac{\lceil1000 k_0/V\rceil}{1000}.
\]
The harmonic volume bound uses the upper endpoints. The bracket is rounded down to a multiple of \(10^{-9}\), and each contribution is rounded down to \(10^{-18}\). Summing gives at least 0.0428080. The baseline is at most 3.3673271. In fact with \(x=(3/5)d-3\),
\[
 G(3/5,a)=\frac{10}3\left(1+\int_0^x\frac{\log(1+t)}{2+t}\,dt\right).
\]
Bound the numerator above by \(t-t^2/2+t^3/3\) and the reciprocal by \(1/2-t/4+t^2/8\). This proves \(\limsup R/N\le3.3245191\). Using the unrounded estimates and the lower bound for \(M\) proves the upper bound on \(E_X\) in §1.

## 5. Exact arithmetic

Run [own_upper.py](../experiments/own_upper.py) with Python 3 from the project root. Its [output](../certificates/own-upper.txt) includes the other constants used above. It imports the simplex volume enclosures of [angular.py](../experiments/angular.py) and uses positive atanh series with an explicit geometric tail for the derivative table. For (3) the linear sieve equations give
\[
 F_5=4\left(1+\int_3^5\frac{\log(s-2)}{s-1}ds\right),\quad
 f_5=4\left(\log4+\int_0^1\frac{dy}{3+y}\int_0^y\frac{\log(1+t)}{2+t}\,dt\right).
\]
For the first integral use \(u=(s-3)/(s-1)\), yielding \(2\operatorname{atanh}(u)/(1-u)\) on \([0,1/2]\). Truncating both series before degree 80 costs less than \(10\cdot2^{-80}\) by geometric tails. For the second use the first 16 terms in each alternating Taylor series for the logarithm and reciprocals, all nonnegative lower polynomials on \([0,1]\), and integrate exactly. All numerical displays are rounded outwards.

The composite correlation in (2) remains a separate problem. Excluding a surrogate with a first-argument marker supplies no estimate for the unmarked balanced products in that correlation.
