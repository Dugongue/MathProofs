# Computing bounded windows of Lipschitz mapping-space persistence

Let $(X,A)$ be a finite piecewise Euclidean simplicial pair, let $Y$ be a finite piecewise Euclidean simplicial complex, and let $g\colon A\to Y$ be simplicial after a specified triangulation. Use intrinsic metrics on connected components. Write $M_L$ for the space of maps extending $g$ which are $L$-Lipschitz on each component, with the uniform topology.

**Theorem.** There is a constant $\lambda\ge1$ depending on the triangulations and metrics with the following property. For every $T>0$ there is a compact semialgebraic space with a continuous semialgebraic height whose sublevel sets $S_L$, together with $M_L$, admit compatible maps
$$
M_L\longrightarrow S_{\lambda L},\qquad S_L\longrightarrow M_{\lambda L}.
$$
These maps and their composition identities hold whenever the indicated source and shifted target scales belong to the window through $T$. The composite from $S_L$ is the inclusion into $S_{\lambda^2 L}$. The composite from $M_L$ is homotopic to the inclusion into $M_{\lambda^2 L}$ relative to $A$. If the simplex metrics, prescribed simplicial input, and $T$ are algebraic, the construction and a rational $\lambda$ are effective. For fixed $X,Y$ the construction uses $O((1+T)^{\dim X})$ real coordinates. The semialgebraic model yields computable bounds on persistent ranks over $\mathbb Q$ throughout the window.

This applies to all finite polyhedral targets and to entire relative mapping spaces. In particular, it needs no algorithm that enumerates the homotopy classes of maps into $Y$. The fixed multiplicative error is independent of the scale $T$ and the homological degree. On the logarithmic filtration it is an additive error $\log\lambda$. [Block–Manin–Weinberger, arXiv v2, §2.4](https://arxiv.org/html/2505.16907v2#S2.SS4)

## A finite piecewise rational neighborhood retraction

Embed $Y$ simplicially into the full standard simplex $\Delta$ on its vertices and write $P$ for its image. The embedding has a computable Lipschitz bound $B$ between intrinsic metrics. Its inverse is piecewise affine and has a computable intrinsic Lipschitz bound $B'$. In particular, a rectifiable curve in $P$ becomes a curve in $Y$ of length at most $B'$ times its Euclidean arc length. These bounds follow from the finitely many affine bounds on the simplices and the definition of the polyhedral length metrics.

The subdivision $\mathrm{sd}\,P$ is a full subcomplex of $\mathrm{sd}\,\Delta$, since subdivided simplices are flags of faces. If $\ell_v$ is the globally defined piecewise affine barycentric coordinate of the vertex $v$ in $\mathrm{sd}\,\Delta$, set
$$
a(z)=\sum_{v\in\mathrm{sd}\,P}\ell_v(z),\qquad
b(z)=\sum_{v\in\mathrm{sd}\,P}\ell_v(z)v,\qquad
r(z)=\frac{b(z)}{a(z)}.
$$
Where $a(z)>0$, fullness gives $r(z)\in P$. On $P$, $r$ is the identity. On the convex ambient simplex the functions $a,b$ are Euclidean Lipschitz, since one can split line segments across simplices to use the maximum affine slope. Choose computable positive rational upper bounds $B_a,B_b$ for those slopes and $\rho>0$ so that $\rho B_a\le 1/2$. Points within $\rho$ of $P$ have $a\ge1/2$. Because $\lVert b(z)\rVert\le a(z)$, on $a\ge1/2$ one has
$$
\lVert r(z)-r(z')\rVert
\le 2\lVert b(z)-b(z')\rVert+2|a(z)-a(z')|.
$$
Consequently the retraction followed by the inverse map into $Y$ sends every rectifiable path in this tube to a path of length bounded by $D$ times its Euclidean length, with $D=2B'(B_a+B_b)$.

## Mesh, placement filtration, and homotopies

Choose compatible shape-regular subdivisions $X_m$ respecting $A$ with mesh at most $B_0/m$ and inverse edge matrices on each nonzero-dimensional subsimplex of operator norm at most $B_1m$. This can be done with the denominator-$m$ edgewise subdivision. To see the shape and face properties, order the original vertices globally and express each simplex as $0\le t_1\le\cdots\le t_d\le1$ in cumulative barycentric coordinates. Triangulate the $1/m$ grid by ordering the fractional parts of the coordinates. The ordered region is a union of grid simplices, dropping an end coordinate or identifying two adjacent coordinates gives its matching face grids, and there are finitely many inverse edge matrices up to the scale $m$. Transport through the affine maps onto the original simplices. The vertex count is $O(m^{\dim X})$.

For a placement $z=(z_v)$ of all vertices $v$ of $X_m$ in $P$, let $I_mz$ be the simplexwise affine interpolant in $\Delta$. Require the exact $g$-values at the vertices of $A$. Define $S_L$ by the further condition that every affine operator norm of $I_mz$ be at most $L$, using the original Euclidean source metric on each simplex. This is a compact semialgebraic filtration. More explicitly the underlying compact placement space is the appropriate product of copies of $P$ with fixed coordinates at boundary vertices. Its height is the maximum of the simplex operator norms, with height zero if all simplices are zero-dimensional. On a simplex with source Gram matrix $Q$ and target edge Gram matrix $H(z)$, the bound is exactly
$$
L^2Q-H(z)\succeq0,
$$
equivalently the nonnegativity of all its principal minors for $L\ge0$. Thus the height is continuous semialgebraic and all level comparisons have an effective formula.

For a map $f\in M_L$, use the standard embedding to regard $f$ as a map to $P$, and let $Ef$ be its vector of samples. Each target edge in the sampled simplex has norm at most $BLB_0/m$. Multiplying its edge matrix by the source inverse edge matrix bounds its operator norm by $C_XL$, with an effectively bounded constant $C_X$ independent of $m,L$. The convex weights also give
$$
\lVert I_mEf-f\rVert_\infty\le BLB_0/m .
$$
Choose a rational
$$
\lambda\ge\max\bigl(1,C_X,D,D\max(B,C_X)\bigr),
\qquad
m\ge\max\bigl(1,B_0\lambda^2T\max(1,B)/\rho\bigr).
$$
Evaluation gives the first map $M_L\to S_{\lambda L}$. For $z\in S_L$ the interpolant stays within $LB_0/m$ of $P$, by comparison within each simplex to one of its vertices. So $z\mapsto r(I_mz)$, followed by the inverse embedding, gives $S_L\to M_{\lambda L}$. The Lipschitz bound follows by applying the path bound to piecewise linear paths and taking infima of their lengths within each connected component of $X$. The prescribed $g$ agrees with its affine interpolation in $P$ on every simplex of the refined $A$, so the boundary stays fixed. The construction uses one mesh and one retraction throughout the window.

Evaluation of the retracted interpolant at the vertices is the original placement, which is the composite identity on the model side. On the mapping side the homotopy is obtained by applying the retraction and inverse embedding to
$$
(1-u)f+uI_mEf,\qquad 0\le u\le1.
$$
This lies within the $\rho$-tube by the uniform approximation estimate. Its ambient Lipschitz bound on each slice is at most $\max(B,C_X)L$ along piecewise linear paths, giving a retracted Lipschitz bound of $\lambda L$. The homotopy fixes $g$. All displayed maps are continuous in the uniform topology, since there are finitely many samples and the retraction is uniformly continuous on the safe region. The parameter bound on the mesh yields the claimed coordinate count.

## Explicit persistent rank bounds and scope of effectivity

Write $r_M(L,U)$ and $r_S(L,U)$ for the ranks of the respective homology maps from $L$ to $U$ in a specified degree. For $0<L\le U\le T$ with $\lambda^2 L\le U$, the exact comparison is
$$
r_S(L/\lambda,\lambda U)\le r_M(L,U)\le r_S(\lambda L,U/\lambda).
$$
For the left inequality, the model map factors through the indicated $M_L\to M_U$ by the composite identity and naturality. For the right inequality, the $M_L\to M_U$ map factors through the indicated model map. Build the common mesh through $\lambda U$ if that is larger than the requested observation window. Effective semialgebraic persistent homology over $\mathbb Q$ computes the ranks on the model side and its own barcode. [Basu–Karisani, Persistent Homology of Semi-Algebraic Sets](https://arxiv.org/abs/2202.09591)

For an algebraic finite polyhedral input, emptiness by any finite Lipschitz bound can be bracketed using the model. A universal computable upper bound on the required Lipschitz constant of every extendible relative instance would decide the ordinary extension problem. Indeed, choose $T$ strictly greater than the asserted bound and test emptiness of $S_{\lambda T}$ by quantifier elimination. Evaluation finds a point for every extendible instance. Retraction gives an actual extension for every nonempty model. Relative simplicial approximation supplies a Lipschitz extension whenever a continuous extension of the prescribed simplicial map exists. The established undecidability of the simplicial extension problem into a fixed even-dimensional sphere therefore precludes a uniform computable upper bound of this kind across finite source pairs. [Čadek et al., Theorem 1.1](https://arxiv.org/pdf/1302.2370)

## Verification status

The theorem and proof are written mathematics. They have no Lean certification in this report.
