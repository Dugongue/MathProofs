# Polynomial conditions on the spherical moments of a prescribed curvature

Let $g_0$ be the round metric of curvature one on $S^2$. Use normalized area $d\sigma=dA_0/(4\pi)$ and the Laplacian $\Delta=\operatorname{div}\nabla$, with nonpositive spectrum. All functions below are real.

**Criterion.** For $K\in C^\infty(S^2)$ define the polynomials $P_{m,N}$ below. Then
$$
 \boxed{\quad K\text{ is the curvature of some } e^{2u}g_0,\quad u\in C^\infty(S^2)
 \quad\Longleftrightarrow\quad
 \exists m\in\mathbb Z_{\ge1}\ \ \forall N\in\mathbb Z_{\ge16},\quad P_{m,N}(K)\ge0 .\quad}
$$
Each test is a single rotation-invariant polynomial of degree at most $2N^7$ in spherical moments through degree $3N-2$. Its coefficients are rational for moments against rational polynomial bases of harmonics. All constants and truncations are independent of the input.

The integer controls the size and concentration of the area density. There is no trial function in the criterion and no adjustable starting index. This infinite characterization gives neither a finite decision bound nor a classification by critical-point data.

## 1. Definition by polynomial operations

Write $\mathcal H_l$ for degree-$l$ spherical harmonics, $q_l=2l+1$, and $\Pi_j$ for orthogonal projection onto degrees zero through $j$. On polynomial restrictions define $G$ by multiplying degree $l>0$ by $1/(l(l+1))$ and killing degree zero. Angle brackets denote integration against $d\sigma$, or the corresponding inner product with two arguments.

For $N\ge16$ put $n=N-1$, $k=\Pi_{3n+1}K$, and $d=N^2$. In the $d$-dimensional space of degrees at most $n$ introduce a formal vector $z$ and the polynomial $p=m(1+z)$ on the sphere. Set
$$
 v=G(kp),\qquad W_{ilb}=Y_{lb}\nabla x_i ,
$$
where $x_i$ are the three Euclidean coordinate functions and $(Y_{lb})_{b=1}^{q_l}$ is any real orthonormal basis of $\mathcal H_l$.

Define the following scalar polynomials, with sums over $i=1,2,3$, $0\le l\le n$ and $1\le b\le q_l$.
$$
 \begin{aligned}
 R_{ilb}(p)&=\langle p,\operatorname{div}W_{ilb}\rangle+
             2\langle p,W_{ilb}\cdot\nabla v\rangle,\\
 w_l&=\frac{2^{-l-1}}{q_l^2(l+2)^2},\\
 E&=(\langle k,p\rangle-1)^2+\sum_{i,l,b}w_l R_{ilb}(p)^2,\\
 D&=4096\, (1+m)^4 N^2(1+\langle k,k\rangle),\qquad h=N^7.
 \end{aligned}
$$
To remove all formal $z$ variables apply the linear functional $\mathcal A_d$ that kills odd monomials, sends $1$ to $1$, and sends a product of $2s$ linear forms on $z$ to
$$
 \frac{\displaystyle\sum_{\text{pairings }M}\ \prod_{\{a,b\}\in M}
       \langle L_a,L_b\rangle_*}
      {(d+2)(d+4)\cdots(d+2s)} .
$$
Here $L_a$ are the linear forms and the inner product is the dual of the sphere $L^2$ metric on the truncated harmonic space. Finally use
$$
 P_{m,N}(K)=\mathcal A_d[(D-E)^h]-(1-N^{-3})^h D^h .
$$
These are coefficient contractions. No optimization or auxiliary feasibility problem occurs in their definition.

The functional is normalized integration over the unit ball in dimension $d$. Gaussian moments give the sum of pairings by differentiating $\exp(\|t\|^2/2)$. Dividing by the Gaussian radial moment $d(d+2)\cdots(d+2s-2)$ gives spherical averages. Multiplying by $d/(d+2s)$ integrates the radius uniformly in volume. The same argument on the two-sphere gives rational averages of coordinate monomials.

The sum over $b$ is the squared dual norm on $\mathcal H_l$. Thus all basis sums and pairings can be taken using inverse Gram matrices in rational bases of homogeneous harmonic polynomials. Tangential gradients are ambient gradients projected by $I-xx^{\mathsf T}$. The coordinates obey $\Delta x_i=-2x_i$, so the divergences use only polynomial operations. This gives rationality. Orthogonal changes preserve the sum over $i$ and the harmonic norms, proving invariance. The dependence of $D,E$ on $k$ is at most quadratic.

## 2. A weakly closed equation for area

Extend $G$ spectrally to $L^2$. For a candidate density $p\in L^2$, with no sign assumption, consider
$$
 \langle K,p\rangle=1,\qquad
 \nabla p=2p\nabla G(Kp),\qquad \langle p\rangle\ge0 . \tag{1}
$$
The gradient equation is distributional. A solution $u$ of $1-\Delta u=K e^{2u}$ gives (1) with $p=e^{2u}$, since $u-G(Kp)$ is constant. This scalar equation is the conformal change formula for curvature.

Conversely put $v=G(Kp)$. It lies in $H^2$, so $\nabla v\in L^4$ by Sobolev embedding in dimension two. Equation (1) gives $p\in W^{1,4/3}\subset L^4$. Elliptic regularity gives $v\in W^{2,4}\subset C^1$. Thus $\nabla(pe^{-2v})=0$ and $p=c e^{2v}$ on the connected sphere. The integral conditions force $c>0$. Now $u=v+\tfrac12\log c$ solves the curvature equation and is smooth by elliptic regularity.

Testing (1) against all $Y_{lb}\nabla x_i$ suffices. The three gradients resolve the identity on tangent vectors, and spherical harmonic expansions of smooth coefficients converge in $C^1$. The scalar tests after integration by parts are exactly the residuals above with $K$ replacing $k$.

For $p$ of degree at most $n$ the replacement is exact in the truncated tests. Indeed
$$
 \langle p,W\cdot\nabla G(Kp)\rangle
 =-\langle K,p\,G(\operatorname{div}(pW))\rangle.
$$
For $W=Y_{lb}\nabla x_i$ the divergence has degree at most $n+l+1$, since for a homogeneous polynomial $A$ of degree $a$ the tangential derivative $\nabla A\cdot\nabla x_i$ equals $\partial_i A-a x_i A$ on the sphere. Consequently the factor paired with $K$ has degree at most $2n+l+1\le 3n+1$.

On an $L^2$ ball, each full residual is weakly sequentially continuous. Multiplication by smooth $K$ preserves weak convergence and $\nabla G$ is compact into $L^2$ since the spectral norms on degrees $l>0$ tend to zero like $1/l$. The pairing of the weakly converging density with the strongly converging vector field thus converges.

## 3. Bounds on the polynomial average

Let $\|z\|_2\le1$. We have $\|p\|_2\le 2m$ and $\|p\|_\infty\le 2mN$ by the addition identity $\sum_b Y_{lb}^2=q_l$, which follows by rotational invariance and integration. With $a=\|k\|_2$,
$$
 \|\nabla v\|_2\le 2mNa,\qquad
 \|W_{ilb}\|_\infty\le\sqrt{q_l},\qquad
 \|\operatorname{div}W_{ilb}\|_2\le l+3.
$$
The last bound follows from $\|\nabla Y_{lb}\|_2=\sqrt{l(l+1)}$ and the coordinate Laplacian formula.

Put $C_l=12(1+m)^2N(1+a)(l+2)\sqrt{q_l}$. Each $R_{ilb}$ is bounded in absolute value by $C_l$ and changes by at most $C_l t$ under a displacement of $z$ of norm $t$ within the ball. For the latter, the density changes by at most $mt$ in $L^2$ and the potential gradient by at most $mNat$. Subtract the two bilinear terms one factor at a time. The normalization residual has the same bounds with $C_*=3(1+m)(1+a)$. Since
$$
 C_*^2+3\sum_{l=0}^{n} q_l w_l C_l^2
 \le 441(1+m)^4N^2(1+a)^2\le D/2 ,
$$
the ratio $e=E/D$ is between zero and $1/2$ and is Lipschitz with constant at most one on the unit ball.

**Two consequences.**

* If $P_{m,N}\ge0$, at some $z$ in the ball we have $e\le N^{-3}$, by bounding the average by the maximum.
* If some $z_0$ has $e\le \tfrac12 N^{-3}$, then $P_{m,N}\ge0$. The ball of radius $N^{-4}/2$ centered at $(1-N^{-4}/2)z_0$ stays inside the unit ball and lies within $N^{-4}$ of $z_0$. On this smaller ball $e\le\tfrac34 N^{-3}$. The ratio of the average of $(1-e)^h$ to $(1-N^{-3})^h$ is at least
$$
 (N^{-4}/2)^d \exp(h/(4N^3))\ge1 .
$$
Indeed the logarithm of the ratio of the two bases is at least $1/(4N^3)$ by integrating $1/(1-t)$. Also $N^2/4\ge 4\log N+\log 2$ for $N\ge16$.

## 4. Equivalence and a sharp size invariant

For fixed real $m>0$, suppose the tests pass along any unbounded subsequence. The first consequence gives $p_N$ in the ball $\|p_N-m\|_2\le m$ with
$$
 E\le4096(1+m)^4(1+\|K\|_2^2)/N .
$$
Pass to a weakly convergent subsequence in this ball. Every individual residual has positive fixed weight and eventually occurs, so the limit satisfies all the equations in (1). Its mean is nonnegative by the ball constraint. Section 2 now gives a smooth positive density of an actual metric.

Conversely, suppose $p=e^{2u}$ solves (1). For
$$
 m\ge \frac{\langle p,p\rangle}{2\langle p\rangle}
$$
we have $\|p-m\|_2\le m$, and the same holds for $p_n=\Pi_n p$. Hence $p_n$ is allowed in the polynomial average. Its residual $E$ is $O_{p,K}(N^{-2})$ independently of $m$. Indeed $\|p_n-p\|_2\le \|\nabla p\|_2/N$ by the spectral gap above degree $n$. Using the exact truncation identity, keep $K$ untruncated in the residuals. The change in the potential gradient is at most $\|K\|_\infty\|p_n-p\|_2$, and each gradient has norm at most $\|K\|_\infty\|p\|_2$. Subtracting the two factors as before gives an error bounded by a fixed multiple of $(l+2)\sqrt{q_l}/N$ in each test. The chosen weights sum these squared bounds, and the normalization error is also $O_{p,K}(1/N)$ before squaring.

Thus $e\le C(p,K)/((1+m)^4 N^4)$. The second consequence gives eventual passage at this $m$ and passage at every $N\ge16$ after increasing $m$ to a sufficiently large integer. This proves the criterion.

In fact for any real $m>0$ the pass or fail outcome stabilizes. The eventual outcome is passage precisely when some realizing metric has
$$
 \frac{\int e^{4u}\,d\sigma}{2\int e^{2u}\,d\sigma}\le m.
$$
This follows from the subsequence implication and eventual passage just proved. If metrics exist, the infimum of this ratio is attained. Take a minimizing sequence in a common ball and use weak closure of (1) and of the nested balls. In particular the eventual outcomes determine the least possible ratio exactly. The identity between a ball constraint and this ratio is what allows the projection argument at the endpoint.

The criterion applies to smooth functions of either sign and allows zeros. Its necessity does not require compactness of the family of all solutions. As a simple check, for constant $K=c>0$, the mean of $p$ must be $1/c$. Cauchy–Schwarz gives minimum ratio $1/(2c)$, attained by the constant density. For $K\le0$ no positive density satisfies the normalization, hence for each fixed $m$ the tests eventually fail.

On smooth inputs the realizable set is therefore a countable union of closed sets in the relative $L^2$ topology. Each integer $m$ gives an intersection of closed conditions on finitely many moments per test.

## Scope

This is a spectral characterization of the image of the curvature map on the round two-sphere. The tests use unbounded degree and arbitrarily many moments. They need not give simple geometric sufficient conditions, an efficient recognition procedure, or a solution for a prescribed class by a bounded number of checks. The proof uses the standard conformal curvature formula, harmonic analysis of the round sphere, Sobolev embedding and elliptic regularity.

For background see M. T. Anderson, *The Nirenberg problem of prescribed Gauss curvature on the 2-sphere*, and M. Struwe, *Bubbling and topological degeneration in the calculus of variations*. No priority claim is made.
