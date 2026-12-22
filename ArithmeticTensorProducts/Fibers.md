# Prime divisor records near the square-root scale

Tomov's [shifted prime construction, Theorem 2.2](https://hexagonmath.org/pdf/2612.06018v1) and the restriction problems of [Ganz](https://hexagonmath.org/pdf/2612.02495v1) suggest asking which tensor operations remain possible when short divisor counts have already been fixed. We allow additional small factors in the shifted primes. We then impose equality of the short records collectively. This permits a cutoff within a logarithmic factor of the square root and gives stability under arbitrary linear projections.

Fix an integer $k\ge3$. For a set $S$ of primes in $(X,2X]$ let $C_S(d)$ count $p\in S$ with $d\mid p+2$. A record consists of all these counts through $D$. For $k$ disjoint axes of probe primes, put

$$
T_S(u_1,\ldots,u_k)=C_S(u_1\cdots u_k).
$$

Grouping probes on each axis means summing the entries over the corresponding Cartesian products of groups. This is an integral tensor restriction, a linear map on each axis separately. Write $U_S$ for the grouped tensor.

## Theorem 1. Almost full entropy in a single record

There is a constant $B>0$ depending only on $k$ for which the following holds. Write

$$
Q=X^{1/2}/(\log X)^B,\qquad
1\le D\le Q/(\log X)^{2k+2}.
$$

For all sufficiently large $X$ there exist disjoint axes grouped into $n\asymp Q^{1/k}/(\log X)^2$ labels per axis and an integer $L\asymp X/(Q\log X)$ with the following property. Put $N=n^k$. Every array in $\{0,\ldots,L-1\}^N$ occurs as $U_S$. There are at least

$$
L^N\exp(-D\log(3X))
$$

distinct such arrays with one common record. In particular the logarithm of this count is $(1-o(1))N\log L$. Each grouped entry can also be read at a single preassigned probe tuple on the chosen family.

**Proof.** We use the classical Bombieri–Vinogradov theorem in its interval form. Given $A>0$, for sufficiently large $B$,

$$
\sum_{m\le 2^k Q}\max_{(a,m)=1}
\left|\pi(2X;m,a)-\pi(X;m,a)-
\frac{\int_X^{2X}dt/\log t}{\varphi(m)}\right|
\ll_A X/(\log X)^A .
$$

We also use the Brun–Titchmarsh bound $\pi(x;m,a)\le 2x/(\varphi(m)\log(x/m))$ for $x>m$ and coprime $a,m$. These standard analytic inputs are treated in H. Iwaniec and E. Kowalski, *Analytic Number Theory* (2004).

Let $Y=Q^{1/k}$ and $P$ be all primes in $(Y,2Y]$, numbering $\asymp Y/\log X$ by the prime number theorem. For an ordered tuple of distinct members with product $m$, keep the primes $p$ in the given interval satisfying $m\mid p+2$ and having no **other** member of $P$ dividing $p+2$. A repeated factor of $m$ in $p+2$ does no harm. Before this exclusion the main term is $\gg X/(Q\log X)$. Each modulus occurs at most $k!$ times, so the fraction of tuples losing half this main term to the absolute error is $O((\log X)^{k+1-A})$. Take $A>k+2$.

For each remaining tuple the exclusion costs at most

$$
\sum_{\ell\in P,\ \ell\nmid m}\pi(2X;m\ell,-2)
\ll \frac{X}{Q\log X}\sum_{\ell\in P}\frac1\ell
\ll \frac{X}{Q\log^2 X}.
$$

Indeed $m\ell\ll Q^{1+1/k}$, and the totient is comparable to the modulus. Thus all but an $o(1)$ fraction of tuples have a pool of at least $L$ primes for a suitable common $L$ of the stated order.

Fill $kn$ disjoint ordered groups of $h=\lceil 4\log X\rceil$ probes by a uniform injection into $P$, with $n=\lfloor |P|/(kh)\rfloor$. For a fixed grouped cell try tuples of corresponding positions in its $k$ groups. Conditional on the earlier trials for this cell alone, only $O(\log X)$ probes have been used. A uniform new tuple therefore has bad probability at most the original bad fraction divided by $1-o(1)$, hence below $1/2$. Since $n^k2^{-h}=o(1)$, fix groups and one successful tuple per cell. Distinct selected tuples have disjoint pools by the exclusion, and a selected prime is counted at no other raw tuple on the axes. Taking the prescribed number of primes from each pool in fixed order realizes the entire grid. There are at most $(3X)^D$ records, proving the assertion. ∎

## Theorem 2. Pairwise border rank after arbitrary linear losses

Fix $0<\alpha\le1$ and set $\epsilon=(\log X)^{-1/2}$. Within a common record from Theorem 1 there are at least $\exp(c_\alpha N\sqrt{\log X})$ distinct arrays for some $c_\alpha>0$ (depending also on $k$) such that the following holds for each difference $V$ of two distinct arrays.

Change up to $\lfloor\epsilon^2 N\rfloor$ arbitrary entries of $V$ to arbitrary complex values. Apply any surjections $\mathbb C^n\to\mathbb C^{m_i}$ on the respective axes with $m_i\ge\alpha n$. The resulting tensor has complex border rank at least

$$
(1-\epsilon)\frac{\prod_i m_i}{\sum_i m_i}.
$$

In particular the difference of the original ungrouped prime tables has at least the bound with all $m_i=n$. Border rank is the least number of simple summands whose sums have the tensor in their Zariski closure.

**Proof.** Fix dimensions $m_i$, write $M=\prod_i m_i$, and set $r=\lfloor(1-\epsilon)M/(\sum_i m_i)\rfloor$. Fix a set of $s\le\epsilon^2N$ corruption positions. The exceptional differences lie in the closure of a polynomial image with

$$
p=kn^2+(N-M)+r\sum_i m_i+s
$$

parameters and degree at most $2k$. Indeed, in adapted bases prescribe the first rectangular block by a sum of $r$ simple tensors and the remaining entries freely. Apply arbitrary square matrices on all axes, then add a tensor on the corruption positions in the original coordinates. Each surjection is coordinate projection after an invertible change of basis, and each border-rank degeneration is covered by closure with the other data fixed. Thus continuous choices of all the linear maps require no union bound.

For a fixed grid point as center, translation of this image closure meets the grid in at most

$$
\binom{p+2kNL}{p}
$$

points. Indeed polynomials of degree at most $N(L-1)$ realize all functions on any subset of the grid by coordinate interpolation. Every such polynomial vanishing after pullback vanishes on the translated closure. The dimension of the restrictions is therefore bounded by the dimension of the space of polynomial pullbacks of degree at most $2kNL$. This proves the count.

Since $k\ge3$, one has $kn^2=o(\epsilon N)$ and $p\le N-\alpha^k\epsilon N/2$ for large $X$. The logarithm of the binomial coefficient is at most $p\log L+O_k(N)$ by the elementary binomial bound. Summing over at most $n^k2^N$ dimension and support choices adds only $O_k(N)$ to the logarithm. The number removed by choosing any center and deleting all exceptional neighbors, including itself, is thus at most

$$
\exp\big(N\log L-\tfrac12\alpha^k\epsilon N\log L+O_k(N)\big).
$$

Starting with the common record of Theorem 1 and choosing centers greedily proves the claim since $D\log(3X)=o(N)$ and $\log L\asymp\log X$. Border rank cannot increase under the grouping maps, giving the final assertion. ∎

## Theorem 3. Universal integral restrictions inside the packing

Suppose $1\le d\le n$, $b=d^{k-1}<n$ and

$$
\frac{n-b}{\log X}\longrightarrow\infty,\qquad
D\log(3X)=o\left(\frac{n^{k-1}}b(n-b)\right).
$$

Write $J=\lfloor n/d\rfloor^{k-1}$. One can choose at least $\exp(cJ(n-b))$ arrays in the common record satisfying the entire conclusion on projections and corruptions of Theorem 2 for every distinct pair, with the following additional property for the uncorrupted differences. For each pair, **every integral tensor of format $d\times\cdots\times d\times t$, for every finite $t$**, is a restriction of the difference. This holds for both grouped and raw tables. It persists over any commutative ring with identity, allowing arbitrary target entries in that ring.

For example, if $D\le n^{k-1}/\log^2 X$ one can take $d=\lfloor(n(1-1/\sqrt{\log X}))^{1/(k-1)}\rfloor$. The product of the first $k-1$ target dimensions is then $(1-o(1))n$.

**Proof.** We first give the required uniform integral estimate. In a $b\times n$ matrix of independent entries, each uniform on an interval of $L$ consecutive integers in $[-L,L]$, the probability that the columns fail to generate $\mathbb Z^b$ is at most $\exp(-c_0(n-b))$ for an absolute positive constant $c_0$ and large $X$. The intervals may vary. By Smith normal form it suffices to have full row rank modulo every prime.

Expose the rows successively. Suppose the first $j-1$ rows have full rank modulo every prime. Fix a nonzero minor $q$ of size $j-1$ on pivot columns (use $1$ at the first step). For each prime dividing $q$ choose any pivot set invertible modulo that prime. Given the new entries there, dependence requires a specified residue in each of the other $n-j+1$ columns. Its conditional probability is at most $(2/3)^{n-j+1}$ since a residue occupies at most $\lceil L/2\rceil$ values. There are at most $O(b\log(bL+2))$ such primes by the determinant bound.

For the other primes expose the new entries on the original pivots and on half of the remaining columns, rounding down. Adjoining each such extra column and the new row gives a determinant affine in the fresh entry with slope $\pm q$. The probability that all these determinants vanish over the integers is at most $L^{-\lfloor(n-j+1)/2\rfloor}$. Otherwise fix one nonzero determinant. Only its prime divisors need be considered, again $O(b\log(bL+2))$ choices. For each of these not dividing $q$, dependence forces specified residues on all remaining unexposed entries. The probability is at most $(2/3)^{(n-j+1)/2}$. Summing over rows proves the estimate since $n-b$ dominates $\log X$.

Now fix a center in the full grid and subtract it from an independent uniform grid point. Partition each of the first $k-1$ axes into disjoint groups of size $d$, ignoring leftover coordinates. Each choice of groups gives a block flattening with $b$ rows and $n$ columns. The $J$ matrices are independent and satisfy the estimate. Thus failure on every block excludes at most

$$
L^N\exp(-c_0 J(n-b))
$$

neighbors of any center. A successful block has an integral right inverse. Projecting to the block and multiplying its flattening on the right by this inverse followed by any desired target matrix gives the required tensor by a last-axis map. The same identity survives base change.

Finally run the greedy selection of Theorem 2 deleting both kinds of exceptions. Since $J(n-b)\le N$, the exceptional bound from Theorem 2 is smaller than the block failure bound for large $X$. The loss $D\log(3X)$ in the initial logarithmic size is negligible by hypothesis and $J\ge n^{k-1}/(2^{k-1}b)$. This leaves the claimed packing. ∎
