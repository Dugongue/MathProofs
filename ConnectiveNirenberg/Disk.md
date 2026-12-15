# Sharp projective decay by comparison on a punctured disk

For smooth strictly negative $K$ on the round unit sphere, the original third-order projective score in [Negative](Negative.md) satisfies
$$
 T_N^{(3)}(K)\lesssim_K N^{-2/3}.
$$
Together with the affine example of Section 3 there, this gives $T_N^{(3)}(-1)\asymp N^{-2/3}$. We use the curvature polynomial $F(v)=v^2+v\Delta v-|\nabla v|^2$ with $\Delta=\operatorname{div}\nabla$.

The key is to control the length scale of a zero curve. The borderline Sobolev estimate alone permits a logarithmic loss. A putative curve bending too rapidly has a circular limit under rescaling. The two possible behaviors outside this circle contradict comparison with explicit hyperbolic metrics.

## 1. Smoothing preserves the curvature bounds

In the affine chart let
$$
 \Pi_N F(a)=\Pi_N K,\qquad \Pi_N(ab)=1,\qquad
 m^2=1+\|a\|_{H^3}^2+\|b\|_2^2 .
$$
As the score is $m^{-2}$, we need only consider $N\to\infty$ with $m\le N^{1/3}$. Use the positive polynomial convolution $J$ of [Negative, Section 1](Negative.md) and set $v=Ja$. The $H^3$ norm of $v$ is at most $m$ since $J$ commutes with the Laplacian and contracts $L^2$. Equation (4) of that note gives
$$
 \|F(v)-JK\|_\infty=o(1).
$$
Indeed $JF(a)=JK$, the errors in the two derivative terms are bounded by $C m^2(N^{-5/6}+N^{-2}\log(eN))$, and $J(a^2)-v^2=O(m^2/N^2)$ by the Lipschitz bound on $a$ and the second kernel moment. Thus $F(v)\to K$ uniformly, and for fixed $\kappa,M>0$ we have
$$
 -M\le F(v)\le-\kappa<0. \tag{1}
$$
The function $v$ changes sign by the minimum principle applied to either sign. Its gradient magnitude on its zeros lies in $[\sqrt\kappa,\sqrt M]$ by (1).

Use stereographic coordinates $z$ centered at any zero, so that the round metric is $\lambda(z)^2|dz|^2$ with $\lambda(z)=2/(1+|z|^2)$. Set $u=v/\lambda$. Then
$$
 u\Delta_{\rm flat}u-|Du|^2=F(v) \tag{2}
$$
since both sides are the curvature of $|dz|^2/u^2$ where $u\ne0$. Equality extends across the zeros by continuity. At the origin $|Du(0)|\in[\sqrt\kappa,\sqrt M]$. The Euclidean $H^3$ norm of $u$ on the unit disk is at most $C m$ by the equivalence of local and spectral Sobolev norms, uniformly under rotations.

## 2. The only possible limit at a smaller scale

We claim there exists $c=c_K>0$ such that in these charts, at every zero for all sufficiently large $N$,
$$
 |Du(z)-Du(0)|\le\sqrt\kappa/4\qquad (|z|\le c/m). \tag{3}
$$
Suppose otherwise. Along a sequence, let $r_j$ be the first radius at which the maximum gradient difference on the closed disk reaches $\sqrt\kappa/4$, with $r_j m_j\to0$. Write
$$
 U_j(y)=u_j(r_j y)/r_j .
$$
On each fixed disk the $L^2$ norm of the third derivatives is bounded by $C r_j m_j\to0$. The $C^1$ norms on the unit disk are bounded, since $U_j(0)=0$ and the gradient is bounded there by the choice of $r_j$. Hence a subsequence converges in $C^1$ on every compact disk to a polynomial $Q$ of degree at most two. In detail, on each fixed larger disk subtract a quadratic polynomial matching the averages of the second derivatives, first derivatives and value in succession. Poincaré's inequality iterated three times gives a remainder tending to zero in $H^3$, hence in $C^1$. The polynomial coefficients are bounded by the bound on the unit disk, and the limits agree on overlaps.

The limiting polynomial has $Q(0)=0$, $DQ(0)\ne0$ and a nonzero Hessian by the gradient oscillation on the unit disk. Taking the zero centers to converge to a sphere point $p$, (2) and uniform convergence of the curvatures give
$$
 Q\Delta_{\rm flat}Q-|DQ|^2=K(p)<0.
$$
Indeed the left hand side evaluated on $U_j$ equals the left hand side of (2) at $r_j y$. Passage to the limit is valid in distributions using $\Delta_{\rm flat}(U_j^2)/2-2|DU_j|^2$.

Write $A=D^2 Q$, $g=DQ(0)$. The linear term of the equation says $((\operatorname{tr} A)I-2A)g=0$. A trace-free symmetric two-by-two matrix with nontrivial kernel vanishes. Thus $A$ is a nonzero scalar matrix. After reversing signs if needed and completing the square,
$$
 Q(y)=c_0(|y-y_0|^2-R^2),\qquad c_0,R>0.
$$
In the translated coordinate $w=y-y_0$, write $V_j(w)=U_j(w+y_0)$. For large $j$ these functions are negative on $|w|\le R/2$ and positive on $2R\le|w|\le H$ for each fixed $H>2R$, with the starting index allowed to depend on $H$.

## 3. Two comparison arguments

Regard $w$ as a complex coordinate on the sphere minus infinity. A signed factor $V$ defining the metric $|dw|^2/V^2$ transforms under a holomorphic coordinate change $w=w(\zeta)$ to $V(w(\zeta))/|w'(\zeta)|$. In particular its sign and the ratio of two factors are intrinsic. The factors $V_j$ extend smoothly in the reciprocal chart at infinity by their definition from smooth spherical functions. In that chart, at infinity, their values have absolute value
$$
 \left|\lim_{|w|\to\infty}\frac{V_j(w)}{|w|^2}\right|
 =\frac{r_j}{2}|v_j(\text{antipode of the center})|
 \le C r_j m_j\to0 . \tag{4}
$$

Where $V_j>0$ and a positive comparison factor $B$ has curvature $-1$, in any conformal coordinate we have
$$
 \Delta_{\rm flat}\log(V_j/B)
 =\mathcal K_j/V_j^2+1/B^2,\qquad -M\le\mathcal K_j\le-\kappa .
$$
Here $\mathcal K_j$ denotes the transformed curvature from (1). Thus a local maximum of the ratio cannot exceed $\sqrt M$, and a local minimum cannot be below $\sqrt\kappa$.

Suppose first, along a subsequence, that $V_j$ has a zero $w_j$ in $|w|\ge2R$, allowing infinity. Necessarily $w_j\to\infty$. Map the exterior of $|w|\le R/2$ to the unit disk by $\zeta=R/(2w)$, and set $\zeta_j=R/(2w_j)$, understood as zero at infinity. The automorphism
$$
 \psi_j(\zeta)=\frac{\zeta-\zeta_j}{1-\overline{\zeta_j}\zeta}
$$
takes this puncture to zero. In the coordinate $\eta=\psi_j(\zeta)$ the comparison factor
$$
 B(\eta)=|\eta|\log(1/|\eta|)
$$
has curvature $-1$ by direct differentiation on $0<|\eta|<1$. On the positive set of $V_j$ in this disk the ratio to $B$ extends by zero at ordinary nodal boundary points. It tends to zero also at the puncture because the smooth transformed numerator vanishes there and is $O_j(|\eta|)$. The positive set stays away from the outer circle since $V_j<0$ on $|w|=R/2$. Therefore its positive maximum is attained in the interior, and $V_j/B\le\sqrt M$ throughout the positive set.

At each fixed finite $w$ with $|w|>2R$, the comparison factor in the $w$ coordinate tends to
$$
 \frac{|\zeta|\log(1/|\zeta|)}{|d\zeta/dw|}
 = |w|\log(2|w|/R),
$$
since $\psi_j$ tends to the identity. Passing to the limit gives
$$
 c_0(|w|^2-R^2)\le\sqrt M\,|w|\log(2|w|/R)
$$
for every such $w$, impossible for large $|w|$.

The remaining possibility is that eventually $V_j>0$ throughout $|w|\ge2R$, including infinity. Compare on $|w|>2R$ with
$$
 B(w)=\frac{|w|^2-4R^2}{4R},
$$
which has curvature $-1$ and is smooth positive at infinity in the reciprocal chart. The ratio tends to infinity at the boundary circle, so its minimum is at least $\sqrt\kappa$. At infinity the comparison factor equals $1/(4R)$, contradicting (4). This proves (3).

## 4. Returning to the reciprocal equation

Write $\Lambda=\sqrt{\log(eN)}$. Estimate (1) of [Negative](Negative.md), the kernel moments and rotational symmetry imply
$$
 \|a-v\|_\infty\lesssim m\Lambda/N^2,\qquad
 \|\nabla(a-v)\|_\infty\lesssim m\Lambda/N .
$$
For the first, subtract the linear Taylor term along each radial geodesic. It averages to zero on every circle and the remainder at distance $r$ is bounded by $C m\Lambda(r^2+r/N)$ by the gradient modulus. For the second, use the same modulus on the rotation derivatives, which commute with $J$. Thus at a zero of $v$ we have $|a|\lesssim m\Lambda/N^2$ and $|\nabla a|\lesssim_K 1$. Squaring the Taylor bound about this center and averaging gives
$$
 J(a^2)\lesssim_K N^{-2}+m^2\Lambda^2/N^4\lesssim_K N^{-2}
$$
there. It follows from $J(ab)=1$ that $J(b^2)\gtrsim_K N^2$ at every zero of $v$.

Orient the first stereographic coordinate along $Du(0)$. By (3), on a centered square of side $c'/m$ the first partial derivative is at least $3\sqrt\kappa/4$ and the second has absolute value at most $\sqrt\kappa/4$. Thus the zero set of $u$, equivalently of $v$, contains a graph over an interval of length comparable to $1/m$ in the second coordinate. This follows by monotonicity and opposite signs at the horizontal endpoints. On this fixed small chart distances are comparable to Euclidean distances, so the integral of the convolution kernel along the graph in this parameter is bounded by $C N$ for any kernel center on the sphere. Indeed the portion inside a ball of radius $r$ has parameter length at most $C r$ by the diameter bound. Use the kernel estimate $C N^2(1+Nr)^{-8}$ on the radius $1/N$ ball and the successive doubled annuli.

Integrating the lower bound on $J(b^2)$ along the graph now yields
$$
 N^2/m\lesssim_K N\|b\|_2^2\le Nm^2.
$$
Hence $m^3\gtrsim_K N$, as claimed.
