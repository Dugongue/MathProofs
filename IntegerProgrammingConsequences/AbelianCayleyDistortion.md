# The largest Hilbert distortion of an Abelian Cayley graph with a prescribed number of generators

Let $G$ be a finite Abelian group of order $N\ge2$. Count a pair $\{g,-g\}$ once, also when $g$ has order two, and exclude zero. Write $s(G)$ for the number of available pairs and $r(G)$ for the minimum number of generators. For $r(G)\le d\le s(G)$ let $C(G,d)$ be the largest Hilbert distortion of the unweighted word metric of any generating set with exactly $d$ distinct pairs.

**Theorem.** For $2r(G)\le d\le s(G)$,

$$
C(G,d)\asymp\min\{d,\log(2N/d)\}.
$$

The constants are absolute. The upper bound holds for all $d\ge r(G)$. In particular the two-sided estimate holds for **every** allowable $d$ on the cyclic group of order $N$, since $d=1$ has distortion bounded above and below by constants. The rank condition matters for general groups. For example a minimal generating set of the binary vector space gives a Hamming cube, whose usual vertex embedding has distortion at most the square root of its dimension.

The proof combines a flat-torus upper bound with spectral lower bounds of the kind used by [Khot and Naor](https://arxiv.org/abs/math/0510547). We use natural logarithms unless otherwise indicated.

## Upper bounds

Map $\mathbb Z^d$ onto $G$ using the generators and denote the kernel by $L$. On $\mathbb Z^d/L$ the word metric is the $\ell_1$ quotient distance, within factors $1$ and $\sqrt d$ of the Euclidean quotient distance. The latter is the metric on a subset of the Euclidean flat torus $\mathbb R^d/L$. The [sharp flat torus bound](SharpFlatTori.md), derived from the torus integral in [Letwin, Reis and Rothvoss, Appendix A](https://hexagonmath.org/2612.01564v1), gives distortion $O(\sqrt d)$ for this Euclidean metric. This gives $O(d)$ for the word metric.

For the second bound pick a maximal set $A$ at pairwise distances greater than two. Its unit balls are disjoint and each contains at least $d+1$ vertices, so $|A|\le N/(d+1)$. Choose for each vertex $x$ a point $a(x)\in A$ within distance two. By [Bourgain's finite metric embedding theorem](https://doi.org/10.1007/BF02807252) there is a noncontracting map $f$ of $A$ to Hilbert space with Lipschitz constant $O(\log(2|A|))$. Take

$$
x\longmapsto f(a(x))\oplus e_x
$$

where the $e_x$ are orthonormal. A pair at distance at least eight retains at least half its distance in the first component. The second handles all shorter distances at constant loss. Rounding to $A$ increases any nonzero distance by a factor at most five. This gives the second bound.

## Lower bounds from walks

We use symmetric walks supported on the generators and possibly zero, allowing unequal weights. If every nontrivial eigenvalue is at most $1-\gamma$ and at least half the group has word distance at least $R$ from zero, the distortion is at least $c\sqrt\gamma\,R$. Indeed, for a noncontracting embedding, the mean squared difference at independent uniform vertices is at least $R^2/2$. The mean squared difference across a stationary step is at least $\gamma$ times this quantity by Fourier expansion. The latter step changes the image by at most the Lipschitz constant.

### At most $100\log N$ pairs

Set $Q=N^{1/d}$ and choose $g_1,\ldots,g_d$ independently and uniformly in $G$. We can assume $d$ exceeds a sufficiently large absolute constant since smaller cases follow from distortion at least one. The probability of a zero or a repeated pair is at most $O(d^2/N)$.

For a character $\chi$ write $\chi(g_i)=e^{2\pi i x_i}$ with $x_i\in[-1/2,1/2)$. With probability tending to one as $d$ grows, every nontrivial character satisfies

$$
\sum_i x_i^2\ge b^2 d/Q^2,\qquad b=10^{-4}.
$$

For completeness, for a character of order $k$ the coordinates are independent and uniform on a grid of spacing $1/k$ modulo one. When $k>100Q$, surrounding grid points by disjoint cubes of side $1/k$ bounds the probability of a violation by $(5(b/Q+1/(2k)))^d\le(1/(10Q))^d$, since the ball of radius $\sqrt d$ has volume at most $5^d$. There are at most $N$ characters in all.

For $2\le k\le100Q$ at least $0.99d$ coordinates must be within $10b/Q$ of an integer to violate the bound. The chance per coordinate is at most $1/k+20b/Q\le1.2/k$. At most $k^{r(G)}$ characters have order $k$, as their values on a generating tuple determine them. The binomial sum bound gives total failure probability at most

$$
2^{H_2(0.01)d}\sum_{k\ge2} k^{d/2}(1.2/k)^{0.99d},
$$

where $H_2$ is binary entropy. This decreases exponentially, since $2^{H_2(0.01)}\sqrt2\,(0.6)^{0.99}<1$ and the sum of $(2/k)^{0.49d}$ stays bounded for $d\ge4$.

Fix a choice with no violation or repetition. The spectral gap of the uniform signed generator walk is at least $8b^2/Q^2$ by the cosine inequality. This also implies generation. To bound distances below, words of length at most $l$ give at most $\binom{2d+l}{l}$ elements by counting multiplicities of signed steps. If $1\le Q<64$ choose $l=\lfloor a d\rfloor$ for a sufficiently small absolute $a>0$. Then the logarithm of the binomial is at most $ad\log(e(2+a)/a)<d/200$, while $\log N\ge d/100$. If $Q\ge64$, the number of words up to commutation and cancellation of length at most $l=\lfloor b dQ\rfloor$ is at most the number of integer vectors in the radius-$l$ cross-polytope, at most $(2e(bQ+1/2))^d$ by unit cubes and $d!\ge(d/e)^d$. Thus at least half the group has distance at least $c d Q$ in either case for large $d$. The walk bound gives distortion $\Omega(d)$.

### More than $100\log N$ pairs

Let $H=\log(2N/d)$ and $k=\lceil32H\rceil$, so $k\le d/2$ in this range. We first construct a set containing at least $d$ available pairs after adjoining negatives, with small growth under addition.

If $N\le2d+1$, the desired lower bound is constant and follows immediately. Otherwise, write $G$ as a product of cyclic groups of order at least two. Take a maximal initial product $B$ whose order $h$ is strictly less than $2d+1$, allowing the trivial subgroup. In the next cyclic factor use the interval of length $m=\lceil(2d+1)/h\rceil$ starting at zero. Take $A$ to be its product with $B$, fixing all other coordinates at zero. Thus $2d+1\le |A|\le 4d+2$. The set $A\cup(-A)$ supplies at least $d$ pairs. Sums of at most $l$ terms from it take at most

$$
h(2lm+1)\le C d(l+1)
$$

values.

Choose $d-k$ pairs from this set and let $\nu$ be uniform on the nonzero elements in those pairs. It is symmetric. By Parseval $\sum_\chi|\widehat\nu(\chi)|^2\le N/(d-k)$. Hence at most $8N/d$ nontrivial characters have $\widehat\nu(\chi)>1/2$. Draw $k$ independent uniform group elements and let $\eta$ be their symmetrized empirical law. For any fixed nontrivial character the chance that $\widehat\eta(\chi)>1/2$ is at most $e^{-k/8}$ by Hoeffding's inequality. As $(8N/d)e^{-k/8}<1$, we can make all exceptional characters pass this second test.

The walk with law $(\nu+\eta)/2$ has spectral gap at least $1/4$. Its support outside zero uses at most $d$ pairs. Fill any vacancies caused by repetitions or zero using unused pairs from $A\cup(-A)$. This yields exactly $d$ pairs and all the original steps are still allowed.

The number of group elements at distance at most $l$ is bounded by

$$
C d(l+1)\binom{2k+l}{l}.
$$

Indeed the first factor counts the contribution from the structured set and the second counts signed multiplicities of the additional jumps. For $l=\lfloor a H\rfloor$ and small absolute $a>0$, the log binomial is at most $aH\log(e(68+a)/a)<H/2$. The display is below $N/2$ for sufficiently large $H$, since $N=d e^H/2$. Bounded $H$ needs only the trivial lower bound. The walk estimate gives $\Omega(H)$, completing the proof.
