# Audit of the two distribution transfers

This note supplies an alternative derivation of the **unsigned inequality** in [lean-sieve.md](lean-sieve.md), using the distribution results of [Pascadi](https://arxiv.org/abs/2505.00653) and [Maynard](https://arxiv.org/abs/2006.07088). Proposition and section numbers below refer to the arXiv texts. It does not establish the signed estimate (P). This is a mathematical argument for review, not part of the Lean check.

The proposed constants agree with an independent calculation. The issue is that a factorization for each modulus need not give a convolution decomposition of its coefficients. The following choice of weights handles this issue directly. It proves (D1) and the upper bound needed from (D2) without relying on a particular convention for the auxiliary small-prime part of the symbol \(\widetilde\lambda^+\).

## 1. Explicit upper weights

Write \(x=X,\ L=\log x\), and use odd sieve primes with local density \(g(\ell)=1/(\ell-1)\). Take \(0<\delta<10^{-5}\) sufficiently small. Set \(w=x^\nu\) where \(0<\nu\ll\delta\) is fixed until after the limit in \(x\). In each upper sieve use the product of

1. ordinary upper linear sieve weights on primes below \(w\), at level \(x^{\delta/4}\), and
2. ordinary upper linear sieve weights on primes in \([w,z)\), at residual level \(D_m\) specified below.

The product refers to multiplying the two divisor sums pointwise. Each is nonnegative and is an upper bound for the corresponding survival indicator. Their product is therefore an upper bound for full survival. For the second weight use \(\mu(c)1_{c\in\mathcal D^+(D_m)}\) on products of the specified primes, with the usual strict boundary convention, as in Pascadi, Definition 5.1. The first weight is supported on \(h\le x^{\delta/4}\), is 1-bounded, and its primes are disjoint from those of \(c\).

The classical dimension-one linear sieve theorem for the upper main term (Rosser–Iwaniec weights) applies to each of the two substituted densities. Restricting the set of primes only decreases the dimension-condition products \(\prod_{v\le\ell<u}(1-g(\ell))^{-1}\). Thus the product of main terms is at most
\[
 V(z)\big(F(\delta/(4\nu))+o(1)\big)
      \big(F(\log D_m/\log z)+o(1)\big),\qquad
 V(z)=\prod_{2<\ell<z}(1-g(\ell)).
\]
The first factor in parentheses tends to 1 as \(\nu\downarrow0\). This avoids a hypothesis about how the small-prime part of a modified weight is combined with the other factors.

## 2. From factorizations to convolutions

We use either of the following medium moduli \(m\), before appending \(h\).

* For (D2), take \(m=c\), \(z=x^{0.21}\) and \(D_m=x^{3/5-50\delta}\). Use Pascadi, Proposition 5.2.
* For (D1), take a short fixed exponent interval \([u,v)\subset[1/7,13/50]\), including the case \(v=13/50\). Set \(\theta_*=\min_{[u,v]}\theta(t)\), \(D=x^{\theta_*-4\delta}\), \(D_m=D/x^v\), \(z=x^u\), and \(m=qc\) with \(x^u\le q<x^v\) prime. Here \(D_m\) denotes the level **for the factor** \(c\) and does not depend on the individual modulus. For a fine partition \(2v<\theta_*-4\delta\), since \(\min_{[1/7,13/50]}(\theta(t)-2t)=0.09\). The largest prime is \(q\), and \(m\in\mathcal D^-(D)\subset\mathcal D^{\rm well}(D)\): the first condition is \(q^2\le D\), and the remaining even-index conditions follow from the odd-index conditions on \(c\), since \(qD_m\le D\). Use Pascadi, Proposition 5.5, first assertion, as \(\theta_*-4\delta\le\theta(\log q/L)-2\delta\).

In either case, for every \(x^{2\delta}\le N\le x^{1/3+\delta}\) these propositions give a partition of the prime factors of \(m\) into three groups with products \(d_i\) satisfying
\[
 d_1\le Nx^{-\delta},\qquad N^2d_2d_3^2\le x^{1-\delta},
 \qquad N^2d_2^5d_3^2\le x^{2-\delta}. \tag{A}
\]
This partition may depend on \(N\). We need it only after fixing the dyadic length \(N\).

**Grid.** Partition the medium primes into disjoint multiplicative intervals of ratio at most \(1+L^{-K}\), cutting at all fixed endpoints, for a fixed large \(K\). A pattern specifies the counts of the prime factors in each interval. There are at most \(O_\nu(1)\) factors, so only a fixed power of \(L\) patterns. In (D1) also grid the prefixed prime \(q\), which occupies a disjoint range. A pattern of squarefree products has constant weight unless an inequality
\[
 p_1\cdots p_{j-1}p_j^3<D_m
\]
for descending prime factors of \(c\) and odd \(j\) changes truth value within the pattern. All such ambiguous patterns can be discarded in the **discrepancy sum**, with error \(o(x/L^2)\). Indeed every tuple in them has one such monomial within a relative \(O_\nu(L^{-K})\) of \(D_m\). Fix the other factors. The harmonic sum of the possible \(p_j\) is at most \(O_\nu(L^{-K}+w^{-1})\), even summing over integers. The sum of reciprocals of all allowed medium primes is \(O_\nu(1)\). Including \(h\) costs \(O(L)\). For any such modulus \(l=hm\ll x^{5/8}\), the absolute discrepancy for the primes or the ordered triples is \(\ll (x/l)L\) by integer counting, bounded multiplicity, and \(l/\varphi(l)\ll L\). Taking \(K\) large gives the claim, and any requested fixed log saving is available by increasing \(K\).

The same error estimate allows us to discard patterns in which two medium prime factors occupy a single grid interval. For fixed first prime, the harmonic sum of the possible second primes is \(O(L^{-K}+w^{-1})\). This argument occurs before any Heath-Brown expansion and costs only the crude discrepancy bound above.

**One partition per retained pattern.** Choose a representative tuple of that pattern and apply (A). Use its assignment of factor positions to groups for every tuple. Products change by at most \((1+L^{-K})^{O_\nu(1)}\). Append the small factor \(h\) to the first group. The product changes in group 1 by an additional factor at most \(x^{\delta/4}\). Hence after dyadic subdivision all three group lengths satisfy (4.15) of Pascadi for loss parameter \(\epsilon=\delta/100\). Empty groups correspond to the unit factor.

**Coefficients.** In each group take the indicator of products consisting of one prime from each of its assigned intervals. Multiply the first group's coefficients by the small weight of the uniquely determined part below \(w\), and insert the fixed sign \((-1)^{\omega(c)}\). Each retained interval is disjoint from every other one, and all are disjoint from the small primes. Unique factorization thus gives exactly the original pattern weight as a convolution of three 1-bounded sequences before dyadic subdivision. No comparisons of primes across groups remain. This is why no general assumption that arbitrary pointwise choices of factorization are separable is needed.

## 3. Transferring the prime sequence for (D1)

For clarity, here are the steps applying the prime reduction to these particular coefficient families. This uses the argument of Pascadi, proof of Theorem 1.3(i) and §5.2, with the Type II range narrowed to match (A); see also Maynard, §5 and §9.

On a fixed retained pattern, the original modulus weight before factorization is 1-bounded. Use partial summation and expand \(\Lambda\) by the Heath-Brown identity with three as the truncation parameter, retaining the cutoff \(P^-(n)\ge z_0=x^{1/(\log\log x)^3}\) on the prime argument. It does not remove the primes under consideration. Proper prime powers cost \(x^{1/2+o(1)}\) in the progression sums by the divisor bound on \(n+2\), with the analogous principal-term bound. The cutoff separates exactly over all variables. The resulting dyadic blocks have at most three Möbius variables of length \(O(x^{1/3})\) and three unrestricted variables, with one possible logarithm. Their product is of order \(x\).

* If some variable has dyadic length \(x^{2\delta}\le N\le x^{1/3+\delta}\), take it as the first sequence, combining the rest into a divisor-bounded second sequence. Apply the construction of §2 for this \(N\), then Pascadi, Proposition 4.4. Its hypotheses on the first sequence are met as detailed below.
* Otherwise all Möbius variables are small and at most two unrestricted variables are large. With one large variable its length is \(\gg x^{1-10\delta}\), so Maynard, Lemma 5.4 (fundamental lemma), or its partial summation with a logarithm, suffices. With two large variables the remaining product has length \(M\ll x^{8\delta}\). Maynard, Proposition 5.2 (divisor function in progressions), applies because the modulus is at most \(x^{5/8}\), strictly below \((x/M)^{2/3-3\delta}\) for the stated small \(\delta\). These two arguments use the original bounded pattern weights and need no convolution decomposition of the modulus.

For the first sequence in the Type II case, the rough indicators and Möbius weights on a subinterval satisfy Pascadi, Definition 4.3. Here are details for the cutoff. The rough restriction of \(1\) is \(1*\mu_{<z_0}\), and that of \(\mu\) is \(\mu*1_{<z_0}\), where the subscript denotes restriction to integers having **all** prime factors below \(z_0\). The harmonic tail of those integers beyond \(N^{1/2}\) is smaller than every inverse log power by Rankin's trick with exponent \(1/\log z_0\). Indeed the Euler product is \(\ll(\log z_0)^{O(1)}\), while \(N^{-1/(2\log z_0)}\le\exp(-\delta(\log\log x)^3)\). Use the ordinary Siegel–Walfisz estimate for \(\mu\), or direct counting for \(1\), on the long remaining factor when the smooth factor is smaller. For moduli exceeding a sufficiently large log power, trivial counting suffices directly. Excluding prime factors of the auxiliary integer in Definition 4.3 costs at most \(O(\tau(d)N/z_0)\) by roughness, and a possible logarithm is handled by partial summation and normalization.

The divisor-bound and interval reductions before Proposition 4.4 can be done as in Pascadi, proof of Proposition 4.5. More explicitly, truncate the second sequence where the divisor count exceeds a sufficiently large log power, and normalize the rest. The exceptional products \(n\) also have divisor count exceeding that power. Their total error with the original bounded pattern weights is smaller than any prescribed inverse log power times \(x\) by Cauchy–Schwarz and the fixed divisor moments for \(\tau(n),\tau(n+2)\), since the total coefficient at a product is bounded by a fixed divisor power times a logarithm. Similarly, replacing a product cutoff by rectangular boxes of ratio \(1+L^{-K'}\) costs only products in endpoint strips of length \(O(xL^{-K'})\), with error controlled by the same moments for large enough \(K'\). Do these reductions **before** the coefficient convolution. The arbitrary log saving in Proposition 4.4 absorbs every grid and normalization loss after \(\delta,\nu,K,K'\) have been fixed.

We have thus obtained the required discrepancy estimate for the aggregate with \(q\) in the fixed short exponent interval. For each \(q\), replacing the condition on the least prime by sifting at \(x^u\) only enlarges the set. The density of this initial congruence is \(1/(q-1)\) and all further sieve primes are strictly below \(q\). After \(x\to\infty\) and \(\nu\downarrow0\), the bound for this interval divided by \(U\) is
\[
 \frac{e^{-\gamma}}u F\left(\frac{\theta_*-4\delta-v}{u}\right)
 \log(v/u).
\]
The argument of \(F\) is in \((1,3]\) for a sufficiently fine partition and small \(\delta\). Let the mesh and loss tend to zero. The Riemann sum gives exactly (D1).

## 4. Transferring the triple sequence for (D2)

For the upper bound one may sum over **all ordered triples** in the switched region and divide by six, adding \(O(x^{1-a})\) for the possible repetitions as in [lean-sieve.md](lean-sieve.md). This eliminates the ordering boundaries. To get the discrepancy estimate for the actual unordered sequence as well, the terms from repetitions cost \(x^{1-a+o(1)}\) by the divisor bound on the shifted product. All sieve primes are below \(x^{0.21}\), smaller than the triple factors.

Grid the three prime variables at ratio \(1+L^{-K'}\). Product endpoint strips have length \(O(xL^{-K'})\) and at most six representations per integer. Discarding them in the discrepancy estimate costs \(o(x/L^2)\) for large \(K'\), by Cauchy–Schwarz with the second moment of \(\tau(n-2)\) for the actual count, and \(\sum_{l\le x}1/\varphi(l)\ll L\) for the principal term. In each remaining box take the shortest-scale variable as the first sequence. Its length parameter lies between a constant times \(x^{0.26}\) and a constant times \(x^{1/3}\), so (A) applies. Its prime indicator satisfies the requisite roughness and Siegel–Walfisz condition by the usual theorem in intervals (prime factors of the auxiliary \(d\) cost at most \(\tau(d)\)). The other two variables give a sequence bounded by two. Apply §2 and Pascadi, Proposition 4.4, with residue \(+2\). This yields the discrepancy estimate for the explicit upper weights in §1. Their full level is at most \(x^{3/5-50\delta+\delta/4}\), and their main term uses \(F((3/5-50\delta)/0.21)\) after \(\nu\downarrow0\). Letting \(\delta\downarrow0\) gives exactly the claimed bound on \(2T/U\).

## 5. Scope

The transfer uses the factorization and distribution propositions cited above as inputs. No general extension to arbitrary coefficients at level \(3/5\) is inferred. With those inputs the calculation yields the unsigned margin in [lean-sieve.md](lean-sieve.md) via explicit upper weights, and the finite Lean identity shows that a last twin would force a positive normalized sign excess of at least \(0.10\) eventually. Proving the opposite inequality (P) on arbitrarily large scales still requires a new signed estimate.
