# Positive transitive quasinilpotent operators on Hilbert lattices

Status: written proof, not independently audited.

| Result | Statement | Condition |
| --- | --- | --- |
| Lemma 1 (atoms) | On any Banach lattice of dimension ≥ 2, a positive operator that is locally quasinilpotent at an atom has a nontrivial closed invariant subspace. | Unconditional. Elementary; probably known to specialists. |
| Theorem A (dichotomy) | A Hilbert lattice of dimension ≥ 2 carries a positive quasinilpotent operator with no nontrivial closed invariant subspace if and only if it is separable and atomless. In the atomless separable case one can take a contraction for which every nonzero vector is cyclic. | Existence half uses Hexagon 2612.00658, Theorem 1.1. |
| Corollary A′ | For σ-finite μ with L²(μ) separable: such an operator exists on L²(μ) iff μ is atomless. Examples include L²(ℝⁿ). One atom anywhere rules it out. | As Theorem A. |
| Theorem B (AF algebra) | The operator of 2612.00658 lies in a simple, separable, non-unital AF algebra with dimension group ℤ[1/2]. The algebra acts irreducibly on L²[0,1] and contains no nonzero compact operator. | Uses the construction of 2612.00658, Section 3. |

Proofs: [Proof.md](Proof.md).

## Open questions
- Does some Hilbert lattice with an atom (for example ℓ², or L²[0,1] ⊕ ℂ) carry a positive operator with no nontrivial closed invariant subspace? By Lemma 1, such an operator cannot be locally quasinilpotent at any atom.
- Are lattice-positive transitive quasinilpotents dense in a natural positive cone of the AF algebra of Theorem B?
- Does an analogue of Theorem A hold for Lᵖ, 1 < p < ∞, p ≠ 2? The construction of 2612.00658 uses Hilbert-space orthogonality.

## Credits
- P. Tradacete, *A positive operator on L²[0,1] without nontrivial closed invariant subspaces*, Hexagon 2612.00658. Theorem 1.1 is used as stated. We read the proof, and the author reports a Lean formalization.
- The Hilbert-space construction it builds on: *A counterexample to the invariant subspace problem on ℓ²*, Hexagon 2612.00240.
- Classical inputs: Abramovich–Aliprantis–Burkinshaw (cycle argument on ℓᵖ), Bohnenblust–Nakano–Kakutani (abstract Lᵖ spaces), Carathéodory (measure algebras), Arveson (irreducible algebras containing compacts).
