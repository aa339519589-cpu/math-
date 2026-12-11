# Sharing a correction between long pairs

This is a variational improvement to [the classical transfer](tuples.md#5-transferring-the-enlarged-support-criterion). Its example concerns the **cost of a correction**, not a reduction in a prime gap. The ordinary prime-distribution threshold is not passed.

Let $\mathcal B$ be the $m\ge2$ pairs of shifts separated by more than $H$. Work in the real Hilbert space on the radius-two simplex with Lebesgue measure. Extend a main profile $F$ supported in the radius-one simplex by zero. Let $P_e$ replace a function by its average over the two coordinates of the pair $e$ at each fixed value of all other coordinates. This is an orthogonal projection by Fubini. In particular $P_e F=P_e G$ is equivalent to equality of the double erasures. Write
$$
 b_e=P_eF,\quad D=\sum_e\|b_e\|^2,\quad C=\sum_{e<f}\langle b_e,b_f\rangle,
 \quad T=\sum_e b_e.
$$
The minimum ordinary cost of one separate square per edge is $D$. These profiles may overlap heavily.

## A common component

Use one common correction $G_0$ and a private correction $G_e$ per edge. Require only
$$
 P_e(\sqrt t\,G_0+\sqrt{1-t}\,G_e)=b_e,\qquad 0\le t<1.
$$
Here $t$ may be arbitrary if no three shifts are pairwise separated by more than $H$. In general let $s_*$ be the maximum cardinality of a set of pairwise far shifts and use $t\le1/(s_*+1)$ when $s_*\ge3$.

If there are no close primes, the $s\ge2$ prime shifts induce $h=\binom s2$ bad pairs. For each of them, writing $S_Q$ for the divisor sum in [Section 5](tuples.md#5-transferring-the-enlarged-support-criterion), we have
$$
 S_F=\sqrt t\,S_{G_0}+\sqrt{1-t}\,S_{G_e}.
$$
Sum these identities and apply Cauchy–Schwarz. Then
$$
 (s-1)S_F^2\le \frac{(s-1)(1+(h-1)t)}h\left(S_{G_0}^2+\sum_e S_{G_e}^2\right).
$$
The coefficient is 1 when $s=2$, and at most 1 when $s\ge3$ by $t\le1/(s+1)$. Counts 0 and 1 require no estimate. The linear erasure constraints survive the joint tensor approximation of Section 5, since all profiles use the same cell averages and smoothing functions. Thus the same proof of the prime-gap implication applies with cost $D'=\|G_0\|^2+\sum_e\|G_e\|^2$ replacing $D$. In particular $J_k(F)>4(I(F)+D')$ would suffice.

Take $w=1+(m-1)t$ and
$$
 G_0=\sqrt t\,T/w,\qquad G_e=(b_e-\sqrt t\,P_eG_0)/\sqrt{1-t}.
$$
These profiles satisfy the constraints. Expanding, using $\sum_e\langle b_e,P_eT\rangle=\|T\|^2$ and $\sum_e\|P_eT\|^2\le m\|T\|^2$, yields
$$
 D'\le\frac{D-t\|T\|^2/w}{1-t}
 =D-\frac{2tC-(m-1)t^2D}{(1-t)w}.\tag{1}
$$
Consequently any $C>0$ admits a strict saving, even when three or more primes are possible. For nonzero nonnegative $F$, each $b_e$ is positive a.e. on $\{F>0\}$ by conditional integration, so $C>0$.

For fixed $t$, optimizing the shared component is also explicit. Substitution of the minimum-norm private components reduces the problem to minimizing
$$
 \|G_0\|^2+(1-t)^{-1}\sum_e \|b_e-\sqrt t P_eG_0\|^2.
$$
The exact solution is $G_0=\sqrt t ((1-t)I+t\sum_e P_e)^{-1}T$, with bounded inverse since $t<1$. Formula (1) avoids computing this inverse.

## A uniform-profile certificate at 39 shifts

Take the 37 shifts of [Section 1](tuples.md#1-exact-extremal-data-with-no-diameter-cutoff), followed by 176 and 182. At $H=174$ the bad pairs are $(0,176),(0,182),(2,182),(6,182)$. Four unordered pairs of edges share a vertex. Use $F=\mathbf1_{\Delta_k(1)}$, $k=39$. Let $s$ be the sum of coordinates outside $e$. Then $b_e=(1-s)_+^2/(2-s)^2$ away from the null boundary, so
$$
 D/m=\frac{1}{2(k-3)!}\int_0^1\frac{s^{k-3}(1-s)^4}{(2-s)^2}\,ds
 \le\frac{12}{(k+2)!}.
$$
For adjacent edges write $1-r$ for the sum outside their three vertices. The two leaves may run independently over $0\le x,y\le r$ and the common coordinate has length $1+r-x-y\ge1-r$. The cylinder averages are bounded below by $(r-x)^2/(1+r)^2$ and $(r-y)^2/(1+r)^2$. Hence each such pair contributes at least
$$
 \frac{1}{9(k-4)!}\int_0^1\frac{(1-r)^{k-3}r^6}{(1+r)^4}\,dr
 \ \ge\ \frac{80(k-3)}{(k+4)!}\left(1+\frac{7}{k+4}\right)^{-4}
$$
by Jensen with a beta distribution of mean $7/(k+5)\le7/(k+4)$. The other overlaps are nonnegative. At $t=1/40$ equation (1) gives
$$
 C/D\ge79507/1093750,\qquad (D-D')/D\ge23687/14109375>0.0016.
$$
[Exact verification](../experiments/shared_edges.py) uses only Python integers and fractions. The constant trial itself has $J_k/I=2k/(k+1)<2$. The strict improvement is measured against its separate pair costs. A viable application would have to optimize a nonconstant trial and establish every required distribution estimate.
