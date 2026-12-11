# Parity and switching on rough shifted primes

**Status.** The finite identities and sufficient conditions are checked in Lean.
The numerical bounds below use exact rational arithmetic. The analytic sieve
estimates are presented as a derivation for review, conditional on the precise
distribution transfers stated below. The one-sided estimate (P) is **open**.
No unconditional improvement of prime gaps is claimed.

## 1. Finite, formal statements

Run from the Lake project root with

~~~sh
lake env lean ProofWork/Sieve.lean
~~~

Lean 4.36.0 with Mathlib at the revision in the manifest reported only
'propext', 'Classical.choice' and 'Quot.sound' for the five declarations
queried by '#print axioms'. No extra axioms or proof placeholders occur.

Let \(B=2X+2\), \(m=p+2\), \(R=R(X,z)=\{X<p\le 2X:p\text{ prime},\ P^-(m)\ge z\}\),
where \(P^-\) is the least prime factor. Put \(A=\#\{X<p\le 2X:p,p+2\text{ prime}\}\),
\(T=\#\{p\in R:\Omega(m)=3\}\), and \(S=\sum_{p\in R}\lambda(m)\).
Here \(\Omega\) counts factors with multiplicities, and
\(\lambda(m)=(-1)^{\Omega(m)}\) is the Liouville function for \(m>0\).
For \(z\le X\),

\[
  \#R-S=2A+2T \quad (z^5>B),\qquad
  \#R-S=2A \quad (z^3>B).
\]

These are 'TwinSieve.triple_identity' and 'TwinSieve.rough_identity'.
Indeed \(z^{\Omega(m)}\le m\) on the sifted set. The term \(1-\lambda(m)\)
is two precisely for odd \(\Omega(m)\). This counts repeated prime factors
correctly without a squarefree convention. 'TwinSieve.twin_of_switched_gap'
gives the exact implication

\[
 (\forall N,\ \exists X\ge N,\ z\le X,\ b\in\mathbb R:
 z^5>B,\ S<b\le\#R-2T)
 \quad\Longrightarrow\quad
 \forall N\in\mathbb N,\ \exists p>N,\ p,p+2\text{ prime}.
\]

A second approach allows smaller \(z\). Let \(L\ge0\), write
\(C_L(m)=\sum_{q\mid m,\ q\text{ prime}}v_q(m)\max(0,L-\log q)\),
and form
\[
  M(f)=\sum_{p\in R} f(m)(3L-\log B-C_L(m)).
\]
Then \(M(1)-M(\lambda)\le 2(3L-\log B)A\) for \(z\le X\) and
\(0\le L\le\log X\) ('TwinSieve.moment_bound'). The cost is at least
\(\Omega(m)L-\log m\). Thus composite terms are nonpositive, including
\(\Omega=2\) where parity cancels them. A strict gap \(M(\lambda)<M(1)\)
for arbitrarily large \(X\) and some \(z,L\) with \(L\ge0\) implies twins
without the extra upper restrictions ('TwinSieve.twin_of_moment_gap').

## 2. A target with a fixed positive tolerance

Put \(a=13/50,\ z=\lceil X^a\rceil,\)
\(C_2=\prod_{q>2,\ q\text{ prime}}(1-(q-1)^{-2})\)
and \(U=2C_2X/(\log X)^2\). Both \(z\le X\) and \(z^5>B\) hold for
large \(X\). Consider the single signed estimate

\[
   S<0.10 U \quad\text{for arbitrarily large }X. \tag{P}
\]

The proposed unsigned companion is \(\#R-2T\ge 0.10 U\) eventually. Its
derivation below uses two distribution transfers, (D1) and (D2). If those
transfers hold, (P) would be sufficient. Equivalently, **under those
transfers**, finiteness of twins would force \(S\ge0.10U\) eventually.
This does not supply evidence of cancellation on the restricted rough set.

## 3. Unsigned transfer calculation

We use the dimension-one linear sieve with odd prime local densities
\(1/(q-1)\). Its product to \(X^b\) is asymptotic to
\(2e^{-\gamma} C_2/(b\log X)\) by Mertens. The initial lower bound on
\(R_0=R(X,\lceil X^{1/7}\rceil)\) uses the Bombieri–Friedlander–Iwaniec
well-factorable level \(4/7-\epsilon\) for primes in the fixed class \(-2\).
See [Maynard, Theorem A](https://arxiv.org/abs/2006.07088) and
[Pascadi, §5.2](https://arxiv.org/abs/2505.00653). The lower sieve function
\(f(s)=2e^\gamma\log(s-1)/s\) for \(2\le s\le4\) gives
\(\liminf \#R_0/U\ge (7/2)\log 3\), after sending the loss to zero.
Dyadic prime counts here are based on \(\pi(2X)-\pi(X)\sim X/\log X\).

**(D1)** For \(q\) prime put \(t=\log q/\log X\),
\(\theta(t)=\min((1+t)/2,1-3t/2)\).
The required Buchstab estimate for \(1/7\le u<v\le a\) is

\[
 \limsup_{X\to\infty}\frac1U
 \sum_{X^u\le q<X^v}
 \#\{X<p\le 2X:\ p \text{ prime},\ q\mid p+2,\ P^-(p+2)\ge q\}
 \le\int_u^v \frac{2\,dt}{t(\theta(t)-t)}.
\]

Proposed justification: split the interval into short exponent boxes.
In a box freeze the total level below \(X^{\inf\theta-\epsilon}\).
After singling out \(q\), the upper sieve acts at residual level
\(X^{\inf\theta-\epsilon}/q\) on divisors smaller in prime support than \(q\).
The total product has \(q\) as its largest prime and inherits the lower-sieve
support: the first condition is \(q^2\le D\), and an odd-index condition
on the residual upper support is an even-index condition after prefixing
\(q\). Here \(2t<\theta(t)\) throughout, with minimum slack \(0.09\).
This is the \(r=1\) setting of Pascadi, Theorem 5.4. A detail to audit is
the matching of the well-factorable box versions, including their small
factors and endpoint losses. The standard upper function is
\(F(s)=2e^\gamma/s\) for \(1\le s\le3\), which applies in the limit since
\(1<(\theta(t)-t)/t\le3\). With \(q\) fixed the main term includes
\(1/(q-1)\), and summation over \(q\) contributes \(dt/t\).
No distribution statement for arbitrary moduli at level \(3/5\) is being used.

Partitioning \(R_0\setminus R\) by the unique least prime factor,
(D1) yields

\[
 \liminf \#R/U\ \ge\
 L_0=\tfrac72\log3-\int_{1/7}^{1/4}\frac4{t(1-t)}\,dt
 -\int_{1/4}^{13/50}\frac2{t(1-5t/2)}\,dt
 =\tfrac72\log3-4\log2-2\log(39/35).
\]

**(D2)** Switch from the shifted primes to the products
\(qrs\in(X+2,2X+2]\) of primes \(X^a\le q\le r\le s\).
Let \(\mathcal B\) be the sequence of these products minus two. We need
the upper linear sieve for \(\mathcal B\) to level \(X^{3/5-\epsilon}\),
sifting by odd primes below \(X^{0.21}\). More precisely, we require the
weighted remainder
\[
 \sum_{\substack{d\mid P_{\rm odd}(X^{0.21})\\d\le X^{3/5-\epsilon}}}
 \widetilde\lambda_d^+
 \left(\#\{b\in\mathcal B:d\mid b\}-\frac{\#\mathcal B}{\varphi(d)}\right)
 =o(U)
\]
for Iwaniec upper sieve weights at that level, with sufficiently small
fixed discretization parameters depending on \(\epsilon\).
Here all product factors exceed the sieve primes. This makes the coprime
restriction on \(qrs\) automatic.

Proposed justification: Pascadi, Propositions 4.4 and 5.2, using the argument
for Theorem 1.3(ii) with the explicit convolution \(n=q,\ m=rs\).
Then \(X^{0.26}\le n\le (2X+2)^{1/3}\), within Proposition 5.2 for any
fixed sufficiently small positive slack. Subdivide the three prime variables
into multiplicative boxes of ratio \(1+\log^{-K}X\), with fixed large \(K\).
For an upper bound one can include boundary boxes and count all ordered
tuples inside each such box; their relative boundary excess is negligible
by the prime number theorem in those ranges. The \(n\)-sequence is a
prime interval indicator, hence satisfies the Siegel–Walfisz hypothesis in
Definition 4.3 and its roughness requirement. The \(m\)-sequence is bounded
by two by unique factorization. The residue is \(+2\). On each upper-sieve
support box split the modulus into three groups per Proposition 5.2,
dyadically subdivide and apply Proposition 4.4 with its loss parameter
smaller than the factorization slack divided by 40. The log losses from
the boxes are absorbed by the arbitrary log saving in Proposition 4.4.
The part to audit is the passage from individual admissible factorizations
to the **coefficient** decomposition for the well-factorable sieve weights
within those boxes, as in [Maynard §9 (arXiv numbering)](https://arxiv.org/abs/2006.07088).
One must not apply Theorem 1.3(ii) directly to a product of three primes.
See also [arXiv:2405.05727, Lemma 2.4](https://arxiv.org/abs/2405.05727)
for a related switching argument.

For the sequence size, use the PNT on the largest prime after fixing the
first two and Mertens summation on the other variables. The leading
coefficient in units \(X/\log X\) is

\[
 I=\int_a^{1/3}\int_t^{(1-t)/2}
     \frac{du\,dt}{tu(1-t-u)}
   =\int_a^{1/3}\frac{\log((1-2t)/t)}{t(1-t)}\,dt.
\]
The strip where the largest prime is cut off by the ordering has width
\(O(1/\log X)\) in the exponent coordinates. Repeated factors contribute
\(O(\sum_{q\ge X^a,\ q\le\sqrt{2X+2}}X/q^2)=O(X^{1-a})\).
Under (D2), since \(1<(3/5)/0.21<3\), the upper sieve gives
\(\limsup 2T/U\le(20/3)I\) after the losses tend to zero.
In particular the desired unsigned margin would exceed \(0.10\).

## 4. Numerical certificate

The integrand for \(I\) is decreasing and nonnegative on \([a,1/3]\):
the logarithm decreases to zero and \(t(1-t)\) increases. Thus a left sum
is an upper bound. To bound \(\log r\) for \(r\ge1\), set \(v=(r-1)/(r+1)\).
The tail after the first twelve terms of the positive odd power series
for \(2\operatorname{atanh}v\) is at most \(2v^{25}/(25(1-v^2))\).
The rounding below is outward. This certifies the coefficients only.

~~~python
from fractions import Fraction as F

def logbd(r, upper):
    assert r >= 1
    t = (r-1)/(r+1)
    u = sum(2*t**(2*j+1)/(2*j+1) for j in range(12))
    if upper:
        u += 2*t**25/(25*(1-t*t))
    return F(u.numerator*10**10//u.denominator+int(upper), 10**10)

a = F(13,50)
L = F(7,2)*logbd(F(3),False)-4*logbd(F(2),True)-2*logbd(F(39,35),True)
h = (F(1,3)-a)/512
U_I = 0
for i in range(512):
    t = a+h*i
    term = h*logbd(1/t-2,True)/(t*(1-t))
    U_I += F(term.numerator*10**10//term.denominator+1,10**10)
assert L == F(17122542149,20000000000)
assert U_I == F(282640807,2500000000)
assert L-F(20,3)*U_I == F(6145097327,60000000000) > F(1,10)
~~~

## 5. Why the signed bound is still missing

The test \(f_X(n)=\lambda(n)1_{P^-(n)\ge X^a}\), with \(f_X(1)=1\),
is 1-bounded and multiplicative. Even granting the comparison in
[Hughes, Theorem 3 and Remarks 41–42](https://arxiv.org/abs/2612.15815),
its error \(O(X(\log X)^{-1/2+\eta})\) in log-weighted prime sums is
larger than the required \(X/\log X\) scale. The argument based on marked
prime bands does not provide cancellation for a pair consisting of a prime
and an \(X^a\)-rough integer. The model value of the sign sum on this set
should not be taken to be zero: under a prime-tuple heuristic with the
corresponding almost-prime analogues the normalized coefficient would be
\(-1+\log((1-a)/a)-I\). Using this prediction as an estimate would be
circular. A viable new input would have to address the signed correlation
on rough numbers or produce an independent upper bound that exploits the
specific signs rather than all bounded multiplicative functions.

