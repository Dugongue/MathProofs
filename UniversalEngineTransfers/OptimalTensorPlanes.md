# Arbitrary singularities among optimal zero rectangles of a minimal border rank tensor

Let $k$ be any field. For a symmetric trilinear form $T$ on a space $L$, call a pair of subspaces $(U,V)$ a zero rectangle if $T(U,V,L)=0$. For fixed dimensions this is a closed subscheme in a product of Grassmannians, defined by vanishing on the tautological bundles. Optimize the sum $\dim U+\dim V$.

**Theorem.** There is an absolute integer $b>1$ with the following property. For every affine $k$-scheme $X$ of finite type there is a symmetric trilinear form $T$ on a space of dimension $N=bn$ such that

- its ordinary and symmetric geometric border ranks are both $N$,
- some contraction is nondegenerate, and the maximum sum for zero rectangles is $N$,
- among the optimal rectangles of dimensions $((b-1)n,n)$ there is an open subscheme isomorphic to $X\times S$, with $S$ a principal open of affine space having a $k$-point.

The same open occurs on a Hilbert scheme of length $n$ subschemes of a smoothable local Gorenstein scheme of length $bn$, and on a common invariant subspace scheme for commuting nilpotent operators which are a simultaneous limit of diagonalizable tuples. All products of ten of the nilpotent operators vanish. If $X$ has a presentation by $r$ equations of degree at most two in $m$ variables, one may take $N=O(1+m^2+r)$.

The border ranks and the optimal value are known throughout the construction. The arbitrary scheme occurs in the space of optimal witnesses. The proof uses the fixed algebra and explicit map chart of [Arbitrary singularities of maps between smoothable Gorenstein algebras](SmoothableMapSchemes.md), together with the correspondences below. For background on minimal border rank and algebra degeneration see [Bläser and Lysikov](https://arxiv.org/abs/1606.04253).

## The algebra and the tensor

Take the algebras $B,E$ from the map chart, in that order, and put
$$
 F=B\otimes_k E,\qquad b=\dim B,\qquad n=\dim E.
$$
The source algebra $B$ is fixed once and for all. The algebra $F$ has residue field $k$ and radical $\mathfrak m_B\otimes E+B\otimes\mathfrak m_E$. The tenth power vanishes since $\mathfrak m_B^6=\mathfrak m_E^5=0$. Tensoring their perfect multiplication pairings gives a functional $\theta:F\to k$ for which $\langle u,v\rangle=\theta(uv)$ is perfect. Thus $F$ is local Gorenstein. It is smoothable since tensoring multiplication tables is polynomial and the tensor product of split reduced tables is split reduced.

On $L=F$ let $T(u,v,w)=\theta(uvw)$. Contraction by $1$ gives the perfect pairing, so the flattening lower bound for border rank is $N$. The table of $F$ is a geometric limit of products of $N$ copies of the field. For each such split table, keeping $\theta$ fixed gives a form $\sum_{i=1}^N c_i\ell_i^{\otimes3}$ by evaluation on the primitive idempotents. The map from tables to forms is polynomial. Over an algebraic closure the coefficients can be absorbed into cube roots, proving both upper bounds, including in small characteristic. We use symmetric tensors rather than identifying them with cubic polynomials by diagonal evaluation.

## Optimal planes and ideals

For any zero rectangle the unit contraction implies $V\subseteq U^\perp$. This bounds the sum by $N$, attained for example at $(0,L)$. At the indicated dimensions $V=U^\perp$. Then
$$
 T(U,V,L)=0
 \quad\Longleftrightarrow\quad LU\subseteq U
 \quad\Longleftrightarrow\quad U\text{ is an ideal in }F .
$$
Indeed $T(u,v,w)=\langle wu,v\rangle$. The same argument holds over any base ring with subbundles and perfect pairing. Equal-rank subbundles with inclusion coincide since the inclusion on each fiber is an isomorphism. Orthogonal complement is an algebraic inverse to projection onto $U$. Thus the zero rectangle scheme is exactly the scheme of ideals with quotient locally free of rank $n$, or $\operatorname{Hilb}^n(\operatorname{Spec}F)$.

Equivalently let $a_1,\ldots,a_j$ be a basis of the radical of $F$. The same ideals are the invariant subbundles for the tuple of multiplication operators $M_{a_i}$. They commute, all products of ten vanish, and they admit a common cyclic vector after adjoining the identity action, namely the unit. Keeping the vectors $a_i$ fixed in a degeneration of split tables realizes this entire tuple as a geometric limit of simultaneously diagonalizable tuples.

## The open chart

In the space of quotients impose that $E\to F/U$ induced by $e\mapsto1\otimes e$ be an isomorphism of vector bundles. This is open by a determinant. It is then an algebra isomorphism. Using it to identify the quotient with $E$, the quotient map must have the form
$$
        b'\otimes e\longmapsto \phi(b')e
$$
for an arbitrary unital algebra map $\phi:B\to E$. Conversely every such map gives a split surjection by this formula. The constructions commute with all changes of coefficient ring and are inverse, giving the full scheme of maps on this open. The map chart theorem now gives the claimed $X\times S$.

Finally the chart construction uses $2(m+1)$ initial coordinates, one output per given equation and $O(1+m)$ additional outputs. The diagonal enlargement takes the coordinates and their pairwise sums, then at most a constant number of spare coordinates. The remaining spaces have dimension linear in this enlarged size and the number of outputs, plus a constant depending only on $B$. This gives the bound on $N$. $\square$
