# Sparse arithmetic averages and the nearest pair of zeros

A positive integral of the smoothed prime sum turns a zero into a rotating geometric progression. This yields a strict majority criterion on arbitrarily sparse blocks, and a second criterion using one observation per index of any prescribed subsequence. Both reduce the arithmetic information sufficient for the Riemann hypothesis. Neither establishes that information unconditionally.

## 1. Positive observations

For real $a>2$ and integers $n\ge1$ set
$$
 H_n(a)=\frac1{n!}\sum_{k\ge2}
              \frac{\Lambda(k)(\log k)^n}{k^a},\qquad
 B_n(a)=\frac1{(a-1)^{n+1}}+\frac1{(a-1/2)^{n+1}} .
$$
Only a positive average of prime counts enters. With $\psi(y)=\sum_{k\le y}\Lambda(k)$, the closely related average
$$
 J_n(a)=\frac1{n!}\int_0^\infty t^n e^{-at}\psi(e^t)\,dt
        =\sum_{j=0}^n\frac{H_j(a)}{a^{n-j+1}}
$$
uses $H_0(a)=\sum_k\Lambda(k)k^{-a}$. To use the exponentially smoothed statistic directly put
$$
 A(y)=\sum_k\Lambda(k)e^{-k/y},\qquad
 G_n(a)=\frac1{n!}\int_0^\infty t^n e^{-at} A(e^t)\,dt .
$$
The following tests work unchanged with either $H_n$ or $G_n$, denoted by $F_n$. The main term in both is $(a-1)^{-n-1}$. In particular the tests for $G_n$ concern positive integrals of $A(y)-y$, allowing compensation between different scales.

## 2. The strict majority theorem

Choose arbitrarily for each integer $a\ge3$ a sequence of positive integers $N_j(a)\to\infty$. Let
$$
 p_j(a)=\frac1{a^2}\#\{N_j(a)\le n<N_j(a)+a^2:F_n(a)\le B_n(a)\}.
$$
There is no upper restriction on the gaps between the blocks.

* On RH, $p_j(a)=1$ eventually for each $a$.
* If RH fails, outside at most $O(\sqrt X\log X)$ exceptional integer centers in $[3,X]$, all sufficiently large centers satisfy
$$
                \limsup_{j\to\infty}|p_j(a)-1/2|=O(a^{-1/2}).
$$
Here the implicit constants and the starting center may depend on one zero witnessing failure.

Consequently it suffices to prove that for some fixed $\eta>0$, a set of integer centers of positive upper density has $\limsup_j p_j(a)\ge1/2+\eta$. For instance one can use centers with a three-quarter success rate along infinitely many blocks. The sequence of starting indices may even depend on the observed values.

## 3. A single observation per index

Let $n_1<n_2<\cdots$ be any fixed positive integers. On RH the inequality $F_{n_j}(a)\le B_{n_j}(a)$ holds eventually for every real $a>2$. On failure, for almost every sufficiently large real $a$, the limiting fraction of successful indices is exactly $1/2$. Thus a positive-measure set of centers arbitrarily far out with upper limiting success fraction strictly above $1/2$ suffices. Unlike the block test, the index sequence here must be fixed before varying $a$.

## 4. Proof

The generating functions in the variable $z$ are, including order zero,
$$
 \sum_{n\ge0} H_n(a)z^n=D(a-z),\qquad
 \sum_{n\ge0} G_n(a)z^n=\Gamma(a-z)D(a-z)-E(a-z),
$$
where $D(s)=-\zeta'(s)/\zeta(s)$ and
$$
                  E(s)=\int_0^1 A(y)y^{-s-1}\,dy .
$$
Indeed expand the exponential for $|z|<a-1$ and use Mellin integration. The function $E$ is entire by exponential decay at zero. Both generating functions have the same principal part $1/(a-1-z)$ at $a-1$. Subtract it. In $|z|\le a-1/2$ the only possible singularities left correspond to nontrivial zeros $\rho$ with $\Re\rho>1/2$, since there is no real zeta zero in $(0,1)$ by the alternating series. They are simple poles with terms
$$
                   -m_\rho\, w(\rho)/(a-\rho-z)
$$
where $m_\rho$ is multiplicity and $w$ is $1$ or $\Gamma$, both nonvanishing there. On RH the remaining series thus has radius strictly larger than $a-1/2$. Cauchy's estimate gives the eventual inequalities.

Suppose some $\beta+i\gamma$ has $\beta>1/2$. For all sufficiently large $a$ it lies strictly closer to $a$ than $a-1/2$ by squaring distances. For $a\le X$ every nearest zero then has imaginary part $O(\sqrt X)$ since its real part is at most one. There are $O(\sqrt X\log X)$ such candidates by the [Riemann–von Mangoldt zero count](https://dlmf.nist.gov/25.10). Count only zeros in the upper half-plane. Each candidate gives an affine function
$$
                   |a-\rho|^2-a^2=|\rho|^2-2a\Re\rho .
$$
Distinct candidates give distinct functions. Each can minimize on only one interval, possibly a point, because the inequalities are linear. Ties occur only at endpoints, giving the claimed exceptional count and a null set of real ties.

Fix any remaining large center and let $\rho$ be its unique nearest upper zero. Write $a-\rho=r e^{-i\theta}$ with $\theta>0$. Subtract both nearest pole terms and apply Cauchy's estimate on a slightly larger circle free of further singularities. For some $R>r$,
$$
 F_n(a)-(a-1)^{-n-1}
 =-2m_\rho |w(\rho)|r^{-n-1}
      \cos((n+1)\theta+\arg w(\rho))+O_a(R^{-n}).
$$
Since $r<a-1/2$, for all sufficiently large $n$ the sign of the cosine decides success except in the region $|\cos|\le\theta$. The angle satisfies $c/a\le\theta\le C/\sqrt a$ because the ordinates of nontrivial zeros are bounded away from zero and this ordinate is $O(\sqrt a)$.

Over $L$ consecutive indices, the fraction with positive cosine differs from $1/2$ by $O(\theta+1/(L\theta))$, uniformly in the initial phase. The fraction in the exceptional region is bounded by the same error. Indeed partition the swept angle into full revolutions and two partial ones. Each full revolution has a count within a constant of arc length divided by the step for each of the finitely many arcs. The partial revolutions cost $O(1/\theta)$ indices. Taking $L=a^2$ proves the first test.

For the second test, $(n_j+1)\theta$ is uniformly distributed modulo $2\pi$ for almost every $\theta$. For each nonzero integer frequency the mean square of the normalized exponential average over the first $M$ indices is $1/M$ by orthogonality. Summing along $M=k^2$ gives convergence to zero almost everywhere there, and the relative gaps tend to zero. Intersect over frequencies and approximate arc indicators from above and below by trigonometric polynomials. On each interval of unique minimization the angle is a smooth function of $a$ with nonzero derivative, so null sets pull back to null sets. The exceptional cosine threshold may now be made arbitrarily small since the errors decay geometrically relative to the leading term. Uniform distribution proves the asserted limit. $\square$

## 5. Finite prime windows suffice

Both tests for $H_n$ remain valid if the observation uses **only primes** and only those with
$$
             \frac{n}{8(a-1)}<\log p\le\frac{4n}{a-1}.
$$
For $G_n$ use instead the same window in the integration variable $t$, retaining primes with $\log p\le 8n/(a-1)$ and no lower prime cutoff.

First, deleting all proper prime powers changes the generating function for $H_n$ by a function analytic for $\Re(a-z)>1/2$, by absolute convergence of the corresponding Dirichlet series. For $G_n$ multiply this difference by the gamma factor and subtract the corresponding entire correction. In either case the deleted coefficients are $O_{a,\epsilon}((a-1/2-\epsilon)^{-n})$, which is insufficient for the exact threshold on its own. Instead use the sign. On RH deletion can only help the upper inequality. On failure choose $\epsilon$ so small that $a-1/2-\epsilon>r$. Thus the removed terms are exponentially negligible relative to the oscillating term.

Write $b=a-1>1$ and $U=4n/b$. For $H_n$ the lower discarded tail is at most $D(a)(e/(8b))^n$ by $n!\ge(n/e)^n$. For the upper discarded tail, dominate by all integer terms with $\Lambda(k)\le\log k$. The function $(\log x)^{n+1}x^{-a}$ is decreasing for $x\ge e^U$ for large $n$. The tail is bounded by the first endpoint value divided by $n!$ plus
$$
  \frac1{n!}\int_U^\infty t^{n+1}e^{-bt}\,dt
  \le e^{-2n}(n+1)(2/b)^{n+2}.
$$
The endpoint term is at most $U(4e/b)^n e^{-4an/b}$. All these bounds are $o((a-1/2)^{-n})$ since $(a-1/2)/b<3/2$.

For $G_n$, summing over all integers gives $A(e^t)\ll (1+t)e^t$ for $t\ge0$ by grouping terms between successive multiples of $e^t$. The same two integral tail estimates apply, using $t^n\le(n/(8b))^n$ at the lower end. For $t\le U$ and $k>e^{2U}$, extract the factor $\exp(-e^U/2)$ and bound the remaining sum by $A(2e^t)$. This last error decays faster than any geometric sequence in $n$ for fixed $a$. The resulting observations have precisely the same success conclusions.

In particular a sufficient arithmetic assertion involving finite sums alone is that, for a positive upper density of integers $a$, infinitely many blocks of $a^2$ consecutive orders have at least three quarters of their orders satisfying
$$
 \sum_{\frac{n}{8(a-1)}<\log p\le\frac{4n}{a-1}}
       \frac{(\log p)^{n+1}}{p^a}
 \le n!\left((a-1)^{-n-1}+(a-1/2)^{-n-1}\right).
$$
The main term and tolerance are explicit. This is still a sharp arithmetic assertion. The oscillation argument proves its sufficiency and does not provide a prime estimate at that precision.

