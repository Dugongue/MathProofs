# The dual-number cube in slope coordinates: the visibility crux

> **Update, 6 December 2026.** Statements below that decidability of the dual-number cube is open are superseded. [`DualNumberBinaryFeasibility`](../DualNumberBinaryFeasibility/DualCube.md) reduces rational polynomial feasibility to it. With the Bhargava–Burungale theorem the problem is computably enumerable complete. That reduction encodes rationals as ratios of reciprocals with a common scale and needs no visibility gadget, so the gadgets sought here are not necessary for undecidability. The structure and non-definability theorems here are unaffected.

**Status: informal written proofs, self-checked, for review. Decidability of the problem is still open.**

This continues [`DualNumberCubeHiddenLayer`](../DualNumberCubeHiddenLayer/README.md). The problem: on a tripartite hypergraph, prescribe one value per hyperedge of

T(x, y, z) = n_x n_y b_z + n_x n_z b_y + n_y n_z b_x,  vectors (n, b) = n + bε, ε² = 0.

The earlier package showed that a decision procedure would compute ranks of elliptic curves with full rational 2-torsion, and that undecidability would follow from one gadget: copying the scalar part of a free vertex to a register without fixing its residue ("visibility"). This package attacks that gadget. **It is neither found nor excluded.** What is proved narrows both sides.

## The picture

A primitive vector with n ≠ 0 is a rational θ = b/n in lowest terms, and

T(x, y, z) = n_x n_y n_z (θ_x + θ_y + θ_z).

Label-0 hyperedges give full addition of rationals. Determinant edges are Farey-type relations, frames are Farey edges, registers are rationals with fixed numerator (unit fractions), and the product readers are the unit fractions 1/(D D′) attached to Farey pairs. Scalar parts are seen only through nonzero labels. Visibility asks for the map θ ↦ 1/D(θ).

## What is proved

| Result | Where | Status |
|---|---|---|
| Slope identity, near-coprimality on nonzero hyperedges, residue congruences, dictionary between ring operations and slope operations. | [Slope coordinates](SlopeCoordinates.md) | Proved |
| Lattice criterion: for fixed scalar parts an instance is solvable iff an explicit rational vector lies in an explicit lattice; solutions with the same scalar parts differ by fractional twists. | [Slope coordinates](SlopeCoordinates.md) | Proved |
| Eight equivalent or sufficient forms of the crux: visibility, equal denominators, denominator divisibility, modular inverse of slopes, the coordinate swap, the lower unipotent map, coprime multiplication of registers, visibility into an integer slope. | [Slope coordinates](SlopeCoordinates.md), [gadget search](VisibilityGadgetSearch.md), [unit fractions](UnitFractionTheory.md) | Proved (implications to c.e.-completeness; one sign variant is a sketch) |
| The positive-existential theory of (Q; +, "is a square") reduces to unit-fraction equations with binary affine links alone. Consequently the elliptic-curve barrier, and rational points on split hyperelliptic curves and intersections of diagonal quadrics, already live in that small fragment; no frame, reader or coprimality gadget is needed. | [Unit fractions](UnitFractionTheory.md) | Proved; hand-checked on y² = x³ − 36x and y² = x³ − 25x |
| Conditional: if Büchi's problem has a positive answer over Q, Hilbert's tenth problem over Q reduces to the dual-number cube. | [Unit fractions](UnitFractionTheory.md) | Conditional; the literature input is cited from secondary sources |
| No algebraic obstruction: over Q, without integrality of denominators, the same language defines inversion and hence multiplication. Any proof that visibility is impossible must use integrality. | [Unit fractions](UnitFractionTheory.md) | Proved |
| Multiplier systems: exact condition for vertexwise multiplication by elements of Z[ε] to preserve solutions. Prime-scaling criterion: a set of vertices can have its scalar parts multiplied by new primes iff a rational linear system on that set is solvable. | [Multipliers](MultiplierSystemsAndImpossibility.md) | Proved; the register term in the converse half is terse |
| Impossibility of visibility for two gadget classes: gadgets where the free vertex reaches a nonzero hyperedge through a pendant label-0 chain avoiding the register; tree gadgets whose path from the vertex to the register has no branches at inner vertices. | [Multipliers](MultiplierSystemsAndImpossibility.md) | Proved; the degenerate case of the tree theorem should be re-read |
| Every impossibility argument breaks at the same configuration: the free vertex lies on a cycle of nonzero hyperedges with different slope sums, as in a frame. A visibility gadget, if one exists, must contain such a cycle tied to the register through readers. | [Multipliers](MultiplierSystemsAndImpossibility.md) | Proved as a necessary condition; the two-multiplier analysis of the cycle is a sketch |
| Exact kills of natural constructions: two determinant edges to registers; shared partner pairs; the fan difference n²; fans of θ and 2θ; constant-coefficient combinations of one fan's readers. | [Gadget search](VisibilityGadgetSearch.md) | Proved |

## What is not proved

- Decidability or undecidability.
- Existence or non-existence of a visibility gadget in general.
- Whether the conditional reduction from Hilbert's tenth problem over Q can be made unconditional.

## Weakest steps

- Büchi's problem over Q, Vojta's theorem and the status of Hilbert's tenth problem over Q are cited from abstracts and secondary sources; whether the cited theorem covers Q without exceptional sequences was not verified.
- The converse half of the prime-scaling criterion and the degenerate case of the tree theorem are written tersely.
- The two-multiplier analysis on a frame cycle is a sketch.
- Novelty was checked only against the earlier packages in this series and a literature search by keywords; no result on decidability of unit-fraction systems was found.

## Credits

Büchi; Vojta; Pasten, Pheidas and Vidaux (survey on Büchi's problem); Tunnell; Silverman; J. Robinson; Davis, Putnam, Robinson and Matiyasevich; Farey; Lipshitz.
