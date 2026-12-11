# Restricted distribution input for the 37-shift trial

This gives a sufficient distribution hypothesis for the [conditional transfer](eh.md). It is unproved. It asks only for the moduli and residue choices described below. It supplies no unconditional improvement in the prime gap.

Use the particular [37 shifts of diameter 168](tuples.md) and fix the same pre-sieve as in Polymath8b, with $w=\log\log\log x$, $W=\prod_{p\le w}p$, and $b\bmod W$ chosen so that $(b+h_i,W)=1$ for every shift. Here $W=(\log x)^{o(1)}$. For [the fine integer computation](../experiments/fine.py), set
$$
 N=131072,\quad R=0.28339,\quad X=0.2593,\quad h=R/N,\quad
 H=\lfloor0.53167/h\rfloor=245905,\quad J=\lfloor X/h\rfloor=119930 .
$$
Write $\alpha=Jh$, $\beta=(N-1)h$, $\gamma=Hh=1393740359/2621440000<0.53167$.

## Hypothesis

Let $\mathcal Q(x)$ consist of squarefree $Q>x^{0.4999}$ admitting
$$
 Q=Wde,\qquad d\le x^\alpha,\qquad e\le x^\beta,\qquad de\le x^\gamma .
$$
No multiplicity for the choice of the split is used in this set. The definition forces
$d>x^{0.4999-\beta}/W$ and $e>x^{0.4999-\alpha}/W$. In particular there are no prime moduli or moduli with a prime factor larger than $x^\beta$ here.

For each detected $i$ choose a random map $c$ by selecting independently at each prime $p>w$ a uniform label $c(p)\in\{1,\ldots,37\}\setminus\{i\}$. Only primes up to $x^\beta$ need labels. Define
$$
 a_i(Q,c)\equiv b+h_i\pmod W,\qquad
 a_i(Q,c)\equiv h_i-h_{c(p)}\pmod p\quad(p\mid Q/W).
$$
For sufficiently large $x$ these are unit classes. One map gives coherent choices across all $Q$. Put $\vartheta(n)=1_{\mathbb P}(n)\log n$ and use the discrepancy from [Polymath8b, equation (3)](https://arxiv.org/abs/1407.4897), subtracting the average over all primitive classes. Write
$$
 D_i(Q,c)=\left|\Delta(\vartheta 1_{[x+h_i,2x+h_i]};a_i(Q,c)\bmod Q)\right| .
$$
A sufficient input, on just one unbounded sequence of $x$ common to all shifts and with an admissible $b$ for each $x$, is
$$
 \sum_{i=1}^{37}\ \sum_{Q\in\mathcal Q(x)}
 108^{\omega(Q/W)}\,\mathbb E_c D_i(Q,c)
 \ll \frac{x}{(\log x)^{37}} . \tag{R}
$$
Here $\omega$ counts distinct prime divisors. The expectation is an exact finite average. No probabilistic assumption on primes is involved.

## Why (R) suffices

For each fixed smoothing, expand the required mixed prime sums as in Polymath8b, §4.2, equations (43)–(46). One leg is always a test, even for the inner Gram entries. Its tensor has the sum of its upper grid endpoints at most $Jh$. The other leg has upper total at most $(N-1)h$ because at least one cell of width $h$ was erased from an outer cell of upper total at most $Nh$. Only mixed entries with upper totals adding to at most $Hh$ require an asymptotic. For example, if a test has upper index $j$ and the tail corresponds to a later test index $l>j$, the tail index is $H-l+1$, so $j+H-l+1\le H$. Ordinary auxiliary estimates have no prime discrepancy requirement.

Denote the divisors in the test by $d_j$, in its partner by $e_j$, for $j\ne i$. Their least common multiples $[d_j,e_j]$ are mutually coprime and coprime to $W$ on compatible progressions. This follows because any shared prime would divide a fixed nonzero shift difference and hence eventually lie in $W$. The Möbius factors restrict the divisors to squarefree numbers. Taking
$$
 d=\prod_{j\ne i}d_j,\qquad
 e=\prod_{j\ne i} \frac{e_j}{(d_j,e_j)}
$$
gives $Q=Wde$ with exactly the required upper bounds (the second product is of the individual quotients). Each prime dividing $Q/W$ belongs to one coordinate $j\ne i$ and occurs only on the first leg, only on the second, or on both. For a fixed assignment of its coordinate there are thus at most $3^{\omega(Q/W)}$ choices for the divisor data, with the primitive class of the detected shift already determined. The supports may only reduce this count. The smooth tensor coefficients are bounded independently of $x$ for the fixed smoothing and grid. Summing absolute discrepancies over the $36^{\omega(Q/W)}$ possible coordinate assignments therefore costs at most a fixed constant times the left side of (R).

For $Q\le x^{0.4999}$ the same weighted estimate follows by Bombieri–Vinogradov and the weight removal below. The total error is $o(B^{1-37}x/\varphi(W))$, since $B=\varphi(W)\log x/W\le\log x$ and $W=(\log x)^{o(1)}$. This is the normalization of equation (26) with the logarithmic prime indicator. The main term still comes from the unrestricted Euler-product asymptotic in Lemma 4.1, as the restriction was used only to bound the error. The test and ordinary arguments in [the transfer](eh.md) now apply along the given sequence. Thus (R), together with the strict fine score, gives arbitrarily large translates of this tuple containing two primes, hence $H_1\le168$.

## A sufficient unweighted variant

One may instead assume the same estimate with the factor $108^{\omega(Q/W)}$ removed and with $(\log x)^{12000}$ in the denominator. Indeed $D_i(Q,c)\ll x(\log x)^2/Q$, by direct progression counting and $Q/\varphi(Q)\le\zeta(2)\sum_{d\mid Q}1/d$. For squarefree $Q$ we have $108^{2\omega(Q)}=\tau_{11664}(Q)$, where $\tau_s$ is the ordered $s$-fold divisor function. Expanding it and dropping the product constraint gives
$$
 \sum_{Q\le x}\tau_{11664}(Q)/Q\le(1+\log x)^{11664}.
$$
Cauchy–Schwarz over $Q,c$ bounds the weighted sum for each shift by
$O(x(\log x)^{(11666-12000)/2})$, more than sufficient for (R).

In particular full $\mathrm{EH}[0.53167]$ implies this variant, since $Q\le W x^\gamma$ and $\gamma<0.53167$. For small $Q$ one can use any fixed exponent strictly between $0.4999$ and $1/2$. To pass from $\Lambda$ on $[x,2x]$ to the shifted $\vartheta$, changing the endpoints costs $O(\log x)$ per modulus. For prime powers of exponent at least two the passage in Polymath8b §4.2 applies. Alternatively, for each exponent $r\ge2$ and squarefree $Q$ a unit class has at most $r^{\omega(Q)}$ possible roots modulo $Q$. For $2\le r\le 4$ this bounds the count by $Q^{o(1)}(O(x^{1/r}/Q)+1)$, summable with a power saving. For $r\ge5$ the total number of powers is $O(x^{1/5}\log x)$ even before imposing a residue condition, also sufficient after summing over $Q$. The coprime average term costs at most $O(x^{1/2}(\log x)^2/\varphi(Q))$ per modulus. These conversions require no uniform estimate on the smoothing parameters.

## Reducing the logarithmic saving by summing the Möbius signs first

In the **unweighted** variant above, exponent 510 in place of 12000 already suffices. Keep the average over coherent colorings. This observation changes the required quantitative saving, leaving the exponent of distribution unchanged.

Fix one tensor pair after smoothing. For a fixed coloring and fixed squarefree $Q$, collect the signed divisor coefficients *before* applying the absolute value to the progression error. Each prime $p\mid Q/W$ assigned to a coordinate has three choices of legs. In a Fourier expansion of the primitives as functions of $\log_x d$, their **signed sum** contributes
$$
 -u-v+uv=-1+(1-u)(1-v),
 \qquad u=\exp(i\xi\log_x p),\quad v=\exp(i\eta\log_x p).
$$
The Fourier variables are the ones for that coordinate on the two legs. For the grid approximants the primitive is constant near zero, so it extends smoothly to a compactly supported function on the real line. Fourier inversion is absolutely convergent. We may sum over *all* three choices even when a particular choice would have excessive support, since the coefficient then vanishes after integration. Restriction to the admissible **set of moduli** is made before this step.

If $T$ is one plus the maximum absolute frequency, each factor has magnitude at most
$g_T(p)=1+\min(4,T^2(\log_x p)^2)$. Thus the absolute coefficient is bounded independently of the coloring by a Fourier integral $C(Q)$ of $\prod_{p\mid Q/W}g_T(p)$ against a fixed rapidly decreasing nonnegative density (absolute transforms including normalization). For fixed real $r>1$ we have
$$
 \sum_{Q\in\mathcal Q(x)}\frac{(36^{\omega(Q/W)} C(Q))^r}{Q}
 \ll_r (\log x)^{36^r}.
$$
Indeed use Jensen after normalizing the finite Fourier mass, then an Euler product with local factors $1+36^r g_T(p)^r/p$. The logarithm of the product differs from its bound with $g_T=1$ by at most $O_r(1+\log T)$. For primes below $x^{1/T}$ use $T^2\sum_{p\le x^{1/T}}(\log p)^2/p\ll (\log x)^2$, and for the rest apply Mertens, with the entire prime range if $x^{1/T}<2$. This gives only polynomial growth in $T$, absorbed by the Fourier density. Constants are allowed to depend on the fixed tensor.

Apply Hölder on the measure $\mathbb E_c D_i(Q,c)$, using $D_i\ll x(\log x)^2/Q$ for the moment factor. Under the unweighted bound with exponent 510 the contribution of this tensor is
$$
 \ll x(\log x)^{(36^r+2-510(r-1))/r}.
$$
With $r=34/25$ the exponent is below $-37$, as follows by raising $36^{34/25}<510(9/25)-37(34/25)-2$ to the 25th power. The finitely many tensors may therefore be summed. The same calculation applies to any smaller modulus family obtained by imposing coordinate caps on the profiles. This argument gives no estimate for the unweighted discrepancy itself.
