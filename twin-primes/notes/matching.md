# Two disjoint pair corrections on the same simplex

This note uses the classical simplex functional of
[Polymath8b, §3](https://arxiv.org/abs/1407.4897), the finite-mesh
isometry in [tuples, §3](tuples.md#3-a-simplex-obstruction-for-suppressing-the-bad-pair)
and the coefficient vectors of [shared edges](shared-edges.md).
The question is whether sharing auxiliary squares can bypass the
lower-dimensional variational bound. Here is an obstruction for two
disjoint long edges and modest sharing. All profiles in this result
have **the same support radius**. It does not bound the radius-two
correction in the transfer of [tuples, §5](tuples.md#5-transferring-the-enlarged-support-criterion).

Write $I(F)=\|F\|_2^2$ and $J_k(F)=\sum_i\|E_i F\|_2^2$, where $E_i$
integrates out coordinate $i$ and profiles on $\Delta_k$ are extended
by zero. Let $M_k=\sup J_k(F)/I(F)$ on the simplex of radius one.
For an edge $e=\{i,j\}$ write $m_e=E_iE_j$.

## Theorem

Suppose $k\ge4$, $e_1,e_2$ are disjoint edges, and
$F,G_1,G_2\in L^2(\Delta_k)$ satisfy
$m_{e_i} F=m_{e_i} G_i$ for $i=1,2$. Then
$$
 J_k(F)\le M_{k-2}\left[I(F)
 +\frac58\big(I(G_1)+I(G_2)\big)
 +\frac{2}{15}I(G_1-G_2)\right].
 \tag{1}
$$
Suppose further that $G_i=\langle v_i,\mathbf G\rangle$ with fixed
unit coefficient vectors satisfying $\langle v_1,v_2\rangle=t\in[0,3/5]$
and $\mathbf G$ a vector of auxiliary profiles. Then
$$
 J_k(F)\le M_{k-2}\big(I(F)+I(\mathbf G)\big).
 \tag{2}
$$
Indeed the quadratic form on the two coefficients in (1), pulled back
to the vector space, has eigenvalues $5(1+t)/8$ and
$107(1-t)/120$ along $v_1+v_2$ and $v_1-v_2$, respectively, and is
zero off their span. Both eigenvalues are at most one.

For the 39-shift example in [shared edges](shared-edges.md) take
$(0,176)$ and $(2,182)$, a matching. In the common/private construction,
$v_i$ has entries $\sqrt t$ in the common slot and $\sqrt{1-t}$ in
its private slot. Thus even if the auxiliary family simultaneously
corrects every other edge, (2) gives the $M_{37}$ ceiling when all
radii are one and $0\le t\le 3/5$. No conclusion for larger $t$ follows.

## Proof of (1)

### One compression and its support estimate

Name the first edge variables $x,y$, the second $u,v$, and all
others $z$. For $r\in[0,1]$ put
$T_r=\{x,y\ge0:x+y\le r\}$. Let $D_r$ be the space of pairs
$(a,b)$ supported in $T_r$ with $\int a=\int b$, in the Hilbert norm
$\|(a,b)\|_D^2=\|a\|^2+\|b\|^2/2$. The map
$C(a,b)=(E_x a,E_y a)$ has norm at most $\sqrt r$ on $D_r$. In fact
the two coordinate averages on $[0,r]^2$ are commuting orthogonal
projections with product the projection onto constants, so
$$
 \|C(a,b)\|^2
 :=\|E_xa\|^2+\|E_ya\|^2
 \le r\|a\|^2+\left|\int a\right|^2/r
 \le r\big(\|a\|^2+\|b\|^2/2\big)
$$
for $r>0$, by Cauchy on area $r^2/2$. At radius zero this is trivial.

Fix $h=1/N$. By the finite-mesh construction in tuples, §3 there
is a fixed linear isometry $U:D_1\to L^2([0,1];K)$, for a separable
Hilbert space $K$, with
$$
 \int U(a,b)(s)\,ds=C(a,b), \qquad
 U(D_r)\subset L^2([0,r+h];K).
 \tag{3}
$$
Here the codomain of $C$ is included isometrically in $K$. The
construction uses nested mesh radii $jh$, prescribing the integrals
by the constant part and extending the isometry on mean-zero parts
by the positive form $\langle d,d'\rangle_D-\langle Cd,Cd'\rangle/(jh)$.
Rounding up gives (3) for arbitrary $r$.

We need the following weighted estimate for $0<R\le1$, $(a,b)\in D_R$:
$$
 \int_0^{R+h}\frac{\|U(a,b)(s)\|^2}{(R+h-s)^2}\,ds
 \le \int_{T_R}
 \frac{|a|^2+|b|^2/2+(4/15)|a-b|^2}{(R-x-y)^2}\,dx\,dy .
 \tag{4}
$$
Extend the image by zero when $R+h>1$. We may assume the right side
finite. Simply cutting $a,b$ off at a smaller radius would not preserve
the equal-integral condition. Instead let
$$
 H(r)=\int_{T_r}(a-b),\qquad H(0)=H(R)=0.
$$
For $0<r<R$ the squared tail above $r+h$ of $U(a,b)$ is at most
$\operatorname{dist}((a,b),D_r)^2$ by (3) and isometry. This equals
$$
 \int_{T_R\setminus T_r}(|a|^2+|b|^2/2)
 +\frac{2|H(r)|^2}{3r^2}.
$$
Indeed on $T_r$ the linear functional $\int(a-b)$ has Riesz vector
$(1,-2)$ of squared norm $3r^2/2$. Use
$$
 (R+h-s)^{-2}\le R^{-2}
 +\int_0^R\frac{2\mathbf 1_{\{s>r+h\}}}{(R-r)^3}\,dr
 \quad(0\le s<R+h).
$$
Tonelli and the tail bound recover the first two terms on the right
of (4), with extra cost at most
$$
 \frac43\int_0^R\frac{|H(r)|^2}{r^2(R-r)^3}\,dr.
$$

### The weighted Hardy estimate

For this $H$ one has
$$
 5\int_0^R\frac{|H(r)|^2}{r^2(R-r)^3}\,dr
 \le \int_0^R\frac{|H'(r)|^2}{r(R-r)^2}\,dr
 \le \int_{T_R}\frac{|a-b|^2}{(R-x-y)^2}\,dx\,dy.
 \tag{5}
$$
The second inequality is Cauchy on the segment parameterized by
$x\in[0,r]$, since $H'(r)=\int_0^r(a-b)(x,r-x)\,dx$ a.e.
For the first put $p=1/[r(R-r)^2]$, $w=1/[r^2(R-r)^3]$ and
$f=r^2(R-r)^3$. Then $pf'=2R-5r$ and $-(pf')'=5wf$.
On any compact interior interval integration by parts gives
$$
 \int(p|H'|^2-5w|H|^2)
 =\int p f^2|(H/f)'|^2
   +\left[\frac{pf'}f|H|^2\right]_{\rm endpoints}.
$$
The boundary term vanishes in the limit. Indeed
$|H(r)|^2\le(\int_0^r p|H'|^2)(\int_0^r 1/p)=o(r^2)$ at zero,
and integrating from the right gives $o((R-r)^3)$ at $R$.
This proves (5) by exhaustion and proves (4).

### Charging the second correction

Apply $U$ at each fixed $(u,v,z)$ to $(F,G_1)$ as functions of
$(x,y)$, producing a vector-valued profile $Q(s,u,v,z)$ of radius
$1+h$. From (3) and the commutation of the fixed isometry with
integration in the remaining coordinates,
$$
 I(Q)=I(F)+I(G_1)/2,\qquad J_{k-1}(Q)
 =J_k(F)+\tfrac12\sum_{i\notin e_1}\|E_i G_1\|^2\ge J_k(F).
$$
The second-pair integral $m_{e_2}Q$ equals $U(a,b)$ at each $z$, with
$a=m_{e_2}F=m_{e_2}G_2$, $b=m_{e_2}G_1$ and $R=1-\sum z_i$.
Fubini gives $(a,b)\in D_R$ a.e. For $k=4$ there are no $z$ variables
and $R=1$.

Let $Q'$ be constant on the $(u,v)$-triangle of radius $R+h-s$
with integral $m_{e_2}Q$, taking zero on degenerate or empty fibers.
Then by (4),
$$
 \begin{aligned}
 I(Q')&=2\int \frac{\|m_{e_2}Q\|^2}{(R+h-s)^2}\,ds\,dz\\
 &\le I(G_2)+\tfrac12 I(G_1)+\tfrac4{15}I(G_2-G_1).
 \end{aligned}
$$
The last step uses $2|m_{e_2}A|^2/(R-x-y)^2
\le\int|A(x,y,u,v,z)|^2\,du\,dv$ for each of the three terms.
Apply the same-radius single-pair theorem of tuples, §3 to $Q,Q'$
at radius $1+h$ and discard its nonnegative core credit. Dilation
gives
$$
 J_k(F)\le (1+h)M_{k-2}
 \left[I(F)+\tfrac34 I(G_1)+\tfrac12 I(G_2)+\tfrac2{15}I(G_2-G_1)\right].
$$
Let $h$ decrease to zero. Average with the inequality for the
opposite order of compression. This proves (1).
