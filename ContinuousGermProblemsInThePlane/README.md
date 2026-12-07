# Continuous germ problems at a point of the plane are decidable

**Status: written proof, not independently audited.**

Question (from `RealFunctionRingsDimensionDichotomy`, left open there and in `HomogeneousGermProblemsInThePlane`): is Hilbert's tenth problem decidable for germs at 0 ∈ R² of continuous functions? That is, given polynomial equations P(x₁, x₂, y) = 0 over Z, can one decide whether there is a continuous F on a neighbourhood of 0 with P(x, F(x)) = 0?

Answer: yes. Together with the undecidability for n ≥ 3 (dichotomy folder, Theorem 8), this closes the continuous germ case of the dimension dichotomy.

## Results

| # | Statement | Status |
|---|---|---|
| Lemma 1.1 | A semialgebraic family of maps X_t → S¹ is topologically trivial, as a family of maps, over the pieces of a finite semialgebraic partition of the parameter space (circle-valued form of Coste's triviality theorem for families of functions) | proved from Coste Thm 5.24 |
| Lemma 2.1 | The set S of parameters (y₀, ε, r) for which the tube {(θ, y) : (rθ, y) ∈ V, \|y − y₀\| ≤ ε} has a continuous section over the circle is semialgebraic, with a computable defining formula | proved |
| Theorem A | A continuous germ solution exists iff some y₀ with (0, y₀) ∈ V satisfies: for all small ε, (y₀, ε, r) ∈ S for all sufficiently small r | proved |
| Theorem B | H10 for continuous germs at 0 ∈ R² is decidable (polynomial equations over Z; also closed semialgebraic V over Q) | proved |
| Corollary C | If a continuous germ solution exists, a semialgebraic one exists | proved |
| Corollary D | Continuous germs at 0 ∈ Rⁿ: decidable for n ≤ 2, undecidable for n ≥ 3 | proved (n ≥ 3 from the dichotomy folder) |

## Idea

The germ problem asks for a family, in the radius r, of sections over the circles of radius r that converges to a single value y₀ as r → 0. Two parameters are used: the radius r and the radius ε of a tube around y₀. Coste's triviality theorem for semialgebraic families of *functions* gives a single trivialisation, compatible with the projection to the circle, over the band where r is small compared with ε. Along a path in this band with ε → 0 and r → 0, one section over one circle is transported to a continuous solution on a punctured disc that converges to y₀. The existence of a section at one point of the band is a first-order condition, because the set of good parameters is semialgebraic and computable.

Dimension two enters twice. The link of 0 is a curve, where sections are decided by a finite constraint problem. Families of maps to a one-dimensional target are generically trivial. Both fail for links of dimension ≥ 2, which matches the undecidability for n ≥ 3.

## Open questions

1. **C^k germs in the plane (1 ≤ k < ∞), general systems.** The topological trivialisation does not control jets at 0. The weighted homogeneous case with large weights is decidable (`HomogeneousGermProblemsInThePlane`); small weights and general systems remain open.
2. **Germs at a point of a two-dimensional semialgebraic set** (link a finite graph rather than a circle). The same argument should work with the target of the function family replaced by the graph, but the circle-valued trick in Lemma 1.1 has to be redone for vertices of valence ≥ 3.
3. **Complexity.** The decision procedure goes through a search for trivialisations. An elementary bound (for instance via a parametric version of the curve algorithm) is open.

## Credits

- M. Coste, *An Introduction to O-minimal Geometry*, Theorem 5.24 (definable triviality of families of functions), and the remark there that the analogue for maps to R² fails.
- R. Hardt, semialgebraic local triviality (Amer. J. Math. 1980); J. Bochnak, M. Coste, M.-F. Roy, *Real Algebraic Geometry*.
- A. Tarski and A. Seidenberg (decidability of real closed fields).
- Related but different: C. Fefferman and G. K. Luli, *C^m semialgebraic sections over the plane* (arXiv 2101.06334), on semialgebraic sections of semialgebraic bundles whose fibres are affine subspaces.

Prior-art check: web searches found no decidability result for continuous germ problems at a point of the plane.

Files: `Proof.md` (full proof).
