# A concentration test and a parity model with genuine complements

Use the notation of [the local factor-count criterion](Prior_LocalFactors.md). For a large even $n$ let $L=\log n$, $a=1/4-\delta$, $y=n^a$ and $Q=n^\delta$, where $\delta\to0$ and $\delta L^{1/3}\to\infty$. Use $I\subset[n/4,3n/4]$ of length $H\ge n/L^A$, fixed $A>0$, and an admissible class $b\bmod d$, meaning $(b(n-b),d)=1$. Set

$$
M=\frac{\mathfrak S(nd)H}{\varphi(d)L^2},\qquad
\mathfrak S(v)=2\prod_{\ell>2}\left(1-\frac1{(\ell-1)^2}\right)
\prod_{\ell>2,\ \ell\mid v}\frac{\ell-1}{\ell-2}
$$

with prime indices. In statements about good moduli, exclude a set of $d\le Q$ whose total reciprocal totient is $O_{A,B}(L^{-B})$ for every fixed $B>0$. The estimates hold simultaneously for all the indicated intervals and admissible classes. In particular all moduli up to any fixed power of $L$ are good eventually.

## A sufficient statistic for the actual primes

Count primes $p$ in the specified window and class for which $m=n-p$ has no prime factor below $y$. Let $S$ be their number and $R$ the number with $m$ prime. Put

$$
J(m)=\sum_{\ell^v\parallel m}v\left(\frac{\log\ell}{\log m}\right)^2,
\qquad \bar J=S^{-1}\sum_{\text{retained }p}J(n-p).
$$

**Theorem 1.** For good moduli and actual primes,

$$
\frac RS\ge
\frac{\bar J-5/8-(5/8)\delta-o(\delta)}
{3/8-\delta/4-\delta^2/8}.
$$

Thus $\bar J\ge5/8+0.63\delta$ suffices for a prime pair at sufficiently large $n$. This uses a second moment of the sizes of prime factors, without classifying their count modulo three. The bound obtained simply by maximizing $J$ over individual surviving composites would require more than $5/8+\delta+2\delta^2$.

**Proof.** Write $g(t)=t^2+(1-t)^2$ and $b_*=a+3\delta/4$. Three or more prime factors give $J\le(1-2a)^2+2a^2<g(b_*)$ by convexity, since each logarithmic share is at least $a$. For two prime factors the smaller factor $r$ has $t=\log r/L\le1/2$ and $J\le g(t)$. We need the switched estimate

$$
\sum_{\substack{\text{retained semiprime complements}\\a\le t\le b_*}}
 (g(t)-g(b_*))
\le (4+o(1)) M\int_a^{b_*}\frac{g(t)-g(b_*)}{t(1-t)}\,dt. \tag{1}
$$

Here and below a semiprime has two prime factors counted with multiplicity. To verify (1), use the switching proof in [Sections 1 and 3 of the local estimate](Prior_LocalFactors.md) with just two factors. Box the smaller prime $r$ in intervals $[V,(1+\eta)V)$ with $\eta=L^{-A-6}$. For $n-I$ with endpoints $J_0,J_1$, allow the other prime in $[J_0/((1+\eta)V),J_1/V]$. It is larger than $r$ throughout. Use the weight $(g(t)-g(b_*))/\delta$ on the first factor, bounded uniformly. The prime number theorem on the second interval and partial summation over the first prime give the population upper bound

$$
(1+o(1))\frac{H}{L\delta}\int_a^{b_*}
\frac{g(t)-g(b_*)}{t(1-t)}\,dt .
$$

Indeed the second interval has length $(H+O(\eta n))/V$, and its logarithmic denominator is $(1-t)L+O(1)$. Reciprocal prime sums over $t$ use density $dt/t$ with cumulative error $O(1/L)$ against the normalized weight of bounded variation. This is $o(\delta)$. Both factor ranges have polynomial size parameters. [Tao's general Bombieri–Vinogradov theorem, Theorem 16](https://terrytao.wordpress.com/2015/01/10/254a-notes-3-the-large-sieve-and-the-bombieri-vinogradov-theorem/) applies to each box, with the unweighted second prime interval supplying Siegel–Walfisz. The omitted nonunits, divisor weights and interval grid are handled as in the cited local proof. The same upper linear sieve on $n-m$ gives the multiplier $(4+o(1))\mathfrak S(nd)/(\varphi(d)L)$. Restoring the factor $\delta$ proves (1).

The right side of (1) is $(6+o(1))\delta^2 M$, since $-g'(1/4)=1$. Hence

$$
S\bar J\le Sg(b_*)+(1-g(b_*))R+(6+o(1))\delta^2 M.
$$

Now use $S\ge(16-o(1))\delta M$ and $g(b_*)=5/8+\delta/4+\delta^2/8$. This proves the theorem.

## What the progression estimates permit

**Theorem 2.** For each sufficiently large even target one can choose a set $\mathcal P_n$ of ordinary integers in $[n/4,3n/4]$ with no prime divisors up to $z=\exp(L^{1/8})$. For $K=\sqrt n\exp(-L^{1/3})$ it satisfies, for every fixed $B>0$,

$$
\sum_{k\le K}\max_{(c,k)=1}\sup_{I}
\left|\#\{p\in\mathcal P_n\cap I:p\equiv c\bmod k\}
-\frac{1}{\varphi(k)}\int_I\frac{du}{\log u}\right|
\ll_B nL^{-B}. \tag{2}
$$

Here the supremum is over **all** subintervals of the central window. This level includes $QD=\sqrt n\exp(-\delta^2 L)$ used for the local sieve. Every actual complementary integer $n-p$ has even $\Omega$. With these first summands the good-modulus estimates are

$$
R=0,\qquad S=(2\log 3+o(1))M,\qquad
C=U=(2048/9+o(1))\delta^3 M,\qquad
\bar J=1-\frac{1}{2\log 3}+o(1).
$$

Here $U$ counts retained complements with four prime factors and $C$ those with factor count one modulo three. Thus the lower and upper sieve estimates and the identity $C=R+U$ all hold. The simultaneous disjoint selection in the local estimate also works with distinct first labels from $\mathcal P_n$ and genuine prime factors of the complements, all selected complements having two prime factors. The first labels can be composite. This construction depends on $n$ and does not furnish an exceptional target for the primes.

### Proof of the distribution estimate

Write $\lambda(m)=(-1)^{\Omega(m)}$ and $V=\prod_{\ell\le z}(1-1/\ell)$. Independently include each central integer $p$ with probability

$$
\frac{1+\lambda(n-p)}{V\log p}\,
\mathbf 1_{(p,\prod_{\ell\le z}\ell)=1}.
$$

These probabilities are at most one for large $n$ by Mertens' product theorem. The parity restriction is exact.

We detail the input for the signed part. At any $X\asymp n$, for every $B$ and a sufficiently large $D_B$ we have

$$
\sum_{q\le\sqrt X/(\log X)^{D_B}}\max_{c\bmod q}
\left|\sum_{\substack{m\le X\\m\equiv c\bmod q}}\lambda(m)\right|
\ll_B X(\log X)^{-B}. \tag{3}
$$

For reduced classes apply [Granville–Shao, Theorem 1.1(b)](https://arxiv.org/pdf/1706.05710#page=2). The logarithmic derivatives for $\lambda$ and its convolution inverse have prime-power coefficients bounded by the von Mangoldt function, by the Euler factors $(1+\ell^{-s})^{-1}$ and their reciprocals. On primes $\lambda=-1$, so the prime input is classical Bombieri–Vinogradov. The Siegel–Walfisz condition follows from [Davenport's uniform Möbius bound, quoted in Huang (1.1)](https://arxiv.org/pdf/1412.2237#page=1) by additive orthogonality and $\lambda(m)=\sum_{h^2\mid m}\mu(m/h^2)$. Truncate at $h\le(\log X)^{B+3}$ and bound the tail by summing $X/h^2$, increasing the logarithmic exponents as needed. This also bounds the total mean. To remove the reduced-class mean in the theorem, use inclusion-exclusion over divisors $d\mid q$ and complete multiplicativity, applying the mean estimate at $X/d\ge\sqrt X$ and summing with $1/\varphi(q)$. Only logarithmic powers are lost. Finally group a nonreduced class by $g=(c,q)$ and apply the reduced bound at $X/g$ to modulus $q/g$. Summing $X/g$ costs another logarithm. This proves (3).

Use the two adjacent Bonferroni truncations of the small-prime exclusion at orders $s,s+1$, $s=2\lceil L^{1/10}\rceil$. Their squarefree divisors $e$ are at most $Z=z^{s+1}\le\exp(L^{1/4})$ eventually. On a reduced class modulo $k$ only $(e,k)=1$ contributes. In the unsigned part the main density is

$$
\frac1{kV}\prod_{\ell\le z,\ \ell\nmid k}(1-1/\ell)
=\frac{1+O(L/z)}{\varphi(k)}.
$$

The truncation error in the product is bounded by $(\sum_{\ell\le z}1/\ell)^{s}/s!$ up to an absolute factor, smaller than any inverse power of $L$. The counting errors total $O(KZ)$ before normalization. In the signed part the complementary class is an arbitrary class modulo $ke$. Apply (3) up to $KZ$, allowing multiplicity at most $\tau(ke)$, the divisor count. This costs only log powers by Cauchy–Schwarz, the trivial bound $O(n/q)$ per class, and $\sum_{q\le n}\tau(q)^2/q\ll L^4$. Bonferroni applies to the combined nonnegative weight $1+\lambda$. These computations at endpoints on a grid of spacing $n/L^{B+5}$ extend to every endpoint by bounding intervening integers in the progression, increasing the savings in (3) to absorb the grid. Partial summation inserts $1/\log p$. This proves (2) for the expectation.

Simultaneously on every interval and every class modulo $k\le K$, the random counts differ from their means by at most $O(L\sqrt{n/k})$ with probability tending to one. This follows from the bounded independent sum inequality of Hoeffding and a union bound over polynomially many integer endpoints and classes. The same holds for counts with any fixed additional bounded weight and factor restrictions used below, including all cutoffs $y$ since they have at most $n$ distinct effects. Summing over $k$ costs $O(L\sqrt{nK})$. Choose a realization satisfying these finite conditions for each $n$.

### Counting the surviving complements

For $j=2,4$ count products in $n-I$ of $j$ primes at least $y$, using ordered tuples divided by $j!$. Repeated factors affect the counts by $O(n/y)$, negligible even after the normalization by $V^{-1}$ and for $d=Q$. Since every prime factor exceeds $Qz$ eventually, the congruence $m\equiv n-b\bmod d$ and the tests excluding $\ell\mid n-m$ for $\ell\le z$, $\ell\nmid nd$, are reduced classes with the same local densities as in the switching argument. The other tests are automatic. The weights $1+\lambda(m)$ equal two on both populations.

For clarity the unsieved product masses are

$$
\frac H L\left(\log 3+o(1)\right),\qquad
\frac H L\left(\frac{1024}9+o(1)\right)\delta^3.
$$

For two factors the normalized integral is $\frac12\int_a^{1-a}dt/[t(1-t)]$, tending to $\log 3$. For four factors it is

$$
\frac1{24}\int_{\substack{t_i\ge a\\\sum_{i=1}^3t_i\le1-a}}
\frac{dt_1\,dt_2\,dt_3}{t_1t_2t_3(1-\sum_{i=1}^3t_i)}.
$$

The region has volume $(4\delta)^3/6$ and the integrand tends uniformly to $256$. To justify the integrals, box the first $j-1$ factors as in (1), using $V_0$ for the product of the lower endpoints. For the upper comparison use $[J_0/((1+\eta)^{j-1}V_0),J_1/V_0]$ for the final factor, clipped below at $y$. For the lower comparison use $[J_0/V_0,J_1/((1+\eta)^{j-1}V_0)]$ and keep only boxes with $(1+\eta)^{j-1}V_0 y\le J_0$. The two limiting regions differ only in a strip of thickness $O(1/L)$ in the exponent sum. Prime reciprocal masses of this strip are negligible by summing over cells of side $\delta^2$ in each free exponent. Each interval of that length has reciprocal prime mass $(1+o(1))\delta^2/t$ uniformly for left endpoint $t\ge a$ by Mertens' estimate. Boundary cells contribute $O(\delta^2)$ in the two-factor case and $O(\delta^4)$ in the four-factor case. On all other boxes the prime number theorem gives the last-factor count with relative error $o(1)$, since $\eta n=o(H)$ and the size parameter is at least a fixed power of $n$. The same computation on two factors with weight $J(m)$ inserts $g(t)$ in the integral, since $\log m=L+O(1)$.

Apply the general Bombieri–Vinogradov theorem on these boxes as in (1), now just through $QZ=n^{o(1)}$. Each initial convolution is bounded by $(j-1)!$, the final prime interval has Siegel–Walfisz, and all products are coprime to these moduli since $QZ<y$. For the $J$ weight use $g(t)$ on the first factor with the stated uniform $O(1/L)$ pointwise error. Apply the same Bonferroni truncations to the tests on $n-m$. Here the product tail uses $\sum_{\ell\le z,\,\ell>2}1/(\ell-1)=O(\log L)$. The summed discrepancy over $d\le Q$ is $O_B(nL^{-B})$ for every fixed $B$, even with multiplicities $\tau(de)$ and all interval grid choices, by the preceding Cauchy–Schwarz argument. As in the local estimate discard moduli where the combined error exceeds $n/(\varphi(d)L^{A+7})$. For this step use the grid of spacing $n/L^{A+3}$ and positivity to pass to arbitrary intervals. The sampling errors are negligible uniformly since $d\le n^{o(1)}$.

Thus the multiplier on each unsieved mass is, up to relative $o(1)$,

$$
\frac{2}{V L\varphi(d)}
\prod_{\ell\le z,\ \ell\nmid nd}\left(1-\frac1{\ell-1}\right)
\sim \frac{2\mathfrak S(nd)}{L\varphi(d)} .
$$

The omitted tail of the singular product costs $O(L/z)$, and $\log p=L+O(1)$. This proves the two count asymptotics. The four-factor terms contribute $o(S)$ to the weighted average. On two factors the integral with $g(t)$ differs from the unweighted integral by $-(1-2a)$, giving the asserted limit. The disjoint selection follows by the same greedy count as [Section 4 of the local estimate](Prior_LocalFactors.md), using only distinct-factor semiprimes. Their factors are smaller than $n/4$ eventually, so they cannot equal a first label.

## Scope and finite check

The progression data (2), even supplemented by the indicated local inequalities and disjoint selections, do not force a prime complement for a general first set. For comparison the model has $\bar J\to0.54488\ldots$, below the threshold of Theorem 1. Establishing a sufficiently high concentration on the actual primes would be additional arithmetic information. The construction does not rule out an argument using their structure above the small-prime cutoff.

The [finite check](Prior_EarlierChecks.md) uses a fixed random seed and verifies that the displayed probabilities are below one. It checks the parity identity, the pointwise concentration inequality behind (1) and the counts by factorization. At $n=2^{20}$ and $\delta=0.025$, the counts for one through four factors were $(4052,4353,712,3)$ for prime labels and $(0,9871,0,3)$ for the sample. The respective averages were $0.733713$ and $0.549328$. This finite example does not test the asymptotic error estimates.
