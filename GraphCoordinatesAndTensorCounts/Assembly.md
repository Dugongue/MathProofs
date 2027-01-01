# Combining tensor counts with tests on the source alone

**Theorem.** For dense three-tensors in three named positive-dimensional spaces over an explicit finite field, use the source procedure below with all bounds fixed. On a passing source against any target the following have total unambiguous polynomial-time algorithms, deterministic in polynomial time at polynomially bounded characteristic.

* Return the entire rational determinant image as an empty set or a coset parametrized by monomials.
* Compute the exact count subject to simultaneous multiplicative determinant equations with signed binary exponents.

Return the empty set and zero on source failure. This includes ordinary and special-linear comparison. Both languages restricted by the source test belong to $\mathsf{UP}\cap\mathsf{coUP}$ by splitting the unique full transcript by positivity.

The source procedure may depend on ordered bases and selected thresholds. Isomorphic presentations need not choose the same successful terminal. No marked subspaces or groups are supplied.

## Permitted terminals

At the current field and format allow these tests. Each supplies the ordinary count and the whole rational determinant image against any target, by the cited results and with their respective dependencies.

1. The cases in [recursive comparison, Sections 1 and 2](../TensorCountsByRecursiveComparison/README.md), including bounded modes, operator spaces and hidden full-spark frames.
2. The [one-mode algebra test, Theorem 2](Components.md) on any mode, with fixed degree and polynomial bound.
3. For odd characteristic the [bounded slice rank test and count](../TensorComparisonBySliceRankAndSymmetry/Exact.md). For characteristic two use [the recovered subspaces and residue tests](Slices.md), including the alternative in Section 9. In this latter case the additional algebra tests matter.

Use fixed orders of tests, bases and field presentations. At a terminal keep the selected source instructions, including any rank thresholds for use on the target. Convert conventions to covariant maps first.

## Source procedure

At each node first try a terminal. Also allow a sequence of strictly decreasing complementary-space steps to reach a terminal directly, requiring concision before each step. For dimension $a$ with other dimensions $b,c$ this replaces the slice space by its annihilator when $0<bc-a<a$. A mode of dimension one is always terminal. With all dimensions at least two there cannot be two decreasing choices, since their strict inequalities would force the remaining dimension to have square less than four. Thus the lookahead costs polynomial time. Use the first success.

Otherwise use the following structural rule in order.

1. Remove unused dimensions when a support is deficient.
2. Otherwise split by the primitive centroid idempotents and pass to the intrinsic field of each resulting block, if there is more than one block or a field degree greater than one.
3. Otherwise take a single strictly decreasing complementary-space step if possible.

Fail if no step applies. Require success recursively on every child. The intrinsic field modules are those of [the centroid construction](../TensorIsomorphismByComponentProfiles/Blocks.md).

## Proof

Build the source tree once. Build the target tree using **only** the structural rule, stopping at zero, a full injective slice space, a mode of dimension one, or when the rule stops. In a comparison state the source may stop at a terminal even if the target tree continues. If its stop uses lookahead, perform the indicated complementary steps directly on the current target, checking ranks and transporting the basis calibrations. Use the terminal comparison algorithm even if the target would have failed the source test.

At each nonterminal source step the structural rule is intrinsic. An isomorphic target must take the same structural step up to bases and field identifications. Incompatibility excludes comparison. Under a field identification one may transport the target coefficients into the source field and keep the source data unchanged. All determinant offsets are read in the resulting common coordinates. Coordinate choices at structural steps need only be recorded, since the identities for support, trace and annihilator are equivariant under change of bases.

At a split compare every source child against every target child using each field identification extending the parent identification. For each pair sum counts over successful twists and unite their images after taking norms and accounting for determinants of coordinatewise field maps. Counts are disjoint since each comparison determines its field identification. For each successful twist the homogeneous image is that of the field-linear source group under the norms. The union is a coset by composition of semilinear comparisons. Consolidate the offsets by the bounded-order adjoining rule of [Images, Sections 4 and 6](../DeterminantsAndCountsForTensorIsomorphism/Images.md), since the number of possible twists bounds the index.

Make the bipartite relation of positive pairs, forgetting twists. It is a union of complete bipartite components and isolated vertices. Indeed three edges of a rectangle force the fourth by composition with an inverse. Thus every vertex must be covered and each component must have equally many children on its two sides. This precisely tests feasibility. There is no call on a target child as source. For a balanced component of size $r$ on each side all its pair counts equal a common $A$ by composition, giving $r!A^r$. Keep the determinant cosets of one fixed matching. Incorporate ordering and basis factors, then adjoin the signs of a block transposition on each repeated type, namely $((-1)^{h_i})_{i=1}^3$ in rational block dimensions $h_i$. Such a swap uses a comparison and its inverse. Together with the individual homogeneous subgroups these signs account for all matchings.

Use [the support and complementary formulas](../DeterminantsAndCountsForTensorIsomorphism/Images.md) and [the constant-fiber count](../DeterminantsAndCountsForTensorIsomorphism/Counts.md). A complementary step bijects ordinary comparisons. A support reduction from dimension $h$ to $r$ at field size $Q$ contributes $Q^{r(h-r)}|\mathrm{GL}_{h-r}(Q)|$ and a free determinant if $h>r$. At the root multiply the ordinary count by the fraction of monomial parameters meeting the equations, computed by integer normal forms.

Both structural trees have polynomial size. Local dimension sums strictly decrease down a branch. Weighted by field degree over the input field, child sums total at most the parent weight. Cache by node pair and field identification. The number of identifications for any pair is at most the degree over the input field. Terminal lookahead creates no subtree and only polynomial overhead per state. Monomial parameters concatenate on disjoint matched children, with polynomially many new parameters per node. All choices, including matchings, are fixed deterministically after earlier answers. Complete sorted factorization transcripts are uniquely checkable. The computation is total and unambiguous even when no comparison exists. $\square$

## Coarser radical steps

In either characteristic-two test in [Sections 1 and 9](Slices.md) one may replace the higher-layer requirement by the following one. For the radical $J$ take $a\ge2$ with $J^a=0$, using the first such exponent. Require an increasing sequence from $2$ to $a$ with successive entries $i,j$ satisfying $j\le2i$ and such that $1+*$ maps $J^i/J^j$ onto its fixed subspace. The empty sequence of steps is allowed for $a=2$. Test all such pairs of exponents by linear algebra and find a path by reachability, fixing the first path by a deterministic rule.

Indeed in $E/J^j$ this kernel layer has square zero. If a chosen lift of a solution has self-adjoint norm discrepancy $z$ in that layer, right multiplication by $1+y$ changes the discrepancy by $y+y^*$, with all quadratic errors zero. The affine choices, open projections and count argument in Section 4 apply along the selected path, using the kernel dimensions of these coarser traces in the order formula. Both the original first-layer test and its Hermitian variant are unchanged. This provides a sufficient test without assuming trace surjectivity on the individual intervening grades.
