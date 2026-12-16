# Two Liouville sums for a single even target

A prime has an odd number of prime factors. This elementary fact applies twice in a switched sieve. On the first side one can restrict to complements with odd factor count so that semiprimes disappear. On the switched side, when bounding the remaining triples, one can restrict the possible first summand to odd factor count as well. Keeping both restrictions gives a positive numerical margin with both sieve levels below the square root. The price is **two signed correlations**, which we bound in mean square but do not bound at every even integer.

The argument uses the [switching method in Chen's theorem](https://terrytao.wordpress.com/2015/01/29/254a-supplement-5-the-linear-sieve-and-chens-theorem-optional/). For a different conditional approach with a Möbius twist see [Huang and Li, Theorem 1](https://arxiv.org/abs/2005.03811). Our second correlation involves products of three primes. No implication between the hypotheses is assumed.

## 1. Statement

Let $X/2<n\le X$ be even, $L=\log X$, $I=[X/8,5X/8]$, $I_n=I\cap(n-I)$ and $H=|I_n|\ge X/4$. Write
$$
M=\frac{\mathfrak S(n) H}{L^2},\qquad
\mathfrak S(n)=2\prod_{r>2}\left(1-\frac1{(r-1)^2}\right)
\prod_{\substack{r>2\\r\mid n}}\frac{r-1}{r-2}
$$
with prime indices. Let $R$ count ordered prime pairs in $I$ of sum $n$. Use either row of parameters.

| $a$ | $b$ | $\theta$ | $\sigma$ | $c$ |
|---:|---:|---:|---:|---:|
| $0.09$ | $1/3$ | $0.48$ | $0.48$ | $0.032$ |
| $0.095$ | $0.35$ | $0.499$ | $0.375$ | $0.015$ |

Let $\lambda(j)=(-1)^{\Omega(j)}$ with multiplicity. Let $W(m)$ be the indicator of
$$
m=uvw,\qquad X^a\le u\le X^b<v<w,\qquad u,v,w\text{ prime}.
$$
The factorization in this order is unique. Use the interval $I$ for both variables in the following sums. There are bounded real coefficients $\alpha_d,\beta_d$ specified by linear sieve weights below, depending on the row and $X$ but **independent of $n$**, such that for
$$
A(n)=\sum_{p+m=n}\mathbf1_{\mathbb P}(p)\lambda(m)
 \sum_{d\mid m}\alpha_d,\qquad
B(n)=\sum_{j+m=n} W(m)\lambda(j)\sum_{d\mid j}\beta_d
$$
one has, at every sufficiently large even target,
$$
\boxed{\quad R\ \ge\ cM-\tfrac12 A(n)+\tfrac14 B(n).\quad} \tag{1}
$$

Only squarefree $d<X^\theta$ occur in $\alpha$, with all prime factors below $X^a$ except for at most one in $[X^a,X^b]$. Only squarefree $d<X^\sigma$ with prime factors below $X^{\sigma/2}$ occur in $\beta$. The second sum contains no test for whether $j$ is prime.

Thus the first row would suffice if $2A(n)-B(n)<0.128 M$ at every sufficiently large even target. In particular it would suffice for the sums of the absolute values of the inner progression correlations over the respective indicated supports to be $o(M)$, taking absolute values after summing the Liouville signs on each progression. The latter is stronger than what (1) requires.

**Unconditional mean square.** For either row and every fixed $D>0$ we have
$$
\sum_{X/2<n\le X}(|A(n)|^2+|B(n)|^2)\ll_D X^3 L^{-D}. \tag{2}
$$
In particular the two sums are simultaneously $o(M)$ except on $O_D(X/L^D)$ targets for any chosen fixed $D$, by using a larger exponent. This permits individual exceptions.

## 2. Odd factor counts on the first side

Put $y=X^a$ and $z=X^b$. Let $S$ count primes $p\in I_n$ with $m=n-p$ free of primes below $y$ and $\Omega(m)$ odd. For each prime $y\le r\le z$ let $S_r$ be the count with $r\mid m$. Let $U$ count primes $p\in I_n$ with $W(n-p)=1$. Then
$$
R\ge S-\frac12\sum_r S_r-\frac12 U-o(M). \tag{3}
$$
Indeed repeated prime factors in the sifted set cost $O(X/y)$ by summing $X/r^2$. A remaining composite has at least three factors. At most two can exceed $z$ since $z^3\ge X$. If exactly one factor is at most $z$, the composite is one of the indicated triples. Every such triple is therefore fully subtracted, and two or more marked factors already subtract at least one. Primes survive for large $X$.

Use the [linear sieve with a linear remainder, Matomäki, Lemma 2](https://users.utu.fi/ksmato/wp-content/uploads/sites/1432/2025/04/Goldbach_k2pl2p1.pdf#page=3). Denote its bounded coefficients by $c_d^\pm(Q,Y)$ for upper and lower estimates at level $Q$ and sifting cutoff $Y$. Take them zero except on squarefree $d<Q$ supported on primes below $Y$. Use the same coefficients for all prime sets, omitting terms involving excluded primes in the remainder. This is the independence from the sifting set and densities in that lemma. Use the standard dimension one functions $F,f$ as in [the prescribed divisor calculation](Prior_ForcedFactors.md).

For $S$ take $Q=X^\theta$, and for $S_r$ take $Q_r=X^\theta/r$. One may round $Q_r$ down to $X^{\theta-t'}$ with $t'$ the upper endpoint of a fixed fine mesh on $[a,b]$ containing $t=\log r/L$. We use such a mesh so that only finitely many sieve ratios are needed. Choose the mesh sufficiently fine for the strict inequalities in Section 4. Take
$$
\alpha_d=c_d^-(Q,y)-
\tfrac12\sum_{\substack{r\mid d\\ y\le r\le z}}c_{d/r}^+(Q_r,y).
$$
Only one summand can be nonzero in the second term, so these coefficients are bounded.

Sieve with primes not dividing $n$, since a prime dividing $n$ and $m$ would equal $p$ and exceed $z$. Use the nonnegative weight $(1-\lambda(m))/2$. For $S$ take base mass $\pi(I_n)/2$, for $S_r$ take $\pi(I_n)/(2(r-1))$, and in both use density $1/(q-1)$ at sieving primes $q$. Here and below $\pi(J)$ counts primes in an interval. The product condition of dimension one holds uniformly by comparison with all odd primes. The survival product at $X^t$ for fixed $t>0$ is $(1+o(1))e^{-\gamma}\mathfrak S(n)/(tL)$ by Mertens' theorem. We can omit $r\mid n$ since then $p=r$ is impossible.

For each divisibility test the discrepancy is half the ordinary progression error minus half the Liouville sum. The former contributes $o(M)$ even summed absolutely by [Bombieri–Vinogradov](https://warwick.ac.uk/fac/sci/maths/people/staff/harper/elementarymethodsnotes2.pdf#page=11) at the endpoints. For the marked terms the modulus is $rd$ and the large prime $r$ is uniquely determined. The latter contributes exactly $-A(n)/2$, up to omitted nonunit moduli. A term with $(d,n)>1$ would require $p\mid n$, so the total cost is $O_\epsilon(X^\epsilon\log X)$ by the divisor bound. Thus
$$
S-\tfrac12\sum_r S_r
\ge (V-o(1)-o_{\rm mesh}(1))M-\tfrac12 A(n),
$$
where the mesh loss tends to zero on refinement, and by the prime number theorem and reciprocal prime sums
$$
V=\frac{e^{-\gamma}}{2a}\left[f(\theta/a)
-\tfrac12\int_a^b F((\theta-t)/a)\frac{dt}{t}\right]. \tag{4}
$$
In this formula excluding primes dividing $n$ from the integral approximation costs $o(1)$ since $r\ge X^a$.

## 3. Odd factor counts after switching

For $U$ start from $m\in I_n$ with $W(m)=1$ and sieve $j=n-m$ for primality. Keep only odd $\Omega(j)$. This loses no prime $j$ and is the step which requires that a first summand really be prime. Take
$$
\beta_d=c_d^+(X^\sigma,X^{\sigma/2}).
$$
The population before the parity restriction is
$$
\sum_{m\in I_n}W(m)=(J+o(1))H/L,\qquad
J=\int_a^{1-2b}\frac{\log((1-b-t)/b)}{t(1-t)}\,dt . \tag{5}
$$
Indeed integrate the last prime using the prime number theorem, and use Mertens' estimate for the other two. With $t,s$ the exponents of $u$ and one of the larger primes, the integral is half the integral of $1/(ts(1-t-s))$ over $a\le t\le1-2b$, $b\le s\le 1-t-b$, since $1-2b\le b$. Ties cost $O(X^{1-a})$. The factor $1/2$ allows either order of the two larger primes.

For clarity, the ordinary discrepancy needed here is
$$
\sum_{d<X^\sigma}\max_{(h,d)=1}
\left|\sum_{\substack{m\in I_n\\m\equiv h\bmod d}}W(m)
-\frac1{\varphi(d)}\sum_{m\in I_n}W(m)\right|\ll_T X/L^T
$$
for any fixed $T$. To see this use both inner and outer boxes in the [switched distribution argument](Prior_Bilinear.md). Partition $u,v$ in multiplicative steps $1+L^{-C}$ with $C>T+10$, retaining the two larger primes in either order with weight $1/2$. For lower endpoints $U_0,V_0$, bound the range of $w$ by dividing the endpoints of $I_n$ by $U_0V_0$ and $(1+L^{-C})^2U_0V_0$ in the appropriate orders, retaining $w>X^b$. The difference costs $O(XL^{-C}+X^{1-b})$ in total mass by counting integers for the last variable, since $\sum_{u,v}1/(uv)=O(1)$ and $uv\ll X^{1-b}$. This also justifies (5) by squeezing. For the progression comparison use the distribution of each bounding population and sum the mass difference with $1/\varphi(d)$. Each box satisfies [Tao's general Bombieri–Vinogradov theorem, Theorem 16](https://terrytao.wordpress.com/2015/01/10/254a-notes-3-the-large-sieve-and-the-bombieri-vinogradov-theorem/) with the product of the first two prime sequences and the last prime sequence as in the bilinear argument. Size parameters multiply to $O(X)$, both are at least a fixed power of $X$, and the last prime interval has Siegel–Walfisz. Removal of nonunits in the mean costs $O(XL/X^a)$ as there. To remove ties in progressions directly, for each $m=uv^2$ and reduced class modulo $d$, $u$ lies in one class once $v$ is fixed. Summing $O(X/(v^2 d)+1)$ over $X^b<v\le X^{(1-a)/2}$ and $d<X^\sigma$ costs $O(X^{1-b}L+X^{\sigma+(1-a)/2})$, a power saving for both rows.

Use the weight $(1-\lambda(j))/2$ with base mass half the left side of (5), the same densities as before and sieve ratio 2. The omitted nonunit terms in the signed sum cost $O_\epsilon(X^{1-a+\epsilon}\log X)$ since a common prime divisor of $m,n$ is at least $X^a$. By $F(2)=e^\gamma$ the upper bound is
$$
U\le (J/\sigma+o(1))M-\tfrac12 B(n).
$$
The signed contribution has a plus sign in (1) since $U$ is subtracted.

## 4. The margins

Write $s=\theta/a$, $h=s-1$. For the rows here $4<s<6$ and $1<(\theta-b)/a<3$. The recurrence for the linear sieve gives
$$
\begin{aligned}
V&=\frac1{2\theta}\left(\log\frac{h(\theta-b)}b-K\right),\\
K&=\int_2^{h-1}\frac{\log(v-1)}{v}
\log\frac{(1+v)(h-v)}h\,dv .
\end{aligned}
$$
Indeed $uF(u)/(2e^\gamma)$ is one through $u=3$ and for $3<u<5$ one adds $\int_2^{u-1}\log(v-1)\,dv/v$. Integrating the equation for $sf(s)$ gives $sf(s)/(2e^\gamma)=\log h+\int_2^{h-1}\log(v-1)\log(h/(v+1))\,dv/v$. In the integral for $F$ in (4), the extra term at $v$ uses $a\le t\le\theta-a(v+1)$. Integrating $1/(t(\theta-t))$ gives the logarithm $\log(h(h-v)/(v+1))$ divided by $\theta$. Substitution gives the formula.

The [rational computation](Prior_Checks.md) proves $V-J/(2\sigma)>0.032$ and $>0.015$ respectively. For $K$ the second logarithm is nonnegative and decreasing since $h<5$ and $v\ge2$. For $J$ the integrand decreases. The code uses upper sums for both positive integrals and a lower sum for the first logarithm, with logarithms enclosed via the series for the inverse hyperbolic tangent. The strict margins absorb the mesh loss by choosing a sufficiently fine fixed mesh first, then taking $X$ sufficiently large. This proves (1).

## 5. Mean square and the remaining distinction

For either bounded coefficient family $c_d$ of level $X^\xi$, $\xi<1/2$, let
$$
G(k)=\mathbf1_I(k)\lambda(k)\sum_{d\mid k} c_d.
$$
With $e(t)=\exp(2\pi i t)$, for every fixed $T$ we have
$$
\sup_\alpha\left|\sum_{k}G(k)e(k\alpha)\right|\ll_T X/L^T .
$$
Indeed [Davenport's uniform Möbius bound as stated by Huang, (1.1)](https://arxiv.org/pdf/1412.2237#page=1) holds also for $\lambda$ by $\lambda(k)=\sum_{v^2\mid k}\mu(k/v^2)$. Truncate $v$ at $L^{T+4}$, estimating the tail trivially. For each $d$ use complete multiplicativity and this bound at scale $X/d$ with phase $d\alpha$. Endpoints are comparable and logarithms comparable to $L$. Summing $1/d$ costs one logarithm, absorbed by starting with a larger saving. Parseval on convolving $G$ with the prime indicator or $W$, each restricted to $I$ and of squared norm at most $X$, proves (2).

There is a precise contrast with the [parity substitute](Prior_Model.md). Set $X=n$ and replace the prime indicator in $A(n)$ by membership in that model. Then $I_n=[3X/8,5X/8]$ and $\lambda(n-p)=1$ throughout its support. The distinction is visible even in the single progression sum before applying any sieve coefficients. At $d=1$ the substitute gives $(1+o(1))H/L$ exactly by its distribution theorem. For the genuine primes (2) with $c_1=1$ alone gives $o(X/L^T)$ for any fixed $T$ outside $O_D(X/L^D)$ targets at a fixed scale.

The pointwise use of the first-summand parity occurs in Section 3. A substitute label of even factor count could be lost in that upper bound. For genuine primes this step is exact, but the two separate signed remainders in (1) are not controlled by the ordinary distribution theorems. The mean-square estimate still permits a positive value of $2A(n)-B(n)$ large enough to absorb the whole margin at an isolated target.
