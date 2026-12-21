# One smooth cubic detects both rational and quadratic points by the size of its largest plane

Let $k$ be an infinite field of any characteristic and $X$ a nonempty projective $k$-scheme. Fix an integer $r\ge2$. For a cubic hypersurface $Y$ write $m_K(Y)$ for the largest **vector** dimension of a linear space over $K$ on which the cubic vanishes identically. Its projective dimension is one less.

**Theorem.** There is a smooth cubic hypersurface $Y$ over $k$ and an integer $f$ such that for every field extension $K/k$ simultaneously,
$$
 m_K(Y)=f+
 \begin{cases}
 r& X(K)\ne\varnothing,\\
 1& X(K)=\varnothing\ \text{and } X(L)\ne\varnothing
                    \text{ for some }[L:K]=2,\\
 0& \text{otherwise}.
 \end{cases}
$$
Quadratic extensions here include inseparable extensions. The cubic always contains a fixed $k$-plane of vector dimension $f$. Its geometric maximum is $f+r$, and the gap between the first and second alternatives can be chosen arbitrarily large.

For finitely many input schemes, their displayed increments can be added with arbitrary positive integer multiplicities on a single smooth cubic. Thus one optimum can record the entire list of the three alternatives by choosing place values in base $r+1$.

The intermediate invariant is the largest dimension of a subspace minus the number of independent quadratic equations remaining on it. The argument uses a flattening of symmetric tensors whose small matrix blocks contain too few directions to support a higher-degree ambiguity.

## 1. Restriction rank and a smooth realization

For a finite-dimensional space $V$ and a list of quadratic forms $Q=(Q_1,\ldots,Q_m)$ on it, write
$$
 \rho_K(P)=\dim_K\operatorname{span}\{Q_i|_P\},\qquad
 \sigma_K(Q)=\max_{P\le V_K}(\dim P-\rho_K(P)).
$$
The zero subspace gives value zero. We claim that, for every such list, a smooth cubic $Y$ can realize $m_K(Y)=f+\sigma_K(Q)$ over all extensions simultaneously.

Put $n=\dim V$. Take $f\ge m$ sufficiently large that $f^2/6>fn+2(f+n)$, put $b=f+n$, and use spaces $A=k^f$, $C=k^b$. Begin with
$$
                         F_0(a,v)=\sum_{i=1}^m a_i Q_i(v)
$$
on $A\oplus V$. A linear space on this cubic projecting to $P$ has intersection with $A$ in the kernel of the restriction map $a\mapsto\sum_i a_i Q_i|_P$, by varying each lift by that intersection. Conversely the direct sum of that kernel and $P$ is a linear space on the cubic. Thus the maximum on this old space is exactly $f+\sigma_K(Q)$.

Add arbitrary cubic terms involving at least one coordinate of $C$. As in [the smooth cubic construction](SmoothCubicUniversality.md), a general extension is smooth. On the old projective space of dimension $b-1$ the $b$ new derivatives can be varied independently at a fixed point. Elsewhere the variable terms give arbitrary first jets in a chart where a new coordinate is one. Both singular incidences have dimension smaller than the parameter space.

We impose a stronger plane exclusion than that needed to control only the geometric maximum. An $f$-plane projecting to dimension $t\ge1$ in $C$ varies in a family of dimension at most
$$
         f(b-f+t)+t(b-t)\le fn+2bt,
$$
by choosing its old intersection, its projection, and a lifting map. On such a plane the variable cubics restrict onto the cubics vanishing on the old intersection. This gives
$$
                    \binom{f+2}{3}-\binom{f-t+2}{3}
                         \ \ge\ tf^2/6
$$
independent conditions, more than the parameter count for the plane. Thus a general extension has no geometric $f$-plane leaving the old space. All larger planes must also be old, since any larger plane leaving the space contains such an $f$-plane. This geometric exclusion remains true after any field extension. Choose a $k$-point of the resulting nonempty open parameter set using infinitude of $k$. This proves the claim.

## 2. The quadratic system

Write $X\subseteq\mathbb P(M)$ with quadratic defining equations $g_j$, using a high Veronese embedding if necessary as in Section 1 of [the smooth cubic construction](SmoothCubicUniversality.md). Use symmetric tensors as invariant tensors, so that no division by factorials is involved. Put
$$
 V=k^r\otimes (M^{\otimes3})^{\mathfrak S_3},\qquad
 R=k^r\otimes (M^{\otimes2})^{\mathfrak S_2}.
$$
Regard $V$ as a subspace of matrices $R\otimes M$ by separating the last factor. In coordinates write a tensor as $z_{iabc}$ symmetric in $a,b,c$.

Use for $Q$ all two-by-two minors of this matrix and all quadrics
$$
                         g_j\big((z_{iabc})_c\big)
$$
as $i,a,b,j$ vary. A nonzero rank-one matrix belonging to $V$ has precisely the form $u\otimes x^{\otimes3}$. Indeed once the last factor is $x$, symmetry forces each of the other two $M$ factors into the same line, as is seen in coordinates with $x$ the first basis vector. The added equations on this matrix are $u_i^2 x_a^2 x_b^2 g_j(x)=0$. Thus it is a solution exactly when $[x]\in X$.

All the remaining arguments are over the test field $K$, with geometric extensions only where explicitly indicated. Let $P\subseteq V_K$ have dimension $p$.

## 3. Subspaces containing a matrix of rank at least three

If $P$ contains such a matrix $Z$, the restrictions of the minors alone span at least $p$ dimensions. To prove this, write $\Delta$ for the vector of all minors. The values $\Delta(Z)$ and the polarizations $B_\Delta(Z,D)$ for $D\in P$ all lie in a space of dimension at most the span of the restricted quadrics, by evaluating their coefficient vectors. Compute after invertible row and column operations putting $Z$ into the form of an identity block of size $s\ge3$ with zeros elsewhere. These operations change the list of minors by invertible linear combinations.

The kernel of $D\mapsto B_\Delta(Z,D)$ consists of zero in odd characteristic and of multiples of $Z$ in characteristic two. Indeed for an off-diagonal entry of $D$ one can choose a pivot index distinct from both its row and column, and the associated minor detects that entry. Entries outside the pivot block are detected in the same manner. On the pivot diagonal the equations are $D_{ii}+D_{jj}=0$ for all distinct $i,j$. In characteristic two $\Delta(Z)$ lies outside the image, since $D_{ii}+D_{jj}=1$ for all such pairs is impossible already on three indices. Including $\Delta(Z)$ therefore gives dimension at least $p$ in either case.

## 4. A rank-two matrix permits at most one extra dimension

Suppose $Z\in P$ has rank two, in a block $R_0\otimes M_0$ with both factors two-dimensional. Put
$$
                   P_0=P\cap (R_0\otimes M_0),\qquad l=\dim P_0.
$$
We claim $l\le2$. Otherwise over an algebraic closure the determinant on the block would have infinitely many distinct projective zeros on $\mathbb P(P_0)$. It is a nonzero quadratic on at least three variables, as $Z$ has rank two. Each zero has the form $u\otimes x^{\otimes3}$ with $u\otimes x^{\otimes2}\in R_0$.

There are at most two different directions $[x]$ among such zeros. Any three squares of distinct directions are linearly independent as symmetric tensors. To separate one, take the tensor product of two linear functionals, each killing one of the other two directions and nonzero on the chosen one. This also proves independence after including the respective nonzero factors $u$. Three such vectors cannot fit into $R_0$. Thus two distinct zeros must have the same direction $[x]$. Their independent first factors force $R_0$ to be entirely of the form $U_0\otimes kx^{\otimes2}$ over the algebraic closure, with $\dim U_0=2$. By symmetry every member of $V$ in $R_0\otimes M_0$ then has last factor in $kx$, contradicting the rank of $Z$. This proves the claim.

Now place $Z$ in the first two diagonal positions by invertible matrix operations. All minors other than the leading block determinant vanish identically on $P_0$. Their polarizations against $Z$ detect every entry outside the block. For any such entry use a pivot in a different row and column. Since the entry is outside the block at least one of the two pivots is available. These restrictions therefore span at least $p-l$ dimensions, independently of a basis for the restrictions of all equations on $P_0$. In particular
$$
                    \rho_K(P)\ge p-l+\rho_K(P_0)\ge p-1
$$
because the determinant is nonzero at $Z$.

If $p-\rho_K(P)>0$, necessarily $l=2$ and $\rho_K(P_0)=1$. The full list of equations on that projective line is generated by one nonzero binary quadratic. It has a point over an extension of degree at most two. At this point the matrix is nonzero and of rank one, so Section 2 yields a point of $X$ over the same field.

## 5. Spaces of rank at most one and the converse

Suppose every nonzero member of $P$ has rank one. Any two such members with different $x$ directions have independent last factors and independent first matrix factors $u\otimes x^{\otimes2}$. Their sum has rank two. Consequently all members use a common direction $[x]$ and $p\le r$. If this direction is not in $X(K)$, some $g_j(x)$ is nonzero. Taking suitable $a,b$ in the slice equations supplies all $u_i^2$ up to the same nonzero scalar. At least $p$ of these squares restrict independently, by choosing independent coordinate restrictions and their dual basis. Hence there is no positive increment in this case.

If $[x]\in X(K)$, all $r$ first-factor directions can be taken, giving the maximum $r$. If $X$ has a point only after a quadratic extension $L/K$, take such a point normalized so some coordinate is one. For a fixed nonzero $u$ write
$$
               u\otimes x^{\otimes3}=v_0+\tau v_1,\qquad
                    L=K+K\tau .
$$
The vectors $v_0,v_1$ are independent over $K$. Indeed the normalized tensor includes a nonzero constant coordinate and, up to a common nonzero scalar from $u$, all coordinates of $x$, which cannot all lie in $K$. Every restricted quadratic on their span vanishes at $(1,\tau)$. Evaluation there on binary quadratics has rank two over $K$ since the values include $1,\tau$. Its kernel thus has dimension one, giving increment at least one. This also works for inseparable extensions. Sections 3–4 show it cannot be larger when $X(K)$ is empty. The formula follows.

## 6. Addition and simultaneous observations

For lists of quadrics on disjoint spaces, the invariant $\sigma_K$ is additive under taking the union, each list using only its own variables. Direct sums of maximizing spaces give one inequality. Conversely, for any subspace of a sum of two spaces project to the first, obtaining $P_1$, and intersect with the second, obtaining $P_2$. Dimensions add. The first equations restricted to the subspace have the rank on $P_1$ and vanish on $P_2$, while the second equations already contribute their rank on $P_2$ independently. This gives the reverse inequality and iteration proves the assertion.

Apply the smooth realization once to the combined list. For $s$ inputs, repeating list $i$ exactly $(r+1)^{i-1}$ times makes the digits of $m_K(Y)-f$ in base $r+1$ equal to the individual increments in $\{0,1,r\}$. The construction with these weights grows exponentially with $s$. The single-input construction uses only polynomial dimensions in a dense quadratic presentation and in $r$. $\square$
