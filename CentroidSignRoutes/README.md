# Twenty routes to determinant sign over F3

The target is a deterministic polynomial-time many-one reduction from signed isomorphism of arbitrary raw scalar-residue commutative local cube-zero rings to ordinary ternary Tensor Isomorphism over \(\mathbb F_3\). In the rank-two centroid construction, this would decide both odd self-automorphism existence and relative orientation. The same signed comparison has an ordinary-isomorphism guard built into each one-query reduction below.

## Eight main results

| Result | Exact sufficient condition | Ordinary TI use |
| --- | --- | --- |
| [Rank-gap cancellation](Duality.md#theorem-1-sign-cancellation-from-a-raw-multiplication-rank-gap) | A rank gap recovers a characteristic odd-codimension subspace. A mixed multiplication map cancels the large subspace, leaving small kernel and output pieces. | One query |
| [Split adjoints](Duality.md#theorem-2-sign-transfer-through-split-adjoints) | Two exchanged adjoint idempotents cut the tangent space into odd-dimensional factors. Only the small mixed relation space and a swap bit contribute. | One query |
| [Alternating multiplicities](Representations.md#theorem-1-alternating-multiplicity-space-of-a-simple-symplectic-adjoint) | A simple symplectic adjoint exposes an alternating multiplicity space, and the sign transfers to its small ambient quotient and a scalar. | One query |
| [Nonreduced slice ratios](Representations.md#theorem-2-coupled-slices-over-an-even-length-local-ratio-algebra) | A free module over an even-length intrinsic local ratio algebra and a small ratio-slice defect cancel the large semilinear sign. | One query |
| [Coupled orthogonal factors](Representations.md#theorem-3-many-small-field-factors-with-arbitrarily-coupled-slices) | Intrinsically labeled orthogonal factors of even field degree with small successive slice widths may have arbitrarily coupled outputs and unbounded total ambient defect. | One query |
| [Output-side witness and sign search](Search.md#theorem-1-output-side-search-and-determinant) | A polynomial-size intrinsic spanning configuration in the output or its dual suffices. This includes a logarithmic output dimension and examples with unbounded output dimension. | Polynomially many adaptive queries |
| [Token-graph determinant](GraphOrientation.md#b-signed-block-permutations-from-a-token-graph) | A characteristic connected graph of logarithmic degree and linked local determinants suffice for unordered blocks. Block dimensions and vertex degrees need no parity agreement. | One query |
| [Adjacency-quotient determinant](GraphOrientation.md#c-dense-bipartite-graphs-via-adjacency-quotients) | A connected bipartite graph with small combined adjacency nullity leaves only a small radical and a part-swap sign. | One query |

For both graph results, the [raw cube-zero construction](GraphOrientation.md#d-raw-scalar-residue-cube-zero-rings-encoding-the-graph-routes) gives rings of dimension \(5m+6\) from \(m\) graph vertices. It preserves both signs and recovers the graph from undecorated multiplication tables. The dense family has linearly growing graph degree and includes sign-rigid examples. Additional written proofs cover odd-type level algebras, a higher Koszul strand test, parity-rigid anchor queries, and logarithmic-depth monotone formula composition. The standard graph parity-flow step and the older positive-OR construction are prior work and are excluded from the eight rows.

## Twenty routes and discovery status

Each linked proof note gives the hypothesis checks, source links, and the remaining step for an unrestricted result.

| Route | Nearest established technique and outcome |
| --- | --- |
| 1. Rank-gap filtration | Characteristic refinements were known. A raw rank-gap cancellation proof works in odd codimension. [Duality](Duality.md) |
| 2. Exchanged adjoints | Known adjoint involutions expose the factors. A mixed-product sign formula gives a one-query reduction. [Duality](Duality.md) |
| 3. Level-algebra pairings | Known complementary-grade duality provides injections. Odd socle type gives a sign formula with a small total defect. [Duality](Duality.md) |
| 4. Fixed Koszul strands | Known determinant-of-complex identities give a sufficient homology-width test outside the complete-intersection hypothesis. [Duality](Duality.md) |
| 5. Sign-preserving Gorenstein embedding | Classical dual idealization cancels the original sign. A universally sign-preserving replacement was not found. [Duality](Duality.md) |
| 6. Output individualization | Known pinned queries and simultaneous congruence give a polynomial-query algorithm when intrinsic output candidates span. [Search](Search.md) |
| 7. Parity-rigid anchors | A partial slice tuple can determine the tangent sign. A written sufficient one-query proof keeps the remaining output moves free. [Search](Search.md) |
| 8. Overlapping adjoint outputs | Known adjoint splits produce output candidates that can overlap while spanning a large output. An explicit family realizes the search hypothesis. [Search](Search.md) |
| 9. Monomial code search | Published code routines start with a given coordinate set. Uniform recovery of a small frame for all tensors remains absent. [Search](Search.md) |
| 10. Branch compilation | Earlier work has positive OR. The new proof covers explicit logarithmic-depth monotone formulas with a fixed tensor-system signature. [Search](Search.md) |
| 11. Symplectic multiplicities | Known involution decompositions recover the ambient space. Its alternating determinant supplies the sufficient test. [Representations](Representations.md) |
| 12. Local slice ratios | The previous field-ratio result did not cover nilpotents. Even residue length and freeness give a cancellation for nonreduced ratio rings. [Representations](Representations.md) |
| 13. Derivations and the densor | Known compression leaves a simultaneous-normalizer determinant problem. A one-dimensional densor alone gives no general test. [Representations](Representations.md) |
| 14. Coupled orthogonal factors | Ordered slice intersections and semilinear determinant readouts give a sufficient test with unbounded total ambient defect. [Representations](Representations.md) |
| 15. Pfaffians and blow-ups | Published rank algorithms provide individual witness data. A small equivariant family that reads the sign on arbitrary inputs was not found. [Representations](Representations.md) |
| 16. Parity routing | CFI incidence constraints and the project's parity-flow construction are established. They supply a supporting lemma. [Graph orientation](GraphOrientation.md) |
| 17. Pair orientation on token graphs | The token graph is known. Routing its pair flips removes the prior block-degree parity restriction. [Graph orientation](GraphOrientation.md) |
| 18. Bipartite adjacency pairing | The pairing cancels the large quotient. Its radicals and the part-swap line give a one-query test on a dense class. [Graph orientation](GraphOrientation.md) |
| 19. Transfer the inversion-space gadget to F3 | The project has a characteristic-two inversion space and a scoped odd-characteristic obstruction. A general cross-characteristic transfer was not found. [Graph orientation](GraphOrientation.md) |
| 20. Extend scalars and descend | Marked descent recovers the original transporter. No general block-exposing extension that also retains the sign was found. [Graph orientation](GraphOrientation.md) |

## Search and verification scope

Four researchers, including the lead, examined primary papers, matching declarations in the canonical Lean tree, and the federated source and checked-type DAG. The searches included the previous centroid-sign package and the older raw-residue determinant notes. Source hits and historical checked types were inspected at the declaration level where relevant. For example, one checked-type hit with the name of the even-graph-isomorphism reduction is a definition of the open proposition. The search was bounded and publication priority is unverified. No source examined supplied the unrestricted ordinary-TI reduction sought here. [Classical-group TI and Open Question 1.9](https://arxiv.org/html/2306.03135v2#S1.SS5) · [TI over commutative rings](https://arxiv.org/html/2611.00735)

The sufficient reductions are written proofs. [ParityFlow.lean](ParityFlow.lean) independently passed a Lean kernel check and transitive axiom audit for the star parity identity. The general scalar-residue cube-zero problem remains open in this work. Its tangent and output spaces need not expose any of the small subquotients, recoverable blocks, or spanning configurations used in these results.
