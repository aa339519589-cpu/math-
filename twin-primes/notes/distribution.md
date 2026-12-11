# Removing a family of moduli in the restricted 168 calculation

11 December 2026. This is an unconditional consequence of Maynard's almost uniform distribution theorem, with an application to [the restricted hypothesis (R)](restricted.md). It removes a positive fraction of the simple harmonic majorant of that hypothesis. No cancellation on the whole complement or improved prime gap follows here.

## A family with arbitrary coherent residues

Keep $x,w,W,b,h_i,\mathcal Q(x),D_i$ and the displacements in (R). Write $L=\log x$ and $v(n)=\log_x n$. Given a modulus $Q$, let $m(Q)=108^{\omega(Q/W)}$. Fix a constant $0<\delta<1/1000$ and choose positive $a,u,v_3$ with
$$
a+u+v_3=1/2+\delta,\quad
40\delta<u<1/20-7\delta,\quad
1/10+12\delta-u<v_3<1/10-4\delta-3u/5 .
\tag{1}
$$
Let $\mathcal M$ be the subset of $\mathcal Q(x)$ admitting a factorization
$Q=q_1q_2q_3$ with $q_1\le x^a,q_2\le x^u,q_3\le x^{v_3}$. A fixed finite union of such families also works.

**Claim.** For all fixed $A>0$,
$$
\sum_{i=1}^{37}\sum_{Q\in\mathcal M} m(Q)\,\mathbb E_c D_i(Q,c)
\ll_A x L^{-A}.
\tag{2}
$$
This remains true with a single arbitrary coherent choice for each shift, uniformly over the choices. The proof does not use any estimates claimed by Song and Yue.

**Proof.** Apply [Maynard, *Primes in arithmetic progressions to large moduli III*, Theorem 1.2](https://arxiv.org/abs/2006.08250v1) ([published version](https://doi.org/10.1090/memo/1544)). The order of summation and suprema in that theorem is essential. For every $y\in[x,2x]$ the range $q_j\le y^{a_j}$, where $(a_1,a_2,a_3)=(a,u,v_3)$, contains the boxes at $x$. For each $Q$ select only one allowed representation. For given $q_1,q_2$ the required primitive class modulo $q_1q_2$ is independent of $q_3$ by coherence, including the primes in $W$. Therefore it is permitted by
$$
 \sum_{q_1,q_2}\sup_{b'\bmod q_1q_2}
 \sum_{q_3}\sup_{a'\equiv b'\ (q_1q_2)}
 \left|\pi(y;Q,a')-\pi(y)/\varphi(Q)\right|,
$$
where the suprema are over units and all sums have the stated cutoffs. This bounds the unweighted sum by $O_B(xL^{-B})$ for every fixed $B$. The argument in fact permits a separate choice of $b'$ for each pair and arbitrary lifts for each triple. No interchange of the supremum with the $q_3$ sum has been used.

Partial summation on $[x,2x]$ costs at most one logarithm. All primes in this interval are coprime to $Q<x$ for large $x$, so the difference of main terms already has the desired coprime normalization. Shifting endpoints by the bounded $h_i$ costs $O(L)$ per modulus including the main term. For the weight use $D_i\ll xL^2/Q$ and
$$
\sum_{Q\in\mathcal M} m(Q)^2/Q
 \le \sum_{Q\le x} \tau_{11664}(Q)/Q\le(1+L)^{11664}.
$$
Thus Cauchy–Schwarz gives $O_B(xL^{(11666-B)/2})$ if the unweighted shifted logarithmic discrepancy saves $L^B$. Choose $B$ arbitrarily large. The same bound holds after taking the finite expectation in (R). This proves (2).

In particular (R) is equivalent to the same inequality with $\mathcal Q(x)\setminus\mathcal M$ in place of $\mathcal Q(x)$. This equivalence uses nonnegativity in the reverse restriction. The loss of a fixed constant number of boxes is harmless.

## Concrete part of the interval beyond one half

The following boxes include a large prime factor not covered by many dense divisibility arguments. Put $\delta=0.00099$. Let $\mathcal F$ consist of the squarefree multiples $Q$ of $W$ satisfying
$$
0.50070\le v(Q)\le0.50095,\quad
0.270\le v(P)\le0.271\text{ for some prime }P\mid Q,
$$
and having coprime divisors $q_2,q_3$ with
$$
0.0424\le v(q_2)\le0.0426,\qquad
0.0699\le v(q_3)\le0.0702 .
$$
These automatically belong to $\mathcal Q(x)$ for large $x$. In (R) take $e=P$ and $d=Q/(WP)$, so $v(e)<\beta$ and $v(d)\le0.23095<\alpha$. In the Maynard factorization the anchor $P$ necessarily divides $q_1$. Round each of $v(q_2),v(q_3)$ up to the upper endpoint of its enclosing interval of mesh $10^{-5}$, taking the first interval at the left boundary. Those endpoints define $u,v_3$ and $a=0.50099-u-v_3$. The total rounding cost is at most $0.00002$. The minimum slack in (1) and the $q_1$ cap is strictly positive by [exact arithmetic](../experiments/distribution.py) over 600 boxes, with [output](../certificates/distribution.txt). Thus (2) applies.

Moreover $P^2>Qx^{0.039}$, so $Q$ is not even singly $x^{0.039}$-densely divisible. Indeed any divisor not containing $P$ is at most $Q/P$, and a divisor containing $P$ is at least $P$. This family cannot be subsumed by imposing strong triple dense divisibility at one of the small widths in [the earlier note](frontier.md).

### One anchor prime at a time

Write $\mathcal F(P)$ for those moduli having anchor $P$, unique since $P^2>Q$. Let $E(P)$ denote the supremum over all coherent residue assignments of the sum in (2) on this slice, with the expectation replaced by the assigned values. One may also let $b$ depend on $P$. Then
$$
\sum_P E(P)\ll_A xL^{-A}.
$$
Indeed select optimizing classes separately for each $P$. For fixed $q_1,q_2$ in the selected triples, the anchor is recoverable from $q_1$ alone, so the common reduction required by Maynard still holds. The preceding unweighted argument and Cauchy–Schwarz apply to this combined assignment.

Consequently for any fixed $B,C>0$, outside an exceptional set of anchor primes with $\sum_{P\ \mathrm{exceptional}}1/P\ll_{B,C}L^{-C}$,
$$
 E(P)\le x/(P L^B).
$$
This follows by taking $A=B+C$. In any dyadic interval $[Y,2Y]$ in the anchor band the number of exceptions is $O_{B,C}(Y L^{-C})$. This does not give the bound for an arbitrarily prescribed exceptional anchor.

### Harmonic size

Uniformly as $x$ grows,
$$
 \sum_{Q\in\mathcal F}\frac{m(Q)}{Q}
 \asymp \sum_{Q\in\mathcal Q(x)}\frac{m(Q)}{Q}
 \asymp \frac1W\left(\frac{\log x}{\log w}\right)^{108}.
 \tag{3}
$$
Here the comparison constants may be very small or very large. This concerns the crude weight in (R), not the mass of a Selberg profile or the actual discrepancy.

The upper bound follows by dropping size constraints and multiplying $1+108/p$ over $w<p\le x$, using Mertens' theorem. For the lower bound independently take $P,q_2,q_3$ prime in the three indicated intervals. Take $m$ to be a squarefree product of primes in $(w,x^{10^{-5}}]$ with $v(m)\le0.01$. Complete
$$
 Q=W P q_2 q_3 m r
$$
with a prime $r$ chosen so that $v(Q)$ lies in the stated interval. Since $v(W)<0.0001$ for sufficiently large $x$, the entire allowed $r$ interval has exponents inside $(0.10,0.12)$, with length $0.00025$. All five factors outside $W$ have disjoint prime size bands. Each resulting $Q$ therefore has a unique such representation. The sum of reciprocal primes in each of the four prime windows is bounded below uniformly by a positive constant by Mertens' theorem. This also holds for the variable $r$ window as its endpoints are bounded away from zero and separated by a fixed positive width.

For the remaining sum over $m$, normalize the product $\prod_{w<p\le x^{10^{-5}}}(1+108/p)$ to a probability measure, giving mass proportional to $108^{\omega(m)}/m$. Its expected $v(m)$ is at most
$$
 \frac{108}{L}\sum_{p\le x^{10^{-5}}}\frac{\log p}{p}
 =0.00108+o(1).
$$
Markov's inequality shows at least half of the product remains after imposing $v(m)\le0.01$. Mertens' theorem gives the lower bound in (3). The same construction works with $108$ replaced by $36$.

## Recent literature checks and the remaining support

A further arXiv search covered prime distribution, large and factored moduli, well-factorable weights, Kloosterman fractions and bounded gaps through 11 December 2026. I found no later substantiated gap claim below the [176 preprint](https://arxiv.org/abs/2612.03693v1) or independent complete verification of that manuscript. I did not find a theorem covering the full support of (R). In particular,

- [Pascadi, arXiv:2611.34917v1, Corollary 1.4](https://arxiv.org/abs/2611.34917v1) reaches $Q\le x^{207/389-\varepsilon} N^{-468/389}$ for suitable unbalanced convolutions and one integer residue $a$ of bounded size. At exponent $0.53167$, this allows a short factor of exponent strictly less than $18037/46800000$. It neither treats the prime indicator directly nor lets the integer representative depend on the modulus in the sum.
- [Pascadi, arXiv:2505.00653v2, Theorem 1.3](https://arxiv.org/abs/2505.00653v2) allows a level approaching $5/8$ with triply well-factorable weights for primes and a fixed residue. [Li, arXiv:2602.20917v6, Theorem 5.5](https://arxiv.org/abs/2602.20917v6) treats certain trilinear weights at a fixed residue up to $17/32=0.53125$. Even before addressing the residue condition, splitting the **modulus** does not factor the sign of its discrepancy into a product of three coefficients.
- [arXiv:2612.09096v1](https://arxiv.org/abs/2612.09096v1) addresses Piatetski–Shapiro primes and well-factorable weights. It does not supply the required ordinary-prime absolute discrepancy.

For a concrete family left by the reduction, take $Q=W P_1P_2$, $v(P_1)\in[0.254,0.255]$ and $v(P_2)\in[0.275,0.276]$ with both factors prime. For sufficiently large $x$ these satisfy the size and splitting conditions of (R) and have $v(Q)\ge0.529$. The three-factor theorem above stops below $0.501$. Moreover the first prime above $w$ in this example has log-size at least $0.254$, whereas $v(W)=o(1)$. A dense divisibility argument with any fixed width below $0.254$ cannot cover these moduli. Controlling the contribution of such moduli, or reducing their effect on the profile with a fully quantified loss, remains necessary for this approach.

## Keeping the distribution exponent while eliminating the rough pair

The last obstruction above can be omitted from the **sufficient hypothesis** by changing the weight instead of trying to prove its discrepancy small. Retain the exact parameters and choice of prices of the fine trial at $\theta=0.53167$, except for one change. Set $G_j=0$ for $(j+1)h>0.205$ before forming any convolution in [the integer trial](../experiments/weights_exact.py). This retains 94815 of 131072 bins. The [cap replay](../experiments/distribution_cap.py) yields a [downward-rounded score](../certificates/distribution_cap.txt) of at least $1.000005337685$. The same trial capped at $0.195$ falls below the threshold. The use of this computation is conditional on distribution as in [the original transfer](eh.md).

For each $i$ and coloring $c$, define $\mathcal S_i(c)$ inside $\mathcal Q(x)$ by the following test. There must exist a split $Q=Wde$ satisfying all bounds in (R) such that for every label $j\ne i$,
$$
 \prod_{p\mid d,\ c(p)=j}p\le x^{0.205},\qquad
 \prod_{p\mid e,\ c(p)=j}p\le x^{0.205}.
 \tag{4}
$$
This is necessary for a nonzero term in every required test pairing, since each coordinate primitive vanishes beyond the cap. As in (R), assign shared primes to $d$ first. Removing them from the other leg preserves the bound. Erasing a coordinate and smoothing strictly inside the remaining cells preserve the same property. The ordinary auxiliary lifts need no prime distribution hypothesis.

The following further reductions are unconditional.

1. Remove $\mathcal M$ as in (2). Also remove any fixed finite union $\mathcal D$ of the following classes of squarefree moduli $Q\le x^t$ from [Polymath8a, Theorem 2.4](https://arxiv.org/abs/1402.0811v3), for fixed $1/2<t<1$, $0<\xi<1/4$.
   - Strongly fourfold $x^\xi$-densely divisible, with $300(t-1/2)+180\xi<7$.
   - Strongly twofold $x^\xi$-densely divisible, with $84(t-1/2)+48\xi<1$.

   Strict slack allows a slightly larger distribution level. Realize the coherent residues by CRT on the product of all needed primes and use that theorem with one integer representative. The weight and prime-power conversions in [restricted.md](restricted.md) apply. For example take $t=0.5232,\ \xi=0.0001$ in the fourfold case. If $0.52\le v(Q)\le0.5232$, a single prime $P$ with $v(P)\le0.104$ and all other prime factors $\le x^\xi$ suffice by Polymath8a Lemma 2.10(iv), since $P^5\le Qx^\xi$. Here $Q$ still needs to satisfy the two-leg support in the first place.

2. Let $z=x^{1/(\log\log x)^2}$ and $Q_s=\prod_{p\mid Q,\ p\le z}p$. Remove every $Q$ with $Q_s>x^{0.01}$. In fact writing $\nu=1/\log z$ and using $p^\nu\le \exp(1)$ for $p\le z$, the sum of $m(Q)/Q$ over this removed family is at most
$$
 x^{-0.01\nu}\prod_{p\le x}\left(1+108\exp(1)/p\right)
 \ll \exp\left(-0.01(\log\log x)^2+108\exp(1)\log\log x\right).
$$
   This beats every inverse logarithmic power. Multiplication by the elementary discrepancy bound $O(xL^2/Q)$ in the original sum therefore costs a negligible total.

3. For all sufficiently large $x$, both $v(d),v(e)>0.2164$ since $v(W)<0.0001$. After step 2, each leg has factors above $z$ with total exponent greater than $0.2064$. By (4) at least two **different** labels above $z$ must occur on each leg. Since $d,e$ are coprime, $Q$ has at least four distinct primes above $z$. In particular the family $WP_1P_2$ is eliminated.

Accordingly, it suffices for the 168 transfer to assume the bound in (R) with the indicator
$$
 1_{Q\in\mathcal S_i(c)\setminus(\mathcal M\cup\mathcal D)}\,
 1_{Q_s\le x^{0.01}}
$$
**inside** its expectation. The three reductions do not claim this restricted bound.

## A simultaneous intersection with small fragment caps

For the capped version, the first anchor family in (3) is excluded already. Nevertheless (2) still applies to a family with the same lower bound as in (3) and **every prime factor below $x^{0.098}$**. Keep the same $Q,q_2,q_3$ windows, with $q_2,q_3$ prime. Replace $P$ by $e=P_1P_2P_3$, with the log-sizes of those three primes in
$$
 [0.083,0.0832],\quad[0.090,0.0902],\quad[0.097,0.0972].
$$
Take $m$ as in the proof of (3) with the small-prime cutoff exponent $10^{-6}$ and $v(m)\le0.001$. In place of $r$ take $r_1r_2$, where $r_1$ is prime in the exponent interval $[0.055,0.0552]$ and the final prime $r_2$ completes $Q=W e q_2q_3 m r_1r_2$ into the required interval. Its exponent stays in $(0.060,0.065)$ by [the rational bounds](../experiments/distribution.py). All prime bands are disjoint. The same Mertens and Markov proof gives (3), even with the added requirement of being admissible for (4) **in expectation**. Indeed, take $d=q_2q_3m r_1r_2$. Each of the seven displayed prime factors outside $Wm$ can be given a distinct label, an event of probability $(36\cdot35\cdots30)/36^7>0$, in which case (4) holds for any coloring of $m$. All seven primes eventually exceed $z$, so $Q_s\le Wm\le x^{0.01}$.

This last family fails even single dense divisibility at width $0.039$: the first prime following $Wm$ is $q_2$ and $v(Wm)+0.039<0.0424$. It therefore demonstrates how (2) supplements the specified dense and small-prime exclusions. The lower bound concerns the harmonic majorant, without controlling what fraction of the true signed error the family carries.
