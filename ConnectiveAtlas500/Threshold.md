# A sharp Sobolev threshold for curvature measurements

Equip the round unit sphere with normalized area $d\sigma$ and write $\Delta=\operatorname{div}\nabla$. For a smooth conformal exponent $u$ define the area density $p$ and curvature $H$ by
$$
 p=e^{2u},\qquad H=p^{-1}(1-\Delta u).
$$
Write $\Pi_N$ for projection onto spherical harmonics of degrees at most $N$. We use the norms
$$
 \|F\|_{H^t}^2=\sum_{\ell\ge0}(1+\ell(\ell+1))^t\|F_\ell\|_2^2,
$$
where $F_\ell$ denotes the degree-$\ell$ component. Fix $M>0$ and let $\mathcal C_M$ consist of curvatures of smooth exponents with $p\le M$ everywhere. There is no prescribed lower bound on $p$.

**Theorem.** Among smooth targets, the closure of $\mathcal C_M$ in $H^{-s}$ equals $\mathcal C_M$ for $0\le s\le1$. For $s>1$ it contains every smooth function. In the latter case the approximants can also agree exactly with the target through harmonic degree $N$ as $N$ tends to infinity.

More quantitatively, fix a smooth $K\notin\mathcal C_M$ and put
$$
 \delta=\inf_{H\in\mathcal C_M}\|H-K\|_{H^{-1}},\qquad
 L_N=\sqrt{1+(N+1)(N+2)}.
$$
Then $\delta>0$. For any $H\in\mathcal C_M$ with $\Pi_N H=\Pi_N K$,
$$
 \|H-K\|_{H^{-s}}\ge\delta L_N^{1-s}
 \qquad(0\le s\le1).
$$
There are such approximants with $\|H-K\|_2=O_{K,M}(N)$, so the lower bound has the right order throughout this interval. Even for $s>1$ the rate $N^{1-s}$ is optimal among sequences with this linear $L^2$ growth bound. The upper construction uses the companion result in [Completion](Completion.md).

## 1. Closedness at the endpoint

Let $H_j\in\mathcal C_M$ tend in $H^{-1}$ to a smooth $K$, with corresponding $u_j,p_j$. Integration by parts gives
$$
 \langle H_j,p_j^3\rangle
 =\int p_j^2(1-\Delta u_j)\,d\sigma
 =\|p_j\|_2^2+\|\nabla p_j\|_2^2
 =\|p_j\|_{H^1}^2 .
$$
Indeed $\nabla p_j=2p_j\nabla u_j$. By the density bound,
$$
 \|p_j^3\|_{H^1}\le3M^2\|p_j\|_{H^1},\qquad
 \|p_j\|_{H^1}\le3M^2\|H_j\|_{H^{-1}} .
$$
Pass to a subsequence converging weakly in $H^1$ and strongly in $L^2$ to $p$ with $0\le p\le M$ almost everywhere. From $\langle H_j,p_j\rangle=1$ we obtain $\langle K,p\rangle=1$ by duality.

Let $G$ be the self-adjoint inverse of $-\Delta$ on mean-zero functions, extended by zero on constants. For each smooth tangent vector field $W$ put
$$
 b_j=G(\operatorname{div}(p_j W)).
$$
These functions are bounded in $H^2$ by the $H^1$ bound on $p_j$ and elliptic regularity. Hence $b_j$ are bounded in $L^\infty$ on this surface. The product rule and $p_j\le M$ give a uniform $H^1$ bound on $p_j b_j$. In particular
$$
 \langle H_j-K,p_j b_j\rangle\longrightarrow0 .
$$
Since $u_j-G(H_jp_j)$ is constant, integration by parts and self-adjointness yield
$$
 \int p_j W\cdot\nabla u_j\,d\sigma
 =-\langle H_j,p_j b_j\rangle
 =\int p_j W\cdot\nabla G(Kp_j)\,d\sigma+o(1).
$$
The last integral converges by strong $L^2$ convergence of $p_j$ and continuity of $\nabla G$ on $L^2$. Passing to the limit in $\nabla p_j=2p_j\nabla u_j$ therefore gives
$$
 \nabla p=2p\nabla G(Kp)
$$
in distributions.

As in [Curvature, Section 2](Curvature.md), these identities recover a smooth conformal metric. Indeed $v=G(Kp)$ belongs to $W^{2,4}$ since $p$ is bounded. Thus $pe^{-2v}$ has zero weak gradient, so $p=c e^{2v}$ on the connected sphere. Normalization and nonnegativity force $c>0$. Elliptic regularity now gives smoothness, and $u=v+\tfrac12\log c$ realizes $K$ with $p\le M$. This proves the endpoint assertion and hence closedness among smooth targets in every stronger norm under consideration.

For $K\le0$ there is an explicit distance estimate. With $R=H-K$, positivity gives $\langle R,p\rangle\ge1$ and $\langle R,p^3\rangle\ge\|p\|_{H^1}^2$. The preceding bounds then imply
$$
 1\le\|R\|_{H^{-1}}\|p\|_{H^1}
 \le 3M^2\|R\|_{H^{-1}}^2 .
$$

## 2. Matching moments and jets

For $\Pi_N R=0$ the spectral definition gives
$$
 \|R\|_{H^{-1}}\le L_N^{s-1}\|R\|_{H^{-s}}\quad(0\le s\le1),
 \qquad
 \|R\|_{H^{-s}}\le L_N^{-s}\|R\|_2\quad(s\ge0).
$$
The first inequality proves the claimed lower bound. For the upper bound choose a constant $c>0$ with $c^2>\max K$ and $c^{-2}<M$. The construction in [Completion](Completion.md) supplies for all sufficiently large $N$ smooth positive $w_N=e^{-u_N}$ with
$$
 \|w_N-c\|_\infty=O(N^{-1}),\qquad
 \Pi_N H_N=\Pi_N K,\qquad
 \|H_N\|_\infty=O(N).
$$
The strict choice of $c$ gives $w_N^{-2}<M$ for large $N$. The second spectral inequality proves the upper bounds, including convergence for $s>1$. If $K\notin\mathcal C_M$, then for $s>1$ interpolation gives
$$
 \delta\le\|R\|_{H^{-1}}\le
 \|R\|_2^{1-1/s}\|R\|_{H^{-s}}^{1/s}.
$$
Under $\|R\|_2=O(N)$ this supplies the matching lower order $N^{1-s}$.

**Additional measurements.** For each $N$ one may impose arbitrary finite curvature jets at finitely many distinct points while retaining exact low harmonics and the linear $L^2$ upper bound. The number of points, orders and prescribed values may vary with $N$.

Indeed perform the local corrections of [Probes, Section 4](Probes.md) on the parameter family in the smooth construction of [Completion](Completion.md), before its Brouwer step. Fix $N$ first. The family of exponents depends continuously in smooth norms on a compact parameter ball. A change of degree $r+2$ in the Taylor expansion of $u$ changes the degree-$r$ curvature term by its Euclidean Laplacian in normal coordinates times $-e^{-2u}$ evaluated at the center. This map is onto and preserves all lower terms. The resulting corrections start at order two. After cutoff in disjoint disks of radius $\eta$, the changes in $u$, its first derivatives and its second derivatives are $O_N(\eta^2)$, $O_N(\eta)$ and $O_N(1)$, uniformly on the parameter ball. Here the constants can depend on the full prescribed data at this $N$.

The curvature change is therefore $O_N(1)$ on a set of area $O_N(\eta^2)$, giving $L^2$ cost $O_N(\eta)$. Choose $\eta$ small enough to preserve the strict density bound and make this cost at most $N^{-4}$. Orthogonal projection does not increase that cost. In the normalization with parameter radius $N^{-2}$ and uncorrected fixed-point map bounded by $3N^{-2}/4$, the corrected map still takes the ball into itself for large $N$. Continuity and Brouwer give exact moments, and the assigned jets hold throughout the corrected family. The corrections can depend on $N$ without a common radius. They need not retain polynomiality of $w_N$ or linear growth in the supremum norm of curvature.

## 3. Why an upper density bound matters

With no density bound even $L^2$ convergence to the impossible constant $-1$ is possible, including exact agreement in any specified finite band of harmonics. Use the height coordinate $x$ on the unit sphere and put
$$
 w_\epsilon=\sqrt{x^2+\epsilon^2},\qquad
 \mathcal G(w)=w^2+w\Delta w-\lvert\nabla w\rvert^2 .
$$
For $\epsilon>0$, $\mathcal G(w_\epsilon)$ is the curvature of $w_\epsilon^{-2}g_0$. Since $\Delta x=-2x$ and $\lvert\nabla x\rvert^2=1-x^2$,
$$
 \mathcal G(w_\epsilon)
 =-1+\epsilon^2+\frac{2\epsilon^2(1-x^2)}{x^2+\epsilon^2}
 \longrightarrow -1\quad\text{in }L^2
$$
by dominated convergence. The density reaches $\epsilon^{-2}$ at the equator.

Fix $N$. We can correct all moments through degree $N$ by small smooth changes in $w_\epsilon$ supported in the cap $x>1/2$. There the limiting function is $x$, and the derivative of $\mathcal G$ at $x$ is
$$
 Lh=x\Delta h-2\nabla x\cdot\nabla h .
$$
The map $\Pi_N L$ from smooth functions compactly supported in this cap onto the truncated harmonic space is surjective. Otherwise some nonzero polynomial restriction $\phi$ of degree at most $N$ satisfies
$$
 L^*\phi=x\Delta\phi+4\nabla x\cdot\nabla\phi-6x\phi=0
$$
on the cap, hence everywhere by analyticity. Let $\ell$ be the highest harmonic degree present and let $A_\ell$ be the corresponding nonzero homogeneous harmonic polynomial in three ambient variables $X$. The degree-$(\ell+1)$ harmonic component of $L^*\phi$ is $-(\ell+2)(\ell+3)$ times the top harmonic component of $x A_\ell$, by the formula $\nabla x\cdot\nabla A_\ell=\partial_x A_\ell-\ell x A_\ell$ on the sphere. This component is nonzero. Otherwise the harmonic decomposition of homogeneous polynomials implies that $\lvert X\rvert^2$ divides $xA_\ell$. This irreducible quadratic cannot divide $x$, and no nonzero harmonic homogeneous polynomial is its multiple, again by uniqueness of harmonic decomposition.

Choose a finite family of cap-supported smooth functions $h_i$ whose projected derivatives form a basis. The map
$$
 (\epsilon,t)\longmapsto
 \Pi_N\left(\mathcal G\left(w_\epsilon+\sum_i t_i h_i\right)
                       -\mathcal G(w_\epsilon)\right)
$$
extends smoothly through $\epsilon=0$ because the difference only involves the cap. Its derivative in $t$ is invertible at $(0,0)$. The implicit function theorem allows any sufficiently small target vector for this difference at small $\epsilon$. In particular choose $-\Pi_N(\mathcal G(w_\epsilon)+1)$, which tends to zero. The resulting coefficients tend to zero, the corrected function stays positive, and the curvature changes by a quantity tending to zero in $L^2$. The equator is unchanged.

Taking $\epsilon$ separately small enough for successive $N$ gives exact matching through degree $N$ and error tending to zero. Gauss–Bonnet still excludes $-1$ itself. This example distinguishes the closedness theorem with fixed density bound from the unrestricted interpolation problem.
