# Sharp field degrees for projective inscription of rational polytopes

Let $P\subset\mathbb R^d$ be full dimensional with rational vertices. Assume some real projective transformation, defined on all of $P$, sends its vertices to the standard unit sphere. Define the inscription degree of this realization to be the least $[K : \mathbb Q]$ for a real number field $K\subseteq\mathbb R$ over which such a transformation is defined.

**Theorem.** The largest inscription degree among the rational realizations in the hypothesis is
$$
\begin{cases}
1&d=1,2,\\
2&d=3\ \text{or }d\ge4\text{ even},\\
4&d\ge5\text{ odd}.
\end{cases}
$$
The degree-four upper bound uses a compositum of two real quadratic fields. In particular the upper bounds apply to every rational $d$-polytope with at most $d+3$ facets by Graham's inscribability theorem. The sharpness examples concern unrestricted facet counts. [Graham, Theorem 1](https://hexagonmath.org/2612.00247v1)

## From rational polytopes to positive forms

Use homogeneous vertex columns $v_i=(1,x_i)$, with time first in the standard Lorentz form $J=\operatorname{diag}(-1,1,\ldots,1)$. A real admissible inscription gives a symmetric matrix $Q_0$ of signature $(d,1)$, with $v_i^\mathsf T Q_0v_i=0$ and $v_i^\mathsf T Q_0v_j<0$ for $i\ne j$. The pairwise inequalities follow from the distinct unit sphere images, since the time coordinates have the same sign. The null equations define a rational linear subspace of symmetric matrices. Rational matrices are dense in that subspace by Gaussian elimination. Signature and the strict pairing inequalities are open, so choose a rational matrix $Q$ with the same properties.

The form $Q$ splits as the hyperbolic plane $H$ plus a positive definite rational form $R$ of rank $r=d-1$. For the splitting one may use any two distinct vertex columns, whose Gram matrix has zero diagonal and nonzero cross term. The standard form $J$ splits as $H\perp\langle1,\ldots,1\rangle$ with $r$ ones. Since a nonzero scalar multiple of $H$ is isometric to $H$, Witt cancellation says that $Q$ is similar to $J$ over a real field $K$ precisely when $R$ is similar to the rank-$r$ unit form over $K$.

An isometry after positive scaling of $Q$ produces an admissible inscription. In the target Lorentz space, real nonzero null vectors with strictly negative mutual bilinear pairing have time coordinates of the same sign. Reversing the sign of the entire linear map if needed puts every vertex time coordinate above zero, and the denominator is then positive throughout $P$.

## Upper bounds

Rank zero and rank one are similar to their unit forms over $\mathbb Q$. For rank two, write $R=\langle a,b\rangle$ with $a,b>0$. The quadratic field $\mathbb Q(\sqrt{b/a})$ suffices by scaling by $1/a$.

For general $r$, replace $R$ by a positive rational multiple when $r$ is odd, so that its determinant is square. Indeed multiplication by its original determinant changes the determinant to its $(r+1)$-st power. When $r$ is even, adjoining the square root of the positive determinant suffices to make it square. In each case denote the resulting rational form before field extension by $R_0$.

Diagonalize $R_0=\langle a_1,\ldots,a_r\rangle$ over $\mathbb Q$. Its local Hasse invariant is the product of the Hilbert symbols $(a_i,a_j)$ for $i<j$. This product is trivial at the real place by positive definiteness, and at all but finitely many primes. Let $S$ be the finite set of exceptional rational primes. If $S\ne\varnothing$, take $b=\prod_{p\in S}p$ and $L=\mathbb Q(\sqrt b)$. Every $p\in S$ has local extension degree two in $L$, since $v_p(b)=1$. The local Brauer invariant under restriction is multiplied by the local extension degree. Thus every nontrivial order-two Hasse invariant becomes trivial, and every originally trivial invariant stays trivial. If $S=\varnothing$, take $L=\mathbb Q$. [Local invariant and restriction](https://www.math.ucla.edu/~sharifi/notes/algnum-ch09.html)

In odd rank take $K=L$; in even rank take $K=L(\sqrt{\det R_0})$. The determinant, signatures at all real places, and finite-place Hasse invariants agree with the unit form. All embeddings of $K$ are real since the generating radicands are positive rationals. By local classification and Hasse–Minkowski, $R_0$ is isometric to the unit form over $K$. This proves the stated upper bounds.

## Sharpness

We first describe how to force a chosen positive form as an inscription invariant. Let $R$ be any positive definite rational form of rank $r=d-1$, and take the ellipsoid
$$
x_1^2+R(x_2,\ldots,x_d)=1 .
$$
Its rational points are dense: for rational $t$ use $((1-R(t))/(1+R(t)),\,2t/(1+R(t)))$, the usual rational parametrization away from the opposite pole. The only affine quadratic polynomials vanishing on this ellipsoid are scalar multiples of its defining equation. To see this, take a real linear change to the round sphere. Evaluating at opposite points removes the linear part, evaluating on the coordinate axes makes the diagonal coefficients equal, and evaluating at two-coordinate equal-length points removes the off-diagonal terms.

Consequently a finite subset of the rational points already determines the quadric up to scalar. One can select evaluation rows forming a basis of the row span of all rational-point evaluations. Its convex hull is full dimensional: a nonzero affine linear form cannot vanish at the selected points. Each point is exposed by its tangent hyperplane to the ellipsoid, so each is a vertex. The ellipsoid gives a real projective inscription. For any inscription over $K$, the pulled-back standard Lorentz form belongs to the one-dimensional kernel of the rational evaluation matrix, which remains one-dimensional over $K$. Hence $H\perp R$ must be similar to $J$ over $K$. The least possible degree equals the least field degree for similarity of $R$ to the unit form.

- For $d=3$ take $R=\langle1,2\rangle$. A scalar changes its determinant by a square. Any field of inscription therefore contains $\sqrt2$.
- For even $d\ge4$ take $R=\langle5,2,10\rangle\perp\langle1\rangle^{\,r-3}$. Its determinant is $100$. Because $r$ is odd, any rational scalar making the determinant square must be a square itself. At $p=5$, each of $(5,2)_5$, $(5,10)_5$, and $(2,10)_5$ is $-1$ by the odd-prime Hilbert symbol formula. Thus the Hasse invariant is $-1$, and rational similarity is impossible.
- For odd $d\ge5$ take $R=\langle1,5,2,60\rangle\perp\langle1\rangle^{\,r-4}$. Its determinant is $600=100\cdot6$. As $r$ is even, every field of inscription contains $K_0=\mathbb Q(\sqrt6)$. A field of degree less than four could only be $K_0$. The prime 5 splits in $K_0$, since 6 is a nonzero square modulo 5, so we can check a completion equal to $\mathbb Q_5$. At that completion $60/10=6$ is a square, and the preceding calculation gives Hasse invariant $-1$. Scaling by $\lambda$ multiplies the Hasse invariant by $(\lambda,\lambda)_5^{r(r-1)/2}(\lambda,\det R)_5^{r-1}$. Both factors are 1: $(\lambda,\lambda)_5=(\lambda,-1)_5$, and $-1$ and $\det R$ are squares in $\mathbb Q_5$. Thus every scalar multiple still fails the unit-form test.

This proves sharpness in every dimension.

## Scope

This is a statement about the field degree needed to transform a **given rational realization**. The existence of a rational or low-degree realization of an abstract combinatorial type is a separate quantifier. For instance, universality results for inscribed polytopes can force arbitrarily complicated fields in the combinatorial-type problem. The real projective existence input, the local quadratic-form classification and the restriction of local invariants are established results. The uniform degree bound and the realization-specific witnesses are the applications proved here. [Adiprasito–Padrol–Theran, universality of inscribed polytopes](https://arxiv.org/abs/1406.7831) · [Doolittle et al., §6](https://doi.org/10.1112/mtk.12051)
