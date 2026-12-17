# Variants, crossovers and boundaries

[Project index](README.md)

## Tensor variants

**A vertex cover bound.** For an ordered trilinear system choose a set of vertices meeting every edge. Enumerate invertible maps only on these vertices. Freeze a proposed map by marking its basis and the proposed images. Contract one chosen occurrence per edge on that basis and on the proposed target images. The remaining constraints are ordered pairings, even with repeated occurrences. Every solution belongs to exactly one branch. The number of trials is at most $q^{\sum_v d_v^2}$ over the chosen vertices. For positive dimensions one can branch on the three vertices of an uncovered edge for at most the squared-dimension budget many levels. Delete zero-dimensional edges first. This extends the output-only enumeration in 02 to a common small input. The joint-span bound of 03 can be better. Section 5 of note 04 removes the supplied-selection assumption and gives a separate orbit method.

**A growing-field sufficient condition.** The orbit argument in 04 costs polynomial time in the explicit size, the maximum number of images of a support basis vector, and the largest local orbit actually traversed, with the stated base comparison costs. For each nonpure edge it suffices that the sum of squared slot ranks over ranks at least two, multiplied by $\log q$, is $O(\log N)$. Scalar slots contribute one combined scalar. If any nonpure edge remains, this bound implies polynomial $q$, allowing exhaustive field root search. Pure edges alone use the reduction in 03. The cost condition is per edge, not a sum over the whole family.

**What remains outside.** The methods do not resolve general square tensor isomorphism, freely permutable labels, the complex fixed-slice orbit problem, or average-case questions for unrestricted tensors. A tuple of separately attainable determinants need not be jointly attainable. The coset keeps this dependence.

## Completion variants

**No anchor, two columns per edge.** For an isolate-free graph, observe the two columns giving the identity matrix on the two endpoint rows. In intermediate dimension $r\ge2$, every factorization chooses nonzero projective rows, and the two columns have $q^{2(r-2)}$ lifts per edge. The factor count is the anchored count in 03. If a disjoint clique on $(q^r-1)/(q-1)$ vertices forces rank at least $r$, divide this count by $|\mathrm{GL}_r(q)|$ for the unanchored matrix count, and account for the clique's factorial number of colorings. Without a rank lower bound use the triangular inversion in 04. Replacing the identity edge block by any invertible block preserves the factor count.

**An alternative rank-two construction.** With a separate identity anchor, add a private column for each vertex, observing one against its row to force nonzero. Orient every edge arbitrarily and observe one at the tail and zero at the head. Distinct projective rows give a unique edge column. For each labeled projective coloring there are $[q(q-1)]^{|V|}$ completions from the representatives and private columns. The cycle orientation and degree gadget in 04 eliminate the private columns and the anchor in the fixed-field hardness reduction.

**Rank one with unknown support.** The independent-set count in 03 also gives a tractable case if the optional zero graph is a forest. Root each component. For a vertex combine child weights for exclusion by multiplying the sums of the two child states. For inclusion multiply the child exclusion weights and $q-1$. Sum the root states and multiply across components. The same recurrence handles the all-optional correction in 03. For Laurent search, repeated squaring on a single all-active row implements each multiplication with a three-entry monomial equation, so large exponents can also be encoded by many small rows. Every intermediate value is forced.

## Analytical refinements

The code criterion in 02 quantifies over every translate. Section 7 of 04 handles one translate exactly for even powers. For any exponent at least two, a negative dual pair means two signs are always opposite. Equal positive amplitudes on those two coordinates and opposite input signs violate the comparison. Positive dual pairs may be collapsed by summing their functions. If the collapsed signs have uniform antipodal symmetrization, the independent bound applies, and the triangle inequality enlarges the grouped norms to the sums of the original norms. The independent scalar moment is coordinatewise nondecreasing on nonnegative amplitudes by conditioning on all other signs and using convexity and symmetry.

The non-even rigidity argument in 04 uses the minimal nonzero even bias and requires its weight to exceed $p+3$. In particular a four-sign constraint with positive parity in the range $2<p<3$ is not classified by that argument. The four-sign **negative** parity example in 02 is a genuine obstruction. No complete fixed-coset classification for all non-even powers is asserted.

## Limits of related reductions

- A six-element not-all-equal relation cannot occur as a projection of a coset contained in the eight-element sign cube. This does not rule out unrelated reductions.
- If line signs are unavailable as native variables in odd characteristic, one may restrict a free line scalar $x$ to signs by forcing a fresh nonzero scalar equal to $x-c$ for each other nonzero $c$. These are affine rows. The homogeneous four-term construction on quadratic lines in 02 is stronger for sign problems.
- The quadratic-order completion comparison produced results over fields only. In particular the rank-two anchored addition example is a projected-coset obstruction and gives no real-quadratic order algorithm.
- Arithmetic checks include $1^2+2^2=0$ and $3^3+3=0$ in $\mathbb F_5$, the cubic example in $\mathbb F_7$ in 02, and the binary cubic example in 03. The same finite-characteristic issue invalidates a naive positive-summand range argument. The original rational and topological classifications remain separate.
- The independent-sign estimates are separate hypotheses. The comparison transfers whenever its independent hypothesis and the stated code condition hold.

## Limits of verification

The notes give written proofs and small-case checks. The overlap of the strengthened statements with existing literature has not been exhaustively classified. Any priority claim would need that review.
