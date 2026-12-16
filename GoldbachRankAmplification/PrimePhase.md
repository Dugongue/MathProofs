# A single complex sum sufficient for the Goldbach rank bound

For an even integer $N\ge4$ let $R$ count primes $p\le N-2$ with $N-p$ prime, and let $S$ count those with $N-p$ a product of exactly two primes, allowing a square. Both counts distinguish the first summand. Write $\Omega(m)$ for the number of prime factors with multiplicity.

We give an elementary one-sided test using a shifted completely multiplicative function. Its argument makes semiprimes contribute with the opposite sign from primes. Products of many factors can imitate a prime, but their combined weight is smaller than the forced positive contribution in the absence of a representation.

## The test

Set $b=\lfloor\log_2 N\rfloor+1$, $L=\lceil\log_2 b\rceil$ and $D=16L$. Define

$$
z=\frac{D+i}{D^2},\qquad
C_N=\operatorname{Im}\left(\frac{2D-i}{z}
\sum_{\substack{p\le N-2\\p\ \mathrm{prime}}} z^{\Omega(N-p)}\right),
\qquad E_N=3DN(2/D)^{3D+1}.
$$

The function $m\mapsto z^{\Omega(m)}$ is completely multiplicative and every prime has the same value $z$. A single evaluation suffices. The numbers $C_N$ and $E_N$ are rational.

**Theorem.** For every such $N$,

$$
(1+D^{-D})R\ge \frac{N}{16\cdot 2^L D^D}-C_N,\qquad
R\ge\frac{S}{D}-C_N-E_N.
$$

In particular $C_N\le0$ suffices for a representation at every scale. For $N>\exp(\exp(32.7))$ it even gives

$$
R>\frac{N}{400000\,L(\log N)^2}.
$$

The uniform sign estimate itself remains unproved.

### Elementary proof

The contribution of a prime $p$ is $w_j=\operatorname{Im}((2D-i)z^j)$ where $j=\Omega(N-p)-1$. Thus $w_0=-1$ and $w_1=1/D$. For $1\le j\le3D$ the angle

$$
j\arctan(1/D)-\arctan(1/(2D))
$$

lies strictly between zero and $3<\pi$, so $w_j>0$. Up to $j=D$ this angle is less than one, hence its sine is increasing. Since $|z|\ge1/D$, we get $w_j\ge w_1 D^{1-j}\ge D^{-D}$ throughout $1\le j\le D$. For $j>3D$ use $|2D-i|<3D$ and $|z|\le2/D$. The total possible negative contribution of this tail is at most $E_N$. This proves the second inequality.

To prove the first, we show that at least $N/(8\cdot2^L)$ primes $p\le N-2$ have $\Omega(N-p)\le D$. First, $\pi(N-2)\ge N/(4\cdot2^L)$. Indeed, writing $N=2n$, one has

$$
2^n\le\binom{2n}{n}\le N^{\pi(N)}.
$$

The lower bound follows by multiplying $(n+j)/j\ge2$ for $1\le j\le n$. For the upper bound each prime power at most $N$ contributes at most one to its prime's exponent by the factorial valuation formula. Thus $\pi(N-2)\ge N/(2\log_2 N)-1$ as $N$ is composite. For $N\ge16$ use $N\ge4\log_2 N$, and for the six smaller even targets the claim follows directly.

Next, with $a=4/3$ we have

$$
\sum_{m\le N}a^{\Omega(m)}\le 4N(1+\log N).
$$

Indeed $a^{\Omega(m)}=\sum_{d\mid m}h(d)$ with $h$ multiplicative and $h(q^k)=(a-1)a^{k-1}$ for prime $q$, $k\ge1$. Bound the sum by $N\sum_{d\le N}h(d)/d$. Separate primes occurring exactly once in $d$ from those occurring at least twice. Dropping the coprimality condition bounds the first factor by the harmonic sum and the second by

$$
\prod_q\left(1+\frac{a(a-1)}{q^2(1-a/q)}\right)
\le\exp\left(\frac43\sum_{n\ge2}n^{-2}\right)<4.
$$

Since $(4/3)^{16}>2^6$ and $L\ge2$, the number of integers $m\le N$ with $\Omega(m)>D$ is at most

$$
4N(1+\log N)2^{-6L}\le8N2^{-5L}\le N/(8\cdot2^L).
$$

Subtract these from the available primes, using injectivity of $p\mapsto N-p$. Apart from the $R$ prime outcomes, the remaining contributions in this range are each at least $D^{-D}$. Thus

$$
C_N\ge-R+D^{-D}(N/(8\cdot2^L)-R)-E_N.
$$

Finally $E_N D^D/N=6(8/D^2)^D\le6\cdot2^{-7D}<1/(16\cdot2^L)$ since $D\ge32$. This proves the first claim.

### Quantitative improvement using Chen's theorem

For the large range use [Bordignon, Johnston and Starichkova, Theorem 3 and equation (2)](https://arxiv.org/pdf/2207.09452v6#page=2). Their prime plus at-most-two-primes count is bounded above by $R+S$. Their factor $U_N$ is at least $1/3$, since the finite correction factors are at least one, $2e^{-\gamma}>2/3$, and

$$
\prod_{p>2}\left(1-\frac{1}{(p-1)^2}\right)
\ge\prod_{k=2}^\infty(1-k^{-2})=\frac12.
$$

Consequently $R+S>N/(15000(\log N)^2)$. Also $E_N L(\log N)^2/N\le6\cdot2^{-7D}L4^L<2^{-20}$ using $\log N\le b\le2^L$. Insert $S=(R+S)-R$ in the second inequality. If $C_N\le0$, then

$$
\left(1+\frac{1}{16L}\right)R>
\left(\frac{1}{240000}-2^{-20}\right)
\frac{N}{L(\log N)^2},
$$

which implies the claimed bound.

## Consequences for the tensor

Use the [counterexample construction](README.md) on the search for the least Goldbach failure and let $r$ denote its flattening bound. Every length-$r$ integral decomposition would reveal an $N$ with $C_N\ge N/(16\cdot2^L D^D)$. Above the explicit threshold it would force the stronger positive bias

$$
C_N>\frac{N}{400000\,L(\log N)^2}.
$$

Thus a proof of $C_N\le0$ uniformly would give rank $r+1$. No such uniform bound is claimed.

The [exact arithmetic check](Checks.md) verifies both inequalities and the stronger test $C_N<-E_N$ at all 4,999 even targets from 4 through 10,000. It builds $\Omega$ by sieving prime powers and evaluates the weights using Gaussian integers with a common denominator. It uses the individual primality counts as a cross-check. These finite tests do not control the sums at larger targets.
