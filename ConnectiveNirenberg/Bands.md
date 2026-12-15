# Exact spherical curvature witnesses with bounded excess degree

Use the unit round two-sphere with metric $g_0$, normalized area $d\sigma$ and $\Delta=\operatorname{div}\nabla$. Let $V_N$ be the real spherical polynomials of degree at most $N$, the sum of harmonic spaces of degrees $0,\ldots,N$. Write $\Pi_N$ for orthogonal projection onto $V_N$. Use Sobolev norms with squared weight $(1+\ell(\ell+1))^s$ in degree $\ell$ for $H^s$. Define
$$
 F(w)=w^2+w\Delta w-|\nabla w|^2.
$$
For $w>0$ this is the Gaussian curvature of $w^{-2}g_0$.

**Theorem 1.** Suppose $w$ is smooth and positive. There is a nonnegative integer $C$ such that for every sufficiently large $N$ there is a positive $w_N\in V_{N+C}$ with
$$
 \Pi_N F(w_N)=\Pi_N F(w).
$$
The sequence converges to $w$ faster than every inverse power of $N$ in every fixed smooth norm. At $w_N$ the derivative of $\Pi_N F$ from $V_{N+C}$ to $V_N$ is onto. If $DF(w)$ is invertible one can take $C=0$.

**Theorem 2.** Given any smooth real $K$, introduce an integer $m\ge1$ and, for $N\ge1$, the following system in $a\in V_{N+m}$, $b\in V_N$ and $s\in\mathbb R$.
$$
 \Pi_N F(a)=\Pi_N K,\qquad \Pi_N(ab)=1,\qquad
 \|a\|_{H^3}^2+\|b\|_2^2+s^2=m^2. \tag{1}
$$
The following are equivalent.

1. $K$ occurs as the curvature of a smooth metric conformal to $g_0$.
2. For some fixed $m$, (1) has a regular real point for every sufficiently large $N$.
3. For some fixed $m$, (1) has a real point for infinitely many $N$.

Regular means that the derivative in the witness variables has full row rank. The two prescribed moment vectors in (1) are exact. There is no pointwise positivity clause, no residual tolerance and no choice of a frequency multiple depending on the target. The excess degree $m$ and the norm bound are allowed to depend on $K$. This characterization uses an unbounded sequence of finite real algebraic problems.

## 1. Proof of Theorem 2 from Theorem 1

Given a realization $w$, take $a=w_N$ as in Theorem 1. Eventually $a\ge c>0$ uniformly. The map $B\mapsto\Pi_N(aB)$ on $V_N$ is positive definite with smallest eigenvalue at least $c$. Its inverse applied to $1$ gives $b$ with $\|b\|_2\le c^{-1}$. Choose $m$ at least $C$ and sufficiently large that the last equation admits $s>0$ for all these pairs. The derivative is onto by the triangular structure, using the first theorem, invertibility of the compressed multiplication map and $2s\ne0$. This proves the second condition, which implies the third.

Along any unbounded sequence in the third condition, pass to weak limits $a_*$ in $H^3$ and $b_*$ in $L^2$. By compactness we may assume $a\to a_*$ strongly in $C^1$ and $H^2$. Test the first two equations against each fixed harmonic and pass to the limit. This gives
$$
 F(a_*)=K,\qquad a_*b_*=1
$$
almost everywhere. The second equation implies $a_*$ is nowhere zero. Indeed a zero would give $|a_*|\le C' r$ at distance $r$ from that point by the Lipschitz bound. Then $|b_*|^2$ would dominate a positive multiple of $r^{-2}$ almost everywhere nearby, impossible on a surface. Choose the sign of $a_*$ to be positive on the connected sphere, using $F(-a_*)=F(a_*)$. From
$$
 \Delta a_*=\frac{K+|\nabla a_*|^2-a_*^2}{a_*}
$$
and $H^3\subset C^{1,\alpha}$ for $0<\alpha<1$, elliptic regularity gives smoothness. This proves the first condition.

To see the real algebraic content, use rational polynomial bases of the harmonics. Integration of coordinate monomials against normalized area gives rational values by symmetry and the spherical moment formula. Equivalently, divide moments of three independent standard Gaussians by the corresponding even moment of their radius, with odd monomials vanishing. Thus the Gram matrices are rational. The Laplacian and tangential differentiation use rational operations on polynomial restrictions. With the input moments as parameters all equations are quadratic with rational structural coefficients. If the prescribed moments through $N$ are real algebraic numbers, existence of a regular real point implies existence of one with real algebraic coordinates by the transfer principle for real closed fields.

The excess degree in the theorem is bounded independently of $N$. For comparison, using degree $N-1$ for the curvature factor alone gives only $N^2$ variables for $(N+1)^2$ prescribed coordinates, so the derivative could never be onto.

## 2. The linear complement

Write $L=DF(w)$ for the linearization
$$
 Lv=w\Delta v-2\nabla w\cdot\nabla v+(2w+\Delta w)v .
$$
This elliptic operator has index zero from $H^2$ to $L^2$ since it is a compact perturbation of the isomorphism $w(\Delta-1)$. Let $X=\ker L$, $Y=\ker L^*$ with adjoint in the area pairing. Both spaces are smooth by elliptic regularity and have the same finite dimension $k$. Take an orthonormal basis $\phi_1,\ldots,\phi_k$ of $Y$. A crucial identity is
$$
 L(1/w)=2+4|\nabla w|^2/w^2>0 . \tag{2}
$$
Consequently every nonzero element of $Y$ changes sign.

Let $X_N=\Pi_N X$, $Y_N=\Pi_N Y$. For large $N$ these have dimension $k$. Let $Q_N$ be orthogonal projection onto $Y_N$ and $R_N=\Pi_N-Q_N$. Put
$$
 U_N=V_N\cap X_N^\perp,\qquad Z_N=V_N\cap Y_N^\perp,\qquad A_N=R_N L|_{U_N}.
$$
For large $N$ the map $A_N$ is an isomorphism onto $Z_N$ and
$$
 \|v\|_{H^1}\le C_1\|A_Nv\|_{H^{-1}},\qquad
 \|v\|_{H^2}\le C_2\|A_Nv\|_2 \qquad (v\in U_N). \tag{3}
$$
All constants in these estimates are independent of $N$.

In fact $Q_N$ is bounded uniformly on $H^{-1}$ and $L^2$ since the projected basis converges smoothly with Gram matrix tending to the identity. For any $v\in H^1$,
$$
 \langle Lv,\Pi_N\phi_i\rangle
 =\langle Lv,(\Pi_N-I)\phi_i\rangle=o(1)\|v\|_{H^1}.
$$
Thus $\|Q_N Lv\|_2=o(1)\|v\|_{H^1}$. If the first estimate of (3) failed, there would be $N\to\infty$ and $v_N\in U_N$ with unit $H^1$ norm and $A_Nv_N\to0$ in $H^{-1}$. A weak $H^1$ limit along a subsequence solves $Lv=0$ by testing against each fixed harmonic. Since $v_N\perp X$, the limit vanishes and $\|v_N\|_2\to0$. Integration by parts and $w>0$ give
$$
 -\langle Lv_N,v_N\rangle\ge c_0\|\nabla v_N\|_2^2-C_0\|v_N\|_2^2
$$
for some $c_0>0$. The left side tends to zero since $v_N\in V_N$ and $\Pi_N Lv_N\to0$ in $H^{-1}$. This contradicts normalization. Equal dimensions give invertibility. For the second estimate pair $Lv$ with $\Delta v\in V_N$. The leading term is at least $(\min w)\|\Delta v\|_2^2$, and the lower terms cost at most $C\|v\|_{H^1}\|\Delta v\|_2$. Using the first estimate and the bound on $Q_N Lv$ gives the second by spectral expansion.

## 3. Directions just above the cutoff

Assume $k>0$. Define
$$
 P(x)=-2(\phi_1(x),\ldots,\phi_k(x)).
$$
By (2) and finite-dimensional separation, zero lies in the interior of the convex hull of $P(S^2)$. Choose distinct points $x_1,\ldots,x_d$ such that their vectors $P_i=P(x_i)$ already have this property. For instance express the vertices of a sufficiently small cross-polytope about zero as finite convex combinations. The map $B\colon\mathbb R^d\to\mathbb R^k$ with columns $P_i$ is onto and has a strictly positive vector $\beta$ in its kernel. Indeed the cone of its columns is the whole space, so one can add a nonnegative vector to the all-ones vector to make its image zero. Fix a right inverse $S$ of $B$. On a closed ball $|y|\le r$ of sufficiently small positive radius put
$$
 \alpha_i(y)=\sqrt{\beta_i+(Sy)_i},\qquad
 \sum_i\alpha_i(y)^2 P_i=y. \tag{4}
$$
The functions are smooth on a neighborhood of this ball.

We will construct a family $d_N(y)\in V_{N+C}$ for some fixed $C$, with
$$
 R_N L d_N(y)=0,\qquad
 \|d_N\|_{H^1}=O(1),\qquad \|d_N\|_{H^2}=O(N)
$$
uniformly with one parameter derivative. For any preassigned $\eta>0$ we can arrange, by choosing $C$ large enough and then $N$ large enough, that
$$
 \left\|(\langle F(d_N(y)),\phi_j\rangle)_{j=1}^k-y\right\|_{C^1(|y|\le r)}<\eta . \tag{5}
$$
The key is the identity
$$
 \langle F(v),\phi\rangle
 =\int(\phi+\tfrac12\Delta\phi)v^2\,d\sigma-2\int\phi|\nabla v|^2\,d\sigma. \tag{6}
$$
It follows by writing $F(v)=v^2+\frac12\Delta(v^2)-2|\nabla v|^2$. For fixed smooth $\phi$ the right side is a continuous quadratic form on $H^1$.

Choose nonzero smooth real bumps $\chi_i$ supported in disjoint neighborhoods of $x_i$ where $P$ varies by arbitrarily little from $P_i$. For each large degree $l$ take real $L^2$-unit harmonics $Y_{i,l}$ such that, with $\lambda=l(l+1)$,
$$
 \int\chi_i^2|\nabla Y_{i,l}|^2\,d\sigma\ge\lambda\int\chi_i^2\,d\sigma .
$$
This is possible by rotating an arbitrary unit harmonic of degree $l$ separately for each $i$. The rotation average of its squared gradient is the constant $\lambda$. Put
$$
 D_{i,l}=\|\nabla(\chi_iY_{i,l})\|_2,\qquad f_{i,l}=\chi_iY_{i,l}/D_{i,l}.
$$
The triangle inequality bounds $D_{i,l}$ below by $\sqrt{\lambda}\|\chi_i\|_2-\|\nabla\chi_i\|_\infty$, so $\|f_{i,l}\|_2=O(l^{-1})$ and $\|\nabla f_{i,l}\|_2=1$. By disjointness, (4) and (6), the uncorrected family $\sum_i \alpha_i(y) f_{i,l}$ meets (5) with error less than $\eta/3$ for sufficiently small neighborhoods and large $l$. Indeed all cross terms vanish, and the gradient energies are probability measures on the chosen neighborhoods.

Approximate each $\chi_i$ in $C^1$ by a fixed spherical polynomial $p_i$ of degree at most $b$. Replacing $f_{i,l}$ by $g_{i,l}=p_iY_{i,l}/D_{i,l}$ costs arbitrarily little in $H^1$, uniformly for large $l$, by the bound on $D_{i,l}$. Thus the change to the left side of (5) costs less than $\eta/3$ by (6), including one parameter derivative. The degrees of $g_{i,l}$ lie in $[l-b,l+b]$. In fact harmonics of degree below $l-b$ remain of degree below $l$ on multiplication by $p_i$, which proves the lower cutoff by orthogonality.

Choose a spherical polynomial $\widetilde w$ of degree $e$ approximating $w$ in $C^2$, and set
$$
 l=N+b+e+1,\qquad C=2b+e+1.
$$
For $g=g_{i,l}$ we have $\Pi_N DF(\widetilde w)g=0$. Indeed all terms of $DF(\widetilde w)$ are products with $\widetilde w$ or $\Delta\widetilde w$ and Laplacians, using
$2\nabla\widetilde w\cdot\nabla g=\Delta(\widetilde w g)-\widetilde w\Delta g-g\Delta\widetilde w$.
Such terms cannot lower the harmonic degree by more than $e$. Hence
$$
 \|R_N Lg\|_{H^{-1}}\le C'\|w-\widetilde w\|_{C^2}\|g\|_{H^1}
$$
by integration by parts and uniform boundedness of the projections. By (3) we can replace $g$ by $g-A_N^{-1}R_N Lg$ at arbitrarily small cost in $H^1$. The precision for $\widetilde w$ can be set before choosing $l$ since the bounds are uniform in $l$. Use the corrected functions in the sum with coefficients $\alpha_i(y)$ to define $d_N$. This last change costs less than $\eta/3$ in (5). The family lies in $V_{N+C}$ and satisfies the projected linear equation. Its uniform $H^1$ bound gives the asserted $H^2$ estimate by the degree cutoff. This proves (5).

## 4. An exact regular point

Continue first with $k>0$ and choose $\eta<\min(r/4,1/4)$. Put
$$
 t=t_N=\left(e^{-N}+\|(I-\Pi_N)w\|_{H^2}
                  +\sum_{j=1}^k\|(I-\Pi_N)\phi_j\|_{H^2}\right)^{1/4},
 \qquad h_N=\Pi_N w-w .
$$
The positive numbers $t_N$ decay faster than every inverse power by smoothness. For each parameter $y$ set $v=h_N+t d_N(y)+z$, where $z\in U_N$ will solve
$$
 z=-A_N^{-1}R_N\big(Lh_N+F(h_N+t d_N(y)+z)\big). \tag{7}
$$
This is exactly $R_N(F(w+v)-F(w))=0$ since $F$ is quadratic. The polarization of $F$ is bounded from $H^2\times H^2$ to $L^2$ by the surface embeddings $H^2\subset L^\infty$ and $H^1\subset L^4$. Thus (3) makes (7) a contraction in an $H^2$ ball of radius $C'' t^2 N^2$ with sufficiently large fixed $C''$ and then sufficiently large $N$. Indeed the map at zero has size $O(t^4+t^2 N^2)$ and its derivative on the ball is $O(tN)$. The solution depends smoothly on $y$, and differentiating (7) gives $\|\partial_y z\|_{H^2}=O(t^2 N^2)$ since $\|t\partial_y d_N\|_{H^2}=O(tN)$. Consequently $v/t-d_N\to0$ in $H^1$ uniformly with a parameter derivative.

Consider the remaining $k$ equations as a map
$$
 T_N(y)=t^{-2}\big(\langle Lv+F(v),\Pi_N\phi_j\rangle\big)_{j=1}^k .
$$
Replacing $\Pi_N\phi_j$ by $\phi_j$ costs $o(1)$ in $C^1$ because the tails have $L^2$ norm at most $t^4$ and $Lv+F(v)$ is $O(tN)$ in $L^2$ with one parameter derivative. The linear term then vanishes exactly. By (6) the remaining expression differs from the vector in (5) before subtracting $y$ by $o(1)$ in $C^1$. Hence $y\mapsto y-T_N(y)$ takes the closed ball into its interior with Lipschitz constant less than $1/2$. At its fixed point $T_N=0$ and $DT_N$ is invertible.

At that parameter, $w_N=w+v=\Pi_N w+t d_N+z$ gives the desired exact match. To check regularity, the derivative in the directions of $U_N$ maps onto $Z_N$ after $R_N$ projection, since the linearization of (7) in $z$ is invertible. The parameter directions obtained by differentiating the corrected family give zero in $Z_N$ and span the remaining projected coordinates by invertibility of $DT_N$. All of these are variations in $V_{N+C}$. This proves surjectivity.

For $k=0$ set $C=0$, omit the parameter directions and take $d_N=0$. Equation (7) alone supplies the solution and the surjectivity argument on $U_N=V_N$ suffices. In both cases the polynomial correction $t d_N+z$ is rapidly decreasing in $H^2$ and hence in every fixed smooth norm, by spectral cutoff followed by Sobolev embedding. The same decay for the smooth projection tail of $w$ proves convergence and eventual positivity. This finishes Theorem 1.

The construction uses finitely many extra degrees to generate both signs in the missing linearized directions. The constant in this degree allowance depends on the realization. The theorems give no effective bound on the first successful cutoff or on $m$ in terms of the prescribed data.

## 5. A single projective limit

One may remove the unknown integer bound from the criterion. Fix in advance any nonnegative integer sequence $b_N\to\infty$, however slowly. In the real projective space of $V_{N+b_N}\oplus V_N\oplus\mathbb R$, consider the intersection $\mathcal Z_N(K)$ of the homogeneous quadrics
$$
 \Pi_N F(a)=t^2\Pi_N K,\qquad
 \Pi_N(af)=t^2\cdot 1,\qquad [a:f:t]\in\mathcal Z_N(K).
$$
It contains every $[0:f:0]$ with $f\ne0$. Give the three summands the $H^3$, $L^2$ and ordinary Euclidean metrics, respectively. Define
$$
 T_N(K)=\max_{[a:f:t]\in\mathcal Z_N(K)}
   \frac{t^2}{\|a\|_{H^3}^2+\|f\|_2^2+t^2}.
$$
This is the maximum squared sine of the angle to the hyperplane $t=0$. It exists by compactness. Each $T_N$ is a semialgebraic function of the prescribed finite moment vector, by real quantifier elimination applied to its graph on the unit sphere.

**Theorem 3.** For every smooth $K$ the limit exists and satisfies
$$
 \lim_{N\to\infty} T_N(K)=
 \sup_{\substack{w>0\ \mathrm{smooth}\\ F(w)=K}}
 \frac{1}{1+\|w\|_{H^3}^2+\|1/w\|_2^2},
$$
with value zero for an empty family. The supremum is attained whenever the family is nonempty. In particular, realizability is equivalent to a strictly positive limit. This test has a fixed sequence of ambient spaces and no target-dependent bound to choose.

For the lower limit take any smooth positive realization $w$. The lifts $w_N$ in Theorem 1 eventually lie in $V_{N+b_N}$. Choose $f_N$ as in Section 1 by solving $\Pi_N(w_N f_N)=1$. Then $f_N\to1/w$ in $L^2$. Indeed $\Pi_N(1/w)$ has residual tending to zero since $w_N\to w$ uniformly and the projections converge in $L^2$. The inverses are uniformly bounded. Substitution of $[w_N:f_N:1]$ gives the required lower bound.

If the upper limit is positive choose a subsequence attaining it in the limit. Take maximizers and rescale to $t=1$. The resulting pairs are bounded in $H^3\times L^2$, and the compactness argument of Section 1 gives a subsequential weak limit $(w,1/w)$ up to simultaneous sign, with $w$ a smooth positive realization of $K$. Lower semicontinuity of the squared norms bounds the upper limit by the value at $w$. This proves equality and attainment, including the empty-family conclusion by contraposition. Moreover equality forces convergence of the combined norms along this subsequence, so the normalized pairs converge strongly in $H^3\times L^2$.

Thus for an unrealizable target all real projective solutions approach the hyperplane at infinity uniformly. For a realizable target one can approach the limiting maximum using regular points in the affine chart by Theorem 1 and invertibility of the compressed multiplication map. The limit need not provide a certified stopping rule at any finite index.
