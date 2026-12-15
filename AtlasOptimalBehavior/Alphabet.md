# Sharp first Hermite weight for a finite alphabet of unit vectors

How many different output directions are needed when a Gaussian observation is rounded to a unit vector? Preserving the linear part of this observation gives a way to reduce arbitrary matrices in the real Grothendieck inequality to finite tables. We determine the leading information cost of that step.

Let $G$ be a standard Gaussian vector. For a measurable $F$ taking at most $N$ distinct values on a Euclidean unit sphere, put

$$
 w(F)=\|\mathbb E[F(G) G^\top]\|_{\mathrm{HS}}^2,
 \qquad b_N=\sup_F w(F).
$$

Both dimensions are arbitrary finite integers. Equivalently $w$ is the mean squared norm of the best linear prediction of the unit output from the observation, with no intercept. All logarithms are natural.

**Theorem 1.** As $N\to\infty$,

$$
 1-b_N=\left(\tfrac14+o(1)\right)\frac{\log\log N}{\log N}.
\tag{1}
$$

Write $K$ for the real Grothendieck constant and $K[N]$ for the same constant restricted to matrices with at most $N$ rows and at most $N$ columns, without a rank constraint on the unit vectors. Explicitly, each constant is the supremum of

$$
 \frac{\left|\sum_{ij} a_{ij}\langle u_i,v_j\rangle\right|}
 {\max_{s_i,t_j\in\{-1,1\}}\left|\sum_{ij} a_{ij}s_i t_j\right|}
$$

over nonzero real matrices in the indicated range and real unit vectors.

**Theorem 2.** For $b_N>1/2$,

$$
 K[N]\le K\le\frac{K[N]}{2b_N-1}.
\tag{2}
$$

Thus $1-K[N]/K\le(1/2+o(1))\log\log N/\log N$. For a finite bound take any integer $d\ge2$ and $0<h<1$ with $(1+2/h)^d\le N$. In the denominator of (2) one may replace $b_N$ by

$$
 B(d,h)=\frac{2\Gamma((d+1)/2)^2}{d\Gamma(d/2)^2}(1-h^2/2)^2
\tag{3}
$$

when $B(d,h)>1/2$. In particular a rational lower estimate for (3) gives a finite upper certificate from a finite table. For fixed $N$ normalize the sign maximum to at most one. This bounds every entry by one by averaging the sign sum against $s_i t_j$. The vector dimension can be taken to be $2N$ by spanning. Hence $K[N]$ is the maximum of a polynomial on a compact rational semialgebraic set and can be evaluated by real quantifier elimination.

Finite approximations to $K$ are known, including [Raghavendra and Steurer's finite LP approach](https://doi.org/10.1137/1.9781611973068.58). For Gaussian rounding see [Naor and Regev](https://web.math.princeton.edu/~naor/homepage%20files/Krivine-optimality-new.pdf). The sharpness in (1) is for the stated linear prediction problem. The proof gives no matching lower bound on $1-K[N]/K$ and leaves the [exact constant, Problem 223](https://www.proofatlas.ai/data/open-problems/top500-v36-status-5.json), open.

## 1. A constructive upper bound on the loss

Take a maximal $h$-separated subset of the sphere in $\mathbb R^d$ in Euclidean distance. Disjoint open balls of radius $h/2$ about these points fit in the ball of radius $1+h/2$, giving the stated size bound. The set is an $h$-net. Round $G/\|G\|$ to its nearest point using ordered ties, defining $F$ arbitrarily in the alphabet at zero. Then

$$
 \sqrt{d\,w(F)}\ge\mathbb E\langle F(G),G\rangle
 \ge(1-h^2/2)\mathbb E\|G\|.
$$

The first inequality is matrix Cauchy–Schwarz against the identity. Radial integration gives $\mathbb E\|G\|=\sqrt2\,\Gamma((d+1)/2)/\Gamma(d/2)$, proving (3). By Stirling's expansion its square divided by $d$ is $1-1/(2d)+O(d^{-2})$. For large $N$ take $L=\log N$, $h=L^{-1/2}$ and $d=\lfloor L/\log(1+2/h)\rfloor$. Then $d\sim2L/\log L$ and $h^2=o(1/d)$. This gives the upper bound on $1-b_N$ in (1).

## 2. The cost of keeping the output near its linear prediction

Put $H=\mathbb E[F(G)G^\top]G$ where the matrix expectation is taken before multiplying by $G$. Orthogonal projection gives

$$
 \varepsilon=1-w(F)=\mathbb E\|F(G)-H\|^2.
$$

In particular $\varepsilon>0$, since a linear Gaussian vector cannot have norm one almost surely. Write the positive covariance eigenvalues of $H$ as $\lambda_i$. In principal coordinates $H_i=\sqrt{\lambda_i} Z_i$ with independent standard normal $Z_i$. We have $\sum\lambda_i=1-\varepsilon$. Uniformly as $\varepsilon\to0$,

$$
 \sum\lambda_i^2\le (2+o(1))\varepsilon.
\tag{4}
$$

To prove it let $S=\|H\|^2$, $V=\mathbb E(S-1)^2=2\sum\lambda_i^2+\varepsilon^2$. As $\mathbb E(\sqrt S-1)^2\le\varepsilon$, $S\to1$ in probability. Its fourth moments are bounded by $\mathbb E Z_1^8$ by Jensen with the unused weight on zero. Hence $V\to0$. Expanding the fourth moment of $\sum\lambda_i(Z_i^2-1)$ gives at most $60(\sum\lambda_i^2)^2$ by independence and the second and fourth central moments 2 and 60. Thus $\mathbb E(S-1)^4=O(V^2)$ and $\mathbb E|S-1|^3=O(V^{3/2})$. For $S\ge0$,

$$
 (S-1)^2\le4(\sqrt S-1)^2+3|S-1|^3.
$$

This follows by factoring the square and using $|(\sqrt S+1)^2-4|\le3|S-1|$ and $|\sqrt S-1|\le|S-1|$. Taking expectations gives $V\le4\varepsilon+O(V^{3/2})$, proving (4).

Let $D_i=\mathbb E(H_i-F_i(G))^2$ in these coordinates, so $\sum D_i\le\varepsilon$. Choose $t=\varepsilon\log(1/\varepsilon)$ and keep the indices $J$ with $D_i\le t\lambda_i$. The discarded covariance mass is at most $\varepsilon/t=o(1)$. By (4) and Cauchy–Schwarz,

$$
 |J|\ge\frac{(\sum_{i\in J}\lambda_i)^2}{\sum_i\lambda_i^2}
 \ge\frac{1-o(1)}{2\varepsilon}.
$$

A single finite observation must describe all these independent coordinates. Indeed the information about $H_J$ in $F(G)$ obeys

$$
 \log N\ge I(H_J;F(G))
 \ge\frac12\sum_{i\in J}\log(\lambda_i/D_i)
 \ge \frac{1-o(1)}{4\varepsilon}\log(1/\varepsilon).
\tag{5}
$$

For the middle inequality, the differential entropy of $H_J$ is $\tfrac12\sum_{i\in J}\log(2\pi e\lambda_i)$. Conditional on the label, subtract its advertised coordinates. Subadditivity and the Gaussian entropy maximum bound the resulting conditional entropy by the sum of the univariate Gaussian bounds with the corresponding conditional second moments. Average and use concavity of the logarithm. Each $D_i$ is positive since a nondegenerate normal cannot equal a finite-valued variable almost surely. The first inequality follows from the entropy bound on the label.

For maps approaching $b_N$ to within $1/(\log N)^2$, Section 1 ensures $\varepsilon=O(\log\log N/\log N)$, hence $\log(1/\varepsilon)\ge(1-o(1))\log\log N$. Inserting this in (5) proves (1).

## 3. Passing from finite labels to unrestricted matrices

Normalize the sign maximum of an arbitrary matrix to one and choose the overall sign to make its vector objective $P$ nonnegative. In the span of the input vectors take a common matrix $M$ of independent standard normal entries with output dimension equal to the input dimension of $F$. Replace each $u_i,v_j$ by $F(Mu_i),F(Mv_j)$. In each realization merge rows and columns with equal labels by adding entries over their blocks. Every sign choice for the small matrix lifts to the old one, so its sign maximum is at most one. The new objective is at most $K[N]$.

For vectors with inner product $z$ the expected replacement correlation is $\sum_{k\ge0}w_k z^k$, where $w_k$ is the squared Gaussian $L^2$ norm of the degree $k$ orthogonal Hermite component of $F$. Indeed for jointly standard Gaussian inputs $G,G'$ with cross-covariance $zI$, the expectation of the product of the Hermite generating functions $\exp(\langle s,G\rangle-\|s\|^2/2)$ and $\exp(\langle t,G'\rangle-\|t\|^2/2)$ is $\exp(z\langle s,t\rangle)$. Compare coefficients and use Gaussian polynomial density and Cauchy–Schwarz to pass to $L^2$ limits. Thus $w_1=w(F)$, $w_k\ge0$ and $\sum w_k=1$.

For each $k$, the objective with correlations $\langle u_i,v_j\rangle^k$ is at least $-K$ by taking tensor powers, using the constant one for degree zero. Consequently

$$
 K[N]\ge w(F)P-(1-w(F))K.
$$

Take $P$ up to $K$, finite by Grothendieck's inequality, and then $w(F)$ up to $b_N$. This proves (2). The loss from bounding every residual degree separately is why (1) alone cannot establish the optimal matrix-size dependence.
