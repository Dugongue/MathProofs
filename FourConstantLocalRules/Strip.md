# An analyticity test for finite-dimensional sharp laws

In the notation of [Two obstructions](Hyperplanes.md), let $H$ be sharp and given by an arbitrary probability mixture of bounded odd tests in a **fixed** Gaussian dimension $n$. No regularity, homogeneity or bound on the number of cells is assumed. If the law is nonlinear, write $g$ for the gcd of the offsets of its nonlinear support and $\sigma$ for their common sign parameter. We use the arithmetic support result in *An arithmetic restriction on sharp Gaussian laws*, including its [numerical input](https://arxiv.org/abs/2610.10477), so $g\ge6$ is even and
$$
 H(z)=c_1z-\sum_{k\ge1}\sigma^k b_k z^{1+kg},\qquad b_k\ge0.
$$
The sign and support conditions impose a dichotomy.

* If $\sigma=(-1)^{g/2}$, then $H$ is a polynomial of degree at most $n/2$.
* Otherwise its Taylor series has radius at least $\csc(\pi/g)$. In particular this radius is at least two. For any $0<r<\csc(\pi/g)$ the coefficient tail satisfies
$$
 \sum_{k\ge1} b_k r^{1+kg}\le c_1 r+
 \left(\frac{1+r^2}{1-r^2\sin^2(\pi/g)}\right)^{n/2}.
$$

**Proof.** The jointly Gaussian density gives analytic continuation to $|\operatorname{Re}z|<1$. Indeed in sum and difference coordinates the precision coefficients are $1/(1\pm z)$. Their real parts are positive, uniformly on compact subsets. Taking absolute values and performing the Gaussian integrals yields
$$
 |H(z)|\le \left(\frac{|1-z^2|}{1-(\operatorname{Re}z)^2}\right)^{n/2}.
$$
All these bounds are uniform over the mixture.

Choose a unit complex $\zeta$ with $\zeta^g=\sigma$. Along this direction the function
$$
 c_1r-\overline\zeta H(\zeta r)
$$
has the Taylor series with nonnegative coefficients on the left of the tail estimate. Its radius is at least the first point where the ray leaves the strip. Indeed if a series with nonnegative coefficients has a finite radius and is analytic at the positive endpoint, its derivatives there equal the increasing limits of the termwise derivatives. Evaluating the Taylor expansion centered there a little farther to the right and interchanging nonnegative sums gives convergence beyond the radius, a contradiction.

In the second case use $\zeta=i\exp(i\pi/g)$. The density bound gives exactly the asserted estimate after using $|1-z^2|\le1+r^2$. In the first case use $\zeta=i$. The series then converges for every $r>0$. Formula (1) of [the halfspace paper](Hyperplanes.md), Cauchy–Schwarz and Plancherel give $|H(ir)|\le (1+r^2)^{n/2}r^{-n/2}$ uniformly, since the two Gaussian-weighted functions have squared norms at most $\pi^{n/2}$ and the Fourier normalization only reduces the bound. Thus the nonnegative series grows at most like $O(r+r^{n/2})$. Each nonlinear term must have degree at most $n/2$, and for $n=1$ even a nonzero linear law contradicts the imaginary-axis bound. This proves the dichotomy.

In particular, for mixtures using a fixed number of affine halfspaces per side but with arbitrarily many components, the first case is impossible. The normals span a uniformly bounded dimension per pair and the logarithmic Fourier estimate of [Section 4](Hyperplanes.md) survives integration. A nonzero odd polynomial cannot obey that estimate. The second case, with rapidly decaying coefficients and the other sign, remains possible by this test.
