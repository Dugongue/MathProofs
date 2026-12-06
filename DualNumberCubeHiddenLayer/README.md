# The dual-number cube: hidden determinant layer and an elliptic-curve barrier

> **Update, 6 December 2026.** Statements below that decidability of the dual-number cube is open are superseded. [`DualNumberBinaryFeasibility`](../DualNumberBinaryFeasibility/DualCube.md) reduces rational polynomial feasibility to it. With the Bhargava–Burungale theorem the problem is computably enumerable complete. That reduction encodes rationals as ratios of reciprocals with a common scale and needs no visibility gadget, so the gadgets sought here are not necessary for undecidability. The structure and non-definability theorems here are unaffected.

**Status: informal written proofs, self-checked, for review. Decidability of the problem is still open.**

The dual-number cube is the trilinear form

T(x, y, z) = n_x n_y b_z + n_x n_z b_y + n_y n_z b_x

on Z² × Z² × Z², where a vector (n, b) stands for n + bε with ε² = 0. On a tripartite hypergraph each hyperedge prescribes one value T(x, y, z) = c in binary; the question is whether integer vectors exist. This continues [`NonsplitCubePairings`](../NonsplitCubePairings/README.md), which showed the problem is NP-hard, needs witnesses of exponential bit length, and is decidable on several restricted instance classes.

## Headline

**A decision procedure for the dual-number cube would compute the Mordell–Weil rank of every elliptic curve over Q with full rational 2-torsion, and so would decide the congruent number problem.** Both are known only conditionally (Birch–Swinnerton-Dyer, or finiteness of Tate–Shafarevich groups). So a proof of decidability needs new results on elliptic curves. Undecidability is not obstructed by this, and is not proved here.

The instances behind this are of constant size: one rigid block of four free vertices, six product readers, one squaring gadget per reader.

## What is proved

| Result | Where | Status |
|---|---|---|
| Decomposition T = n_x·⟨y,z⟩ + b_x·n_y n_z, with ⟨y,z⟩ a rank-two determinant pairing. A pinned vertex turns a hyperedge into a determinant edge; a register on the same pair reads the product n_y n_z. | [Hidden layer](HiddenDeterminantLayer.md) | Proved |
| Rigid block: four free vertices with a unimodular 2×2 label matrix have scalar parts (p, q, ±(λ₁₂p − λ₁₁q), ±(λ₂₂p − λ₂₁q)) for an arbitrary coprime pair (p, q). Further vertices realize any integral linear forms in (p, q). | [Hidden layer](HiddenDeterminantLayer.md), re-derived in the other three files | Proved |
| Split-form relations: for non-proportional linear forms ℓ_i, m_i, the tuples ±(ℓ_i(p,q)·m_i(p,q))_i over coprime (p, q) are definable among registers. These are thick relations of arbitrary arity; none lies in the earlier decidable fragments. | [Hidden layer](HiddenDeterminantLayer.md) | Proved |
| Complete bipartite determinant blocks with any label matrix: solutions correspond to lattices between the row lattice and Z^n with a chosen basis; a single family exactly when the 2×2 minors have gcd 1. Framed systems have finitely many computable GL₂(Z)-orbits. Gluing two pieces at a vertex adds one integer and one sign. | [Structure](HiddenLayerStructure.md) | Proved; cycles of pieces are a sketch |
| Table of all 20 hyperedge types (pinned / scalar register / slope register / free), and a two-way normal form: on a large explicit instance class the problem is Turing-equivalent to the existential theory of a language with a hidden GL₂(Z) sort. The hyperedge types left out are listed. | [Structure](HiddenLayerStructure.md) | Proved |
| Product gadget: the full ring product w = yz of Z[ε] on free vertices (content of w dividing a fixed constant), from five hyperedges. Scalar parts multiply and slopes b/n add. | [Product and visibility](ProductGadgetAndVisibility.md) | Proved |
| Visibility criterion: if any gadget copies the scalar part of a free vertex to a register without constraining its ε-part, the problem is c.e.-complete (coprime addition ⇒ addition ⇒ multiplication). | [Product and visibility](ProductGadgetAndVisibility.md) | Proved |
| Residue obstruction: representing each variable by one hidden vertex adds exact congruences to the simulated equation; sharp example with scalar part 7. One block gives no thick binary relation (O(N log N) points in an N-box). | [Product and visibility](ProductGadgetAndVisibility.md) | Proved |
| New register gadgets: all perfect squares (w = s(s+2)), coprimality of two registers in one hyperedge, non-vanishing, membership of a reader in e·Z². | [Barrier](EllipticCurveBarrier.md) | Proved |
| Barrier theorem: for E: y² = (x−e₁)(x−e₂)(x−e₃) and a candidate class s, a constant-size instance is solvable exactly when s lies in the image of the 2-descent map. Corollaries: ranks, congruent numbers. General form: rational points on (Z/2)^k-covers of the projective line. | [Barrier](EllipticCurveBarrier.md) | Proved; the open status of the target problems is cited from standard sources, not re-read |
| One block without squarings: decidable. One block with forward-only squarings: decidable when every curve component satisfies Runge's condition; an explicit instance fails the condition. | [Barrier](EllipticCurveBarrier.md) | Proved, with cited effective theorems; one reduction is a sketch |

## What is not proved

- Decidability or undecidability of the dual-number cube.
- Whether the scalar part of a free vertex can be copied without fixing its residue. This is now the exact crux: yes gives undecidability; no blocks every straight-line simulation through the hidden layer.
- Whether configurations of three or more blocks give new thick relations.
- The general "invisibility" statement (visible values cannot be added or multiplied). It is proved only for one fragment.

## Reading note

[`HiddenDeterminantLayer.md`](HiddenDeterminantLayer.md) was revised after the three companion files audited it. Their audit sections refer to the earlier wording: a missing δ ≠ 0 step in the rigid lemma, SL₂ in place of GL₂, the reader's congruence for labels other than ±1, and over-strong visibility remarks. All four points are corrected in the note as it stands.

## Weakest steps

- The barrier's target problems (ranks, congruent numbers) are described as open unconditionally on the basis of standard references and survey-level sources, not a fresh reading of the primary papers.
- Runge, Baker–Coates and Grunewald–Segal are cited from memory in the single-block decidability results.
- Cycles of glued pieces, and the general odd-cycle remark, are sketches.
- Novelty of the product gadget and the visibility criterion was checked only against the two earlier packages.

## Credits

Tunnell (congruent numbers), Silverman (descent), Runge, Baker–Coates, Grunewald–Segal, J. Robinson and Davis–Putnam–Robinson–Matiyasevich, Bhargava (cubes), Conway (topograph).
