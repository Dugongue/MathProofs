# Which smooth complete intersections can realize every scheme of largest planes?

Fix an infinite field $k$ and a nonempty list of degrees $e_1,\ldots,e_l\ge2$. Allow the projective ambient dimension to vary. Say that a list is universal if every nonempty projective $k$-scheme is isomorphic over $k$ to the **entire** Fano scheme of largest geometric linear spaces on some smooth complete intersection of those degrees.

**Classification.** A list is universal if and only if it contains a degree at least three or has at least three entries. In the two exceptional cases, one quadric and two quadrics, every Fano scheme of linear spaces on a smooth complete intersection is smooth, in every characteristic.

The positive statements concern arbitrary projective schemes, with their nilpotent directions. If linear equations are allowed they can be removed by working in the projective subspace they define.

## 1. The smoothness obstruction for one or two quadrics

Check after algebraic closure. Let a vector space $U\subseteq V$ define a plane on a smooth complete intersection of two quadrics with polar maps $B_i:V\to V^*$. No nonzero $u\in U$ has $B_0u$ and $B_1u$ linearly dependent, by the Jacobian criterion at the point $[u]$. In particular each $B_i$ is injective on $U$. This does not require either polar map to be invertible on $V$.

The differential on the Grassmannian at $U$ sends a variation $D:U\to V/U$ to the two quadratic forms $u\mapsto (B_i u)(Du)$. They are well defined since each polar form vanishes on $U\times U$. Failure of surjectivity would give symmetric tensors $S,T\in U\otimes U$, not both zero, with
$$
                         B_0 S+B_1 T=0
$$
as maps $U^*\to V^*$. Here the dual of the quadratic coefficient space consists of symmetric matrices in every characteristic. The formula follows by testing the coefficients of the quadratics on arbitrary matrix entries of a lift of $D$. For each off-diagonal coefficient its dual contributes the two symmetric tensor entries, with no division by two.

Injectivity gives $\ker S=\ker T$. Symmetry then gives $\operatorname{im} S=\operatorname{im} T=:L\ne0$. Thus $S\varphi\mapsto T\varphi$ is an automorphism of $L$. An eigenvector $u$ with eigenvalue $\lambda$ would satisfy $B_0u+\lambda B_1u=0$, impossible. Therefore the differential is surjective at every plane and the Fano scheme is smooth. The one-quadric proof is the same with only $B_0 S=0$. These two lists cannot realize even the projective double point.

## 2. When some degree is at least three

The construction and scheme-level proof are given in [Universality in prescribed multidegrees](PrescribedMultidegree.md), using the matrix construction in [Smooth cubic universality](SmoothCubicUniversality.md). The first equation records a line of rows satisfying the given projective equations. The remaining equations can be chosen in the ideal of the old linear subspace while retaining smoothness.

## 3. Three or more quadrics

For three quadrics apply [Full realization on a smooth intersection of three quadrics](FullSmoothThreeQuadrics.md). Here are the details allowing arbitrarily many additional quadrics without changing the Fano scheme.

Use the notation and argument of that proof, with $N=\dim M$, $V=M^r\oplus((M)^{r-1})^*$ and $d=(r-1)N+1$. Put $a=l+1$. Increase the auxiliary dimension $\ell$ so that
$$
                 \ell>(2a-1)N+l,\qquad \ell+N\text{ even}.
$$
Choose $r$ subsequently, greater than $10^4(N+\ell+e+1)^4$ with $e$ the number of equations in the quadratic presentation of the input scheme. The proof of the three-quadric construction works for this choice. Its estimates for the transverse directions use only that the two end intervals outside $2\ell$ middle slots have at least $r/3$ slots, that $r-1-e>\ell^2+2N$, and that the remaining rank estimates hold. The displayed large bound implies all of them. The incidence excluding additional planes uses the bound on the dimensions of smaller planes for $1\le t\le\ell$, established there with this same choice of $r$ as a function of $\ell$.

On the old space $V$ keep the first three quadrics of that proof, including the variable scalar matrix in the third. For each additional index $i$ take the form
$$
              (z,\lambda)\longmapsto\lambda((B_i\otimes1_M)z)
$$
with independent scalar $(r-1)$ by $r$ matrices $B_i$. Every such form vanishes scheme-theoretically on the planes $W_x$ since each row of $z$ lies on the line $kx$ and each row of $\lambda$ annihilates that line.

For general matrices every nonzero combination of the scalar matrix blocks has rank at least $r-a$. The first two shifts by themselves have full row rank. For any combination involving a variable matrix, the exceptional rank locus has codimension $a(a+1)$, by the dimension formula for matrices of rank at most $r-a-1$. The combination varies in dimension $l-1<a(a+1)$. Thus a nonempty open of choices satisfies the asserted uniform rank estimate. A polar combination on $V$ has corank at most $(2a-1)N$, by using the off-diagonal block and its transpose with the lower diagonal block zero.

Extend all $l$ forms generally by cross terms and quadratic terms in the $\ell$ new coordinates. A potential singular point on $\mathbb P(V)$ and a projective combination of the differentials range over a space of dimension at most $(2a-1)N+l-2$, by the corank bound. At each such choice vanishing of the new derivatives imposes $\ell$ independent conditions. Away from $\mathbb P(V)$ the variable terms give arbitrary first jets of each equation, so the $l$ values and the combined derivatives impose one more condition than the dimension of choices of point and combination. This proves smoothness and the required codimension. The conditions hold on a nonempty open of the full parameter space, intersecting the open where the first three forms already have precisely the desired full scheme of largest planes. The latter scheme lies in the old space and satisfies all additional equations identically. Thus it is unchanged, and no larger plane can appear. The resulting nonempty parameter open has a $k$-point since $k$ is infinite. $\square$
