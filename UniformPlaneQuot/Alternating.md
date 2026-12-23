# Universal incidence in indecomposable alternating nets with identical pencils

**Theorem.** For every closed subscheme $X$ of a projective space over a noetherian affine base $S$, there are integers $0<r<n$ and three alternating matrices of order $7n$ over $S$ with the following properties on every geometric fibre.

1. Every nonzero linear combination has rank $4n$. The common radical is zero.
2. Every ordered independent pair of combinations is simultaneously congruent to the same pair. Its pencil consists of $2n$ copies of
$$
\begin{pmatrix}0&-x&-y\\ x&0&0\\ y&0&0\end{pmatrix}
$$
and a zero block of order $n$.
3. The three forms admit no simultaneous orthogonal direct sum decomposition into two nonzero spaces.
4. For every subspace $L$ of the underlying vector space, the sum of its three images in the dual has dimension at least $2\dim L/5$.

With $j=n-r$, the determinantal subscheme of the relative Grassmannian of $5j$-planes on which the image sum has dimension at most $2j$ is isomorphic to $X$ over $S$. All statements allow characteristic two. In particular the uniformity of the pencils imposes no restriction on the scheme that can occur at equality.

## Proof

Take the triple $b_i:U\to W_2$ of the [plane theorem](Plane.md) with ranks $2n$ and $5n$. On $U\oplus W_2^\vee$ use

$$
 B_i=\begin{pmatrix}0&-b_i^\vee\\ b_i&0\end{pmatrix}.
$$

This is alternating even in characteristic two. Each $b_i$ is injective and their images together span the target. This gives zero common radical. The independent images of any two combinations identify their joint target with two copies of $U$ plus an unused summand of rank $n$. The corresponding dual choice on $W_2^\vee$ gives the displayed pencil form and the rank assertion.

As a three-arrow representation, after reordering the target the triple is the sum of $b$ and $-b^\vee$. The first is a brick, meaning its endomorphisms are scalars over each geometric fibre, by the two inverse reflections and the centralizer calculation. So is its dual. If the forms split orthogonally, each piece would give a nonzero summand with equal source and target dimensions. Krull–Schmidt makes this impossible, since the only two indecomposable summands have unequal dimensions in opposite orders. This argument concerns orthogonal decomposition of the forms, allowing a different notion of decomposition for the underlying representation.

For a triple write its expansion bound as $\lambda$ if every subrepresentation of dimensions $(u,v)$ has $v\ge\lambda u$. The triple $b$ has bound $5/2$. Dualizing by annihilators gives bound $2/5$ for $-b^\vee$. In fact for a dual subrepresentation of dimensions $(u,v)$ one has $2(5n-u)\ge5(2n-v)$. The bound passes to the direct sum by intersecting a subrepresentation with the dual summand and projecting to the original summand. Equality forces the projection to vanish since the original bound is strictly larger. Consequently every equality subrepresentation on geometric points is contained in the dual summand.

We check this last assertion on families. A subrepresentation of dimensions $(5j,2j)$ projects to the dual summand as a pair of subbundle inclusions, since it does so on all geometric fibres. It is therefore the graph of a morphism from an equality subrepresentation $T$ of $-b^\vee$ to $b$. This morphism vanishes. Indeed any image on a geometric fibre is a quotient of $T$, so its target dimension is at most $2/5$ of its source dimension by subtraction of the kernel inequality. As a subrepresentation of $b$ it satisfies the opposite bound with $5/2$. Hence the linear system defining such morphisms has zero kernel on each geometric fibre. Its coefficient map is locally split injective by maximal minors, so even infinitesimal graph morphisms vanish.

The minors imposing the image bound give an image subbundle of rank $2j$ on the prescribed scheme, by the lower bound and local pivot elimination. Thus adding the target subbundle gives the whole subrepresentation scheme without changing the functor. Annihilators identify the dual equality scheme with the original subrepresentation scheme of dimensions $(2r,5r)$, which is $X$. This works over every base change.

For comparison, [Ganz on hyperbolic embeddings](https://hexagonmath.org/2612.06535v1) studies transporters, orbit equations and degeneration. Here the two distinct expansion ratios remove the extra graph directions from an incidence scheme. The theorem prescribes the full subspace incidence scheme.
