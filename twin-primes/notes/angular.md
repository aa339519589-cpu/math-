# A phase chosen by balancing the two uncontrolled multiplicities

This is a deduction from classical sieve inputs, with a remaining one-sided discrepancy problem. The reduction does not settle infinitude. No priority claim is made.

## Projection

Use $B=2X+2$, $5\le d\le 6$, $a=1/d$, $z=\lfloor B^a\rfloor+1$, and $U=2C_2X/\log^2 X$, with $C_2=\prod_{\ell>2}(1-1/(\ell-1)^2)$ over primes. Count primes $X<p\le2X$ with $m=p+2$ having no prime factor below $z$. Write $N_k$ for the count with $\Omega(m)=k$ including multiplicities, $A=N_1$ and $R=\sum_k N_k$. Then $k\le5$ and $A$ counts all twin starts for sufficiently large $X$.

For $c=\cos t$ let $e=4c^3-3c$ and $g=16c^5-20c^3+5c$. Take the real part of the completely multiplicative test with value $\exp(2it)$ on primes at least $z$ and zero below $z$, after rotating the sum by $\exp(-5it)$. The score of a survivor is $\cos((2k-5)t)$, successively $e,c,c,e,g$. In particular, the two largest uncertain composite classes have the **same** coefficient. Thus for $W=\sum_k N_k\cos((2k-5)t)$,

$$
W+(c-e)A=cR-(c-e)N_4-(c-g)N_5. \tag{1}
$$

For $c=1/2$ this is exactly [the cubic identity](../ProofWork/Cubic.lean). Tilting $c$ upward charges the fifth class but increases the coefficient of the lower sieve. No assumption about the relative frequency of semiprimes and triple products is needed.

## Unconditional side

Let $I_1=1$ and, for $2\le k\le5$,

$$
 I_k=\frac1{k!}\int_{u_i\ge a,\,\sum u_i=1}
 \frac{du_1\cdots du_{k-1}}{u_1\cdots u_k}.
$$

For either $\theta=1/2$ (Bombieri–Vinogradov) or $\theta=4/7$ (Bombieri–Friedlander–Iwaniec with well-factorable **lower** sieve weights), the lower linear sieve gives

$$
\liminf R/U\ge L_\theta=\frac2\theta\log(d\theta-1).
$$

The levels are approached from below, with $2<d\theta<4$. See [the lower sieve argument](reverse.md) for the well-factorable version. For $k=4,5$ we have $\limsup N_k/U\le4I_k$ by [the switched convolution argument](cubic-review.md). For five factors the same proof uses groups of two and three. Their coefficients are bounded by 2 and 6, the product lengths are both between constant multiples of $X^{1/3}$ and $X^{2/3}$, both have the required Siegel–Walfisz estimate by factoring the small-conductor sums, and all factors exceed $X^{1/6}$. There are $O((\log X)^{35})$ grid boxes at mesh $(\log X)^{-6}$. Boundary products have at most $120$ representations. At $d=5$ there is no fifth class.

When $c\ge0$, $e<0$, $g\le c$, equation (1) gives

$$
 \liminf\frac{W+(c-e)A}U\ge H=cL_\theta-4(c-e)I_4-4(c-g)I_5. \tag{2}
$$

## The missing estimate

Let $\Lambda_w(n)=\prod_{\ell\le w}(1-1/\ell)^{-1}\mathbf{1}_{(n,\prod_{\ell\le w}\ell)=1}$ with $w=(\log X)^b$ for any fixed $b>0$. Use the same test $h(m)$ (zero below the roughness condition, the score above otherwise) and define

$$
 E=\sum_{X<n\le2X}(\Lambda(n)-\Lambda_w(n))h(n+2).
$$

The model coefficient is $M=e(1+I_4)+c(I_2+I_3)+gI_5$. Indeed the proof of [the model evaluation](parity.md) applies to each fixed $k$ separately. The $+2$ endpoint change does not affect the simplex volume. The upper linear sieve gives $R=O(U)$, so replacing $\log p$ by $\log X$ costs $O(U)$, and prime powers contribute $o(U\log X)$. Hence $E/(U\log X)=W/U-M+o(1)$. A last twin would entail

$$
 \liminf E/(U\log X)\ \ge\ H-M. \tag{3}
$$

At $d=16/3,\ c=27/50,\ \theta=4/7$, the right side is **at least 1.1307348**. In particular a proof of $\liminf E/(U\log X)<1.1307$ for this one specified phase would imply infinitely many twins. This strict estimate is open. Even the classical BV-only calculation at $d=11/2,\ c=1/2$ gives $H-M>0.89858$. The two thresholds concern different weights. A larger threshold does not by itself prove one estimate easier. No uniform estimate of this strength for arbitrary multiplicative functions is assumed.

## Reproduction

[Exact arithmetic](../experiments/angular.py) and [bounds](../certificates/angular.txt) use the polynomial expansion in the [independent cubic calculation](cubic-review.md) with $k$ factors and $d$ rational. In its notation replace $d-4$ by $b'=d-k$, the prefactor by $d(b')^{k-1}/k!$, and $3!$ (the inverse volume) by $(k-1)!$. Each reciprocal contributes at most $(b'/(1+b'))^{56}$ to the uniform error. The polynomial convolution is done on integers after clearing denominators. The lower logarithm truncates a positive atanh series. All final endpoints are rounded outwards.

~~~sh
python3 experiments/angular.py
g++ -O3 -std=c++17 experiments/cubic_counts.cpp -o /tmp/cubic_counts
/tmp/cubic_counts
~~~

[Exact finite counts](../certificates/cubic-counts.csv) use the least prime factor of each odd composite. The columns after $R$ are $2W$ at $c=1/2$ and $15625W$ at $c=3/5$. The second tilt has integer coefficients $(-14625,9375,9375,-14625,-1185)$. For example $X=2^{27}, d=6$ gives $R=1531200$, $A=484968$, $N_4=26749$ and $2W=-3951$. These observations provide no asymptotic error control.
