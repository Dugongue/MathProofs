# Finite measurements of prescribed Gaussian curvature

On the round two-sphere, any finite list of spherical moments and any finite list of Taylor jets can be matched simultaneously by the Gaussian curvature of a smooth conformal metric, provided the moment tests are linearly independent and the jets are at distinct points. In particular the constant function $-1$, which cannot be such a curvature, cannot be ruled out by any finite collection of these measurements alone.

## 1. The interpolation property

Let $(M,g)$ be a connected closed smooth Riemannian surface. Write $d\sigma$ for its area measure divided by its total area, $K_0$ for its Gaussian curvature, and $\Delta=\operatorname{div}\nabla$. With this sign convention the curvature of $e^{2u}g$ is
$$
 K(u)=e^{-2u}(K_0-\Delta u).
$$
All functions are smooth and real unless specified otherwise. For a finite-dimensional linear space $V\subset C^\infty(M)$ let $\Pi_V$ denote the orthogonal projection in $L^2(d\sigma)$. A jet of order $r$ at $p$ prescribes a Taylor polynomial through degree $r$ in local coordinates there.

**Theorem.** The following are equivalent.

1. The Euler characteristic of $M$ is positive.
2. For every such $V$, every $f\in V$, every finite list of distinct points $p_i$ and every choice of finite jets $J_i$ of orders $r_i$ at these points, there exists $u$ with
$$
 \Pi_V K(u)=f,\qquad j^{r_i}_{p_i}K(u)=J_i\quad\text{for all }i.
$$

Prescribing the projection is equivalent to prescribing arbitrary values of the integrals $\int \phi K(u)\,d\sigma$ for $\phi$ in a basis of $V$, by invertibility of the Gram matrix. No bound is placed on the size of the prescribed values or jet orders.

## 2. The sign obstruction

Set $\kappa=\int K_0\,d\sigma$. Choose $v$ solving
$$
 \Delta v=K_0-\kappa .
$$
The right side has integral zero, so smooth solvability follows from the Poisson equation on a connected closed manifold. For any smooth $w,\phi$, integration by parts gives
$$
 \int \phi K(v+w)\,d\sigma
 =
 \int e^{-2w}
 \left(\kappa\psi+\nabla\psi\cdot\nabla w
                       -2\psi\lvert\nabla w\rvert^2\right)d\sigma ,
 \qquad \psi=e^{-2v}\phi. \tag{1}
$$
In particular, taking $\phi=e^{2v}$ gives
$$
 \int e^{2v}K(v+w)\,d\sigma
 =\int e^{-2w}\left(\kappa-2\lvert\nabla w\rvert^2\right)d\sigma.
$$
Gauss–Bonnet identifies the sign of $\kappa$ with that of the Euler characteristic. If $\kappa\le0$, this single moment cannot take a positive value. This proves necessity. Formula (1) also shows that each measured integral depends continuously on $w$ in the $C^1$ topology.

## 3. Oscillations on a closed surface

Choose finitely many real functions $F_1,\ldots,F_b$ on $M$ such that
$$
 S=\sum_{i=1}^b\lvert\nabla F_i\rvert^2>0
$$
everywhere, and each of $F_i$ and $F_i\pm F_l$ for $i\ne l$ has critical set of area zero.

Here is one construction. Take a finite family of coordinate patches with smaller relatively compact open sets covering $M$. Multiply each local coordinate by a smooth cutoff supported in its patch and equal to one on the smaller set, then extend by zero. The resulting list gives a map $G:M\to\mathbb R^b$ with injective differential everywhere. For each fixed $p$ and each nonzero row $c$ among the coordinate rows and their pairwise sums and differences, the condition $cA\,dG_p=0$ cuts out a proper linear subspace of the real $b\times b$ matrices $A$. By Fubini, almost every matrix gives an exceptional set of points of area zero for each of the finitely many rows. Take such an invertible matrix and put $F=AG$. On the round unit sphere one can simply use the three ambient coordinates, for which $S=2$ and every nonzero linear combination has just two critical points.

For any of the resulting phases $\theta=2F_i,F_i\pm F_l$ with $i\ne l$, we have
$$
 \int b_0 e^{\mathrm{i}j\theta}\,d\sigma\longrightarrow0
 \quad(j\to\infty)
 \qquad\text{for each }b_0\in L^1(d\sigma). \tag{2}
$$
Indeed off the null critical set $\theta$ is locally a coordinate. By Fubini in countably many such charts the pushforward of $b_0\,d\sigma$ is absolutely continuous on the line. Apply the Riemann–Lebesgue lemma. Convergence is uniform on each compact set of amplitudes in $L^1$, by a finite net and the integral bound $\|b_0\|_1$.

Now suppose $\kappa>0$. Fix the specified $V,f$. Choose $\lambda>0$ small enough that $\kappa-e^{2v}\lambda f>0$ everywhere. Take a closed $L^2$ ball $D$ of radius $\epsilon>0$ in $V$ centered at $\lambda f$ on which $\kappa-e^{2v}h>0$ for every $h\in D$. This is possible by finite dimensionality and compactness of $M$. Define
$$
 a_h=\sqrt{\frac{\kappa-e^{2v}h}{S}},\qquad
 w_{j,h}=\frac{a_h}{j}\sum_{i=1}^b\cos(jF_i).
$$
We claim that
$$
 \sup_{h\in D}\|\Pi_V K(v+w_{j,h})-h\|_2\longrightarrow0 . \tag{3}
$$

The amplitudes $a_h$ vary continuously in every fixed smooth norm over the compact ball. Thus $w_{j,h}\to0$ uniformly and
$$
 \nabla w_{j,h}=-a_h\sum_i\sin(jF_i)\nabla F_i+O(j^{-1})
$$
uniformly. The gradients stay bounded. In (1) replacing $e^{-2w_{j,h}}$ by one therefore costs a uniformly vanishing error for each fixed $\phi$. The term linear in the gradient then has integral $-\int w_{j,h}\Delta\psi\,d\sigma$, which tends uniformly to zero. In the quadratic term, (2) and the product identities for sines replace every $\sin^2(jF_i)$ by $1/2$ and remove the mixed terms, with uniformly vanishing error after integration. The amplitudes in these integrals belong to compact subsets of $L^1$ by the continuous dependence on $h$. Consequently
$$
 \int\phi K(v+w_{j,h})\,d\sigma
 =\int\psi(\kappa-a_h^2 S)\,d\sigma+o(1)
 =\int\phi h\,d\sigma+o(1).
$$
Using an orthonormal basis of $V$ gives (3).

## 4. Exact jets at negligible cost to the moments

Choose a single large $j$ making the error in (3) smaller than $\epsilon/3$. Write $u_h=v+w_{j,h}$. We first modify this family to prescribe the jets $\lambda J_i$ of its curvature. The index $j$ stays fixed during this step.

At one prescribed point use normal coordinates $x=(x_1,x_2)$. Keep the value and first derivatives of $u_h$ unchanged. For $r=0,\ldots,r_i$, suppose all Taylor terms of the curvature below degree $r$ are already correct. Adding a homogeneous polynomial $P$ of degree $r+2$ to the conformal exponent changes the degree-$r$ term of the curvature by exactly
$$
 -e^{-2u_h(p_i)}(\partial_1^2+\partial_2^2)P .
$$
Indeed lower orders do not change, since only the constant principal coefficients of the Laplacian and the constant factor of the exponential can enter at degree $r$. The displayed map is onto the homogeneous polynomials of degree $r$. For example, in the complex coordinates $z=x_1+ix_2,\bar z=x_1-ix_2$, the Euclidean Laplacian sends
$$
 \frac{z^{a+1}\bar z^{b+1}}{4(a+1)(b+1)}
 \quad\text{to}\quad z^a\bar z^b .
$$
Taking real parts gives a real right inverse on real polynomials. Thus each successive correction can be chosen continuously in $h$.

The resulting correction polynomials at all the prescribed points start at degree two. Their coefficients are bounded uniformly for $h\in D$. Multiply each by a smooth cutoff equal to one around the point and supported in a coordinate ball of radius $\delta$, with first derivatives bounded by $C/\delta$. The supports can be taken disjoint. The corrections preserve their prescribed Taylor effects and their combined $C^1$ norm is $O(\delta)$ uniformly in $h$, since on each ball the polynomial and its first derivatives are $O(\delta^2)$ and $O(\delta)$ respectively. Denote the corrected family by $\widetilde u_h$.

By (1) the effect on the projected curvature tends uniformly to zero as $\delta\to0$, using the common $C^1$ bound on $u_h$. Choose $\delta$ sufficiently small. We now have
$$
 j^{r_i}_{p_i}K(\widetilde u_h)=\lambda J_i,\qquad
 \|\Pi_V K(\widetilde u_h)-h\|_2<\epsilon
 \quad (h\in D).
$$

## 5. Exact moments and adaptive measurements

The continuous map
$$
 h\longmapsto h+\lambda f-\Pi_V K(\widetilde u_h)
$$
takes $D$ into itself. Brouwer's fixed point theorem gives an $h$ with $\Pi_V K(\widetilde u_h)=\lambda f$. Finally set
$$
 u=\widetilde u_h+\tfrac12\log\lambda.
$$
Adding this constant divides the curvature by $\lambda$, giving exactly the desired projection and all specified jets. This proves the theorem.

**Adaptive consequence.** On a surface of positive Euler characteristic, suppose a deterministic test has access to an unknown smooth function only by asking for integrals against smooth functions and finite jets. Each measurement may depend on all earlier answers. Every finite transcript arising from a smooth function also arises from an actual conformal curvature.

Indeed, take the span of all the test functions that occurred and project the original input to that span. At each queried point take its highest queried jet, including lower orders. The theorem realizes these data simultaneously. Induction over the transcript then gives the same next measurement and answer at every step, including the same stopping decision.

Thus no sound test in this model can certify nonrealizability after finitely many measurements on any input. In particular, the negative constant on the round sphere fails the curvature equation by Gauss–Bonnet, but every finite transcript it produces is shared with a realizable function. The argument gives a realizing metric separately for each finite transcript. It places no uniform bound on the conformal exponent as the transcript grows.
