# Optimizing admissible tuples for a short pair, and a two-coordinate compression lemma

These are finite combinatorial and variational results, not a prime-gap bound.
They require no claim from a gap preprint. The motivating parameters come from
[Song–Yue, arXiv:2612.03693v1, §4](https://arxiv.org/abs/2612.03693v1).
For the classical simplex variational problem see
[Polymath8b, arXiv:1407.4897](https://arxiv.org/abs/1407.4897).

## 1. Exact extremal data with no diameter cutoff

A finite integer set $A$ is admissible when it misses a residue modulo every
prime. Write $D(k)$ for the minimum diameter of an admissible $k$-set. For a
target $H$, define the cost
$$
 b_H(A)=\#\{(a,b)\in A^2:b-a>H\},\qquad
 B_H(k)=\min_{|A|=k,\ A\ \mathrm{admissible}} b_H(A).
$$

**Finite theorem.** $D(37)=168$ and $D(38)=176$. The following are exact
values of $B_H(k)$ over all diameters. A dash means no claim.

| $H$ | 38 | 39 | 40 | 41 | 42 | 43 | 44 |
|---:|---:|---:|---:|---:|---:|---:|---:|
|168|3|8|13|19|27|36|–|
|170|2|6|11|16|23|32|43|
|172|2|6|11|16|23|31|40|
|174|1|4|8|13|19|27|36|

For example the following admissible 37-tuple has diameter 168.

    0 2 6 8 12 18 20 26 30 32 36 42 48 50 56 62 68 72 78
    86 90 96 98 102 110 116 120 128 132 138 140 146 152 156 158 162 168

Appending 176, 182, 186, 188 successively gives optimal costs at $H=174$
for $k=38,39,40,41$. A different 42-tuple of width 200 achieves cost 19.

    0 2 6 12 18 20 26 30 32 36 42 48 50 56 62 68 72 78 86 90 96
    98 102 110 116 120 128 132 138 140 146 152 156 158 162 168 176 180 182 186 188 200

To reproduce the theorem run from the project root

    python3 experiments/tuples.py > /tmp/tuples.json
    cmp /tmp/tuples.json certificates/tuples.json
    python3 experiments/tuples_check.py

The first program generates witnesses, all normalized 37-patterns in 174
and 38-patterns in 176, overlap counts, and the induction data. The second
independently checks the 174 row by a bit-mask search. Both use Python
integers and the standard library. Running without Python optimization
enables assertions.

**Proof of the enumeration.** Translate the least element to zero. The
prime 2 forces all shifts to be even. To enumerate the normalized
$m$-patterns of width at most $H$, start with all even points of $[0,H]$.
At each odd prime $p\le m$ delete a nonzero residue class in all possible
ways, discarding nodes with fewer than $m$ points. If any residue is
already missing, just keep that node. Every target pattern remains in
some surviving superset by induction, and every final $m$-subset
containing zero is admissible, since primes above $m$ are automatic.
There are 24 patterns at $(174,37)$ and 6 at $(176,38)$, of minimum
widths 168 and 176 respectively.

For the cost table choose $m=34,34,35,36$ at $H=168,170,172,174$
respectively. There are $33520,81630,8162,1102$ normalized patterns at
these parameters. For $k>37$ the first and last $m$ points of an ordered
$k$-tuple overlap in $2m-k>0$ places. If both blocks fit in $H$, enumerate
the two patterns by matching this overlap after translation and test
admissibility of the union. Otherwise one extreme point has at least
$k-m+1$ far neighbors, so the cost is at least
$B_H(k-1)+k-m+1$ by deleting it. Starting at $B_H(37)=0$, the computed
minimum among matched patterns never exceeds this alternative lower
bound. This proves the table by induction for unbounded tuples.

There is also a short obstruction at 174. The 24 normalized 37-patterns
admit only six admissible overlaps at offset one and none at offsets
2 through 36. Indeed, the suffix and prefix of length $37-d$ must
coincide after translation and the union must pass all primes through
$37+d$. Thus for $38\le k\le73$ at most two of the $k-36$
consecutive 37-blocks can fit inside 174. Every pair at index difference
at least 37 is far, giving
$$
 B_{174}(k)\ \ge\ \binom{k-36}{2}+k-38.
$$
This is sharp through $k=42$.

**Independent check.** For the 174 row, if either extreme 36-block
fails, endpoint deletion suffices. Otherwise halve the shifts and
write $w$ for the width. Width at most 87 is ruled out by direct
residue recursion. For $w>87$ the windows $[0,87]$ and $[w-87,w]$
share at least $72-k\ge28$ selected integers, so $w\le147$.
The checker searches each such width with both endpoints fixed,
pruning by counts and omitted residues. In each terminal set all
points in the intersection have zero far neighbors. One can therefore
fill as many slots from the intersection as possible, keeping both
endpoints, and enumerate just the remaining choices on the two sides.
All subsets of size at most 44 satisfy the required prime restrictions.

## 2. What a pair penalty would need to buy

Let $P_i(n)$ denote primality of the $i$-th shift. In the absence of a
prime pair of distance at most $H$ among the shifts at $n$,
$$
 \sum_i P_i(n)-1 \le
 \sum_{i<j,\ h_j-h_i>H}P_i(n)P_j(n).
$$
This follows from $r-1\le\binom r2$. Thus with nonnegative weights a
strict excess of the normalized first moment over 1 greater than
$b_H(A)$ times a uniform upper bound on each normalized far pair
suffices. The exact table minimizes this multiplier. This condition
does not supply the needed estimates on correlations.

With **fixed linear coefficients** there is a sharp obstruction.
Suppose $c_i\ge0$ and every subset with all spacings $>H$ has total
coefficient at most 1. Let $d_i$ be the maximum sum over such chains
ending at $i$. The intervals $(d_i-c_i,d_i]\subset[0,1]$ for two
shifts more than $H$ apart are disjoint by appending the later shift
to the earlier chain. Hence at each $t$ the shifts whose intervals
contain $t$ span at most $H$. Integration writes the coefficient
vector as a convex combination of indicators of short subtuples.
For $H=174$ each has at most 37 members. Consequently an improvement
based on just these fixed coefficients and a common weight must
already work for one short subtuple. This does not rule out varying
the weight with the detected shift or a nonlinear correction.

## 3. A simplex obstruction for suppressing the bad pair

Use Lebesgue measure on the nonnegative simplex $\Delta_k$ of radius
one, with profiles extended by zero. Let $E_i$ integrate coordinate
$i$, $I(F)=\|F\|_2^2$, $J_S(F)=\sum_{i\in S}\|E_i F\|_2^2$,
$J_k=J_{\{1,\ldots,k\}}$, and $M_k=\sup_{F\ne0} J_k(F)/I(F)$.
Finite or separable Hilbert-valued profiles give the same constant
by expansion in an orthonormal basis. Put $z=(t_3,\ldots,t_k)$,
$R(z)=1-\sum z_i$, and $m_F=E_1E_2 F$. Use subscripts “core” for
the last $k-2$ coordinates.

**Compression theorem.** For $k\ge2$,
$$
 m_F=0\quad\Longrightarrow\quad J_k(F)\le M_{k-1} I(F).
$$
More generally for profiles on the **same simplex** with
$m_F=L m_G$ and $L$ a fixed linear contraction,
$$
 J_k(F)+\tfrac12 J_{\rm core}(G)
 \le M_{k-1}\big(I(F)+\tfrac12 I(G)\big).
 \tag{1}
$$
If only $\|m_F(z)\|\le\|m_G(z)\|$ holds almost everywhere, the
version of (1) without the core credit on the left still holds.
In particular a sum of auxiliary squares charged at full ordinary
norm with the same support and pointwise Gram domination cannot
improve the $M_{k-1}$ threshold for this criterion.

**Proof.** Regard each fiber as supported on the triangle
$T_r=\{x,y\ge0:x+y\le r\}$ inside the unit square. For $r>0$ extend
by zero to $[0,r]^2$. The orthogonal projections onto functions of
$x$ and of $y$ commute and their product is projection onto constants.
The sum of the two projections minus their product is an orthogonal
projection. Thus
$$
 \|E_1 f\|^2+\|E_2 f\|^2
 \le r\|f\|^2+r^{-1}\left\|\int f\right\|^2
 \le r\big(\|f\|^2+\tfrac12\|g\|^2\big)
 \tag{2}
$$
when $\int f=L\int g$, by Cauchy–Schwarz on area $r^2/2$.
Let $D_r$ be the closed Hilbert space of such pairs supported in
$T_r$, with norm squared $\|f\|^2+\|g\|^2/2$. These spaces are
nested. The fixed linear map $C(f,g)=(E_1 f,E_2 f)$ into the direct
sum $K$ of two one-variable $L^2$ spaces has norm at most $\sqrt r$
on $D_r$. The first assertion uses $g=0$.

Here is a finite-mesh simultaneous dilation, to avoid assuming that
fiberwise isometries preserve core integrals. Fix $r_j=j/N$. Construct
an isometry $U:D_1\to L^2([0,1];K')$ with
$U(D_{r_j})$ supported on $[0,r_j]$ and $\int Uv=Cv$, identifying
$K$ with a subspace of $K'$. Start at zero. At step $j$ the required
constant component on $[0,r_j]$ is $Cv/r_j$. The positive
semidefinite form
$$
 Q_j(v,w)=\langle v,w\rangle_{D_1}
             -\langle Cv,Cw\rangle_K/r_j
$$
is the required inner product of the mean-zero parts. On the previous
space these parts already realize this form, by extending the old
image by zero and subtracting the new constant component. Take the
Hilbert completion of $D_{r_j}/\ker Q_j$ for this form. The isometry
from the closure of the previous image in this quotient to the
already assigned mean-zero parts extends to the orthogonal complement
using fresh separable directions in $K'$ multiplied by a fixed
mean-zero unit scalar function on $[0,r_j]$. Adding back $Cv/r_j$
gives an isometry agreeing with all earlier images. Finitely many
fresh copies of $\ell^2$ suffice.

Apply this **one fixed** $U$ to the fibers $(F_z,G_z)$. The new
profile on $(t,z)$ is supported in the $(k-1)$-simplex of radius
$1+1/N$ by rounding $R(z)$ upwards. Its first erasure has squared
norm $\|E_1F\|^2+\|E_2F\|^2$. Each core erasure commutes with $U$
by linearity and boundedness, so its squared norm is the sum of
the old contributions with coefficients $1,1/2$. The ordinary norm
has the same decomposition. Scaling the variational bound to radius
$1+1/N$ and letting $N$ tend to infinity proves (1).

For just pointwise domination replace $G_z(x,y)$ by
$m_F(z)\|G_z(x,y)\|/\int\|G_z\|$ with value zero when the denominator
vanishes. This gives $m_{G'}=m_F$ and $I(G')\le I(G)$. Apply (1)
and discard the nonnegative core credit.

**Scope.** This argument controls a classical simplex, with exact
double erasure and ordinary-norm penalties. It does not apply by
itself to a larger support for the auxiliary square, a signed hybrid
prime estimate, or the fragment-dependent measures in recent gap
papers. The distinction matters. In the same normalization, a
correction on radius $S>1$ of least norm under $m_G=m_F$ has cost
$$
 2\int \frac{\|m_F(z)\|^2}{(S-\sum z_i)^2}\,dz
$$
by constant extension in each triangle. Replacing $S$ by 1 can cost
an unbounded factor near $R(z)=0$. Nor is a double erasure identity
a general necessity for pointwise suppression in every sieve model.

## 4. Breaking that obstruction with a larger correction support

Consider the following **variational** problem. $F$ has simplex radius
one and $G$ has simplex radius two. Both have $n+1$ coordinates, denoted
by $(x,y,z)$ with $n-1$ coordinates in $z$. Define
$$
 V_n=\sup_{E_xE_y F=E_xE_y G}
 \frac{J_{n+1}(F)}{I(F)+I(G)}.
$$
The supremum excludes zero denominator. The previous section shows that
using the same radius one for both profiles cannot beat $M_n$.

**Proposition.** $V_{37}>M_{37}+10^{-6}$. More generally
$V_n>M_n$ whenever $n\ge2$ and $2M_n^2/n<(1+M_n/n)^2$.

This is a gain for a particular functional. A radius twice as large is
motivated by the difference between ordinary and prime-weighted sieve
supports. Section 5 gives the classical Bombieri–Vinogradov transfer.
For $n=37$ it cannot yield a prime-gap bound by itself, since
$V_{37}\le M_{38}\le 38\log(38)/37<4$.

**Proof.** On $\Delta_n$ let $A_n=\sum E_i^* E_i$. This is a bounded,
positive semidefinite self-adjoint operator, with norm $M_n$. The
weight $w_i=1-\sum t_j+n t_i$ has $\sum_i w_i=n$ and
$\int_0^{R_i}dt_i/w_i=\log(n)/(n-1)$ on each nondegenerate fiber of
length $R_i=1-\sum_{j\ne i}t_j$. Cauchy–Schwarz gives
$M_n\le n\log(n)/(n-1)$.

There are nonnegative symmetric coordinatewise decreasing unit profiles
$f$ with $m=J_n(f)\to M_n$. Indeed $A_n$ preserves all three properties
by integration along coordinate fibers and positive summation. Use
normalized powers $A_n^r 1$. The spectral measure of the constant
function has upper support endpoint $M_n$, since an endpoint
$b<M_n$ would imply
$\|A_n^r h\|_2\le\|h\|_\infty b^r\|1\|_2$ for all bounded $h$
by positivity. All such $h$ would then have spectral support in
$[0,b]$, contradicting density. Normalized even moments concentrate
near the upper endpoint, proving the claim.

For $0\le y<1$ put $s=1-y$ and $f_y(u)=s^{-n/2}f(u/s)$, where
$u=(x,z)$. Take $F(x,y,z)=g(y)f_y(u)$ for nonnegative $g$ supported
on $[0,T]$, $T<1$. Write
$$
 A=\int g,\quad B=\int yg,\quad C=\int g^2,\quad D=\int yg^2.
$$
Then $I(F)=C$ and the old coordinates contribute $m(C-D)$ to
$J_{n+1}(F)$ by scaling. The additional coordinate contributes at least
$(A-\lceil n/2\rceil B)^2$ if $A-\lceil n/2\rceil B\ge0$, since
$$
 \langle f_y,f\rangle=s^{n/2}\int f(v)f(sv)\,dv
       \ge s^{n/2}\ge 1-\lceil n/2\rceil y.
$$

Put $R=1-\sum z_i$ on $\Delta_{n-1}$. Take $G$ constant on each
$(x,y)$-triangle of radius $1+R$, with integral $E_x E_y F(z)$ there,
and zero for $z\notin\Delta_{n-1}$. Hence
$I(G)=2\|(1+R)^{-1}E_x E_y F\|^2$. For each $y$ let
$J=\|E_x f_y\|^2=s m/n$. Under the probability density
$|E_x f_y|^2/J$ the expectation of $1/R$ is at most $1/J$, by Cauchy
on each $x$-fiber of length at most $R$. The function
$u\mapsto u^2/(1+u)^2$ is increasing and concave on $[1,\infty)$.
Thus
$$
 \|(1+R)^{-1} E_x f_y\|^2\le J/(1+J)^2
 \le (m/n)/(1+m/n)^2
$$
using $J\le m/n\le1$. Minkowski gives $I(G)\le K(m)A^2$, where
$K(v)=2(v/n)/(1+v/n)^2$. Taking the limit along the profiles proves
$$
 V_n\ge \frac{M_n(C-D)+(A-\lceil n/2\rceil B)^2}
                   {C+K(M_n)A^2}.
 \tag{3}
$$

Use $g(y)=(1-y/T)_+/(y+e)$ with $e>0$. For $L=\log(1+T/e)$,
$$
 A=(1+e/T)L-1,\quad B=T/2-eA,\qquad
 C=(1+e/T)^2(1/e-1/(e+T))-2(1+e/T)L/T+1/T,\qquad
 D=A-B/T-eC.
$$
As $e\downarrow0$ the excess numerator over $M_n$ times the
denominator in (3) is $(1-M_n K(M_n))L^2+O_n(L)$ at fixed $T$,
proving the general assertion. For $n=37$ take $T=1/50$,
$e=3/10^7$, $U=3.712\ge M_{37}$ and $\delta=10^{-6}$. Then
$$
 (A-19 B)^2-U D-(U+\delta)K(U)A^2-\delta C>0.22.
$$
The command below verifies this last inequality and the upper bound
on $M_{37}$ with rational arithmetic. It uses the positive series for
$\log t$ in powers of $(t-1)/(t+1)$ on $[1,2]$ with the first omitted
term multiplied by a geometric tail factor. Monotonicity in $U$ now
proves the claimed strict inequality.

    python3 experiments/tuples_radius.py

## 5. Transferring the enlarged-support criterion

**Proposition.** Let $A=\{h_1<\cdots<h_k\}$ be admissible, $k\ge2$,
and let $\mathcal B$ consist of pairs $i<j$ with $h_j-h_i>H$.
Suppose $F$ on the radius-one simplex and $G_{ij}$ on the radius-two
simplex are real square-integrable and satisfy
$$
 E_i E_j F=E_i E_j G_{ij}\quad ((i,j)\in\mathcal B),\qquad
 J_k(F)>4\left(I(F)+\sum_{\mathcal B} I(G_{ij})\right).
 \tag{4}
$$
Then infinitely many consecutive prime gaps are at most $H$.
In particular $V_{k-1}>4$ would suffice when there is exactly one
bad pair.

**Proof.** Dilate all profiles towards the origin by the same factor
slightly below one. This preserves the erasure identities and the
strict inequality by continuity. Approximate the profiles by averages
on a common fine Cartesian grid in the positive orthant, preserving
the strict radii. Integrating out two coordinates then gives the grid
average of the corresponding erasure, so all identities persist.
Replace each interval indicator by the same choice, per interval,
of a smooth bump supported inside the interval with the same integral.
This preserves the identities again. The finite tensor approximants
can be made arbitrarily close in $L^2$, and all erasures are bounded
on the fixed box. Thus (4) persists, and each summand has its entire
rectangular support inside the required strict radius.

For such a profile $Q$ let
$$
 B_Q(t)=\int_{u_i\ge t_i\ (\forall i)} Q(u)\,du,\qquad
 S_Q(a)=\sum_{d_i\mid a+h_i\ (\forall i)}
          \left(\prod_i\mu(d_i)\right)
          B_Q(4\log_X d_1,\ldots,4\log_X d_k).
$$
If $a+h_i$ and $a+h_j$ are prime for $a\in[X,2X]$ with large $X$,
the corresponding divisor coordinates must be 1 in any contributing
summand. Hence $S_F(a)=S_{G_{ij}}(a)$ exactly, by the erasure identity.
In the absence of a close prime pair among these shifts, Section 2 gives
$$
 \left(\sum_i P_i(a)-1\right) S_F(a)^2
 \le \sum_{\mathcal B} S_{G_{ij}}(a)^2.
$$

Use the notation of [Polymath8b, §§2–3](https://arxiv.org/abs/1407.4897),
$W=\prod_{p\le\log\log\log X}p$, $B=\varphi(W)\log X/W$.
Sum over $a\in[X,2X]$ in a class modulo $W$ avoiding divisibility of
all shifts by primes dividing $W$, available by admissibility and CRT.
With $L=4^k B^{-k}X/W$, Theorem 3.6(i) gives
$\sum_a S_Q(a)^2/L=I(Q)+o(1)$ for every profile above. Each
tensor primitive has sum of upper supports in base-$X$ logs strictly
below $1/2$, so pairwise products meet that theorem's range. Changing
variables in the mixed derivative gives the factor $4^k$.
Theorems 2.3 and 3.5(i) applied to $F$ give
$$
 \sum_a P_i(a) S_F(a)^2/L=\tfrac14\|E_i F\|^2+o(1).
$$
Indeed the products after removing coordinate $i$ have support sum
strictly below $1/2$ since $F$ itself has range below $1/4$. A single
fixed distribution exponent below $1/2$ suffices for this finite
collection. The prime log weight can be divided by $\log X$ with
relative error $o(1)$ on this interval. The main term is
$4^{k-1}B^{1-k}X/(\varphi(W)\log X)$ times the indicated integral.
Summing contradicts (4) for every sufficiently large $X$ if there is
no close pair. A close pair encloses a consecutive gap no larger than
its separation. This proves the proposition.

For fixed $F$ the best cost for each correction in (4) is the explicit
fiberwise minimum in Section 3 with $S=2$. This reduces the search to
one function with a sum of negative double-erasure terms. For symmetric
$F$ each cost is identical, explaining the role of $B_H(k)$ in this
particular search. With $k=38$ the simple upper bound in Section 4
forces a change to a stronger distribution theorem or another
criterion before this approach can improve the target 174.

## 6. Simultaneous zero penalties at arbitrary dimension

The compression argument also works when arbitrarily many shifts are
allowed. Let $q$ be the maximum size of a subset of $A$ of diameter at
most $H$. If $E_iE_jF=0$ for every pair at distance greater than $H$,
then
$$
 J_k(F)\le M_q I(F).
$$
Indeed assign the ordered shifts cyclic colors $1,\ldots,q$.
Two indices of a common color are at distance greater than $H$ in
shift values, or else at least $q+1$ shifts would fit. For a color
class of size $b>1$, view its profiles on the fiber simplex of radius
$r$ in the cube $[0,r]^b$. The commuting projections averaging each
of these coordinates have mutually orthogonal images **on such a
profile**, since their pairwise products kill it. Thus
$\sum_{i\ {\rm in\ class}}\|E_i f\|^2\le r\|f\|^2$ by Pythagoras.
The same finite-mesh dilation as in Section 3 replaces the whole
class by one coordinate. Its fixed isometry commutes with every
remaining double erasure, preserving the required zeros. Rescale
the enlarged support back to radius one, losing at most the factor
$1+1/N$ in the quotient. After at most $q$ operations let $N$ tend
to infinity. This proves the assertion. In particular at $H=174$
arbitrarily many shifts cannot evade the 37-coordinate obstruction
merely by imposing exact vanishing of all far-pair erasures.
