# Exact scores with individual prime-fragment caps

**Conditional result.** With the hypotheses of [Polymath8b, Claim 2.4](https://arxiv.org/abs/1407.4897), $\mathrm{MPZ}[0.01625,0.13]$ suffices for $\mathrm{DHL}[37,2]$, and hence $H_1\le168$. The MPZ assumption here is unproved. A separate mixed-cap calculation below measures the cost of one part of the Song–Yue support restrictions. It does not supply the prime asymptotics for their other support masks.

## Which support is capped

Fix $k=37$, $R=0.28339$, $N=65536$ and $h=R/N$. A coordinate is a squarefree integer, represented by the exponents $\log_x p$ of its individual prime factors. Its radial index $j$ is the floor of their **sum** divided by $h$. Impose the upper bound $c=m h$ on each individual exponent, with $m=\lfloor 0.13/h\rfloor$. For example, two distinct factors of exponents $0.065$ and $0.075$ can occur in the same coordinate. Its total $0.14$ would have failed a coordinate cutoff at $0.13$.

Use the standard limiting measure for each coordinate. Its mass on the event that all exponents are at most $c$ and the total is in $dt$ is
$$
 \rho_D(t/c)\,dt,
$$
where the Dickman function equals 1 on $[0,1]$ and obeys $u\rho_D'(u)=-\rho_D(u-1)$ above 1. This normalization does not make the whole measure a probability. For this representation see [Song–Yue v1](https://arxiv.org/abs/2612.03693v1), Appendix B, in particular §§B.4 and B.9. In brief, normalization by $B=\varphi(W)\log x/W$ of the harmonic sum $\mu^2(r)/\varphi(r)$ over $r$ supported on $w<p\le x^c$ gives limiting mass $e^\gamma c$ by Mertens. After probability normalization the prime choices are independent with inclusion probability $1/p$. The Laplace transform of the total tends to
$\exp\int_0^c(e^{-st}-1)\,dt/t$ by the prime harmonic sum, truncating near 0 with error $O_s(\epsilon)$ on $(0,\epsilon)$. This is the sum of a Poisson process with intensity $dt/t$. Differentiating the transform yields the renewal equation $tf(t)=\int_{\max(0,t-c)}^t f(v)\,dv$ for the limiting density. The same identity first as measures gives absolute continuity away from zero, and the probability of having no points is zero. The large-$s$ asymptotic $e^{-\gamma}/(sc)$ gives the stated density after restoring the total mass.

### A rational trial without quadrature errors

Use $P=10^{15}$ and $M=4096$. Start with $L_j=U_j=P$ for $0\le j\le m$. For $j=m,\ldots,N-1$ set
$$
 L_{j+1}=\max(0,L_j-\lceil U_{j-m}/j\rceil),\qquad
 U_{j+1}=U_j-\lfloor L_{j+1-m}/(j+1)\rfloor.
$$
Because $\rho_D$ is nonnegative and decreasing, integrating the delay equation between $j/m$ and $(j+1)/m$ bounds $P\rho_D(j/m)$ between $L_j$ and $U_j$ inductively. In particular the true mass of the cell of index $j$ is at least $h m_j/M$, where $m_j=\lfloor M L_{j+1}/P\rfloor$.

**Choose the trial support** inside this cell to have mass exactly $h m_j/M$. This is possible by continuity of the cumulative integral, for example by taking a left subinterval. The upper support index stays $j+1$. This choice matters for signed trial functions, since replacing the actual measure by a lower bound inside a signed erasure would not in general preserve a lower bound on its square.

Take the integer values $G_j,Z_j,C_r$ of the [three-term trial](weights-exact.md), set $F$ to those same values on retained cells and to zero elsewhere. In the polynomial formulas there replace each $G_j^2$ in the one-coordinate law by $m_jG_j^2$, and each $G_j$ in the erasure correlation by $m_jG_j$. The common factors are now $(h/M)^k$ in the ordinary norm and $(h/M)^{k+1}$ in each erasure square. Equivalently multiply the integer ordinary denominator by $M$ and retain the outside factor $kh$ in [the fine calculation](../experiments/fine.py).

## Why smooth modulus distribution suffices

The smooth tensor theorem in Polymath8b alone does not directly implement the fragment restriction. Use the canonical divisor expansion instead. The following argument gives the required special case directly, in physical exponents. Write $B=\varphi(W)\log x/W$ and $L=x/(WB^k)$. In $d$ coordinates take
$$
 S_y(n)=B^{-d}\sum_{\mathbf r} y_{\mathbf r}
 \prod_{j=1}^d\prod_{p\mid r_j}
 \frac{1-p1_{p\mid n+h_j}}{p-1}.
$$
The product of all $r_j$ is squarefree, all primes exceed $w$, and arrays are uniformly bounded for each fixed grid. A retained sum has the detected coordinate omitted. On the prime event the full sum equals the retained sum with erased array
$B^{-1}\sum_a y_{\mathbf r}/\varphi(a)$ in that coordinate, respecting coprimality. This is exact since the primes used in the product are smaller than the detected prime.

For a pair of $d$-dimensional sums the ordinary local Gram matrix uses $n$ uniform modulo $p$. The prime local matrix uses $n+h_i$ uniform on units, for the omitted $i$. In either case the absent state has norm one. Each other diagonal is $1/(p-1)+O(p^{-2})$ and all off-diagonal entries are $O(p^{-2})$, since the residues of different shifts are distinct for $p>w$. The entrywise absolute norm of the difference from the diagonal tensor is therefore $O_d(B^d/w)$ by telescoping and Mertens. Dividing by $B^d$ gives an error tending to zero. The diagonal is the product harmonic measure above up to repeated factors in distinct coordinates, whose normalized mass is $O_k(\sum_{p>w}p^{-2})$. The same bound holds with two copies of an erased coordinate, allowing the erasure integrals to pass to the product limit. Cell boundaries have measure zero. These computations also hold for a finite combination of different caps, extending each array by zero to the larger prime set. They are the local calculation of Song–Yue §§B.2–B.3.

For ordinary products the progression error is negligible when the sum of radii is below 1. Indeed expanding the products gives divisor coefficient at $\mathbf e$ bounded by a constant times $E/\varphi(E)$ for $E=\prod_j e_j$, by summing over the unforced primes with the product majorant $\prod_p(1+d/(p-1))\ll B^d$. Multiplicities per modulus are at most a fixed divisor power. For prime products requiring an asymptotic, one leg is a test, one is its partner, each retained, and the total of the upper support indices times $h$ is at most $\lfloor\theta/h\rfloor h$. The progression modulus is $Q=W\prod_j[e_j,e'_j]$, squarefree, with every prime at most $x^{0.13}$. In the claimed case $\theta=0.5325$ and $\lfloor\theta/h\rfloor h<\theta$. Thus $W$ is absorbed with fixed power slack. For each prime of $Q/W$ there are at most 36 possible residues of the detected prime. Average over independent choices of those residues at all primes, giving coherent CRT systems. The polynomial divisor multiplicity and the factor $36^{\omega(Q/W)}$ are absorbed by Cauchy–Schwarz, the trivial progression bound and MPZ with arbitrary log saving, as in [the restricted transfer](restricted.md) and Polymath8b §4.3. This gives the prime Gram main term with normalization $x/(\varphi(W)\log x) B^{1-k}=L$. None of this evaluates a large prime square above the distribution range.

For the ordinary auxiliary bounds in [the layer lemma](weights.md), multiply the retained sum by an independent one-coordinate auxiliary divisor sum in the omitted coordinate. Use the constant array on the total range $[0,z]$ with no fragment restriction beyond $z$, normalized by its unrestricted finite harmonic sum, allowing primes to occur on both legs of this product. On the prime event it is identically one. Its ordinary Gram has the same limit by the following local check. In the fully expanded ordinary square, a local state with two distinct owners on one side contributes $O_k(p^{-2})$ to every matrix entry involving it. Each contrast is $-1$ on its own residue and $1/(p-1)$ elsewhere, so on each distinguished residue at least one contrast is small, and elsewhere at least two are small. Hence these extra states have vanishing normalized effect by the same tensor telescoping. The auxiliary norm multiplier tends to $1/z$ since the density on $[0,z]$ with cap $z$ is one. For ordinary counting, each divisor product still obeys the sum-of-radii bound and the fixed divisor multiplicity bound. All these lifts have radius at most $0.49999$. See also Song–Yue §§B.14–B.15.

With this implementation, the projection argument in [the conditional transfer](eh.md) applies unchanged. The scores are conditional on the required prime discrepancy estimates, with the ordinary and arithmetic normalizations accounted for separately.

## Three conditional alternatives

Each row uses one cap for all cells. Entries are lower bounds obtained by rounding down all signed contributions and then rounding down the quotient to 12 decimal places. Among the cases in the [first](../certificates/fragments.txt) and [second](../certificates/fragments_small.txt) runs we obtain

| Fragment cap at most | $\theta$ | $X$ | Lower score | Sufficient assumption for $H_1\le168$ |
|---:|---:|---:|---:|---|
| .13 | .5325 | .2600 | 1.000607074754 | $\mathrm{MPZ}[.01625,.13]$ |
| .115 | .5330 | .2603 | 1.000174420972 | $\mathrm{MPZ}[.0165,.115]$ |
| .11 | .5336 | .2608 | 1.000424268402 | $\mathrm{MPZ}[.0168,.11]$ |

The margins $\theta-\lfloor\theta/h\rfloor h$ in the three rows are respectively $1773/819200000$, $183/327680000$, and $12519/3276800000$. The third cap is small enough to place every modulus prime below $x^{0.11}$, including on the longer leg. None of these MPZ statements is currently used as a theorem. For comparison, imposing the still smaller cap .099429 everywhere gave .998045679802 in the third row. A subcritical value is a failure of this certificate, with no optimality claim.

## Asymmetric support and its cost

In the higher-radius pairing schedules of Song–Yue, the two factors need not obey the same fragment cap. We can measure this directly. For the outer array impose $c_1=h\lfloor .13/h\rfloor$, and when testing against an erased array at a retained upper radius greater than $a$, impose $c_0=h\lfloor .099429/h\rfloor$ on its retained coordinates. Use $X=.259$ unless specified. The small cap affects only the test itself, not the integration in the erased coordinate.

The cell sets of the two measures can be made nested. First take the small-cap set of mass $h m_{0,j}/M$, then add a subset of its complement in the large-cap cell of mass $h(m_{1,j}-m_{0,j})/M$. One can cut the complement by the total since the pushforward has no atoms. The two integer arrays are checked to be ordered. The mixed computation therefore uses the same erased coefficients computed at $c_1$ and changes only the retained Gram law for the restricted tests to $c_0$. This evaluates the true projection onto a smaller set, and all larger tail prices continue to use $c_1$. The [inner cap calculation](../certificates/fragments_inner.txt) gives

| $a$ | Undiscounted test mass removed through .2608, rounded down | Score at $\theta=.533$ | Score at $\theta=.5336$ |
|---:|---:|---:|---:|
| .23595 | .001822370797 | .999896936175 | 1.000845407715 |
| .2408 | .001420718859 | 1.000298588114 | 1.001247059653 |
| .249 | .000744215290 | 1.000975091682 | 1.001923563222 |

As in [the restricted condition](restricted.md), it suffices for the mixed terms to have distribution on $Q=Wde$ where $d\le x^X$, $e\le x^R$, $de\le x^{h\lfloor\theta/h\rfloor}$, both factors are $x^{c_1}$-smooth, and either $d\le x^a$ or $d$ is $x^{c_0}$-smooth. Assign common primes to the test. The allowed non-wheel residues are still $h_i-h_j$. A coherent discrepancy sum with every fixed log saving is sufficient. In particular for $a=.23595$ and $Q>W x^{.51934}$ the small-cap condition on $d$ is forced. The geometry uses the stated radii as numerical comparisons with Song–Yue, without identifying our altered supports with theirs.

## Isolating the long outer leg

The outer radius in this trial is .28339, exceeding the .2758746934 cutoff $O$ of Song–Yue. To see whether only the inner part needs improved arithmetic, grant an ideal prime pairing estimate through level $\eta=.5336$ on retained partner radii at most $O$, and only through $\lambda$ above $O$. For a test at upper index $j$, grant all partners through index
$$
 y_j=\min\left(N,\max\left(\lfloor\lambda/h\rfloor-j,\
                   \min(\lfloor O/h\rfloor,\lfloor\eta/h\rfloor-j)\right)\right).
$$
This is a decreasing sequence in the weak sense. Group consecutive equal values. The first group has $y_j=N$ and gets full credit. At a drop from $v$ to $u$ charge the tail of indices $u+1,\ldots,v$ in the new group. The earlier groups have zero mixed term with that tail by construction. Its auxiliary denominator is at least $0.49999-vh$. The final $y_j$ always exceeds the largest test index. Thus the same prefix inequality applies, including when several consecutive groups use one price. The implementation merges adjacent groups if the ratio of cost to signal decreases, and uses nondecreasing rounded prices, all at most one. Only feasibility of these prices is needed.

The [frontier calculation](../certificates/fragments_frontier.txt) with $a=.23595$ gives the following lower scores.

| $\lambda$ | .5000 | .5250 | .5284 | .5310 | .5320 | .5330 | .5336 |
|---:|---:|---:|---:|---:|---:|---:|---:|
| Score | .979719 | .994639 | .996882 | .998716 | .999472 | 1.000291 | 1.000845 |

Even assigning full prime main terms at .5284 on the exterior is insufficient for this particular certificate. A signed minorant or a theorem for marked five-prime products does not give full transfer at the displayed levels. This leaves a concrete missing input on partners above $O$, as well as the reliable control of the lower region, whose ideal estimates in the table still omit the dense-divisibility exclusions, five-prime residuals and coverage failures of the original proof.

## Reproduction

Use Python with python-flint 0.9.0 from the repository root. The scripts make no random choices. They depend on the frozen integer data and the fine price routine, with all grid sizes and thresholds passed explicitly.

~~~sh
python experiments/fragments.py --n 65536 --cap .13 .099429
python experiments/fragments.py --n 65536 --cap .11 .115
python experiments/fragments_inner.py
python experiments/fragments_frontier.py
~~~
