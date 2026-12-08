# Four-term equations with a variable common exponent

**Status: written proof, not independently audited; conditional results depend on statements announced without
proof.**

## Question

In December 2026 L. Alpöge and a coauthor announced, as a Lean statement without proof (`FourTermEquation.lean`), an
explicit height bound for the diagonal equation

  c₁x₁^N + c₂x₂^N + c₃x₃^N + c₄x₄^N = 0

over every number field F, for every N ≥ 7 with N ≠ 8, at every solution with no vanishing two-term subsum. The bound
has the shape N·h(x) ≤ B(c, F), with B independent of N. What does this give for exponential Diophantine equations in
which the exponent N is itself an unknown, and how does it sit against the classical problems (equal sums of like
powers, generalised Fermat) and against undecidability of exponential Diophantine equations?

## Results

| # | Statement | Status |
|---|---|---|
| Fidelity | The Lean statement says exactly: for F, N ≥ 7, N ≠ 8, c ∈ (F^×)⁴, x ∈ F⁴ with Σ cᵢxᵢ^N = 0 and cᵢxᵢ^N + cⱼxⱼ^N ≠ 0 for all i ≠ j, N·h(x) ≤ h(c⁻¹) + A₁·Σ_{v bad for c} log Nv + A₂(d)·(1 + log\|D_F\|), A₁ = ack(13,28), A₂(d) = ack(13, d+29). It covers x₄ = 0, i.e. three-term generalised Fermat equations | reading of the statement |
| Lemma 1 | Height-zero solutions are x = λ·(ζ₁,…,ζ₄), ζᵢ ∈ μ(F) ∪ {0}; for each such shape the admissible N form a computable union of residue classes mod \|μ(F)\| | PROVED (unconditional) |
| Thm 2 | For fixed F and c, the set of all (N, [x]) with N ≥ 7, N ≠ 8, x a solution with no vanishing two-term subsum and h(x) > 0 is finite and computable. With Lemma 1, the variable-exponent equation is decidable and its full solution set is computable | CONDITIONAL on `FourTermEquation.lean` |
| Cor 3 | Over Q: x₁^N + x₂^N = x₃^N + x₄^N has only finitely many non-trivial primitive integer solutions with N ≥ 7, N ≠ 8, all with N·log max\|xᵢ\| ≤ ack(13, 30), so N ≤ ack(13,30)/log 2. ("Non-trivial" in the Lean sense is exactly the classical sense: {x₁^N, x₂^N} ≠ {x₃^N, x₄^N} and no xᵢ^N = −xⱼ^N on one side) | CONDITIONAL on `FourTermEquation.lean`; the reduction of small cases is PROVED |
| Cor 4 | For any number field F and fixed a, b, c ∈ F^×: ax^N + by^N + cz^N = 0, N ≥ 7, N ≠ 8, xyz ≠ 0, no vanishing two-term subsum, has finitely many solutions (N, [x:y:z]) of positive height, all computable | CONDITIONAL on `FourTermEquation.lean`; KNOWN-IMPLICATION from abc over number fields (Browkin; Elkies) |
| Prop 5 | Consistency: for N = 4 the equation x₁⁴ + x₂⁴ = x₃⁴ + x₄⁴ has infinitely many primitive non-trivial solutions (Euler; Elkies), so no bound of this shape can hold at N = 4; for N = 2, 3 likewise. The exclusions N ≤ 6 and N = 8 are at least consistent with what is known; N = 5, 6, 8 stay open | KNOWN; check PROVED |
| Frontier | Exponential Diophantine equations with variable exponents are undecidable (Davis–Putnam–Robinson–Matiyasevich). The four-term diagonal equation with one common variable exponent is decidable (cond.). Five or more terms with a common exponent, or four terms with independent exponents, are not covered by the announced statement | PROVED (classification of what is and is not covered) |

## Known versus new

Unconditionally, for no N ≥ 5 is it known whether x₁^N + x₂^N = x₃^N + x₄^N has a non-trivial integer solution
(the Lander–Parkin–Selfridge problem); the Fermat surfaces are of general type for N ≥ 5, so finiteness off the lines
is predicted by Bombieri–Lang but not known for any single N. The announcement is stronger than a fixed-N finiteness
statement: its bound is uniform in N, which is what lets N be an unknown. Corollary 4 is the known abc ⇒ asymptotic
Fermat implication. New here: the reading of the statement as a decision procedure for a variable-exponent
exponential Diophantine equation (Theorem 2), the height-zero analysis (Lemma 1), and the explicit finite search
bound over Z (Corollary 3).

## Weakest step

Theorem 2 needs an effective positive lower bound for the height of a projective point of P³(F) that is not
proportional to a vector of roots of unity; we use the known effective lower bounds for h(α), α ∈ F not a root of unity
(Dobrowolski, Voutier). The normalisation of the Lean height (relative or absolute) does not affect effectivity.

## Open questions

- N = 5, 6, 8 (excluded from the statement). For N = 8 the substitution yᵢ = xᵢ² reduces to the quartic surface, which
  has infinitely many points, but that gives no curve on the octic surface with infinitely many points; we do not know
  why 8 is excluded.
- Five terms with a common exponent; distinct exponents (Fermat–Catalan type with four terms).

## Credits

L. Alpöge and coauthor, announced statements, December 2026, alpo.ge/statements_only.tar.gz. L. Euler and N. Elkies
(quartic equal sums); L. J. Lander, T. R. Parkin, J. L. Selfridge; E. Bombieri, S. Lang, P. Vojta (conjectural
background); J. Browkin, N. Elkies (abc over number fields and Fermat-type consequences); E. Dobrowolski, P. Voutier
(height lower bounds); M. Davis, H. Putnam, J. Robinson, Y. Matiyasevich (exponential Diophantine undecidability).

Proofs: [Proof.md](Proof.md).
