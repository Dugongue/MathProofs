# One positive operator without invariant subspaces on every separable rearrangement-invariant space

Status: written proof, not independently audited.

P. Tradacete (Hexagon 2612.00658) built a positive quasinilpotent contraction on L²[0,1] for which every nonzero vector is cyclic. This refuted the Abramovich–Aliprantis conjecture. Our earlier package *PositiveTransitiveOperatorsOnLp* adapted the construction to each Lᵖ, 1 ≤ p < ∞, but with a different operator for each p, and asked whether one operator could serve all p at once.

Here we answer that question, and more. A single positive operator T on [0,1] is a quasinilpotent contraction with every nonzero vector cyclic, simultaneously on every rearrangement-invariant space with absolutely continuous norm: all Lᵖ, Lorentz spaces L^{p,q} with q < ∞, Orlicz spaces with Δ₂, Lᵖ ∩ L^r, and so on. The same holds on the half-line, and for every separable atomless σ-finite measure space.

The proof does two things. It runs Tradacete's induction in the norm max{‖·‖_{L¹→L¹}, ‖·‖_{L^∞→L^∞}} of the function operator. It also chooses the lengths of the new intervals geometrically, so that block-diagonal operators still have norm equal to their largest block. Calderón's interpolation theorem then moves every estimate to an arbitrary rearrangement-invariant norm. The cyclicity argument is the weighted-L¹ averaging argument, and it never refers to the target space.

## Main theorems

**Theorem A.** There is one positive linear operator T on L¹[0,1], mapping L^∞ into itself, with the following property. For every rearrangement-invariant Banach function space X on [0,1] with absolutely continuous norm (equivalently, X separable), T is a contraction on X with spectral radius 0, and every nonzero vector of X is cyclic for T. The real restriction has the same property.

**Theorem B.** The same holds on (0,∞), with one operator T on L¹ + L^∞, for every rearrangement-invariant X with absolutely continuous norm. In particular it holds on every Lᵖ(0,∞), 1 ≤ p < ∞.

**Corollary C.** On every σ-finite measure space with separable atomless measure algebra, there is one positive operator that is a quasinilpotent contraction with every nonzero vector cyclic on all Lᵖ(μ), 1 ≤ p < ∞, at once.

## Results

| Statement | Status |
| --- | --- |
| Tradacete's inductive step (Prop. 2.2 of 2612.00658) holds in the norm ‖·‖_* = max(L¹, L^∞) of function operators on cells, with geometric copy lengths | PROVED (Prop. 2.1) |
| Theorem A: one T, every separable r.i. space on [0,1] | PROVED |
| Theorem B: one T, every separable r.i. space on (0,∞) | PROVED |
| Corollary C: one operator for all Lᵖ(μ), μ separable atomless σ-finite | PROVED |
| Equal interval lengths at each level are impossible on [0,1] (they force infinite total length) | PROVED (remark) |
| Atomic lattices (ℓᵖ, Orlicz and Lorentz sequence spaces, L²[0,1] ⊕ ℂ) | OPEN |

Inputs: the construction and Lemmas 2.1 and 4.1 of Tradacete, Hexagon 2612.00658 (we re-derive each step used). Calderón's theorem as in Bennett–Sharpley, *Interpolation of Operators*, Ch. III, Thm 2.12. Duality and absolute continuity facts from Bennett–Sharpley, Ch. I. Carathéodory's measure-algebra theorem.

Proofs: [Proof.md](Proof.md).

## Relation to the literature

- Tradacete (Hexagon 2612.00658): L²[0,1] only, and the ℓ² norm of the coefficient matrix is used throughout.
- The package *PositiveTransitiveOperatorsOnLp*: each Lᵖ[0,1] separately, with a different operator for each p. It explicitly left open whether one operator works for all p. Theorem A settles this, and Corollary C extends it to all separable atomless σ-finite measures.
- The package *AtomObstructionsForPositiveTransitiveOperators*: lattices with an atom admit no quasinilpotent example. Positive transitive operators there must have r_ess = r > 0. Taken together, the dichotomy "separable atomless ⇒ yes" now covers the whole rearrangement-invariant class, not only Lᵖ. The atomic side (the question of Abramovich, Aliprantis and Burkinshaw on ℓᵖ) is untouched.
- Earlier positive results go the other way: Abramovich–Aliprantis–Burkinshaw (local quasinilpotence on ℓᵖ, compact-friendly operators) and de Pagter (compact quasinilpotent). Lattice versions on C(K) (Krein–Rutman) also always give invariant subspaces.

## Open questions

1. Every separable atomless order-continuous Banach lattice, not necessarily rearrangement-invariant? Examples include weighted mixed-norm spaces such as Lᵖ(L^q) on [0,1]². Calderón's theorem is not available there, and block-diagonal operators need not have norm equal to their largest block.
2. ℓ² and L²[0,1] ⊕ ℂ: any example is not quasinilpotent and has r_ess = r > 0.
3. Can T be chosen to be a kernel operator? Can it be chosen in a prescribed Schatten-like ideal of the L²–L² theory? (Transitive quasinilpotents are never compact.)

## Score

6/10. It settles an explicit open question of our earlier package and extends the counterexample to the Abramovich–Aliprantis conjecture from L² to the whole separable rearrangement-invariant class with a single operator, but it does not touch the atomic case. Proposed Top-40 rank: about 32.

## Credits

- P. Tradacete, *A positive operator on L²[0,1] without nontrivial closed invariant subspaces*, Hexagon 2612.00658: the construction and its two-copy companion-polynomial mechanism.
- *A counterexample to the invariant subspace problem on ℓ²*, Hexagon 2612.00240, and the expositions of C. Badea (Hexagon 2612.00458) and S. Nayak (Hexagon 2612.00541).
- C. Bennett and R. Sharpley, *Interpolation of Operators* (Academic Press, 1988): Calderón's theorem and rearrangement-invariant spaces.
- Y. A. Abramovich, C. D. Aliprantis, O. Burkinshaw: the questions on ℓᵖ and the conjecture refuted here.
