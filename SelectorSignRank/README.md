# Uniform isolation by sign rank and spectral variation

AI-assisted informal proofs. We give two uniform methods for finding a failed certificate test in a hidden index-two comparison. Constructing the verifier remains open. These methods do not establish unconditional GI membership in UP or coUP.

## The comparison

Let $X$ be the disjoint union of two connected colored graphs with roots $a,b$ of a common private color. Supply generators of the **full** subgroup $H$ fixing both roots in $\operatorname{Aut}(X)$. Its index is one if the components are nonisomorphic and two otherwise. Write $m$ for the number of vertices and use polynomial-size generating lists. A uniform polynomial-time verifier may take an additional test parameter $w$ and a polynomial-length proof. A parameter fails if it has no accepting proof.

By the [two-pin reduction](../GraphIsomorphismAndOrderBits/Certificates.md), to put GI in UP and coUP it suffices to give a uniform polynomial-time verifier with exactly one proof at index one and none at index two. The opposite answer already has a unique proof, the least isomorphism of components using the projection of $H$ as the exact component group.

Indeed, to compare two arbitrary graphs with exact groups given, attach two new universal roots, one per graph, and take the product of the groups. To compute the groups themselves, work backwards through pointwise stabilizers. With the group fixing through point $i$ known, test an image $y>i$ of $i$ fixing the earlier points by trying every preimage $z>i$ of $i$. Compare pins $(i,z)$ to $(y,i)$. Both pinned groups come from the known group by point stabilization. Further pins recover maps by taking first feasible images. These maps and the known group generate the preceding stabilizer. All queries after a correct prefix satisfy the promise. A transcript with a wrong answer fails at its first error and the correct transcript has exactly one proof list. Use fixed ordering and unique encodings throughout.

## Equivalent conditions

Each item below is equivalent to $\mathrm{GI}\in\mathsf{UP}\cap\mathsf{coUP}$.

1. **Dense matrix condition.** Use as parameters the elements of a permutation group $\Gamma$ given by generators computed uniformly from the comparison in polynomial time. At index one every parameter has exactly one proof. At index two there exists a real matrix $A$ of polynomial rank indexed by $g,h\in\Gamma$ with an inverse-polynomial fraction of nonzero entries, such that $A_{g,h}\ne0$ implies failure at $g^{-1}h$.
2. **Signed matrix condition.** Keep the same parameter convention and index-one requirement. At index two there exists a real matrix of polynomial rank and inverse-polynomial nonzero density with its columns paired into opposites. Only **negative** entries must imply failure at $g^{-1}h$.
3. **Selector with polynomial sign rank.** Use the [two-root selector](../IndexTwoIsolation/Matchings.md) described below. At index two require polynomial sign rank for its translated decision matrix.
4. **Selector with bounded sign changes.** On at least one cube of disjoint swaps for each index-two comparison, the sums of the selector's Walsh coefficients by positive weight change sign at most constantly often, ignoring zeros.

All polynomial bounds are fixed across instances and measured in input length. The matrices in the first two conditions can be entirely unknown to the verifier. In those conditions there is no uniqueness requirement at index two and the parameters need not be relabelings. For example one can use permutations together with extra bits, representing the latter by disjoint transpositions. See [the matrix argument](Rank.md) and [the sign changes argument](Variation.md).

## Selector convention and necessity

For each relabeled target $Y$ of $X$, a candidate is the lexicographically least isomorphism in a coset $\pi H$. Require exactly one accepting candidate and proof together for $(X,Y,H)$. The verifier sees the candidate and the instance. It receives no hidden relabeling used to form $Y$. Define

$$
f(\pi)=[\text{the normalized candidate of }\pi H\text{ has a proof for }(X,\pi X,H)].
$$

A given map can be normalized in polynomial time using successive stabilizer orbits. At index one $f$ is identically one. At index two choose a component isomorphism and its inverse on the other component to form an involution $\sigma$ exchanging the roots. Then $f(\pi\sigma)=1-f(\pi)$. The translated decision matrix is $2f(g^{-1}h)-1$ indexed by $S_m$. Its sign rank is the least rank of a real matrix with those strict signs.

Suppose GI is in both classes. For item 1 use a constant parameter group and verify nonisomorphism directly, taking the all-ones matrix at index two. For item 2 take a two-element group with opposite constant columns and the same verifier. For items 3 and 4 use the unique pinned GI transcripts to choose the first feasible image of $a$, then complete the map in ordinary lexicographic order. The root image fixes the coset. At index two $f(\pi)=[\pi(a)<\pi(b)]$. The translated matrix has at most $m(m-1)$ distinct columns. On the swap cube of $\sigma$ only the swap of the roots matters, so only weight one can contribute among positive weights.

## The remaining gap

The [shared-string bound](../OrbitHitTranscripts/README.md) gives a canonical answer with potentially several auxiliary proofs on good strings and allows bad strings. The matrix argument needs a unique proof on **every** parameter at index one. The [singleton bound](Singleton.md) shows why adjusting the hit threshold alone cannot achieve this.
