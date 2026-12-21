# A grid of reciprocal subset sums for Erdős problem 311

Let $\delta(N)$ be the least **nonzero** distance from 1 to a sum of distinct reciprocals with denominators in $\{1,\ldots,N\}$. Write

$$
F(N)=\frac{N}{\log N\,(\log\log N)^2\log\log\log N}
$$

for sufficiently large $N$, with natural logarithms.

**Theorem.** There is an absolute $c>0$ such that for every sufficiently large integer $N$ there is an integer $T\ge\exp(cF(N))$ for which every $s/T\in[1/2,1]$ with $s$ integral is a reciprocal subset sum as above. In particular, taking $s=T-1$ gives

$$
\delta(N)\le \exp(-cF(N)).
$$

The [record for problem 311](https://erdosproblems.ai/wiki/problems/unit_fractions/E0311) lists [Quanyu Tang's Theorem 4.1](https://erdosproblems.ai/wiki/library/unit_fractions/tang_2026_note_problem_311/theorem_4_1) with exponent of order $N/(\log N\log\log N)^3$. The exponent here is larger by a factor of order $(\log N)^2\log\log N/\log\log\log N$. The existence of a limiting exponential rate strictly between zero and one remains open.

We first produce many residues with a small set of denominators. Dilating that set by small primes gives complete coverage. This permits independent control of the large prime factors of a target denominator. The remaining rational is handled by a theorem of Liu and Sawhney.

## 1. A large image for many primes

Let $P$ be large, $L=\lceil 3\log P\rceil$, and choose $L$ primes $q$ in $[Y,2Y]$ with $Y=10\log P\log\log P$. The prime number theorem ensures there are enough. Write $Q$ for their set. For each prime $p\in[P,2P]$ let $A_p$ be the set in $\mathbb F_p$ of all subset sums of $1/q$ for $q\in Q$.

For an absolute constant $C$ sufficiently large, put $D=C\log P\log\log P$. We claim that at least half of these $p$ satisfy $|A_p|\ge p/D$.

Choose two independent uniform subsets of $Q$. They agree with probability $2^{-L}$. Otherwise the difference of the rational sums multiplied by $\prod_{q\in Q}q$ is a nonzero integer, as reduction modulo a prime in the symmetric difference shows. Its absolute value is at most $L(2Y)^L$, so it has $O(\log\log P)$ distinct prime divisors in $[P,2P]$. Averaging over the primes in this interval, the mean collision probability is at most

$$
2^{-L}+O((\log P)\log\log P/P)\le D/(4P).
$$

For at least half the primes, the collision probability is at most $D/(2P)\le D/p$. Cauchy–Schwarz bounds it below by $1/|A_p|$, proving the claim. Call these primes good.

## 2. Complete coverage by dilates

Take the first $J+2$ primes starting at 11, where $J=\lceil1000\log D\rceil$. Denote this set by $R$, reserving the last two primes and writing $R_0$ for the other $J$. We prove that for every good prime $p$,

$$
\left\{\sum_{r\in R} a_r/r\ \middle|\ a_r\in A_p\right\}=\mathbb F_p.
$$

All divisions here take place in the field. Let $\mu$ be uniform on $A_p$ and write $\widehat\mu(\xi)=\mathbb E\exp(2\pi i\xi X/p)$ for $X$ of law $\mu$, using integer representatives. For fixed $\xi\ne0$, let $z$ be the representative in $[0,p)$ of $\xi(X-X')$ with $X'$ an independent copy. Each value of $z$ has probability at most $1/|A_p|\le D/p$, by conditioning on $X'$.

For each $r\in R_0$ let $0\le k_r<r$ solve $z+k_r p\equiv0\pmod r$. Then

$$
1-|\widehat\mu(\xi/r)|^2
=\mathbb E\left[1-\cos\left(2\pi\frac{z/p+k_r}{r}\right)\right].
$$

Indeed $(z+k_r p)/r$ represents $z/r$ modulo $p$. Whenever $k_r/r\in[1/4,3/4]$, the argument divided by $2\pi$ is in $[1/4,0.85]$, so the integrand is at least $1/3$.

For an auxiliary uniform integer modulo $B=\prod_{r\in R_0}r$, these events are independent by the Chinese remainder theorem, each of probability at least $1/3$. The multiplicative Chernoff bound gives probability at most $\exp(-J/24)$ of fewer than $J/6$ successes. Since $\log B=O(J\log J)=o(\log P)$, each exceptional residue class has at most $2p/B$ representatives in $[0,p)$. For the actual random variable $z$ the exceptional probability is thus at most $2D\exp(-J/24)<1/2$.

Taking expectations gives

$$
\sum_{r\in R_0}(1-|\widehat\mu(\xi/r)|^2)\ge J/36,\qquad
\prod_{r\in R_0}|\widehat\mu(\xi/r)|\le e^{-J/72}.
$$

For the two reserved primes, the sum over frequencies of the product of the two absolute values is at most $p/|A_p|\le D$ by Cauchy–Schwarz and Parseval. Hence

$$
\sum_{\xi\ne0}\prod_{r\in R}|\widehat\mu(\xi/r)|\le D e^{-J/72}<1.
$$

The zero frequency equals one. Fourier inversion now gives strictly positive probability at every residue for the sum of independent samples from $\mu$ divided by the respective primes $r$. This proves coverage.

## 3. From residues to exact rational sums

Let $G$ be the good primes, $T=\prod_{p\in G}p$ and $U=\prod_{q\in Q}q\prod_{r\in R}r$. The three prime ranges are disjoint for large $P$, since $\max R=O(\log\log P\,\log\log\log P)$. In particular all products $pqr$ are distinct across triples, and $\log T\gg P$.

Fix $s/T\in[1/2,1]$. For each $p\in G$ choose a subset $E_p\subset Q\times R$ such that

$$
\sum_{(q,r)\in E_p}\frac1{qr}\equiv s(T/p)^{-1}\pmod p.
$$

This follows from Section 2 by expanding each $a_r$ as a subset sum. Put $H=\sum_{p\in G}\sum_{(q,r)\in E_p}1/(pqr)$. Then $TU(s/T-H)$ is integral and divisible by every $p\in G$. Indeed the terms from other primes vanish modulo $p$, and the chosen congruence cancels $sU$. Thus $s/T-H=m/U$ for some integer $m$. Moreover

$$
0\le H\le\frac{|G|}{P}\frac{L}{Y}|R|=O(1/\log P).
$$

Consequently $U/3\le m\le U$ for large $P$.

Apply [Yang P. Liu and Mehtaab Sawhney, *On further questions regarding unit fractions*, Lemma 4.1](https://arxiv.org/pdf/2404.07113#page=13) with $M=\lfloor P/2\rfloor$. Their lemma represents $m/U$ by distinct reciprocals in $[M/16,M]$ whenever every prime power dividing $U$ is at most $c_0 M/((\log M)^3(\log\log M)^4)$ for their absolute constant $c_0>0$. Here $U$ is squarefree with prime factors at most $2Y$, so the hypothesis holds. These denominators are disjoint from those in $H$, which are at least $P$.

Finally all denominators are at most $O(P\log P\,(\log\log P)^2\log\log\log P)$. Taking $P=\lfloor c_1 F(N)\rfloor$ for a sufficiently small absolute $c_1>0$ puts every denominator in $[1,N]$ and gives the claimed bound on $T$. The same $T$ works for the whole grid.

This is an informal proof. No claim of priority is made.
