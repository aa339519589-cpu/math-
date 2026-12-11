# A conditional 37-shift transfer using the layered trial

**Conditional theorem.** Assume $\mathrm{EH}[0.53185]$ in the sense of [Polymath8b, Claim 2.2](https://arxiv.org/abs/1407.4897). Then every fixed admissible 37-tuple has at least two prime shifts on arbitrarily large translates, hence $H_1\le168$. This is a single distribution hypothesis on **all moduli** in the stated range. It is unproved. The theorem gives no new unconditional gap bound. No claim of priority is made.

We use the [integer computation](../experiments/weights_exact.py) with $N=65536$ and its specified rational profile, and the [projection inequality](weights.md). We give the arithmetic transfer explicitly since a projected score alone does not assert a gap result.

## Profiles and limits

Use unscaled logarithms $\log_x d$. For each coordinate take a fixed smooth compactly supported real function $f$ on the nonnegative axis and its primitive $\mathcal I f(t)=\int_t^\infty f(u)\,du$. For a finite tensor sum $F$ let $S_F(n)$ be the corresponding linear combination of
$$
 \prod_i\sum_{d\mid n+h_i}\mu(d)(\mathcal I f_i)(\log_x d).
$$
If the $i$th shift is prime, its factor is $\int f_i$ for all large $x$ as long as the coordinate support ends below 1. Thus on that event $S_F$ agrees exactly with the sum using $A_i=E_iF$ (integration in coordinate $i$) and only the other shifts.

Fix a pre-sieved class modulo $W$ as in [the tuple proof](tuples.md#5-transferring-the-enlarged-support-criterion), put $B=\varphi(W)\log x/W$, and use normalization $L=x/(WB^k)$ over $x\le n\le2x$ in this class. Call the sum of the upper support endpoints of a tensor its radius. Apply Polymath8b, Theorems 3.5(i) and 3.6(i), by bilinearity.

* Ordinary products of sums with all coordinates have limiting inner product $\langle F,G\rangle$ after division by $L$, when the paired radii add to less than 1.
* Products omitting shift $i$, restricted to that shift prime, have limiting inner product $\langle A,B'\rangle$ in $k-1$ variables if the paired radii add to less than the EH exponent. The logarithmic prime weight there can be replaced by $\log x$ with relative error $O(1/\log x)$ for squares. For mixed terms where a square is outside the permitted EH support, the absolute product average is still bounded by Cauchy–Schwarz and the ordinary auxiliary construction below. The prime normalization is $B^{1-k}x/(\varphi(W)\log x)=L$.

All families here are fixed as $x$ tends to infinity. We only need a finite collection of inner products. The arguments on prime-restricted spaces can equivalently be made on any convergent subsequence of their Gram matrices. Those matrices are bounded by the auxiliary construction, and limits remain positive semidefinite. Quotient by the nullspace gives ordinary Hilbert vectors.

## Matching the hypotheses

Use $R=.284,\ X=.259,\ \theta=.532$ and $x_0=\theta-R<\cdots<x_m=X$ the 16 equal layers of the exact computation. For each retained-coordinate cell measure its radius by the **sum of upper grid endpoints**. Partition the erased profile $A_i$ into

* tests $B_{i,0}$ of radius $\le x_0$ and $B_{i,j}$ on $(x_{j-1},x_j]$ for $j>0$,
* a base $V_i$ on radii $\le\theta-X$ and tails $D_{i,l}$ on $(\theta-x_l,\theta-x_{l-1}]$.

The tests are pieces of the base. Cells not assigned to a test remain in the base or tails. Contract all grid coordinates by $\sigma=0.999717$, normalizing $F$ by $\sigma^{-k/2}$. This preserves $I(F)$ and multiplies each squared erasure norm by $\sigma$. Since $\sigma\theta=0.531849444<0.53185$, the following pairings are covered with strict room.

1. Tests have their ordinary $L^2$ inner products on the prime-restricted space, because $2X<\theta$. They are orthogonal by disjoint supports.
2. Pairing a test with $V_i$ gives exactly its own norm squared in the limit since $X+(\theta-X)=\theta$. Thus the projection of $V_i$ onto each test line is the test itself. Zero tests can be omitted.
3. If $j<l$ then $x_j+\theta-x_{l-1}\le\theta$, so the projection of $D_{i,l}$ on test $j$ vanishes by disjoint support.

For an arbitrary test combination insert the extra $i$-coordinate profile of integral 1 constant on $[0,z]$, $z=.49999-X$, and zero elsewhere. For each tail do the same separately with $z_l=.49999-\theta+x_{l-1}$. On prime shifts these operations leave the divisor sums unchanged. On all integers each lifted radius is $\le.49999$, so the ordinary inner product limit applies to **all** pairings between the lifts. Since the retained supports are disjoint, cross terms vanish. Consequently for every unit test combination $b$, prefix $h$ and real $u,v$, the limiting prime-restricted norm satisfies
$$
 \left\|u b+v\sum_{l\le h}D_{i,l}\right\|^2
 \le u^2/z+v^2\sum_{l\le h}\|D_{i,l}\|_{L^2}^2/z_l.
$$
The norm on the right is the profile norm. The upper bound follows from inclusion of the prime subset in all integers. For the base alone the same construction uses any positive extra width below $1/2-(\theta-X)$. Thus no norm limit of a large prime-restricted tail is being assumed.

For rigor with step functions, replace each one-dimensional grid indicator by a smooth interior bump with the same integral tending to the indicator in $L^2$. Use the same bumps in all copies. Erasure then gives the smoothed assigned retained cells exactly. The inserted profiles are smoothed separately with integral 1 and squared norms tending to $1/z$ or $1/z_l$. The argument first takes the arithmetic limit for fixed smoothing, then the smoothing limit. All required Gram entries stay bounded and the stated identities and inequalities hold in any resulting limit. Equivalently a contradiction under eventual absence of double primes passes to these successive limits, so no uniform arithmetic error with respect to the grid or smoothing is needed.

## Numerical implication

Apply the [layer inequality](weights.md) for each shift and sum. The ordinary denominator is positive. Its ratio with the summed lower prime numerator, in the order numerator divided by denominator, is at least $\sigma$ times the score computed by the integer script. The cell masses called $D[r]$ there are unscaled erasure energies indexed by retained cell-index sum $r$. Common volume and amplitude factors cancel, leaving a factor $kR/N$ for the $k$ equal erasures. The exact certificate gives a lower bound $1.000287472896$ before contraction, and
$$
 0.999717\cdot1.000287472896>1.
$$
Eventual absence of two prime shifts would instead bound the ratio by 1 for each fixed main profile, a contradiction. Use the explicit [37 shifts of width 168](tuples.md) and take consecutive primes between the two prime endpoints to obtain the claimed conditional bound.

Only the finite projection inequality has been formalized in Lean here. The integer witness, its interpretation as profile integrals, the cited theorems and the analytic argument above are separate from that check.

## Finer layers lower the required exponent to 0.53167

The same argument gives $H_1\le168$ under the weaker hypothesis $\mathrm{EH}[0.53167]$. Here is an independent parameter choice for the same trial data. In [the exact profile construction](weights-exact.md) change only the number of bins to $N=131072$ and the physical radius to $R=0.28339$. The integer coefficient arrays are evaluated at the stated new $N$ by the same rule. Ignore the old 16 prices. Take $X=0.2593$, $\theta=0.53167$, $h=R/N$, $H=\lfloor\theta/h\rfloor$, $b=\lfloor X/h\rfloor$.

Index retained cells by the integer **upper** radius $j=r+36$. All upper radii are at most $N$. The initial tests have $j\le H-N$, the remaining tests take one layer each from $H-N+1$ to $b$, and the base has $j\le H-b$. Match each noninitial test $j$ to the tail of upper radius $y=H-j+1$. Thus tests through $j-1$ pair with this tail at sum of radii at most $Hh\le\theta$, and the base pairs with every test. In fact $Hh<\theta$ for these parameters. Total test-test radii are at most $2X<\theta$. All lifts still have total radius at most $0.49999$. No contraction is needed.

Write $D_j$ for the unscaled integer retained mass of the bin of upper radius $j$. Set $s_j=D_j$ and $u_j=(1-0.49999+X)D_y/(0.49999-hy)$. Starting with $10^{-8}$ choose each successive price as the larger of the preceding price and $\sqrt{u_j/s_j}$ rounded down to the nearest $10^{-8}$ and clipped to 1, taking 1 when $s_j=0$. The contribution to the lower score is $(1-\delta_j)(s_j-u_j/\delta_j)$. A price equal to 1 is allowed in the elementary layer inequality. The initial tests contribute their whole mass. Multiplication of the combined sum by $37h/I$ gives the lower quotient.

[Replay](../experiments/fine.py) by running python3 experiments/fine.py with python-flint 0.9.0. Each signed summand is rounded **down** to a multiple of $10^{-12}$ before normalization. The [result](../certificates/fine.txt) has 5097 noninitial layers and is at least $1.000011214410$. The argument needs only strictness. This certificate quantifies the remaining distribution requirement, and does not establish it.

The [independent modular calculation](../experiments/weights_mod.py), run with argument 131072, gives $I\bmod 998244353=868718505$. All 131072 retained energies [agree modulo that prime](../certificates/fine-mod.txt) using a different recurrence and number theoretic transforms. This checks the implementation, with the full inequality still relying on exact integers. A [restricted alternative](restricted.md) needs only particular residue averages and factorable moduli. 

## Constraining the largest prime factor of the moduli

Here are two further conditional implications. Use the notation $\mathrm{MPZ}[\varpi,\delta]$ of [Polymath8b, Claim 2.4](https://arxiv.org/abs/1407.4897), a common primitive residue for the squarefree moduli composed of primes in a subset of $[1,x^\delta]$, with level $1/2+2\varpi$. Each of the following hypotheses separately implies $H_1\le168$ by the calculation below.

| $\varpi$ | $\delta$ | $\theta$ | $X$ | $N$ | Lower score |
|---:|---:|---:|---:|---:|---:|
| 0.0165 | 0.15 | 0.533 | 0.2603 | 65536 | 1.000185420920 |
| 0.017 | 0.14 | 0.534 | 0.2611 | 131072 | 1.000089019955 |

Both assumptions are unproved. Their advantage is to omit moduli with a large prime factor, at the cost of requiring a larger distribution exponent than 0.53167.

Keep $R=0.28339$ and recompute $h=R/N$ and the single-bin layers as above. At the **start** of the integer convolution set $G_j=0$ when $(j+1)h>\delta$, both in the full moments and in the single-coordinate erasure sums. Thus all retained tensors for every prime pairing have upper endpoint at most $\delta$ in **each** coordinate. Taking smooth bumps strictly inside the cells makes the endpoints strict, including in the primitives. Apply Polymath8b Theorem 3.5(ii) instead of part (i) to each required prime pairing. Both its sum-of-support and individual support bounds hold. The auxiliary lifts can have longer individual supports since they use only Theorem 3.6(i). The rest of the transfer is unchanged.

[Exact script](../experiments/smooth.py) and [output](../certificates/smooth.txt) include unsuccessful parameter choices. In particular, simply cutting every coordinate at 0.14 in the 0.53167 trial gives a certified lower score of only 0.996183940736. This fails to certify a gap using that choice. It is not an upper bound for optimized trials or for the actual prime numerator.
