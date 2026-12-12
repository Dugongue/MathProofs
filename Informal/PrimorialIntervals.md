# Where a primorial interval can fail to have an extra distinct prime factor

Write $y=p_k$ for the $k$th prime, $P=\prod_{p\le y}p$, $q_0=p_{k+1}$ and $\Delta=(q_0-y)/y$. Write $\omega$ for the number of **distinct** prime divisors. [Erdős problem 891](https://www.erdosproblems.com/891) asks whether, for fixed $k\ge2$, every sufficiently late interval $[n,n+P)$ contains some $m$ with $\omega(m)>k$. With multiplicities this would follow at once from the multiple of $P$.

## 1. The location and residue of the multiple of the primorial

Fix $0<\varepsilon<1$ and put $W=\prod_{y<q\le (2-\varepsilon)y}q$, with products indexed by $p$ or $q$ always over primes.

**Theorem.** For every sufficiently large $k$ depending on $\varepsilon$, and all sufficiently large $n$ depending on $k$, suppose $\omega(m)\le k$ throughout $[n,n+P)$. Write $M=Pi$ for the unique multiple of $P$ in this interval and put $A=(M-n)/P$. Then $i$ has no prime factor greater than $y$, and one of the following holds.

* $1-A\le\Delta$ and $i\equiv1\pmod W$.
* $A\le\Delta$ and $i\equiv-1\pmod W$.

Since $P$ already has $k$ distinct prime factors, $i$ must be $y$-smooth. For fixed $k$, two distinct members of the interval cannot both be $2y$-smooth once $n$ is sufficiently large. Indeed, for each of the finitely many positive differences $h<P$, two such integers with difference $h$ would give an $S$-unit equation after division by $h$, for $S$ consisting of the primes up to $2y$ and those dividing $h$. This is the spacing principle also used in Schinzel's longer-interval result recorded on the problem page.

Consequently no member can be divisible by $Pq/p$ for $p\le y<q\le (2-\varepsilon)y$ prime. Such a member already has $k$ distinct prime divisors, so all its prime divisors would be at most $2y$. It differs from $M$ because $q$ does not divide $i$.

After division by $Pq$ this says that the interval
$$
J=\left[\frac{i-A}{q},\frac{i+1-A}{q}\right)
$$
contains no fraction $a/p$ for any integer $a$ and prime $p\le y$.

## 2. A prime denominator lemma

**Lemma.** For fixed $0<\varepsilon<1$ and all sufficiently large primes $y$, every prime $q$ with $y<q\le (2-\varepsilon)y$, every integer $i$ prime to $q$ and every $0\le A<1$, the absence of those fractions from $J$ forces $i\equiv\pm1\pmod q$.

**Proof.** Suppose there is a sequence of counterexamples with $y$ tending to infinity. Reduce the center $x=(i+1/2-A)/q$ modulo one. Writing $\|\,\cdot\,\|$ for distance to the nearest integer, we have
$$
\|p x\|\ge \frac{p}{2q}\quad\text{for all primes }p\le y.
\tag{1}
$$

On a subsequence, $x$ differs from a fixed rational by $O(1/q)$ modulo one. Indeed for primes in $[q/3,5q/12]$ the fractional parts of $p x$ omit a fixed open arc around zero by (1). A continuous nonnegative bump in this arc with positive integral, approximated uniformly by a trigonometric polynomial, shows that for some fixed positive integer $h$ on a subsequence
$$
\left|\sum_{q/3\le p\le5q/12}(\log p)e(h p x)\right|\gg q,
\qquad e(t)=\exp(2\pi\sqrt{-1}\,t).
$$
Here we used the prime number theorem for the constant term.

To verify the inverse assertion choose a reduced approximant $a/b$ to $h x$ with $b\le q/(\log q)^{30}$ and
$$
|\beta|=|hx-a/b|\le \frac{2(\log q)^{30}}{bq},\qquad |\beta|\le b^{-2}
$$
by Dirichlet approximation with the integer part of the denominator bound. For $b\ge(\log q)^{30}$, Vaughan's estimate for the sum of $\Lambda(m)e(hxm)$ up to $X\asymp q$ is
$$
\ll \left(qb^{-1/2}+q^{4/5}+(qb)^{1/2}\right)(\log q)^4=o(q).
$$
Here $\Lambda$ is the von Mangoldt function and proper prime powers contribute $o(q)$. For $b<(\log q)^{30}$ split the prime sum into reduced residue classes and use Siegel–Walfisz and partial summation. The main term is
$$
\frac{\mu(b)}{\varphi(b)}\int_{q/3}^{5q/12}e(\beta t)\,dt,
$$
since the reduced residue sum is $\mu(b)$. The error is $o(q)$ even after the factors $b$ and $1+q|\beta|$ from summation and variation, by taking the logarithmic saving large enough. The integral is $O(q/(1+q|\beta|))$. Thus $b$ and $q|\beta|$ stay bounded. Passing to a subsequence and dividing by the fixed $h$ proves the assertion. These are the usual major and minor arc estimates from the proof of Vinogradov's three primes theorem, for example in R. C. Vaughan, *The Hardy–Littlewood Method*.

Write $x=a_0/b_0+T_q/q$ modulo one in lowest rational terms with $T_q\to T$. If $b_0=1$, the assumption $i\not\equiv0,\pm1\pmod q$ gives $|T|\ge3/2$. If $b_0=2$ or $3$, (1) with $p=b_0$ gives $|T|\ge1/2$. If $b_0\ge4$ no lower bound is needed. In every case
$$
(|T|+1/2)/(2-\varepsilon)>1/b_0.
$$
Thus there is $0<t<1/(2-\varepsilon)$ with
$$
\big||T|t-1/b_0\big|<t/2.
$$
Indeed take $t$ slightly larger than $1/(b_0(|T|+1/2))$.

Choose primes $p$ with $p/q\to t$ and $p a_0\equiv-\operatorname{sgn}(T)\pmod{b_0}$, taking the sign as positive at zero. These exist by the prime number theorem in a fixed reduced residue class, and $p\le y$ eventually. Then $\limsup\|px\|\le \big| |T|t-1/b_0\big|<t/2$ by distance to the indicated integer translate, contradicting (1). This proves the lemma. $\square$

## 3. Deducing the sign and the location

If $i\equiv1\pmod q$, translate $J$ by an integer so its endpoints are $(1-A)/q$ and $(2-A)/q$. The left endpoint is below $1/y$, so absence of $1/y$ gives $1-A\le q/y-1$. Similarly for $i\equiv-1\pmod q$ the absence of $-1/y$ gives $A\le q/y-1$.

By the prime number theorem $\Delta\to0$, so $q_0$ is in range and $\Delta<\varepsilon$ for large $k$. Applying the last bounds at $q_0$ gives the asserted location. The opposite sign at any other prime in the range would force $1\le \Delta+1-\varepsilon$, impossible. This proves the theorem.

## 4. A limitation of finite prime tests

For any fixed $k$ and any bound $B\ge P$ there are arbitrarily large examples in which counting only primes up to $B$ never detects more than $k$ prime divisors anywhere in the interval. Take a prime $r$ congruent to one modulo the least common multiple of $q-1$ for $y<q\le B$, possible by Dirichlet's theorem. Put $i=2^{r-1}$ and take the interval ending at $M=Pi$ inclusive. Then $M-P$ is divisible by every prime up to $B$, by Fermat's theorem and the definition of $P$. Hence $M-P+j$ for $1\le j<P$ has exactly the same prime divisors up to $B$ as $j$, of which there are at most $k-1$. Also $M$ has exactly $k$ distinct prime divisors. This does not control the larger primes of the other members. The original question remains open here.
