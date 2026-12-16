# Certified search for a one-sided signed sieve test

The original signed sum at $a=0.115,\ b=0.357$ now gives the sufficient test $D<0.05056M$ for sufficiently large targets. The previous test used $0.04M$. The change comes from integrating the first range of the linear sieve down to a small fixed exponent and then taking a limit. A separate search finds shorter divisor weights with positive margins. No argument here proves that an individual target passes the signed test.

## 1. Meaning of a certificate

Use $X/2<n\le X$ even, $I=[X/8,5X/8]$, $I_n=I\cap(n-I)$ and $L=\log X$. Count ordered prime pairs in this window by $R$. Normalize by

$$
M=\frac{|I_n|}{L^2}\,2\prod_{r>2}\left(1-\frac1{(r-1)^2}\right)
\prod_{r>2,\ r\mid n}\frac{r-1}{r-2}
$$

with prime indices. Among primes $p\in I_n$ keep those with $m=n-p$ having no prime factor below $X^a$. Write $S$ for the count, $k(m)$ for the number of factors in $[X^a,X^b]$ with multiplicity and $T$ for the sum of $k(m)$. The signed observation is

$$
D=\sum_{\text{kept }p}(-1)^{\Omega(m)}(1-k(m)/2).
$$

The program uses $0.105\le a\le0.12$, $0.34\le b\le0.375$ and $0.55\le c\le153/256$. At the chosen level $c$ the linear variant replaces $D$ by

$$
A_c=\sum_{p\in I_n\ {\rm prime}}(-1)^{\Omega(n-p)}
\sum_{\substack{d\mid n-p\\d\le X^c}}c_d .
$$

Use the divisor construction in Section 3 of [One signed correlation suffices](Prior_Single.md), making the starting cutoff and remaining levels as specified below. These are existential choices of fixed sieve parameters for each positive slack. The program does not enumerate those divisor coefficients.

For every fixed margin $\mu$ strictly below a certified lower bound, for all sufficiently large targets one has both $R\ge\mu M-D/2$ and $R\ge\mu M-A_c/2$ with the appropriate weights. Here are reusable choices.

| $a$ | $b$ | $c$ | Cells per integral | $\mu$ | Sufficient signed upper threshold in units of $M$, strict |
|---|---|---|---|---|---|
| .115 | .357 | $153/256$ | 512 | .02528 | .05056 |
| .1148 | .3569 | $153/256$ | 512 | .02529 | .05058 |
| .10855 | .36043 | .5525 | 512 | .00010 | .00020 |
| .10854 | .36043 | .5524 | 2048 | .000003 | .000006 |

Changing the parameters changes the observation. Only the first row compares the same explicit $D$ with the original test.

To see the coefficient being optimized, let $U$ count kept triples with exactly one marked prime factor. Then

$$
R\ge S/2-T/4-D/2-U/2 .
$$

Indeed the first three terms select odd factor counts with weight $1-k/2$. Odd composites have at most two unmarked factors since $3b>1$. Only the triples in $U$ can contribute positively. On them the marked exponent is at most $1-2b\le0.32$, so it fits the marked product estimate. Its normalized volume is

$$
J(a,b)=\int_a^{1-2b}\frac{\log((1-b-v)/b)}{v(1-v)}\,dv
$$

by fixing that factor and integrating the unordered pair of remaining shares above $b$. The product estimate below gives $U/M\le KJ+o(1)$ with $K=3.44006$.

## 2. Extending the first range of the sieve

We use the distribution and sieve arguments in [Sieving the complementary products in both directions](Prior_Products.md), Sections 1–3, and the further split in [One signed correlation suffices](Prior_Single.md), Section 1. This section checks the change of their initial exponent. The ordinary and switched populations both allow the ordinary starting level $1/2$ approached from below. In a portion with a distinguished divisor prime of exponent $t$ the remaining level for the ordinary population is

$$
d_c(t)=\min\left(c-t,\begin{cases}
(1-t)/2 & t\le r=25/128,\\
57/64-5t/2 & r<t<\tau=57/224,\\
1/2-t & \tau\le t\le b.
\end{cases}\right)
$$

Use the uncapped first two formulas through $t=19/96$ for the switched population, regardless of the support desired for $A_c$. This switched count is a separate unsigned error term. Its modulus weights do not enter $A_c$.

Replace the previous starting exponent $0.1$ by **any fixed** $0<z<0.1$. On $[z,0.1]$ the cap does not bind. Choose level slack $0<\xi\ll z$, followed by $\epsilon\ll\xi$ and a sufficiently fine mesh. Write $d=(1-t)/2-\xi$. In the Type II range $3\epsilon\le u\le1/3+3\epsilon$ use the factor exponents $(u-2\epsilon,t,d-u+2\epsilon)$ in [Lichtman, Proposition 5.2](https://arxiv.org/pdf/2309.08522#page=20). The last exponent is positive. The first is below $u-\epsilon$. The other tests in exponent notation are bounded by

$$
2d+t+4\epsilon=1-2\xi+4\epsilon,
\qquad 2d+5t+7/32+O(\epsilon)\le 1.4+7/32+O(\epsilon).
$$

Here $d+2\epsilon<1/2$ makes the residue term dominate the second alternative in the maximum, and $n\asymp X$ is allowed. This gives the required strict savings. The other distribution steps use total level at most $0.55$ on this extension. The distinguished prime exceeds $X^z$, so the number of assignments for a modulus is bounded in terms of $z$. The remaining well-factorable weight is obtained exactly as in the prefix construction in the product calculation. A smaller terminal cutoff and finer boxes may depend on $z$. At larger $t<\tau$, reducing the remaining level to $c-t$ when it binds preserves the two splitting cases there since $c-t>t$. For $t\ge\tau$ ordinary absolute distribution suffices. For the marked sum $d_c(t)/a>1$ even at $b=0.375$.

For the divisor version take a lower starting weight at exponent $z$, subtract upper weights for the least-factor portions from $z$ to $a$, and subtract half of the upper marked count. Mesh endpoints are chosen outward as in that construction. The resulting weight is at most the roughness indicator times $1-k/2$, up to the repeated-factor error $o(M)$ after summation. Multiply this inequality by $(1-(-1)^{\Omega(m)})/2$. The unsigned main terms use the same sieve estimates, and the signed part is $-A_c/2$. Coefficients remain $O_z(1+\log L)$ for fixed remaining parameters, independent of $n$. Every prime is included in the weights, since a small prime dividing $n$ automatically cannot divide $n-p$ here. Strict level slack keeps the support below $X^c$.

## 3. Cancellation of the starting terms

Write $P(s)=sF(s)/(2e^\gamma)$ and $Q(s)=sf(s)/(2e^\gamma)$ for the [linear sieve functions](https://terrytao.wordpress.com/2015/01/29/254a-supplement-5-the-linear-sieve-and-chens-theorem-optional/). They satisfy

$$
P(s)=1+\int_2^{s-1}Q(u)\frac{du}u,\qquad
Q(s)=\int_1^{s-1}P(u)\frac{du}u
$$

with empty integrals treated as zero. Both $F(s),f(s)$ tend to one. Put $x=1/(2z)$ and $m_0=\min(a,2c-1)$. On the branch $d_c(t)=(1-t)/2$ use $u=d_c(t)/t$, so $dt/(td_c(t))=-2du/u$. The ordinary starting lower constant minus the upper losses through $m_0$ becomes

$$
4Q(x)-4\int_{u_0}^{x-1/2}P(v)\frac{dv}v
=4\int_1^{u_0}P(v)\frac{dv}v
-4\int_{x-1}^{x-1/2}P(v)\frac{dv}v,
\qquad u_0=\frac{1-m_0}{2m_0}.
$$

The last term tends to $-e^{-\gamma}$. For the switched upper bound start instead with $4P(x)$ and subtract lower losses with $Q$ through $19/96$. At $r$ the ratio is $2.06$, and at $19/96$ it is two. On an affine branch $d=p-qt$ the change of variable gives $dt/(td)=-du/(pu)$. The same tail calculation, this time with $Q(v)/v$, yields the limiting coefficient

$$
4-e^{-\gamma}+(4-128/57)\int_2^{2.06}\frac{\log(v-1)}v\,dv<3.44006.
$$

The order of limits matters. For any strict margin choose a sufficiently small **fixed** $z$, then the other fixed losses, and only then take $X$ sufficiently large. No uniform distribution theorem with a vanishing exponent is required.

For $3\le q\le5$ put

$$
H(q)=\log q+\int_2^{q-1}\frac{\log(v-1)}v\log\frac q{v+1}\,dv .
$$

This is $\int_1^q P(v)\,dv/v$ by interchanging integrals. With $E=0.56145949>e^{-\gamma}$ one can use

$$
S_0=4H(u_0)-E-
\mathbf1_{m_0<a}\frac2c\left(H((c-m_0)/m_0)-H((c-a)/a)\right),\qquad
T_0=\int_a^b\frac{2P(d_c(t)/a)}{t d_c(t)}\,dt.
$$

The subtracted term handles the remaining capped branch when present. The lower constant for $S/M$ is $S_0$, and the upper constant for $T/M$ is $T_0$. Hence the sought margin is

$$
C(a,b,c)=S_0/2-T_0/4-KJ(a,b)/2.
$$

## 4. Optimizing and certifying the margin

For fixed $a,c$ the derivative in $b$ has the sign of

$$
K\log\frac{(1-2b)(1-a-b)}{ab}-\frac{1-b}{1/2-b}.
$$

Indeed $P((1/2-b)/a)=1$, and the moving upper endpoint in $J$ has zero integrand. Differentiating the logarithm in $J$ leaves the integral of $-1/[bv(1-b-v)]$. The displayed expression is strictly decreasing in $b$. Its endpoint signs are positive at $0.34$ and negative at $0.375$ throughout the range of $a$, as one checks at the respective worst choices $0.12$ and $0.105$. Thus interval bisection encloses the unique maximizing mark. The program compares finitely many choices of $a$ at the midpoints of these brackets. It certifies the returned parameters, with no global optimality claim over $a$ or $c$.

Here are details of the numerical enclosures. Each affine branch $p-qt$ on $[l,h]$ contributes to $T_0$ the expression

$$
\frac2p\left(B(h)+\int_2^{(p-ql)/a-1}
\frac{\log(u-1)}u B\left(\min(h,(p-a(u+1))/q)\right)du\right),
\qquad B(y)=\log\frac{y(p-ql)}{l(p-qy)}.
$$

This follows by integration in the opposite order. Split at the kink and ignore an empty integral. Only $P(s)$ up to $s=5$ is needed. Every midpoint sum on $[l,h]$ with $N$ cells has error at most $C_2(h-l)^3/(24N^2)$ for a second derivative bound $C_2$.

* For $g(u)=\log(u-1)/u$ on $[2,4]$, bounds on $|g|,|g'|,|g''|$ are $1,1,2$. Thus $C_2=5$ suffices for the integrand of $H$ by the product rule.
* On the varying part of the marked cost the second logarithm and its first two derivatives have respective absolute bounds $3,3,6$. Indeed it equals a constant plus $\log(p-a(u+1))-\log(u+1)$, with $p-a(u+1)\ge ql\ge0.0525$. Use $C_2=20$. The constant part multiplies an enclosure for $g$ alone.
* In $J$, $v\in[0.105,0.32]$. For $1/v+1/(1-v)$ the three bounds are $12,94,1740$, and for the logarithm they are $1,3,9$. Thus $C_2=3000$ suffices.

Logarithms are reduced to $[1,2]$ by powers of two. For $y=(x-1)/(x+1)$ sum the first fifteen terms of $2\operatorname{atanh}(y)$ with outward integer rounding and tail at most $2y^{31}/(31(1-y^2))$. The Euler constant is enclosed from $H_N^{\rm harm}-\log N-1/(2N)$ up to that number plus $1/(8N^2)$ for $N=10000$. Indeed the difference from the lower estimate is the trapezoid error for $1/x$ on the infinite tail, nonnegative by convexity and bounded by $\frac18\int_N^\infty 2x^{-3}dx$ by the unit-interval interpolation kernel. Log comparisons give $0.56145943<e^{-\gamma}<0.56145949$.

## 5. Registry and examples

The module **sieve_search.py** uses only the Python standard library. Its registry functions are recognizes, bounds, solve and verify. The task kind is **sieve_margin**. Inputs are rational strings or integers except for the cell count, an integer from 8 through 8192. A true answer means the rational lower enclosure strictly exceeds the requested margin. A false answer only records failure of this finite test. Verification recomputes the enclosures, including the strict comparison. The threshold supplied to the registry is a margin $\mu$, so the corresponding signed threshold is $2\mu$.

~~~python
import sieve_search as s

t = {"kind": "sieve_margin", "a": "0.115", "b": "0.357",
     "level": "153/256", "cells": 512, "threshold": "0.025"}
proof = s.solve(t)
assert proof["answer"] and s.verify(t, proof)
assert not s.solve(dict(t, threshold=proof["margin"]))["answer"]
candidate, cert = s.search(["0.108", "0.109", "0.110"], "0.553", 256)
assert s.verify(candidate, cert)
~~~

Run **python -B sieve_search.py --test --json** to check the table, strict equality boundary, malformed tasks and edited certificates. For an additional parameter search use **python -B sieve_search.py --search .108 .109 .110 --level .553 --cells 512**. The rational output field named signed_threshold is twice the computed enclosure. In an asymptotic application use a strictly smaller constant to absorb fixed sieve losses. The analytic distribution assumptions, the unknown signed observation at a given target and the finite initial range are outside this numerical checker.
