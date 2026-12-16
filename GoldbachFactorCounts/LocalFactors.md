# A local factor-count criterion for a Goldbach representation

Fix any $A>0$. For each large even integer $n$, choose an interval of possible first summands of length at least $n/(\log n)^A$ inside $[n/4,3n/4]$. One may also prescribe any admissible residue class for that summand modulo any integer at most $(\log n)^A$.

For each prime $p$ in that interval and class, keep $m=n-p$ if all its prime factors are at least

$$
y=n^{1/4-(\log n)^{-1/4}}.
$$

**If more than $29/\sqrt{\log n}$ of the retained values, as a fraction of their total, have $\Omega(m)\equiv1\pmod 3$, then $n$ has a Goldbach representation in the chosen interval and class.** Here $\Omega$ counts factors with multiplicity. The assertion holds at every sufficiently large even $n$. It suffices to meet the criterion in a single admissible interval and class. We do not prove that every $n$ does so.

The point is that the denominator is uniformly large, even when $n$ has few or no prime pairs. A failure of Goldbach forces a common bias in the residues of the factor count throughout all the indicated progressions. We quantify this and give a simultaneous disjointness result below.

## Local counts

Put $L=\log n$. More generally fix any positive function $\delta=\delta(n)$ with $\delta\to0$ and $\delta L^{1/3}\to\infty$. Put $a=1/4-\delta$, $y=n^a$ and $Q=n^\delta$. Let $I\subseteq[n/4,3n/4]$ have length $H\ge n/L^A$. An admissible class $b\bmod d$ means $(b(n-b),d)=1$. For that interval and class write

* $S$ for the number of primes $p\in I$, $p\equiv b\bmod d$, with all prime factors of $n-p$ at least $y$,
* $U$ for the number of these with $\Omega(n-p)=4$,
* $C$ for the number with $\Omega(n-p)\equiv1\bmod3$, and
* $R$ for the number with $n-p$ prime.

All prime pairs in this interval survive for large $n$. Since $y^5>n$, we have the exact identity $C=R+U$. Set

$$
\mathfrak S(N)=2\prod_{r>2}\left(1-\frac{1}{(r-1)^2}\right)
\prod_{\substack{r>2\\ r\mid N}}\frac{r-1}{r-2},\qquad
M=\frac{\mathfrak S(nd)H}{\varphi(d)L^2},
$$

where $r$ runs through primes. Thus the local multiplier includes primes dividing the modulus even when they do not divide the target.

**Theorem.** At each sufficiently large even $n$ there is a set $\mathcal E_n$ of moduli $d\le Q$ with

$$
\sum_{d\in\mathcal E_n}\frac1{\varphi(d)}\ll_{A,B} L^{-B}
\quad\text{for every fixed }B>0 .
$$

For every $d\le Q$ outside that set, simultaneously for every admissible class and every such interval,

$$
S\ge (16-o(1))\,\delta M,\qquad
U\le (4096/9+o(1))\,\delta^3 M. \tag{1}
$$

All errors are uniform in these choices. In particular, no $d\le L^A$ is excluded for large enough $n$, since $1/\varphi(d)\ge L^{-A}$ there. We obtain

$$
R\ge C-\left(\frac{256}{9}+o(1)\right)\delta^2 S. \tag{2}
$$

The opening criterion follows with $\delta=L^{-1/4}$. More generally if $C/S>29\delta^2$, equation (2) yields $R\gg\delta^3 M$. For example $\delta=(\log L)L^{-1/3}$ lowers the sufficient fraction to $29(\log L)^2L^{-2/3}$ with the corresponding change in $y,Q$.

## 1. Uniformity in the modulus and interval

We use the [Rosser–Iwaniec sieve in Kumchev, Section 5.7.2, (5.108)–(5.117)](https://tigerweb.towson.edu/akumchev/distributionofprimesnotes.pdf#page=107). The level in both applications is

$$
D=n^\theta,\qquad \theta=1/2-\delta-\delta^2.
$$

Thus $QD=\sqrt n\exp(-\delta^2 L)$, below $\sqrt n$ divided by any fixed log power. At primes $r\nmid nd$ the sieve density is $1/(r-1)$, and primes dividing $nd$ are omitted. The dimension-one upper product condition holds uniformly by Mertens' product estimate, since all sieving primes are odd. For $t$ in a compact subinterval of $(0,1)$ the survival product is

$$
\prod_{\substack{r<n^t\\r\nmid nd}}\left(1-\frac1{r-1}\right)
=(1+o(1))\frac{e^{-\gamma}\mathfrak S(nd)}{t L}. \tag{3}
$$

Indeed dividing by $\prod_{r<n^t}(1-1/r)$ gives the local factors above. The prime divisors of $nd$ beyond the cutoff have negligible reciprocal sum since $nd\le n^{1+\delta}$. We use the linear sieve functions

$$
f(s)=\frac{2e^\gamma}{s}\log(s-1)\quad(2<s\le4),\qquad
F(s)=\frac{2e^\gamma}{s}\quad(1<s\le3).
$$

In particular we need the additive $O((\log D)^{-1/3})$ error in the sieve functions up to the endpoint $s=2$ from above. This is $o(\delta)$.

It suffices first to work with intervals with endpoints on a grid of spacing $n/L^{A+3}$ in $[n/5,4n/5]$, and length at least $n/(2L^A)$. Any desired interval is squeezed between two such intervals of relative length $1+O(L^{-3})$ compared to it. We may choose strictly smaller and larger intervals to allow any endpoint convention. Apply the lower bound to the inner interval and the upper bound to the outer one. There are only $L^{O_A(1)}$ grid intervals, so arbitrary logarithmic savings in summed errors suffice.

We describe the common error calculation. Suppose the discrepancy $E(k)$ is the maximum absolute error for a reduced residue class modulo $k$ in one of the applications. We will have

$$
\sum_{k\le QD}E(k)\ll_{A,B} nL^{-B}
\quad\text{for every }B>0,\qquad
E(k)\ll n\,\tau(k)/k ,
$$

where $\tau$ is the divisor count. For a given $d$, the sieve error is bounded by a constant times $\sum_{e\le D}E(de)$ since we use squarefree tests $e$ coprime to $nd$. Summing over $d\le Q$ costs at most the weight $\tau(k)$. This preserves arbitrary log savings by Cauchy–Schwarz, using $\sum_{k\le n}\tau(k)^3/k\ll L^{O(1)}$ from the Euler product. Sum both applications and all grid intervals. Discard moduli for which this combined error exceeds $n/(\varphi(d)L^{A+5})$. Their sum of $1/\varphi(d)$ has the asserted bound, and the remaining error is $o(\delta^3 M)$ on every grid interval. The use of maximum discrepancy makes the exceptional set independent of the choice of class.

## 2. The lower count

Sieve the primes $p\in I$, $p\equiv b\bmod d$ by the tests $p\equiv n\bmod r$ at primes $r<y$, $r\nmid nd$. Omitting primes dividing $nd$ loses no test. A divisor of $d$ cannot divide $n-p$ by admissibility. A prime divisor of $n$ dividing $n-p$ must equal $p$, which exceeds $y$. For squarefree $e$ on the sieve primes the combined test is a reduced class modulo $de$ by the Chinese remainder theorem. The population main term is $\int_I dt/\log t$ divided by $\varphi(d)$ and the local densities are those in (3). The required discrepancies follow from [Bombieri–Vinogradov](https://warwick.ac.uk/fac/sci/maths/people/staff/harper/elementarymethodsnotes2.pdf#page=11) by partial summation at the endpoints, since these are comparable to $n$. The trivial bound in Section 1 follows by counting the integers in a class.

We have $\theta-2a=\delta-\delta^2>0$ for large $n$. The lower sieve and (3) give

$$
\frac S M\ \ge\ \frac{2}{\theta}\log\left(\frac{\theta}a-1\right)+o(\delta)
=(16+o(1))\delta .
$$

The relative $o(1)$ error in (3) multiplies a function of size $O(\delta)$ here.

## 3. Switching to four prime factors

For $U$, products with a repeated prime cost $O(n/y)$ by summing $n/r^2$ over $r\ge y$. This is $o(\delta^3 M)$ even at $d=Q$. Each remaining product has exactly $24$ orderings. We first count ordered quadruples of primes at least $y$, and sieve their product $m$ for primality of $n-m$. This is the switching principle from [Chen's argument as presented by Tao](https://terrytao.wordpress.com/2015/01/29/254a-supplement-5-the-linear-sieve-and-chens-theorem-optional/).

### A population independent of the progression

Write $n-I$ with endpoints $J_0<J_1$ and let $\eta=L^{-A-5}$. Partition the first three prime ranges $[y,n]$ into disjoint intervals of multiplicative ratio $1+\eta$, clipping the last interval as needed. In a box with lower endpoints $U_1,U_2,U_3$, write $V=U_1U_2U_3$. Retain boxes with $Vy\le J_1$. Independently of the three prime choices in the box, use the following range for the fourth prime,

$$
r_4\ge y,\qquad
\frac{J_0}{(1+\eta)^3 V}\le r_4\le\frac{J_1}{V}.
$$

All desired quadruples are included. Let $b_I(m)$ count all these ordered boxed quadruples of product $m$, divided by $24$. Then $0\le b_I(m)\le1$ by uniqueness of prime factorization and disjointness of the first three partitions. This weight is independent of $d,b$, supported on $m\asymp n$ and has no prime factors below $y$ in its support.

**Volume bound.** We claim

$$
\sum_m b_I(m)
\le\left(\frac{1024}9+o(1)\right)\frac{\delta^3 H}{L}. \tag{4}
$$

For fixed first three primes the fourth range before intersection with $[y,\infty)$ has length $(H+O(\eta n))/V$ and endpoints comparable to $n/V\gg y$. The prime number theorem with arbitrary fixed logarithmic savings thus bounds its count by $(1+o(1))H/(r_1r_2r_3 aL)$ uniformly. Indeed $H/n\gg L^{-A}$ and $r_1r_2r_3/V\le(1+\eta)^3$. The variables $t_i=\log r_i/L$ satisfy

$$
t_i\ge a,\qquad t_1+t_2+t_3\le1-a+O(\eta/L).
$$

Their region is a translated simplex of side $4\delta+O(\eta/L)$. To evaluate the reciprocal prime sums uniformly on this shrinking region, cover it by cells of side $\delta^2$ in the $t_i$, starting at $a$. Each coordinate interval has prime reciprocal mass at most $(1+o(1))\delta^2/a$ by Mertens' formula with error $O(1/L)=o(\delta^2)$. The cells are contained in the simplex with side increased by $3\delta^2$. Consequently

$$
\sum_m b_I(m)
\le(1+o(1))\frac H L\frac{(4\delta)^3}{24\cdot6\,a^4}.
$$

As $a\to1/4$ this gives (4).

### Distribution of the boxed population

For this population take

$$
E(k)=\max_{(c,k)=1}\left|
\sum_{m\equiv c\bmod k} b_I(m)-
\frac1{\varphi(k)}\sum_m b_I(m)\right|.
$$

The trivial bound required in Section 1 follows from $b_I\le1$. For arbitrary logarithmic savings apply the [general Bombieri–Vinogradov theorem, Tao's Notes 3, Theorem 16](https://terrytao.wordpress.com/2015/01/10/254a-notes-3-the-large-sieve-and-the-bombieri-vinogradov-theorem/). In each box the sequence is the Dirichlet convolution of the product sequence for the first three primes and the prime indicator on the fourth interval, divided by $24$. Their size parameters can be taken to be $(1+\eta)^3V$ and $J_1/V$. Both exceed a fixed power of $n$ and their product is $O(n)$. The sequences are bounded by six and one before division, satisfying the second moment hypotheses.

The fourth sequence satisfies the required Siegel–Walfisz property by [Siegel–Walfisz at its endpoints](https://terrytao.wordpress.com/2014/12/09/254a-notes-2-complex-analytic-multiplicative-number-theory/), since for a nonempty interval the endpoints are comparable and have logarithm comparable to $L$. Removing primes dividing any additional integer at most $n$ costs $O(L)$, and the trivial progression and mean term bounds suffice for moduli larger than an arbitrarily chosen log power. The theorem applies up to $QD$ even after allowing for $L^{O_A(1)}$ boxes.

This first gives the desired estimate with the mean restricted to $(m,k)=1$. To remove that restriction, any common prime $r$ is at least $y$. The sum over $k$ of the resulting corrections is at most

$$
\ll n\sum_{r\ge y,\ r\ {\rm prime}}\frac1r
\sum_{\substack{k\le QD\\r\mid k}}\frac1{\varphi(k)}
\ll n L\sum_{r\ge y}\frac1{r(r-1)}\ll n L/y.
$$

Here $\varphi(ru)\ge(r-1)\varphi(u)$ and $\sum_{u\le n}1/\varphi(u)\ll L$ by an Euler product. This finishes the discrepancy estimate.

### The upper count

Restrict $m$ to $n-b\bmod d$ and sieve $n-m$ at primes below $n^{1/5}$ not dividing $nd$. Every desired prime $p=n-m$ survives. For each squarefree sieve test $e$, the two congruences on $m$ are $n-b\bmod d$ and $n\bmod e$, giving a reduced class modulo $de$. Thus the base mass is $\sum_m b_I(m)/\varphi(d)$ and the local densities are again those of (3). Since $1<5\theta<3$, the upper linear sieve gives

$$
U\le(1+o(1))\frac{2}{\theta}
\frac{\mathfrak S(nd)}{\varphi(d)L}\sum_m b_I(m)
+o(\delta^3 M).
$$

Combining with (4) and $2/\theta=4+o(1)$ proves the second inequality of (1).

## 4. Disjoint witnesses across all the classes

The congruence classes can be occupied simultaneously with no reuse of a prime. For every sufficiently large even $n$, every $d\le Q$ outside $\mathcal E_n$ and every admissible class there is a collection of representations

$$
n=p+\prod_{i=1}^j r_i,\qquad 1\le j\le3,\qquad
p\equiv b\bmod d,\qquad r_i\ge y,
$$

all variables prime. The collections can be chosen together so that **no prime occurs twice anywhere**, and each interval of length at least $n/L^A$ in $[n/4,3n/4]$ contains first summands from at least

$$
\left\lfloor n^{1/4-4\delta}\right\rfloor
$$

of the chosen representations for each such class.

At a Goldbach failure this forces every one of these disjoint witnesses to have $j=2$ or $3$. To prove the unconditional assertion, apply (1) with parameter $A+1$ from the outset and partition $[n/4,3n/4]$ into equal lengths between $n/(4L^A)$ and $n/(3L^A)$, using an integer number of pieces. Every requested interval contains a full piece. Work in each piece of length $H'$ and each class. Removing products of four primes, those with a repeated factor and $p=n/2$ still leaves

$$
\gg \delta H'/(dL^2)
$$

candidates by (1). None has $p$ among the product factors, since that would force $p\mid n$ and $n-p\le3n/4$ cannot have a prime factor as large as $n/4$ together with another at least $y$. A prime used as a first summand precludes at most one candidate in this piece and class by its first position. A prime $r$ used as a product factor precludes at most $H'/(dr)+1$ candidates by that position, since $(r,d)=1$ by admissibility. Therefore any used prime precludes at most $O(H'/(dy))$ candidates, as $H'\gg dy$.

There are $O(L^A Q^2)$ choices of piece and class including the modulus. Greedily choose the displayed number of witnesses for each, in any order. Before completion the number of used primes is at most

$$
O(L^A Q^2 n^{1/4-4\delta})=o(\delta y/L^2).
$$

Their exclusions cannot exhaust the candidate count in any requested piece and class. This proves the simultaneous assertion. It describes an arithmetic consequence of a putative failure. Excluding such a failure at every even target remains open.
