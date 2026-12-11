# Refining the phase criterion by variable distribution levels

Apply the two arguments in [transfer-review.md](transfer-review.md) to the phase in [angular.md](angular.md). The conclusion is a stronger **necessary discrepancy if twins are finite**. It proves no upper bound for that discrepancy and no prime-gap improvement.

Use the notation of the phase note. For \(5\le d\le6\), put \(a=1/d\). The Buchstab split at exponent \(1/7\), using (D1) up to \(a\le1/5\), gives
\[
 \liminf R/U\ge L_* =
 \frac72\log 3-\int_{1/7}^{a}\frac{4\,dt}{t(1-t)}
 =\frac72\log 3-4\log\frac{6}{d-1}.
\]
Indeed the relevant branch is \(\theta(t)=(1+t)/2\). The cutoff \(\lfloor(2X+2)^a\rfloor+1\) has exponent \(a+o(1)\). For the lower bound first enlarge the cutoff to \(X^{a+\epsilon}\), then take \(\epsilon\downarrow0\). This keeps the extra Buchstab interval inside the scope of (D1).

For \(k=4,5\) the analogous switched upper bound is
\[
 \limsup N_k/U\le \frac{10}{3}I_k. \tag{1}
\]
Here are the adjustments to §4 of the transfer note.

* Use ordered products of \(k\) primes with each factor at least \(X^a\) and divide by \(k!\). Repeated factors cost \(O(X^{1-a})\). The unsifted mass after division is \((I_k+o(1))X/\log X\), by the PNT and harmonic prime measures as in [reverse.md](reverse.md), §1. If \(k=d\) the simplex has zero volume and the original class is empty. Endpoint strips for the product have bounded multiplicity \(k!\), just as for three primes.
* The shortest-scale factor in every grid box is at least a constant times \(X^{1/6}\) and at most a constant times \(X^{1/4}\). It is a prime indicator, satisfying the roughness and Siegel–Walfisz conditions. The remaining coefficient is bounded by \((k-1)!\). Thus Propositions 4.4 and 5.2 of [Pascadi](https://arxiv.org/abs/2505.00653) apply with the same group construction. Use the same upper weights and sieve limit \(X^{0.21}\) as in the transfer note.
* In this range the modulus \(l\) and the product \(n\) can share a prime. The principal term in Proposition 4.4 uses \(1_{(n,l)=1}/\varphi(l)\). To replace its numerator by 1 in the weighted sum, take absolute values. For each product, summing over the missing moduli costs
\[
 \sum_{\substack{l\le X,\ (l,n)>1}}\frac1{\varphi(l)}
 \le \sum_{p\mid n}\frac1{p-1}\sum_{h\le X}\frac1{\varphi(h)}
 \ll_k X^{-a}\log X.
\]
The total is \(o(U)\), even using the bound \(O_k(X)\) for the unsifted number of representations. The explicit upper weights have absolute value at most one.

The limiting upper sieve coefficient is \(e^{-\gamma}F((3/5)/0.21)/0.21=10/3\). This proves (1) from the stated distribution inputs.

Retain \(e=4c^3-3c\) and \(g=16c^5-20c^3+5c\) with \(0\le c\le1,\ e<0,\ g\le c\). The phase identity now yields
\[
 \liminf (W+(c-e)A)/U\ge H_*:=
 cL_* - \tfrac{10}3\big((c-e)I_4+(c-g)I_5\big).
\]
Since the model coefficient \(M\) is unchanged, if only finitely many twins exist, then
\[
 \liminf \frac{E}{U\log X}\ge H_*-M.
\]
The following bounds use outward rounding. The last column is computed before rounding the intermediate values.

| \(d\) | \(c\) | Lower \(L_*\) | Lower \(H_*\) | Upper \(M\) | Lower \(H_*-M\) |
|---|---|---|---|---|---|
| \(16/3\) | \(27/50\) | 2.5434534 | 1.2213232 | 0.0412122 | 1.1801111 |
| \(134/25\) | \(271/500\) | 2.5679933 | 1.2323491 | 0.0521326 | 1.1802166 |

For the second row it would therefore suffice to prove \(\liminf E/(U\log X)<1.18021\) for that single test. **This strict upper estimate remains open.** The first row allows a comparison for the same phase as in the earlier calculation. No global optimality is asserted for the second row.

[Reproduce the rational certificate](../experiments/angular_transfer.py) with `python3 -B experiments/angular_transfer.py`. It uses degree 100 in the simplex approximation of `angular.py`. For the subtracted logarithm it bounds the positive tail of \(2\operatorname{atanh}(z)\) beginning at degree 81 by \(2z^{81}/(81(1-z^2))\).
