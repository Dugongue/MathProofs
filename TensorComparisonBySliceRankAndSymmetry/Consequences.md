# Consequences for geometric rank, analytic rank and recursive comparison

## 1. Geometric and analytic rank

**Corollary.** In odd characteristic the exact comparison theorem of [Exact counts](Exact.md) applies on a polynomial-time test domain containing every source of bounded geometric rank. It also applies on such a domain containing every source of bounded analytic rank. The bounds are fixed constants. Neither statement requires an input decomposition or an algorithm computing the invariant.

Here geometric rank is the codimension over the algebraic closure of
$$
            \{(x,y)\in V_1\times V_2:T(x,y,-)=0\}.
$$
Use the [geometric rank definition of Kopparty, Moshkovitz and Zuiddam](https://arxiv.org/abs/2002.09472) and the [determinantal tangent-space argument of Cohen and Moshkovitz](https://arxiv.org/abs/2102.04657). To see the required bound directly, stratify the first space by the rank $r$ of $T_1(x)$. Above such a point the kernel in the second space has codimension $r$. Thus for geometric rank $g$ some irreducible component of a rank stratum has closure $Z$ of codimension $c$ with $c+r=g$. At a smooth point of $Z$ of rank $r$, all the $(r+1)$-minors vanish on $Z$. The tangent space of $Z$ has codimension $c$ in the first space. In matrix bases making the contraction an identity block and zeros, differentiation of the bordered minors shows that every contraction by a tangent vector has zero complementary rectangle. Hence $T$ vanishes on this tangent space times the two matrix kernels, whose codimensions are both $r$. The geometric slice rank is at most $c+2r\le2g$. Apply the theorem with that bound.

Over $k=\mathbb F_q$ the analytic rank is
$$
            -\log_q\Pr_{x,y}[T(x,y,-)=0]
$$
for independent uniform arguments. This equals the usual character definition by additive character orthogonality in the third slot. Apply [Lampert's linear bound on slice rank](https://arxiv.org/abs/2404.19704) and then the same theorem. This use of a known rank inequality incurs no field size restriction.

## 2. Allowing arbitrarily many summands and field changes

For odd characteristic there is a further total $\mathsf{FUP}$ counting theorem, permitting a mixture of the foregoing families with unbounded numbers of summands, field degrees and castling steps. Use the intrinsic reductions of [Images, Sections 5–7](../DeterminantsAndCountsForTensorIsomorphism/Images.md) in a fixed order. Stop at zero tensors, remove unused dimensions, split the centroid and extend to the intrinsic fields when the step is nontrivial, and shrink a slot larger than half the product of the other two dimensions by castling. Break ties by slot index and stop at a full slice space as there. Use this rule on each branch until no further reduction applies.

At such a terminal tensor test the [bounded slice rank domain](Subspaces.md) with a fixed bound, in fixed bases selected during reduction. One may also allow all tensors with one bounded dimension, or with a contraction space of bounded geometric upper rank, by [fixed-slice counting](../DeterminantsAndCountsForTensorIsomorphism/Counts.md) and [Rectangles](Rectangles.md). Over characteristic two this last pair of terminal options remains available. Require both inputs' trees to pass, returning zero otherwise.

This prescription performs all intrinsic reductions **before** a basis-dependent terminal test. Actual comparisons force exactly the same intrinsic reductions up to block matchings and field identifications. When comparing two terminal nodes, transport the target to the source field and use the tested source in its own coordinates. A target need not have passed by the same thresholds. This is precisely the one-sided guarantee of [Subspaces, Theorem 1](Subspaces.md). The subspace certificates also transport along field identifications. Thus all required pair comparisons, including those for forming the equivalence classes of blocks, have exact determinant images and exact ordinary counts.

Now apply the offset, norm, matching, castling and caching rules of [Images](../DeterminantsAndCountsForTensorIsomorphism/Images.md) and the multiplicity formulas of [Counts, Section 5](../DeterminantsAndCountsForTensorIsomorphism/Counts.md). Their proofs use only these two outputs at a leaf. The sum of dimensions over the current field decreases on each branch, the degree-weighted sum is nonincreasing across a split, and each pair requires at most the field degree many identifications over the original field. This gives polynomial size and time with complete finite-field polynomial factorization. The two-sided test domain has a unique completed computation even on a failed test. The resulting exact count accepts arbitrary simultaneous determinant conditions. Both comparison languages therefore lie in $\mathsf{UP}\cap\mathsf{coUP}$ on this domain.

