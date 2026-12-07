# Positive transitive quasinilpotent operators on Lᵖ, 1 ≤ p < ∞

Status: written proof, not independently audited.

| Result | Statement | Basis |
| --- | --- | --- |
| Theorem P | For every 1 ≤ p < ∞ there is a positive contraction T on Lᵖ[0,1] with spectral radius 0 for which every nonzero vector is cyclic. The real restriction has the same property. | Adaptation of Tradacete's L² construction (Hexagon 2612.00658). Every step was re-derived in ℓᵖ/Lᵖ, and the cyclicity argument was modified (L¹ averaging, faster-decaying tolerances). |
| Theorem Q (dichotomy) | An abstract Lᵖ space (1 ≤ p < ∞) of dimension ≥ 2 carries a positive quasinilpotent operator with no nontrivial closed invariant subspace if and only if it is separable and atomless. | Theorem P, the Bohnenblust–Nakano–Kakutani representation, Carathéodory's theorem, and the atom lemma. |
| Corollary Q′ | For σ-finite μ with Lᵖ(μ) separable, such an operator exists on Lᵖ(μ) iff μ is atomless. Examples: L¹[0,1], Lᵖ(ℝⁿ). | As Theorem Q. |

Proofs: [Proof.md](Proof.md).

## What changes from p = 2
- Hahn–Banach replaces orthogonality: a non-cyclic f would have an annihilating g ∈ L^{p′}.
- The original proof averages over dyadic "words" in ℓ². Here the averaging is done in L¹, which works for all p, including p = 1 where the dual is L^∞. The tolerances are made to decay like 4^{−n}·min δ_j so that the level n can be chosen after f and g.
- Lemma 2.1 of 2612.00658 (companion polynomial) and the triangular-basis fact are norm-free. The remaining estimates hold verbatim in ℓᵖ because block-diagonal operators on disjoint coordinate blocks have norm equal to the maximum of the block norms.

## Open questions
- The atomic case: ℓᵖ (the question of Abramovich, Aliprantis and Burkinshaw), and Lᵖ[0,1] ⊕ ℂ. See the companion package *AtomObstructionsForPositiveTransitiveOperators* for necessary conditions.
- Is there a single positive operator on [0,1] that is transitive on every Lᵖ, 1 ≤ p < ∞, at once?
- Other separable atomless lattices, such as Orlicz and Lorentz spaces and ℓ^q-sums of Lᵖ. On C[0,1] the answer is no (Krein–Rutman).

## Credits
- P. Tradacete, *A positive operator on L²[0,1] without nontrivial closed invariant subspaces*, Hexagon 2612.00658. The construction and its structure are his; we adapt it.
- *A counterexample to the invariant subspace problem on ℓ²*, Hexagon 2612.00240, and C. Badea's exposition, Hexagon 2612.00458.
- Classical inputs: Bohnenblust–Nakano–Kakutani (abstract Lᵖ spaces) and Carathéodory (measure algebras).
- We found no earlier construction of a positive operator without nontrivial closed invariant subspaces on Lᵖ[0,1], p ≠ 2. We searched the Hexagon archive and the web.
