# ContinuousComplexFunctionsOneVariable

**Status: written proof, not independently audited.** It rests on cited results from singularity theory (Verdier's generic fibration theorem, Lê's fibration theorem, the Briançon–Maisonobe–Merle a_f theorem) and on computability of Whitney stratifications and of semialgebraic connected components. No priority claimed; the literature search was light.

## Question

For a ring R with C[z] ⊆ R ⊆ C(C, C) (complex functions of one complex variable, from polynomials up to all continuous functions), is there an algorithm deciding whether a polynomial system with coefficients in Z[z] (or Q̄[z]) has a solution in R? For two or more variables the answer is "no" for every such ring (package `HilbertTenthSandwichFunctionRings`). One variable was open; the method there needs a two-dimensional base.

## Results

| Claim | Status |
|---|---|
| **Theorem 1.** H10 over C(C, C), coefficients in Q̄[z] (plain language {0,1,+,·,z} included), is **decidable**. Equivalently: existence of a continuous section of a complex algebraic map V → A¹ is decidable | PROVED (written proof, cited singularity theory) |
| **Theorem 2.** Explicit criterion: some component c of the generic fibre such that, at each atypical value b, the transport of c contains a monodromy-fixed component of the Milnor fibre at some point of V_b | PROVED |
| **Theorem 3.** No computable G ↦ S_G with (G solvable ⇒ S_G solvable in C[z]) and (G unsolvable ⇒ S_G unsolvable in C(C, C)): the sandwich method has no one-variable analogue | PROVED (from Theorem 1 + DPRM) |
| **Corollary 4.** For any ring R in the interval (e.g. O(C)), any undecidability reduction must have a non-recursive set of instances solvable continuously but not in R | PROVED |
| **Proposition 5.** Strict gaps: a Picard-type system solvable in C(C, C) but not in O(C); a unit system solvable in O(C) but not in C[z] | PROVED |
| Same decidability for C(U, C), U ⊆ C open semialgebraic, and for C(X(C), C), X a smooth affine curve over Q̄ | sketch |
| O(C) itself | OPEN |
| C^∞ / C^ω complex functions on the plane with constant z | OPEN |
| Continuous semialgebraic or polynomial-growth functions (expected same as C(C, C)) | OPEN |
| Continuous sections of algebraic families over P¹ / compact curves | OPEN (reduces to a conjugacy-type problem in π₁ of the fibre) |

Combined with Denef's theorem (C[z] undecidable) and the sandwich theorem in dimension ≥ 2: **for continuous complex functions, H10 is undecidable in complex dimension ≥ 2 and decidable in dimension 1**, while in one variable the interval C[z] ⊆ R ⊆ C(C, C) runs from undecidable to decidable.

## Method

1. A solution in C(C, C) is a continuous section of f : V → C, f(z, u) = z.
2. Outside a finite set B, f is a locally trivial fibration (Verdier).
3. π₁(C ∖ B) is free and the end at infinity imposes no condition. So the local problems at the points of B interact only through the choice of one component of the generic fibre: the homotopy classes of local sections, which could carry word-problem complexity, never have to be compared.
4. A continuous section through p ∈ V_b exists iff the Milnor monodromy at p fixes a component of the Milnor fibre. A shrinking-ball construction using the collar retraction of Milnor tubes gives continuity at b.
5. Everything left is π₀ of semialgebraic sets at finitely many sample points (one per connected stratum of each atypical fibre), which is computable.

Theorem 3 follows because C[z] ⊆ C(C, C): a uniform reduction would decide Diophantine equations over Z.

## Open questions

1. H10 for O(C) with coefficients in Z[z] (Corollary 4 says where any hardness must come from: continuously solvable instances killed by holomorphic rigidity or growth).
2. Smooth and real-analytic complex functions of one complex variable with the constant z.
3. Whether every ring between continuous semialgebraic functions and C(C, C) has the same solvable systems.
4. Continuous sections over P¹ or compact Riemann surfaces, where a product relation couples the local classes.
5. Added predicates (constant functions), or z̄ as an extra constant.

## Credits

- Denef (1978): H10 for polynomial rings in characteristic 0.
- Pheidas–Vidaux (arXiv 1711.09412); Pasten (arXiv 2406.12791); Garcia-Fritz–Pasten (arXiv 2004.00612): Diophantine problems for entire functions.
- Verdier (1976), Thom–Mather (isotopy lemmas), Lê Dũng Tráng (1977, fibration theorem), Briançon–Maisonobe–Merle (1994, a_f condition), Mostowski–Rannou and Helmer–Nanda (computing Whitney stratifications), Collins (cylindrical algebraic decomposition).
- The two-or-more-variable sandwich theorem and the real function ring results: earlier packages of this repository (`HilbertTenthSandwichFunctionRings`, `EntireFunctionsHilbertTenth`, `RealFunctionRingsHilbertTenth`, `RealFunctionRingsOneVariable`).

See [Proof.md](Proof.md).
