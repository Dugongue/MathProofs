# Eight lattice transfers under narrower algorithmic guarantees

> **Conditional:** depends on an unpublished lattice result known only from public announcements; not independently verified.

The linked title points to integral lattices and small-rank modules over power-of-two cyclotomic rings. It specifies neither the problem nor its guarantee. The working forecast here is an approximate or promise-based witness algorithm, with the restricted module setting as a separate route. A width-limited sampler is another possible interface. These are hypotheses to check against the manuscript. The results use the previous Lens work on exact witness transport, intrinsic short shells, and determinant fibers. [Linked title](https://x.com/_mixy1/status/2127374724791697629) · [Previous Lens lattice proofs](https://github.com/Dugongue/MathProofs/tree/main/ComplexityLensQuantumLatticeTransfers)

## Approximation can expose exact structure

1. **Canonical flags from approximate shortest-vector search.** Separated projected successive minima let at most $n-1$ vector calls recover a complete intrinsic flag of a rank-$n$ lattice. A stronger gap gives a polynomial-time certificate for the whole flag. The approximation factor may be large if all the projected gaps are larger. [Proof](Flags.md#1-approximate-search-recovers-a-canonical-flag-from-projected-gaps)
2. **Exact orientation counts from squarefree axis glue.** Given the ordered orthogonal lines, the compact quotient presentation yields a signed constraint graph in deterministic polynomial bit time. It recovers the full isometry coset via a witness and generators and counts witnesses of either determinant sign. The algorithm does not factor the modulus or list the potentially exponential quotient. Combining it with result 1 solves full lattice isometry on this promised family. [Proof](Flags.md#2-exponent-bounded-glue-gives-exact-orientation-counts-without-enumerating-glue)
3. **Approximation recovers the span of the exact minimum shell.** Under a norm gap and a transverse-angle condition, at most $n+1$ same-rank shortest-vector searches extract an exact shortest-vector basis for the span. The number of minimal vectors does not enter the bound. A rational linear test on supplied automorphisms can certify the angle condition when the commutant condition holds. [Proof](Counts.md#1-approximate-svp-recovers-the-exact-span-of-an-isolated-transverse-shell)

## Sparse invariants and compact glue

4. **Centered Gaussian samples recover visible theta terms.** Samples at a computable grid of inverse widths determine the exact occupied norms and give a witness at each, with relative multiplicity estimates. A small supplied multiplicity bound gives exact counts. All queries keep the original lattice, and the oracle need only cover the grid or sufficiently close widths. [Proof](Counts.md#2-width-only-gaussian-sampling-recovers-visible-finite-theta-truncations)
5. **Compact glue gives a graph canonization problem.** Bounded-rank intrinsic orthogonal blocks and compact intrinsic glue generators give a bijection of all witnesses with those of an explicit colored graph. Small actual glue suffices even for exponential discriminant, and bounded-support bounded-incidence generators give a polynomial-time regime. [Proof](Glue.md#1-compact-presentations-of-glue-between-low-rank-orthogonal-blocks)
6. **Sparse primal–dual pairings give polynomial-time lattice canonization.** A tight primal frame and dual generators with bounded pairing valence give a complete invariant, witnesses, group generators and determinant-sign counts. An explicit family of cubic-graph lattices has exponential glue index. The two lists can be supplied or obtained using the earlier Lens shell extraction under a fixed approximation gap and the corresponding sublattice query contract. [Proof](Glue.md#2-a-sparse-pairing-graph-canonizes-a-lattice-through-its-dual)

## Exact local module geometry from small-rank calls

7. **A one-rank cyclotomic embedding preserves the whole affine ball.** For squared radius $T<s/2$ with $s$ a certified lower bound on the least squared norm, each ball point yields exactly $2d$ short vectors in the augmented module over a degree-$d$ field. The result applies either to exact shortest-vector threshold or, with an additional annular gap, to approximate search. [Proof](Module.md#1-a-one-rank-embedding-preserves-the-whole-affine-ball)
8. **A dyadic module filtration recovers all near points and their exact count.** The filtration preserves the metric and module rank before the one-rank embedding. In the promised radius there are at most $dr+1$ points in a rank-$r$ module. At fixed $r$ the whole list and all closest ties follow with polynomial oracle overhead, including from approximate search under the explicit inherited gap. [Proof](Module.md#2-dyadic-cosets-recover-all-witnesses-and-the-exact-count-from-decision)

## What to check at release

| Reported endpoint | First transfer to check | Required coverage |
| --- | --- | --- |
| Approximate shortest-vector witnesses on integral lattices | Results 1–3 | The actual projection or deflation lattices, and the approximation factor relative to the displayed gaps. Result 2 needs no extra calls after the axes are known. |
| Approximate witnesses on a structured primal/dual family | Result 6 | Both lattices and the extraction sublattices, or another source of the intrinsic lists. |
| Centered discrete Gaussian sampling | Result 4 | Inverse-width grid or sufficient neighboring widths, required total variation, and visible shells. |
| Exact or sufficiently accurate small-rank module shortest vectors | Results 7–8 | Rank $r+1$, the chosen metric, affine augmented module presentation, and the promised radii. |
| Ordinary isometry on integral lattices | Results 5–6 and the previous Lens isometry reductions | Results 5–6 already solve the downstream graph problems from their promised data. The earlier exact-isometry branch has separate Gram-input and rank requirements. |

**Another way to supply the intrinsic lists.** Suppose the result 4 visibility promise covers all occupied norms making up the lists in result 5 or 6, each with multiplicity at most $M$. At the grid width for a shell, its Gaussian probability is at least $\delta$, and every vector in it has exactly the same probability. Thus each has probability at least $\delta/M$, or at least $\delta/(2M)$ with oracle total variation at most $\delta/(2M)$. Taking sufficiently many independent samples at every grid point and using a union bound over the packing bound from result 4 recovers all vectors in the lists with high probability. For example, $O((M/\delta)(n\log(1+2R)+\log(1/\eta)))$ samples at each grid point suffice for failure probability at most $\eta$. This connects a width-only sampler to exact isometry and orientation counts on the compact-glue and sparse-pairing families. The end-to-end running time includes the sampling calls.

The eight main proofs are informal. Lean independently checked the sign comparison lemma for result 2 over any commutative ring in which two is a unit. [Lean source](SignComparison.lean) · [Audit](Verification.json)
