# Adding exact exclusion at distance two to the parity model

This is a model theorem about which **inputs** can suffice. Its weights are not the von Mangoldt function. In particular it gives no disproof of the twin prime conjecture. The starting weight and its distribution estimates are those of [the parity perturbation](parity-model.md). The rounding step below is independent of its mean-value estimates.

## Statement

Write $I=(X/2,X]$, $L=\log X$, $\ell=\log L$, $w=\exp(\ell^2)$ and $Y=\exp(L/(100\ell))$. As in the model note let
$$
 C(n)=\Lambda_w(n-2),\quad b(n)=C(n)(1+\lambda(n)1_{P^-(n)>Y}),\qquad
 D_1=X\exp(-L/\sqrt{\log\ell}).
$$
For all sufficiently large $X$ one can choose a weight $B(n)$ on $I$ such that

1. $0\le B(n)\le2b(n)\ll\ell^2$. It vanishes when $n$ is prime. Also $B(n)B(n+2)=0$ whenever both arguments lie in $I$.
2. For every fixed $A>0$,
$$
 \sum_{d\le D_1}\max_{a\bmod d}
 \left|\sum_{\substack{n\in I\\n\equiv a\bmod d}}(B(n)-b(n))\right|
 \ll_A X L^{-A}. \tag{1}
$$
3. Over all complex multiplicative functions $f$ with $|f|\le1$, even those chosen after seeing $B$,
$$
 \sup_f\left|\sum_{n\in I}(B(n)-b(n))f(n)\right|
 \ll X/(L\ell). \tag{2}
$$

The rounding preserves the marked averages specified below, though it no longer gives equality on each individual marked integer. The claims are blockwise as $X$ grows. They do not assert the existence of a single weight satisfying all overlapping block tests.

## Rounding

Vertices are the integers with $b(n)>0$. Join two vertices at distance two. There is no vertex of degree two, since the three corresponding arguments of $\Lambda_w$ would include a multiple of 3. On each edge $(n,n+2)$ use an independent fair sign $\epsilon_n$ and replace its endpoint weights respectively by $(1+\epsilon_n)b(n)$ and $(1-\epsilon_n)b(n+2)$. Leave all isolated vertices unchanged. This gives property 1 deterministically by Mertens and $b(n)=0$ for prime $n$.

For a progression modulo $d$ the change is a sum of independent mean-zero signs with coefficients bounded by $O(\ell^2)$, with at most $1+X/d$ nonzero coefficients. Hoeffding's inequality and the union bound over at most $X^2$ progressions yield, with probability tending to one, the simultaneous bounds
$$
 O(\ell^2\sqrt{LX/d})\qquad(d\le D_1).
$$
Their sum is $O(\ell^2\sqrt{LXD_1})$, proving (1) for all fixed $A$ on the same event.

## Uniformity in a multiplicative function

Put $P=X/L^{10}$. At the left vertex of every edge, $n$ is coprime to all primes up to $w$ because $C(n+2)>0$. It is composite because $b(n)>0$. Thus every prime factor is at most $X/w<P$. At the right vertex, a large factor gives $n+2=mq$ with $q>P$ prime and $m\le L^{10}$. In this case $mq-4$ and $mq-2$ are both coprime to all primes up to $w$.

For each such $m$, the number of possible $q$ is at most
$$
 \ll \frac{X}{mL}\prod_{\substack{5\le r\le w,\ r\ {\rm prime}\\r\nmid m}}
 \left(1-\frac2{r-1}\right)
 \ll \frac{X}{mL\ell^4}\left(\frac{m}{\varphi(m)}\right)^2. \tag{3}
$$
Here is an explicit justification of the uniform upper sieve in this application. Start with primes $X/(2m)<q\le X/m$. For each sieving prime $r\ge5$ not dividing $m$, exclude the two distinct reduced classes $2/m$ and $4/m$ modulo $r$. Upper Bonferroni through the even integer $2\lceil\ell\rceil$ uses squarefree moduli at most $w^{2\lceil\ell\rceil}=\exp(O(\ell^3))$. The total error from arithmetic progressions is bounded by $2^{2\lceil\ell\rceil}$ times the Bombieri–Vinogradov sum of maximal errors at the two endpoints. This is $O_A(X/(mL^A))$ for every fixed $A$, uniformly in $m$. The main-term truncation error as a fraction of the prime count is at most $(O(\log\ell))^j/j!$ for $j=2\lceil\ell\rceil+1$, since the sum of the local excluded fractions is $O(\log\ell)$. This is $o(\ell^{-4})$. Finally Mertens gives the displayed estimate, by comparison with $(1-1/r)^2$ and an absolutely convergent residual product.

The sum of $(m/\varphi(m))^2/m$ up to $L^{10}$ is $O(\ell)$ by bounding it by the Euler product for the positive terms at primes up to $L^{10}$, with local factors $1+1/r+O(1/r^2)$. Thus all exceptional right vertices contribute in absolute value $O(X/(L\ell))$ after multiplication by the maximum weight.

For the other vertices it suffices to specify $f(q^j)$ for primes $q\le P$ and powers $q^j\le X$. There are $O(P+\sqrt X L)$ parameters. Take an $L^{-5}$ net inside the complex unit disc for each. The logarithm of the number of tests is $O(X\ell/L^{10})$, and the pointwise product error is $O(L^{-4})$ by telescoping over at most $L/\log 2$ prime powers. Its total cost is $O(X\ell^2/L^4)$. For each fixed test the probability of exceeding $X/L^2$ in absolute value on the nonexceptional vertices is at most
$$
 4\exp(-cX/(L^4\ell^4))
$$
for an absolute $c>0$, applying Hoeffding separately to both parts. The exceptional vertices omitted from this random sum are determined before drawing signs. Taking the union bound gives (2) with probability tending to one.

## What the exclusion model still matches

The new weight inherits the progression estimates (B) and (C) of [the model note](parity-model.md). The bound there comparing $b$ to $C$ in total variation need only be used on multiplicative tests here. By (2) the supremum over such tests of the discrepancy of $B$ from $C$ is still of the same leading order since $\lambda$ itself attains the old supremum. No comparable total variation assertion for arbitrary tests is made.

In particular the projection in [the angular note](angular.md) is the real part of a unit multiple of a bounded multiplicative function. In the variable $n=p+2$ with upper endpoint $X$ the model discrepancy for $B$ in units $\mathfrak S X/(2L)$ tends to
$$
 -e+c I_2-c I_3+e I_4-g I_5.
$$
Indeed the rough cutoff exceeds $Y$, so the extra multiplier for $b-C$ is exactly $(-1)^k$ in class $k$, and the ordinary comparison model volumes apply as in [the proof of (D)](parity-model.md). The model cutoff here is larger than the fixed log power in the angular note. For the indicated phase the limiting volumes agree by the large-cutoff calculation in the proof of (D) there and the fixed-cutoff calculation in parity.md. The change in interval convention by two integers is negligible here. For $d=134/25,c=271/500$ this constant exceeds 1.4822, above the proposed 1.18021 threshold. The arithmetic is [reproducible](../experiments/exclusion.py). Thus even an exact absence of pairs inside a block, combined with those estimates, is compatible with a large positive discrepancy in this weight class.

## Marked tests

One may impose additional averaged constraints in the same construction. For example put $M=\exp(\exp(\sqrt\ell))$, $T=\exp(\sqrt L)$ and restrict marks to squarefree $a\in[M,T]$ built from a fixed number $s$ of primes. For sufficiently large $X$ all such primes lie below $Y$. In
$$
 \sum_{ah\in I} u(a)v(h)(B(ah)-C(ah)),
 \qquad |u|,|v|\le1,\quad u(a)=0\text{ off those marks},
$$
one can replace $C$ by $b$ since $a>1$ divides the argument. Each vertex occurs at most $(L/\log 2)^s$ times. For any fixed $A,s$ the same concentration argument gives a simultaneous bound $O_{A,s}(X/L^A)$ for all $u,v$. In fact there are $O(T+X/M)$ complex parameters, so a mesh of $L^{-A-s-5}$ has logarithmic cardinality $O_{A,s}((T+X/M)\ell)$, while the negative concentration exponent has magnitude $\gg_s X/(L^{2A+2s}\ell^4)$. The former is negligible. Taking finite unions and letting the finite list grow sufficiently slowly by diagonalization covers every fixed $A,s$. This includes a sum of absolute values over $h$ by duality. It does not cover arbitrarily small fixed marks or additional marks in a different shift.

The construction directs attention to estimates involving the arithmetic structure of the weight at its **own** argument $n-2$, for example identities specific to $\Lambda$ there. Rounding a nonnegative surrogate does not respect those identities.

## Variant with indicator support at prime density

One can instead obtain $B(n)=\log(n-2)\mathbf1_{n-2\in S}$, with $|S|\sim X/(2L)$ and $S\cap (S+2)=\varnothing$. This variant retains (1), the marked estimates, and the same limit for the specified angular projection. Its rounding cost for arbitrary bounded multiplicative functions is $O(X\ell/L)$ in place of (2).

Partition the positive vertices into edges and singletons as before. In each component independently choose at most one vertex, choosing $n$ with probability $b(n)/\log(n-2)$ and choosing none with the remaining probability. These probabilities are legitimate since $b(n)\ll\ell^2=o(L)$. The resulting weighted indicator has expectation $b$. The progression and marked arguments above lose at most powers of $L$ in the concentration estimates, which does not change their conclusions. At $d=1$ the total weight is $X/2+o(X)$ by property (B) of the starting model. This gives the stated cardinality because $\log(n-2)=L+O(1)$ throughout.

To obtain uniformity, the same net over all prime powers with base $\le P$ works, now with negative concentration exponent of order at least $X/L^6$ and deterministic mesh error $O(X/L^3)$. For larger prime factors $q>P$ write $n=mq$. The case $m=1$ has zero mass. For each $1<m\le L^{10}$, sieve prime $q$ by requiring $mq-2$ to be coprime to primes through $w$. Exactly the proof of (3) with one forbidden reduced residue at each prime at least 5 not dividing $m$ gives
$$
 \ll \frac{X}{mL\ell^2}\frac{m}{\varphi(m)}
$$
possibilities. Summing and multiplying by the maximum value of $b$ gives $O(X\ell/L)$ original mass. By Markov's inequality the selected mass there is at most four times that upper bound with probability at least $3/4$. This event intersects all the previous high-probability events. On that exceptional set the angular test is identically zero, since $m>1$ has a prime factor at most $L^{10}$, below the roughness cutoff. Therefore the stronger $O(X/L^2)$ bound from the net applies to the angular rounding error and its limiting discrepancy stays above 1.4822.

This gives a set with the expected order and leading constant for the number of primes and with the specified average distribution constraints. It was selected from a pre-sifted population and has no asserted primality property. For instance a selected number can be divisible by a prime greater than $w$. Any argument invoking impossibility of such divisors requires additional input beyond the properties just proved.
