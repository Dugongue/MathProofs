# Sharp Hilbert distortion for finite isometry group quotients

Let a finite group $G$ of order $k$ act by isometries on a metric space $(X,d)$. Give its orbit space the metric

$$
\delta([x],[y])=\min_{g\in G}d(x,gy).
$$

Write $c_2$ for the infimum of bi-Lipschitz distortions into real Hilbert space.

**Theorem.** With a universal constant $C$,

$$
\boxed{\quad c_2(X/G)\le C\sqrt{\log(2k)}\,c_2(X).\quad}
$$

This order is sharp for every $k\ge2$. In fact if the cyclic group $C_k$ acts on $\mathbb R^k$ by cyclic shifts of the coordinates, then

$$
c_2(\mathbb R^k/C_k)\asymp\sqrt{\log(2k)}.
$$

The estimates allow fixed points and arbitrary stabilizers. There is no ambient dimension restriction. The upper bound also applies to unordered $n$-tuples in a Hilbert space with optimal quadratic matching distance, giving distortion $O(\sqrt{n\log(2n)})$ by taking $G=S_n$. Dividing this distance by $\sqrt n$ gives the Wasserstein $W_2$ distance on equal-weight empirical measures with $n$ atoms counted with multiplicity, by the doubly stochastic matrix theorem.

For context see the orbit embedding framework of [Mixon, Qaddura and Vose](https://arxiv.org/abs/2506.04425) and the discussion of bounds polynomial in group order from Gaussian max filtering in [Anderson, Section 1.2](https://arxiv.org/abs/2612.00493). The argument below uses square roots of Gaussian mixture densities. The noise level is selected separately for each orbit using local counts of its elements. A single noise level can also distinguish nearby orbits across a large gap in the orbit distances. This last property avoids a loss depending on the aspect ratio.

## 1. Reduction and Gaussian features

Suppose $f$ embeds $X$ in a Hilbert space with distance bounds $1,D$. The map

$$
x\longmapsto k^{-1/2}(f(gx))_{g\in G}
$$

has the same bounds and intertwines the action with an orthogonal permutation of the summands. Taking minima over $G$ preserves both bounds. It therefore suffices to work on a real Hilbert space with an orthogonal action, and then let $D$ decrease to $c_2(X)$.

Write $x,y$ for representatives chosen with $\|x-y\|=\delta([x],[y])=\delta$. For a noise level $s>0$ let $P_{x,s}$ be the uniform mixture of Gaussian laws with means $gx$ and covariance $s^2I$, counting all group labels. Denote by $F_s(x)$ the unit vector in $L_2$ given by the square root of its density. All comparisons can be made in the finite-dimensional span of the orbits involved. Enlarging that span multiplies all densities by the same independent Gaussian density on the orthogonal complement, preserving the inner products. Thus even in infinite dimension the pairwise inner products define a positive semidefinite kernel, realized by unit vectors in one Hilbert space by the Gram construction.

By pointwise Cauchy–Schwarz on the mixture labels, the inner product of the square roots is at least the average of the corresponding inner products for the individual Gaussians. Completing the square gives

$$
\|F_s(x)-F_s(y)\|^2\le2(1-e^{-\delta^2/(8s^2)})\le\frac{\delta^2}{4s^2}.
\tag{1}
$$

Conversely every measurable test $T$ bounded by one in absolute value satisfies

$$
|\mathbb E_{P_{x,s}}T-\mathbb E_{P_{y,s}}T|
\le 2\|F_s(x)-F_s(y)\|
\tag{2}
$$

by factoring the difference of densities and applying Cauchy–Schwarz.

## 2. Choosing noise levels with a bounded total cost

Order the $k$ displacements $\|x-gx\|$, including multiplicities, as $0=\ell_1(x)\le\cdots\le\ell_k(x)$. Their order statistics are invariant on the orbit and $2$-Lipschitz, since matching the group labels before sorting gives differences at most $2\|x-y\|$. Write $m_x(u)$ for their count up to and including $u$. Every ball of radius $u$ centered at an orbit point contains exactly $m_x(u)$ labels by transitivity.

Set $a=1/1024$. Let $\varphi$ be zero on $[0,a/4]$, linear from zero to one on $[a/4,a/2]$, one on $[a/2,32]$, and $\sqrt{32/u}$ at $u>32$. For each dyadic $r=2^j$, $j\in\mathbb Z$, put

$$
q_r(x)=\sum_{i=2}^k \log\frac{i}{i-1}\,
\varphi(\ell_i(x)/r)^2,\qquad u_r(x)=\sqrt{q_r(x)} .
$$

We will use two global bounds,

$$
\sum_r q_r(x)\le C_1\log k,\qquad
\sum_r r^2|u_r(x)-u_r(y)|^2\le C_1(\log k)\delta^2 .
\tag{3}
$$

Indeed $\sum_r\varphi(v/r)^2$ is uniformly bounded by geometric summation for $v\ge0$. Also the map $v\mapsto (r\varphi(v/r))_r$ is Lipschitz into $\ell_2$. On every finite set of scales its squared derivative is bounded by $\sum_r|\varphi'(v/r)|^2=O(1)$ almost everywhere, since there are only a bounded number of transition scales and the other nonzero derivatives decay geometrically. Integrate and pass to the full sum. The reverse triangle inequality for $u_r$, viewed as the norm of a weighted vector, gives the second bound in (3) after summing over $i$ and using the displacement Lipschitz estimates.

Call $r$ active at $x$ if some displacement belongs to $(r,2r]$. For such an $r$ we have $q_r(x)\ge\log 2$. In fact balls of radius $r/4$ about $x$ and the displaced point are disjoint and contained in the ball of radius $4r$ about $x$. Hence $m_x(4r)\ge2m_x(r/4)$ and the intermediate logarithmic weights telescope.

For any $r$, any subset of the orbit with mutual distances greater than $ar$, and any ball of radius $R\ge r$ with arbitrary center, the number of selected points in that ball is at most

$$
\frac{m_x(3R)}{m_x(ar/2)}
\le \exp\big(3(R/r)q_r(x)\big).
\tag{4}
$$

For the first inequality use disjoint balls of radius $ar/2$ about the selected points, all lying within $3R$ of one of them if any are present. For the second, the squared weight on the interval $(ar/2,3R]$ is at least $r/(3R)$.


To interpolate between noise levels use, for $u\ge0$ and integers $b\ge0$,

$$
A_b(u)=\min(1,2u)\,
\max\{0,1-|\log_2(\max(1,u^2))-b|\}.
$$

The vector $A(u)$ has at most two nonzero entries, is universally Lipschitz in $\ell_2$ by its piecewise derivative, and satisfies

$$
\sum_{b\ge0}2^b A_b(u)^2\le C_2u^2.
\tag{5}
$$

Indeed a nonzero term has $2^b\le2\max(1,u^2)$, and for $u\le1$ only $b=0$ can occur. Also $A_b(u)>0$ implies $u^2\le2^{b+1}$. At an active scale some coefficient is at least $1/2$.

Fix a large universal $B$ and set $s_{r,b}=r/(B\sqrt{2^b})$. Our invariant map is

$$
\Psi(x)=\frac1k\sum_{g\in G} gx\ \oplus\
\bigoplus_{r,b} r A_b(u_r(x))\,F_{s_{r,b}}(x).
\tag{6}
$$

The series defines a Hilbert vector. For each $x$ all sufficiently large $r$ have zero coefficients and the smaller squared scales sum geometrically. The mean component is 1-Lipschitz. For the other components use the triangle inequality to separate the change in coefficients from the change in unit vectors, and square with a factor two. The sum of the squared coefficient changes, including the factors $r$, is at most $C(\log k)\delta^2$ by (3) and the Lipschitz property of $A$. By (1), (5) and (3), the part from the unit vectors costs at most

$$
C B^2\delta^2\sum_{r,b}2^b A_b(u_r(x))^2
\le C' B^2(\log k)\delta^2.
$$

This proves the required upper Lipschitz estimate.

## 3. A Gaussian comparison

We record a uniform classification estimate. Write $M=2^b$ and $s=r/(B\sqrt M)$. Consider a list of candidate centers separated by more than $ar$ in an orbit with $q_r\le2M$. Suppose a Gaussian sample $Z$ has mean $p$ and covariance $s^2 I$. A reference point $z_0$ is fixed. If all candidate centers $z$ have

$$
\|z-p\|\ge r/16,\qquad
\|z_0-p\|\le \tfrac12\|z-p\|,
$$

then the probability that any of them is at least as close to $Z$ as $z_0$ is at most $\epsilon$, for a universal $B$ sufficiently large in terms of $\epsilon>0$.

Indeed, comparing with one center amounts to a scalar Gaussian tail. The bisecting hyperplane is at distance at least $(\|z-p\|-\|z_0-p\|)/2\ge\|z-p\|/4$ from $p$, so the probability is at most $\exp(-\|z-p\|^2/(32s^2))$. By (4), summing first inside radius $r$ and then over shells $(2^l r,2^{l+1}r]$ for $l\ge0$ gives

$$
\exp(6M-B^2 M/8192)
+\sum_{l\ge0}\exp(12\cdot2^l M-B^2 4^l M/32).
$$

This tends to zero uniformly for $M\ge1$ as $B$ increases.

## 4. Lower bound on separation

Take $\delta>0$. First suppose $r$ is active at $x$ or $y$ and $r/16\le\delta\le16r$. Interchange the points if needed so it is active at $x$. Choose $b$ with $A_b(u_r(x))\ge1/2$. If $A_b(u_r(y))<1/4$, the norms in this component differ by at least $r/4$. Otherwise $q_r$ at both points is at most $2M$. For nonnegative coefficients and unit vectors,

$$
\|\alpha F-\beta F'\|^2=(\alpha-\beta)^2+\alpha\beta\|F-F'\|^2.
\tag{7}
$$

It suffices to separate the two Gaussian mixtures at $s=s_{r,b}$ by a constant.

Take maximal $ar$-separated nets in each orbit, with strict separation, and classify a sample according to the nearest point of their union. Break ties by a fixed ordering. For a sample from any individual Gaussian in the first mixture, a point of its own net is within $ar$ of the mean. All points of the opposite net are at least $\delta\ge r/16$ from it. Section 3 bounds the chance of incorrect classification by $\epsilon$, and the same holds on the other side. The indicator of the first class and (2) give the required separation for $\epsilon<1/4$.

Now suppose no active scale at either point is in this band. If every active scale at both points is less than $16\delta$, the band exclusion forces each to be less than $\delta/16$. All displacements are then at most $\delta/8$, so the two means in (6) are separated by at least $3\delta/4$.

In the remaining case take the smallest scale $r\ge16\delta$ active at either point, say at $x$. Every smaller active scale of either orbit is less than $\delta/16$. Hence at either point every displacement is at most $\delta/8$ or greater than $r$. Since matching labels gives displacement differences at most $2\delta$, the sets of labels of the first kind agree. They form a subgroup $H$, by inversion and the triangle inequality followed by the gap. In each left coset of $H$ the associated orbit points have diameter at most $\delta/8$ and points in different cosets are more than $r$ apart, for both orbits.

Choose $b$ as before. Again we are done if the second coefficient is below $1/4$. Otherwise we show

$$
\|F_s(x)-F_s(y)\|\ge c\min(1,\delta/s).
\tag{8}
$$

Take representatives $g_i$ for the left cosets of $H$ and set

$$
x_i=g_i x,\quad y_i=g_i y,\quad
v_i=(y_i-x_i)/\delta,\quad p_i=(x_i+y_i)/2.
$$

Let $T_i(z)$ be $\langle v_i,z-p_i\rangle/s$ clipped to $[-1,1]$. Define the single test $T(z)=T_i(z)$ where $x_i$ is nearest to $z$, using a fixed tie rule.

For a label $g$ of coset $i$ the expectations of $T_i$ at Gaussian means $gy$ and $gx$ differ, in that order, by at least $c_3\min(1,\delta/s)$. Indeed the scalar means before clipping lie respectively above $3\delta/(8s)$ and below $-3\delta/(8s)$, with variance one. The expectation of a clipped standard normal shifted by $u$ is odd, increasing, and has derivative $\Pr(|N(0,1)+u|<1)$, bounded below on $[-1,1]$.

It remains to replace $T_i$ by $T$ without losing this bound even when $\delta/s$ is arbitrarily small. On the entire segment $p(t)=gx+t(gy-gx)$, $0\le t\le1$, the distance from $p(t)$ to $x_i$ is at most $9\delta/8\le9r/128$. All other $x_j$ are more than $r$ from $x_i$. Section 3 therefore shows that $T-T_i$ vanishes except on a set of probability at most $\epsilon$ under every Gaussian centered at $p(t)$ with covariance $s^2I$. Its expectation has absolute value at most $2\epsilon$. Differentiating the Gaussian density in $t$, its expectation has derivative bounded in absolute value by

$$
\left(\mathbb E|T-T_i|^2\right)^{1/2}
\left(\mathbb E\left|\frac{\langle Z-p(t),gy-gx\rangle}{s^2}\right|^2\right)^{1/2}
\le 2\sqrt\epsilon\,\delta/s.
$$

This differentiation is valid for bounded tests by Gaussian domination on the compact segment. The error in the expectation difference between endpoints is thus at most $\min(4\epsilon,2\sqrt\epsilon\,\delta/s)$. Choose $\epsilon$ sufficiently small in terms of $c_3$ and then $B$ as in Section 3. Averaging over $g$ and applying (2) proves (8). Since $s\le r$ and $\delta\le r$, (7) now gives separation at least $c'\delta$ in the scaled component of (6).

This completes the proof of the upper bound.

## 5. Cyclic shifts attain the bound

Let $k$ be large and $m=\lfloor\log k\rfloor$. Choose independent uniform residues $a_1,\ldots,a_m$ modulo $k$. With probability tending to one they are distinct up to sign and none satisfies $2a_j=0$, by a union bound. We claim one can simultaneously ensure

$$
0\ne v\in\mathbb Z^m,\quad\sum_j v_j a_j=0\pmod k
\quad\Longrightarrow\quad |v|_2^2\ge c_4m .
\tag{9}
$$

For fixed nonzero $v$ with $|v|_2^2<c_4m$, the probability of the relation is $\gcd(k,v_1,\ldots,v_m)/k\le\sqrt{c_4m}/k$ by counting the image of the homomorphism. There are at most

$$
\left(e^{10c_4}\sum_{z\in\mathbb Z}e^{-10z^2}\right)^m
\le e^{m/4}
$$

such vectors for small universal $c_4$. This proves the claim.

In the real regular permutation representation on $\mathbb R^k$, each pair of Fourier modes $\pm a_j$ gives a real two-plane on which the cyclic shift acts as rotation through $2\pi a_j/k$ in a suitable orientation. These planes are mutually orthogonal. The product of their unit circles is an invariant torus with metric given by Euclidean products of chord lengths. Its orbit space embeds isometrically in the full orbit space. Use parameters $\theta\in(\mathbb R/\mathbb Z)^m$ on this torus.

The mean squared quotient distance of two independent Haar points is at least $c_5m$. Indeed, for one fixed shift the squared distance is a sum of $m$ independent copies of $U=4\sin^2(\pi\theta_1)$ with $\theta_1$ uniform. Choose $\lambda$ large enough that $\mathbb E e^{-\lambda U}<e^{-4}$, possible by dominated convergence. For sufficiently small $c_6>0$ the probability that this sum is below $c_6m$ is at most $e^{-3m}$ by exponential Markov. A union bound over the $k$ shifts proves the assertion.

Lift a noncontracting embedding of Lipschitz constant $L$ to an invariant function $f$ of $\theta$. Its variance is at least $c_5m/2$. Only frequencies satisfying (9) or zero can occur by invariance. On the other hand, movement of a single coordinate by $h$ changes the image by at most $2\pi L|h|$. Parseval applied to the coordinate differences, followed by division by $4\pi^2 h^2$ and Fatou's lemma as $h\to0$, gives

$$
m L^2\ge\sum_{v\in\mathbb Z^m}|v|_2^2\|\widehat f(v)\|^2
\ge c_4m\operatorname{Var}(f).
$$

Consequently $L\gtrsim\sqrt m$. This Fourier lower bound follows the torus method of [Khot and Naor](https://arxiv.org/abs/math/0510547). Bounded values of $k$ are covered by distortion at least one. The cyclic shift estimate and the theorem follow.
