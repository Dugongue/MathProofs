# A pointwise lower bound for the composite part of the prime phase

Let $n$ tend to infinity through **all** even integers. Write $L=\log n$, $\ell=\log L$ and

$$
g(d)=\prod_{\substack{r\mid d\\ r>2}}\frac{r-1}{r-2},\qquad
\mathfrak S(n)=2g(n)\prod_{r>2}\left(1-\frac1{(r-1)^2}\right),\qquad
B_n=\mathfrak S(n)n/L^2,
$$

where products are over primes. Write $R_n$ for the number of ordered representations of $n$ as a sum of two primes, and $\Omega$ for the number of prime factors with multiplicity. Put

$$
D=16\lceil\log_2(1+\lfloor\log_2 n\rfloor)\rceil,\quad
z=(D+i)/D^2,\quad w_j=\operatorname{Im}((2D-i)z^j),\qquad
C_n=\sum_{\substack{p\le n-2\\p\ {\rm prime}}} w_{\Omega(n-p)-1}.
$$

The prime pairs contribute exactly $-R_n$. For the remaining terms we prove

$$
\liminf_{\substack{n\to\infty\\2\mid n}}\frac{\ell(C_n+R_n)}{B_n}
\ \ge\ c\lambda\big((1+2\lambda)e^\lambda-1\big)>0.00215,\qquad
c=0.369,\quad\lambda=\frac{\log 2}{16}. \tag{1}
$$

This lower bound is independent of $R_n$. We also prove

$$
\liminf_{\substack{n\to\infty\\2\mid n}}
\frac{\ell(C_n+R_n+R_n/D)}{B_n}
\ \ge\ c\lambda(1+2\lambda)e^\lambda>0.01813 . \tag{2}
$$

Thus on each sufficiently large target satisfying $C_n\le0$ one has $R_n>0.01813 B_n/\ell$. In particular, a represented integer with fewer pairs than this would violate the proposed uniform sign. The argument neither produces such an integer nor proves the uniform sign.

## 1. Prescribing the small factors

For $d$ coprime to $n$ let $T_d$ count representations

$$
n=p+dm,\qquad p\text{ prime},\qquad 1\le\Omega(m)\le 2,\qquad
r\mid m,\ r\text{ prime}\ \Longrightarrow\ r\ge n^{1/11}.
$$

**Theorem.** There is an absolute $\delta\in(0,1/11)$ such that for each sufficiently large even $n$,

$$
T_d\ge c\,B_n\frac{g(d)}{d},\qquad 1\le d\le n^\delta,\quad (d,n)=1, \tag{3}
$$

except for a set of $d$ satisfying $\sum_{\rm exceptions}1/d\ll_A L^{-A}$ for every fixed $A>0$. In particular (3) holds for all coprime $d\le L^K$ for any fixed $K$ once $n$ is sufficiently large. The exceptions are in the choice of divisor, with uniform control at each even target.

**Deducing (1) and (2).** All factors of $d$ lie below $n^{1/11}$ and all factors of $m$ lie above or at this cutoff. Thus each $p$ counted by the theorem determines $d$ uniquely. For every fixed $j\ge1$, the $d$ with $\Omega(d)=j$ covered by (3) have reciprocal mass at least $(1-o(1))\ell^j/j!$. Indeed take products of distinct primes up to $n^{\delta/j}$ not dividing $n$. Mertens' estimate gives reciprocal prime sum $\ell+o(\ell)$, since the primes dividing $n$ have reciprocal sum $O(\log(2\ell))$ by splitting at $L$. Repeated factors in the ordered expansion cost $O_j((1+\ell)^{j-2})$ for $j\ge2$ by summing reciprocal squares. Divide by $j!$ and remove the exceptional mass.

These disjoint families give at least $(c-o(1))B_n\ell^j/j!$ outcomes of weights $w_j$ or $w_{j+1}$. For fixed $j\ge1$ the smaller weight is eventually

$$
w_{j+1}\sim (2j+1)D^{-j-1},\qquad \ell/D\longrightarrow\lambda,
$$

by binomial expansion. The total negative contribution from *all* composites is $o(B_n/\ell)$. Indeed for $1\le j\le3D$ the angle $j\arctan(1/D)-\arctan(1/(2D))$ lies between zero and $3$, giving positive weight. For larger $j$, $|w_j|\le3D(2/D)^{3D+1}=o(1/(\ell L^2))$. Sum the lower bounds through any fixed $j$ and then let that cutoff increase. This proves (1) since $\sum_{j\ge1}(2j+1)\lambda^j/j!=(1+2\lambda)e^\lambda-1$.

The divisor $d=1$ is eventually covered. At least $T_1-R_n$ of its terms are composite of weight $w_1=1/D$. Adding this contribution proves (2). The numerical comparisons follow already from $\lambda>0.69314/16$ and $e^\lambda\ge1+\lambda+\lambda^2/2+\lambda^3/6$.

## 2. Sieve setup

We use the switching argument in [Tao's presentation of Chen's theorem](https://terrytao.wordpress.com/2015/01/29/254a-supplement-5-the-linear-sieve-and-chens-theorem-optional/). The small prescribed divisor is part of the modulus on the first side. On switching, its inverse enters a residue class, so a maximum over reduced classes is important.

Put $x=n$, $a=1/11$, $y=x^a$, $Y=x/d$ and $M_d=B_n g(d)/d$. We take $\delta$ sufficiently small and fixed. Write $S_d$ for the count of primes $p\le x$ with $p\equiv n\bmod d$ for which $m=(n-p)/d$ has no prime divisor below $y$ coprime to $n$. For primes $y\le r\le x^{1/3}$ with $r\nmid n$, let $S_{d,r}$ count the same set with $r\mid m$. Let $U_d$ count the representations with

$$
m=u v w,\qquad y\le u\le x^{1/3}<v<w,\qquad u,v,w\text{ prime}.
$$

Then

$$
T_d\ge S_d-\frac12\sum_r S_{d,r}-\frac12 U_d-o(M_d). \tag{4}
$$

To see this, discard $p\mid n$, $m=1$, and the nonsquarefree survivors. A prime dividing both $n$ and $m$ would divide $p$, so this costs $O(\log x+Y/y)$ by summing over squares of integers at least $y$. For a remaining $m$ with at least three factors, either at least two are at most $x^{1/3}$, or there is exactly one in this range and the other two are larger. Three larger ones cannot occur. Thus the subtractions remove at least one unit of weight from every unwanted survivor. This proves (4).

We use the [Rosser–Iwaniec linear sieve, Kumchev §5.7.2, equations (5.108)–(5.117)](https://tigerweb.towson.edu/akumchev/distributionofprimesnotes.pdf#page=107). For level $H$ and sifting limit $z_0$, the lower and upper main terms are the population main term times the local survival product times $f(s)+o(1)$ or $F(s)+o(1)$, where $s=\log H/\log z_0$. One pays the sum of absolute progression errors on squarefree products of the sieving primes up to $H$. We use $s$ in compact subsets of $s>2$ for lower bounds and $s>1$ for upper bounds. The densities below are at most $1/(r-1)$ for odd primes and zero at two. Thus the upper dimension-one product condition (5.108) holds uniformly by Mertens' product estimate. The functions satisfy

$$
F(s)=2e^\gamma/s\ (1<s\le3),\quad f(s)=0\ (s\le2),\quad
(sF(s))'=f(s-1)\ (s>3),\quad (sf(s))'=F(s-1)\ (s>2).
$$

## 3. The first two terms

Set $\theta=1/2-2\delta$. Use level $x^\theta$ for $S_d$ and $x^\theta/r$ for $S_{d,r}$. For the sieve on $m$ the divisibility tests use the reduced class $n$ modulo $de$ or $dre$ with $e$ squarefree on primes below $y$ coprime to $n$. Thus for $S_d$ the base mass is $\operatorname{Li}(x)/\varphi(d)$ and for $S_{d,r}$ it is this mass divided by $r-1$. Both use the densities

$$
\nu(q)=\frac{\varphi(d)}{\varphi(dq)}
=\begin{cases}1/q&q\mid d,\\1/(q-1)&q\nmid d\end{cases}
\qquad(q<y,\ q\nmid n).
$$

In particular a small prime already dividing $d$ still tests for an additional copy in $m$. Mertens' product estimate gives uniformly

$$
\frac{\operatorname{Li}(x)}{\varphi(d)}\prod_{\substack{q<y\\q\nmid n}}(1-\nu(q))
=(1+o(1))\frac{e^{-\gamma}}a M_d .
$$

Indeed relative to $\prod_{q<y}(1-1/q)$ one gains two from omitting two, the usual factor $1-(q-1)^{-2}$ at odd primes away from $nd$, and the corrections $g(n)$ and $g(d)$ after including $d/\varphi(d)$. The prime divisors of $n$ above $y$ change the product by $1+o(1)$.

Let $E_d$ denote the sum of the absolute progression errors in both applications, summing also over $r$. All the moduli are at most $x^{1/2-\delta}$. By [Bombieri–Vinogradov](https://warwick.ac.uk/fac/sci/maths/people/staff/harper/elementarymethodsnotes2.pdf#page=11),

$$
\sum_{\substack{d\le x^\delta\\(d,n)=1}} E_d\ll_{\delta,A} x/L^A
$$

for every fixed $A$. Indeed each modulus $k$ occurs at most $2\tau(k)^3$ times, with $\tau$ the divisor count. This factor is absorbed by Cauchy–Schwarz using the trivial error $O(x\tau(k)/k)$, $\sum_{k\le x}\tau(k)^7/k\ll L^{O(1)}$ by an Euler product, and arbitrarily large initial saving. The prime-counting version follows by partial summation.

It follows that

$$
S_d-\frac12\sum_r S_{d,r}
\ge \left[\frac{e^{-\gamma}}a
\left(f(\theta/a)-\frac12\int_a^{1/3}F((\theta-t)/a)\frac{dt}{t}\right)-o(1)\right]M_d-O(E_d). \tag{5}
$$

Here summation over $r$ used Mertens' estimate, and primes dividing $n$ above $y$ have total reciprocal mass $o(1)$.

## 4. Switching the sieve for each divisor

We claim, with a uniform error as $x\to\infty$ and then $\delta\to0$,

$$
U_d\le (4J+o(1)) M_d,\qquad
J=\int_a^{1/3}\frac{\log(2-3t)}{t(1-t)}\,dt . \tag{6}
$$

Here are the distribution and volume details. Fix a small $\eta>0$. Every triple counted by $U_d$ gives two ordered triples on dropping $v<w$. We enlarge the region to

$$
u\ge Y^a,\qquad v,w>Y^{1/3},\qquad uvw\le Y.
$$

Split the $u,v$ ranges into intervals of multiplicative width $1+\eta$, with lower endpoints $U,V$ starting at $Y^a,Y^{1/3}$. Retain boxes with $UV\le Y^{2/3}$. For each such box use $Y^{1/3}<w\le Y/(UV)$. The enlargement preserves an upper bound, and $\frac12$ of the resulting ordered count still covers the distinct pairs in $U_d$. Let $b(m)$ be half the number of such boxed triples of primes of product $m$. Then $0\le b(m)\le3$, since the multiset of factors is determined, and $m\le(1+\eta)^2Y$.

For each box take the Dirichlet convolution of the product sequence for $u,v$ with the prime indicator on the interval for $w$. The [general Bombieri–Vinogradov theorem, Tao's Notes 3, Theorem 16](https://terrytao.wordpress.com/2015/01/10/254a-notes-3-the-large-sieve-and-the-bombieri-vinogradov-theorem/) applies with size parameters $(1+\eta)^2UV$ and $Y/(UV)$. Both exceed fixed positive powers of $Y$ and their product is $O(Y)$. The two sequences are bounded by two and one respectively, giving the required second moments. For the prime sequence the required Siegel–Walfisz property follows by subtraction at the two endpoints from [Siegel–Walfisz, Tao's Notes 2, Exercise 64](https://terrytao.wordpress.com/2014/12/09/254a-notes-2-complex-analytic-multiplicative-number-theory/). Removing primes dividing any given integer at most $Y$ costs $O(\log Y)$, and moduli larger than an arbitrarily chosen log power are handled by the trivial bound for a progression and the mean term. Thus, setting $H=Y^{1/2-\eta}$, summing the theorem over $O_\eta(\log^2 Y)$ boxes gives

$$
\sum_{\substack{e\le H\\(e,nd)=1}}
\left|\sum_{m\equiv n d^{-1}\bmod e} b(m)
-\frac{1}{\varphi(e)}\sum_m b(m)\right|
\ll_{\eta,A}Y/(\log Y)^A \tag{7}
$$

for each $A$. In fact the theorem first gives the mean restricted to $(m,e)=1$. To remove that condition, each prime $q$ shared with $m$ is at least $Y^a$. The sum of the corrections is

$$
\ll Y\sum_{q\ge Y^a}\frac1q\sum_{\substack{e\le H\\q\mid e}}\frac1{\varphi(e)}
\ll Y\log Y\sum_{q\ge Y^a}\frac1{q(q-1)}
\ll Y^{1-a}\log Y,
$$

using $\varphi(qk)\ge(q-1)\varphi(k)$ and $\sum_{k\le H}1/\varphi(k)\ll\log(2H)$ by an Euler product. The residue $n d^{-1}$ may vary with both $e$ and $d$. It is reduced because $(e,nd)=1$, and the quoted theorem takes the maximum over all reduced classes.

The prime number theorem gives

$$
\sum_m b(m)\le ((1+\eta)^2J+o_\eta(1))\,Y/\log Y .
$$

Indeed, given $u,v$ in their box, the number of $w$ is at most $\pi((1+\eta)^2Y/(uv))$, with argument at least $Y^{1/3}$. Put $t=\log_Y u$, $s=\log_Y v$. The limiting upper integral from Mertens' prime reciprocal sum, after taking out the factor $(1+\eta)^2Y/\log Y$, is

$$
\frac12\int_a^{1/3}\int_{1/3}^{2/3-t}
\frac{ds\,dt}{ts(1-t-s)}=J .
$$

The enlargement at the boundary $t+s=2/3$ is $O_\eta(1/\log Y)$ and the integrand is bounded on a neighborhood of the region. The integral follows by rectangles or partial summation.

Now sieve $n-dm$ for the population $b(m)$ by primes $q<Y^{1/5}$ not dividing $nd$. The terms in $U_d$ with prime $p\le Y^{1/5}$ cost at most $Y^{1/5}$ by uniqueness of the factorization. The rest survive. Using level $H$ and (7), the upper sieve has densities $1/(q-1)$, and survival product

$$
(1+o(1))\,\mathfrak S(n)g(d)\frac{5e^{-\gamma}}{\log Y}.
$$

The product follows as in Section 3, now omitting all prime divisors of $nd$. Primes above the cutoff dividing $nd$ have negligible reciprocal mass uniformly since $nd\le x^{1+\delta}$ and $Y\ge x^{1-\delta}$. The upper function is $F(5(1/2-\eta))=2e^\gamma/(5(1/2-\eta))$ for small $\eta$. Hence

$$
\frac{U_d}{M_d}\le
\frac{2(1+\eta)^2J}{(1/2-\eta)(1-\delta)^2}+o_{\eta,\delta}(1),
$$

where we used $\log Y\ge (1-\delta)L$. Sending $\eta$ and $\delta$ to zero after the large-$x$ limit proves (6).

## 5. The numerical margin

By (4)–(6) the limiting lower coefficient of $M_d$, apart from $O(E_d)$, is

$$
\frac{e^{-\gamma}}a
\left(f\left(\frac{1}{2a}\right)
-\frac12\int_a^{1/3}F\left(\frac{1/2-t}{a}\right)\frac{dt}{t}\right)-2J
=4\log(3/2)-2K-2J,
$$

where

$$
K=\int_2^{7/2}\frac{\log(v-1)}v\,
\log\!\left(\frac{(v+1)(9/2-v)}{9/2}\right)dv .
$$

For clarity, $sF(s)/(2e^\gamma)$ is $1$ plus the integral of $\log(v-1)/v$ from $2$ to $s-1$ when $3<s\le 9/2$, and is one in the lower range used. Integrating $(sf(s))'=F(s-1)$ and exchanging the order gives

$$
\frac{e^{-\gamma}}a f(11/2)=4\log(9/2)+
4\int_2^{7/2}\frac{\log(v-1)}v\log\frac{9/2}{v+1}\,dv .
$$

The half-weighted upper integral with its prefactor is

$$
2\log 9+2\int_2^{7/2}\frac{\log(v-1)}v
\log\frac{(9/2)(9/2-v)}{v+1}\,dv ,
$$

since for fixed $v$ the inner integration is over $a\le t\le1/2-a(v+1)$ with integrand $1/(t(1/2-t))$. Subtraction gives the formula.

The coefficient exceeds $0.36922$ by the integer enclosure below. Fix $\eta,\delta$ sufficiently small and then $x$ sufficiently large to leave a positive margin above $c=0.369$. Any failure of (3) must have $E_d\gg M_d\gg x/(dL^2)$. The total error estimate in Section 3 proves the claimed reciprocal mass bound, finishing the theorem.

The following Python code uses upper sums for $J,K$ with $16384$ equal cells each. In $J$ the integrand decreases. In $K$ the first logarithm is bounded at the right endpoint, and the second logarithm and reciprocal are bounded at the left. For $u\ge1$ use $\log u=2\sum_{i\ge0} z^{2i+1}/(2i+1)$ with $z=(u-1)/(u+1)$. The upper bound uses a geometric tail after twelve terms. For the lower bound on $\log(3/2)$ omit its positive tail.

```python
"""Directed integer enclosure for the three linear sieve integrals."""
from fractions import Fraction

U = 10**14


def up(n, d):
    assert n >= 0 and d > 0
    return (n+d-1)//d


def log_upper(a, b):
    # z=(a-b)/(a+b); first twelve terms of 2*atanh(z) and geometric tail
    c, d = a-b, a+b
    assert 0 <= c < d
    v, total = up(U*c, d), 0
    for i in range(12):
        total += up(2*v, 2*i+1)
        v = up(v*c*c, d*d)
    return total + up(2*v*d*d, 25*(d*d-c*c))


N = 16384
J = 0
K = 0
for i in range(N):
    a, b = 3*N+8*i, 33*N    # u=a/b from 1/11 to 1/3
    J += up(8*b*log_upper(2*b-3*a, b), a*(b-a))
    a, b = 4*N+3*i, 2*N     # v=a/b from 2 to 7/2
    f = log_upper(a+3-b, b)
    g = log_upper((a+b)*(9*b-2*a), 9*b*b)
    K += up(3*f*g, a*U)
log_lower = sum(Fraction(2, (2*i+1)*5**(2*i+1)) for i in range(8))
lower = 4*log_lower - Fraction(2*(J+K), U)
print(J, K, lower.numerator*10**6//lower.denominator)
assert lower > Fraction(369, 1000)
```
