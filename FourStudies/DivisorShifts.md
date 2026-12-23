# Uniform bounds for the divisor function on prescribed shifts

Let $\tau$ count positive divisors and let $\Omega$ count prime factors with multiplicity. All logarithms are natural.

**Theorem.** Let $0<\alpha\le 1$, and suppose a set $S$ of positive integers satisfies

$$
|S\cap[1,t]|\le C t^\alpha\qquad(t\ge1).
$$

For every $\gamma>e\alpha\log 2$ there exists a constant $H=H(C,\alpha,\gamma)$ such that, for every sufficiently large $x$, at least $x^{1-o(1)}$ positive integers $n\in[x,2x]$ satisfy

$$
\tau(n+k)\le H k^\gamma \qquad(k\in S).
$$

In particular all positive shifts admit every exponent above $e\log 2$. For the shifts $k=j^2$ one can take any exponent above $(e\log 2)/2$, which is strictly less than one. More generally this proves the linear bound on every shift set of counting exponent less than $1/(e\log 2)$.

[Erdős problem 826](https://www.erdosproblems.com/826) asks for exponent one on **all** positive shifts. That case remains open here. Lau [1] proved a polynomial bound for all shifts by refining the sieve method of Tao and Teräväinen. We use a sieve in prime intervals with a different number of forbidden residues in each interval. The count of shifts enters both the sieve cost and the final moment estimate.

## 1. Parameters and small primes

Put $\lambda=1/\log 2$, so $2^\lambda=e$. Choose $\rho>\alpha$ close enough to $\alpha$, and $b<\gamma$, such that

$$
\lambda b-(e-1)\rho>\alpha.
$$

Take $\alpha<\beta<\rho$ and $\alpha/\rho<A<1$. Define

$$
K=(\log x)^{1/\rho},\qquad Z=(\log x)^A,\qquad
Q=\prod_{p\le Z}p^{\lceil\log(2K)/\log p\rceil}.
$$

Here and below $p$ denotes a prime. Since $\log Q\le Z\log(2KZ)=o(\log x)$, we may restrict to $n\equiv0\bmod Q$ at cost $x^{o(1)}$. For each $k$ write

$$
g_k=\gcd(k,Q),\qquad R_k=(n+k)/g_k.
$$

Then $\tau(n+k)\le\tau(k)\tau(R_k)$. For $k\le K$, no prime at most $Z$ divides $R_k$, because every prime power in the definition of $Q$ exceeds $k$.

## 2. The sieve and its conditional divisibility estimate

Let $U>1$ be a sufficiently large fixed constant chosen below. For $j=0,1,\ldots$ group the primes $p>Z$ in intervals

$$
\mathcal P_j=\{p>Z:x^{1/(U2^{j+1})}<p\le x^{1/(U2^j)}\}.
$$

Empty intervals are ignored. For $p\in\mathcal P_j$ forbid the residues $-k\bmod p$ for $k\in S$, $k\le K$, $k^\beta\le 2^j$. Write $h(p)$ for the number of distinct forbidden residues and $v_p=h(p)/p$. Outside these intervals set $v_p=0$. We have

$$
h(p)\le C\min(K^\alpha,2^{j\alpha/\beta}),\qquad
\max_p v_p\le CK^\alpha/Z=o(1).
$$

Write $V=\prod_p(1-v_p)$. The prime reciprocal sum in each interval is bounded by an absolute constant by Mertens' theorem, so with $\theta=\alpha/\beta<1$,

$$
\mu_j=\sum_{p\in\mathcal P_j}v_p\le C_0 2^{j\theta}.
$$

Only $2^j\le \log x$ can occur, so $\sum_j\mu_j=O((\log x)^\theta)$ and $V=x^{-o(1)}$.

Let $\mathcal N$ be the set of surviving multiples of $Q$ in $[x,2x]$, equipped with uniform probability. We claim

$$
|\mathcal N|\asymp x V/Q,\qquad
\mathbb P(d\mid R_k)\ll \frac{1}{d}\prod_{p\mid d}(1-v_p)^{-1}
\quad(1\le d\le x^{1/10}).
\tag{1}
$$

All constants may depend on the fixed parameters but are uniform in $k,d,x$.

To verify the claim, in interval $j$ truncate inclusion-exclusion at an even integer $r_j$ equal to the least even integer at least $D(j+1)^2 2^{j\theta}$, for a large fixed $D$. Write $B_j$ for this upper polynomial in the indicators of forbidden events and $E_j$ for its last unsigned elementary symmetric term, of degree $r_j$. If $I_j$ is the avoidance indicator, Bonferroni gives $0\le I_j\le B_j$ and $B_j-I_j\le E_j$. Thus

$$
\prod_j B_j-\sum_i E_i\prod_{j\ne i}B_j
\le\prod_j I_j\le\prod_j B_j .
$$

Under independent uniform residues modulo each prime, the expectation of $E_j$ is at most $\mu_j^{r_j}/r_j!$. The avoidance probability $V_j$ in this interval is at least $\exp(-2\mu_j)$ for large $x$. We can take $D$ so large that

$$
\frac{\mathbb E E_j}{V_j}
\le e^{2\mu_j}(e\mu_j/r_j)^{r_j}\le 2^{-j-5}
$$

for every $j$. These estimates still hold after deleting any primes from the sieve, using the smaller local sums and the corresponding products. Independence across intervals now bounds the expectation of the upper polynomial by $V\prod_{j\ge0}(1+2^{-j-5})$ and that of the lower polynomial from below by $V(1-\sum_{j\ge0}2^{-j-5})$. For the lower estimate factor out $\prod_j\mathbb E B_j$ and use $\mathbb E B_i\ge V_i$.

Choose $U$ after $D$ so that $\sum_j r_j/(U2^j)<1/20$, possible since $\theta<1$. Every expanded monomial uses primes whose product $m$ is at most $x^{1/20}$. For each such squarefree $m$, there are at most $\prod_{p\mid m} h(p)\le m$ residue choices, with coefficient of absolute value at most one in each product. In summing over a given progression coprime in modulus to the sieving primes, the Chinese remainder theorem gives the independent expectation times the interval length divided by the progression modulus, with error at most one per residue choice. Thus even including all the lower-bound products the total error is $O(x^{1/10}(1+\log\log x))$. This proves the first assertion on using the progression $0\bmod Q$.

For the second assertion impose also $n\equiv-k\bmod g_kd$. If $p\mid d$ and the exponent of $p$ in $k$ is smaller than its exponent in $Q$, these conditions are incompatible. Otherwise $\gcd(Q,g_kd)=g_k$, and the resulting progression has modulus $Qd$. Delete the sieving primes dividing $d$ and use the upper polynomial on the remaining primes. The error just proved is negligible compared to $xV/(Qd)$, giving (1).

## 3. Residual prime ranges

Let $\mathcal R_k$ be the set of primes allowed in $R_k$. For $k\le K$ with $k\in S$ we may take all primes larger than $x^{1/(2U k^\beta)}$. Indeed all the intervals with $j\ge\lceil\log_2(k^\beta)\rceil$ forbid this shift, and the primes at most $Z$ have already been removed from $R_k$. For $k>K$ we take all primes. Uniformly for $k\in S$, $1\le k\le x$,

$$
\sum_{\substack{p\in\mathcal R_k\\p\le 3x}}\frac1p
\le \rho\log k+O(1).
\tag{2}
$$

For the first range Mertens' theorem gives at most $\beta\log k+O_U(1)$, also valid if the cutoff falls below two. For the second range use $\log\log x\le\rho\log k$.

Put $b'=(b+\gamma)/2$ and fix $\eta>0$ small enough that $41\eta\log2<b'-b$. For $k\ge 2$ put

$$
t=\lceil\eta\log k\rceil,\qquad T=\lceil B\log k\rceil,\qquad
y=x^{1/(20t)},\qquad z=x^{1/(20T)}
$$

with $B>\eta$ a sufficiently large constant. Decompose $R_k=R_sR_mR_l$ according as prime factors lie in $[2,z]$, $(z,y]$, or $(y,\infty)$, retaining multiplicities. Since $R_k\le3x$, for large $x$ we have $\Omega(R_l)\le40t$. The reciprocal prime sum in the middle interval is $O_{\eta,B}(1)$ by Mertens' theorem and the bounded ratio $\log y/\log z=T/t$, also when $z<2$.

We give moment details because divisor estimates must include repeated prime factors. For either $F(m)=\tau(m)^\lambda$ or $F(m)=(3/2)^{\Omega(m)}$, define multiplicative weights $w(1)=1$ and $w(p^j)=F(p^j)-F(p^{j-1})$ for $j\ge1$. They are nonnegative and $\sum_{d\mid m}w(d)=F(m)$. Uniformly for primes $p$,

$$
\log\left(\sum_{j\ge0}\frac{w(p^j)}{p^j}\right)
\le\frac{F(p)-1}{p}+O(p^{-2}),
$$

since the higher terms grow at most polynomially in $j$ in the first case and geometrically with base $3/2<2$ in the second.

For either the small or middle part $R_*$, take respectively $h=T$ or $h=t$. Every divisor of this part with $\Omega(d)\le h$ satisfies $d\le x^{1/20}$. Moreover the product loss in (1) for these divisors is at most $\exp(2h\max v_p)$. Given any fixed $\xi>0$, for all sufficiently large $x$ this is $\ll k^\xi$ uniformly in $2\le k\le x$. Applying (1) and enlarging the resulting positive divisor sum to an Euler product gives

$$
\mathbb E\sum_{\substack{d\mid R_*\\\Omega(d)\le h}} w(d)
\ll k^\xi\exp\left((F(p)-1)\sum_{p\in\mathcal R_k\ \text{in the part}}\frac1p\right).
\tag{3}
$$

Here $F(p)$ is constant on primes.

If $\Omega(R_*)\ge h$, a divisor with exactly $h$ prime factors exists, and all its divisors occur in the truncated sum. With $F(m)=(3/2)^{\Omega(m)}$, (2) and (3) therefore give

$$
\mathbb P(\Omega(R_s)\ge T)\ll k^{\xi+\rho/2-B\log(3/2)}.
$$

Choose $B$ large enough for this exponent to be less than $-\alpha-1$ for $\xi<1$. On the complementary event the full small-part moment occurs in (3).

For the middle part a stronger tail is needed. We first restrict the shift range so that every middle prime exceeds any prescribed constant. For $k\le x^{1/\sqrt{\log\log x}}$, one has $z\to\infty$ uniformly, as $x$ grows. In this range take $F(m)=L^{\Omega(m)}$ on the middle primes only, where $L>1$ is a fixed constant satisfying $\eta\log L>\alpha+2$, and take $x$ large enough that $z>2L$. The same proof of (3) applies since $p>2L$ on this part and the Euler product has bounded logarithm. Consequently

$$
\mathbb P(\Omega(R_m)\ge t)\ll k^{\xi-\eta\log L}.
$$

There is no need for any moment bound beyond $x^{1/\sqrt{\log\log x}}$. The classical maximal-order bound $\tau(m)\le\exp(O(\log m/\log\log m))$ for large $m$ gives $\tau(n+k)\le k^\gamma$ there for $k\le x$, uniformly for $n\in[x,2x]$. For $k>x$, use $n+k\le3k$ and the same bound.

## 4. Summing the exceptional probabilities

On the event $\Omega(R_s)<T$, (3) for $F(m)=\tau(m)^\lambda$ and (2) give

$$
\mathbb P\big(\tau(R_s)>k^b,\ \Omega(R_s)<T\big)
\ll k^{\xi+(e-1)\rho-\lambda b}.
$$

Choose $\xi\in(0,1)$ small enough that the exponent is strictly less than $-\alpha$. Outside the three exceptional events we have

$$
\tau(n+k)\le \tau(k)k^b 2^{41t}\ll k^\gamma,
$$

using $\tau(k)\ll k^{\gamma-b'}$. The three probabilities are together $O(k^{-\alpha-\epsilon})$ for some fixed $\epsilon>0$. Their sum over $k\in S$, $k\ge k_0$, is less than $1/2$ for sufficiently large fixed $k_0$, by dyadic summation. No independence among shifts is needed.

Finally, for each $k\in S$ below $k_0$ we eventually have $k\le K$. Every prime factor of $R_k$ exceeds $x^{1/(2Uk^\beta)}$, so $\Omega(R_k)\le4Uk^\beta$. The finitely many bounds, including $k=1$ if present, can be absorbed in $H$. At least half the elements of $\mathcal N$ satisfy the asserted inequalities, which proves the theorem by (1).

## References

1. C. F. Lau, [On the Number of Prime Factors of Consecutive Integers](https://arxiv.org/abs/2604.15042), Theorem 1.1 and Corollary 1.2.
2. T. F. Bloom, [Erdős problem 826](https://www.erdosproblems.com/826), for the linear-bound question.
3. G. H. Hardy and E. M. Wright, *An Introduction to the Theory of Numbers*, chapters on the order of arithmetic functions and the distribution of primes, for the classical maximal order of the divisor function and Mertens' estimate.

