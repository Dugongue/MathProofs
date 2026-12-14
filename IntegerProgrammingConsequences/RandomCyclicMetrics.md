# A distortion transition for random metrics on cyclic groups

Choose $g_1,\ldots,g_n$ independently and uniformly in the cyclic group $\mathbb Z/N\mathbb Z$. For $1\le p\le\infty$ set

$$
d_p(x,y)=\min\left\{\|z\|_p:z\in\mathbb Z^n,\ \sum_i z_i g_i=x-y\right\}.
$$

For $p=1$ this is the usual word metric. For $p=\infty$ it counts rounds if each generator can be used once per round in either direction. Write $c_2$ for least Hilbert distortion and $Q=N^{1/n}$.

**Theorem.** For every integer $N\ge64^n$, except with probability $O(e^{-cn})$, these generators span the group and simultaneously for every $1\le p\le\infty$,

$$
\boxed{\displaystyle
c_2(\mathbb Z/N\mathbb Z,d_p)
\asymp n^{1/p}\min\{\sqrt n,Q\}^{\max(0,1-2/p)}.}
$$

Universal constants apply throughout, with $1/\infty=0$. In particular the ordinary word metric has distortion of order $n$, while the parallel-round metric has distortion of order $\min\{\sqrt n,N^{1/n}\}$. Each upper bound holds in $O(n\log(2n))$ real dimensions. In fact one map works for the entire family, up to rescaling.

For related results about graph distances and spectral gaps of random Abelian Cayley graphs, see [Hermon and Olesker-Taylor](https://arxiv.org/abs/2102.02801). The proof below uses elementary estimates for cyclic groups and the torus integral of [Letwin, Reis and Rothvoss, Appendix A.1](https://hexagonmath.org/2612.01564v1) through the Fourier construction in [Sharp Hilbert distortion of flat tori](SharpFlatTori.md).

## 1. Three events

Write $L$ for the kernel lattice of the homomorphism $z\mapsto\sum z_i g_i$ and let $\|a\|_{\mathbb R/\mathbb Z}$ denote distance to an integer. We establish the following three assertions together with probability $1-O(e^{-cn})$, taking $b=10^{-4}$.

1. Every nonzero vector of $L$ has Euclidean length at least $b\sqrt n Q$.
2. For every nonzero character $t\bmod N$,
$$
\sum_i\|tg_i/N\|_{\mathbb R/\mathbb Z}^2\ge b^2 n/Q^2 .
$$
3. Every group element has a representative $z$ with $\|z\|_\infty\le 8Q$.

It suffices to give the estimates for $n\ge4$. For the first assertion, an integer vector $z$ belongs to $L$ with probability $d/N$ where $d=\gcd(z_1,\ldots,z_n,N)$. For nonzero vectors of the prohibited length we have $d\le b\sqrt n Q$. The number of candidates for any given $d$ is at most

$$
\left(5(bQ/d+1/2)\right)^n .
$$

Indeed divide by $d$, surround the resulting points by disjoint unit cubes and use $\operatorname{vol}(\sqrt n B_2^n)\le(2\pi e)^{n/2}<5^n$, from integrating the Gaussian. For $d\le Q/16$ this count is at most $(Q/(5d))^n$, and otherwise it is at most $3^n$. The total failure probability is bounded by

$$
5^{-n}\sum_{d\ge1}d^{1-n}+O(nQ^2)(3/Q)^n,
$$

as required.

For the second assertion, a character of order $k$ gives independent uniform coordinates on the grid of spacing $1/k$ modulo one. If $k>100Q$, the same cube argument with side $1/k$ gives probability at most $(5(b/Q+1/(2k)))^n\le(1/(10Q))^n$ that the assertion fails. Sum over at most $N$ such characters.

For $2\le k\le100Q$ a violation requires at least $0.99n$ coordinates within $10b/Q$ of an integer. The probability per coordinate is at most $1/k+20b/Q\le1.2/k$. The choices of exceptional coordinates number at most $2^{H_2(0.01)n}$ by the binomial sum bound, where $H_2$ denotes binary entropy. There are at most $k$ characters of order $k$. Hence failure probability for these orders is at most

$$
2^{H_2(0.01)n}\sum_{k\ge2} k(1.2/k)^{0.99n}=O(e^{-cn}),
$$

using $2^{H_2(0.01)}(1.2/2)^{0.99}<1$ and comparison with the convergent power sum for $n=4$.

For the third assertion, given the generators let $\nu$ be the law of $\sum_i Z_i g_i$ for independent uniform $Z_i\in\{0,\ldots,M-1\}$, with $M=\lceil4Q\rceil$. At a character of order $k$ the expectation over the generators of $|\widehat\nu(t)|^2$ equals the $n$th power of the probability that two independent such integers agree modulo $k$. For $k\ge M$ this is $M^{-n}$ after taking the power. For $k<M$, the residue frequencies differ by at most $1/M$ so their sum of squares is at most $1/k+k/(4M^2)\le5/(4k)$. This follows also by writing $M=ak+r$ and using $r(k-r)\le k^2/4$. Hence

$$
\mathbb E\sum_{t\ne0}|\widehat\nu(t)|^2
\le N/M^n+\sum_{k\ge2} k(5/(4k))^n=O(e^{-cn}).
$$

With the claimed probability the sum is below one. Fourier inversion makes $\nu*\nu$ positive everywhere, proving assertion 3 since $2(M-1)\le8Q$.

We work on these three events for the rest of the proof.

## 2. A single Hilbert map

For a lattice $D$ write $\tau(D)$ for its minimum normalized sublattice covolume. Minkowski's first theorem and assertion 1 imply $\tau(L)\ge b Q$. Indeed in rank $k$ the ball of radius $b\sqrt n Q$ has volume at least $(2b\sqrt{n/k} Q)^k$ by an inscribed cube, and its open interior has no nonzero vector of the sublattice. Put $D=L/(bQ)$ so $\tau(D)\ge1$. The Euclidean covering radius of $D$ is at most $C\sqrt n$, by rounding any real point in the original coordinates to an integer point and then using assertion 3.

We record the needed finite-dimensional consequence of the [torus lift and smoothing argument](SharpFlatTori.md), equations (1), (4) and (5). For any such $D$ there is a random $Z\in D^*$ with

$$
\mathbb E ZZ^{\mathsf T}\preceq C I,\qquad
\mathbb E e^{2\pi i\langle Z,x\rangle}\le e^{-4\pi^2\delta_D(x)^2},
$$

where $\delta_D$ denotes distance to $D$. Use Gaussian covariance $I$ in the smoothing step since the lift bound is at most an absolute constant. The characteristic function is real by construction. Replace $Z$ by zero when $\|Z\|>A\sqrt n$. The second moment only decreases. For large absolute $A$, the expected squared character difference from the value at zero is still bounded below by a constant on $\delta_D(x)\ge1/8$, since at most $4C/A^2$ was lost by the trace bound.

Take $m=\lceil C' n\log(2n)\rceil$ independent draws of this truncated distribution. With positive probability the empirical second moment has bounded operator norm and the empirical squared character differences are bounded below on a fixed sufficiently fine net of the region $\delta_D\ge1/8$. For the first claim use [matrix Chernoff](https://arxiv.org/abs/1004.4389) with summands of norm at most $A^2 n$ and total expected matrix bounded by $C m I$, giving failure probability at most $n\exp(-c' m/n)$ at a sufficiently large constant multiple of $m$. For the second use Hoeffding's inequality on bounded scalar differences and a net of size $(C''\sqrt n)^n$ from packing shortest representatives in the covering ball. Increase $C'$ to satisfy both requirements.

The map of these characters divided by $\sqrt m$ is bounded in norm by one and uniformly Lipschitz by the second moment estimate, so the lower bound extends from the net to the entire region. When $0<\delta_D(x)<1/8$, take the least positive integer $l$ with $l\delta_D(x)\ge1/8$. Multiplying a shortest representative by $l$ gives length below $1/4$ and it stays shortest since $\tau(D)\ge1$. The triangle inequality along multiples, using translation invariance of character distances, now gives a lower bound $c\,\delta_D(x)$ at $x$.

Restrict this map to the scaled integer classes and multiply by $bQ$. We have obtained one map $f$ into $\mathbb R^{2m}$ with

$$
\|f(x)-f(y)\|\asymp \min\{Q,d_2(x,y)\}.
\tag{1}
$$

For $p\le2$ the right side is at most $d_p$. For $p\ge2$ it is at most $n^{1/2-1/p}d_p$ by norm comparison, and at most $Q^{1-2/p}d_p$ by the integer-coordinate inequality $d_2^{2/p}\le d_p$ for finite $p$. The latter inequality follows on a minimizing $p$-representative from $|z_i|^2\le |z_i|^p$ for integers. At infinity simply use $d_\infty\ge1$ for distinct points. For all $p$ we have $d_p\le n^{1/p}d_2$ and $d_p\le8n^{1/p}Q$. Substitution into (1) gives the upper bounds.

## 3. Matching obstructions by sparse steps

For uniform $x$ the mean of $d_p(x,0)^2$ is at least $c n^{2/p}Q^2$. Indeed $d_p\ge n^{1/p-1}d_1$, and an integer $\ell_1$ ball of radius $bnQ$ has at most $(2e(bQ+1/2))^n$ points by unit cubes and $n!\ge(n/e)^n$. This is less than $N/2$.

Suppose a noncontracting Hilbert embedding has Lipschitz constant $D_0$. For a symmetric random walk step $W$ independent of uniform $x$, with spectral gap $\gamma$ at the top eigenvalue, the Fourier Poincaré inequality gives

$$
c\gamma n^{2/p}Q^2
\le \mathbb E\|f_0(x+W)-f_0(x)\|^2
\le D_0^2\mathbb E d_p(W,0)^2 .
$$

Here $f_0$ is the given embedding. The first inequality follows by expanding into characters and using that twice the variance equals the mean squared difference at independent uniform points.

For $p\le2$ use a uniform signed generator as step. Its cost is at most one. By assertion 2 and $1-\cos(2\pi u)\ge8\|u\|_{\mathbb R/\mathbb Z}^2$, its spectral gap is at least $c/Q^2$. This gives $D_0\ge c n^{1/p}$.

For $p\ge2$ put $h=\min\{n,Q^2\}$ and $\theta=h/n$. Take $W=\sum_i W_i g_i$, where the independent coefficients take each of $1,-1$ with probability $\theta/4$ and are otherwise zero. A nontrivial eigenvalue is

$$
\prod_i(1-\theta\sin^2(\pi tg_i/N))
\le\exp(-4b^2 h/Q^2)
$$

by assertion 2. Thus $\gamma\ge c h/Q^2$. The mean squared step cost is at most $h^{2/p}$, by concavity applied to the number of active coefficients, or by the unit bound for $p=\infty$. We conclude

$$
D_0\ge c n^{1/p} h^{1/2-1/p},
$$

which matches (1) and completes the proof.
