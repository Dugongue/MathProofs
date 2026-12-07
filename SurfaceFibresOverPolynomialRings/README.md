# Surface fibres over polynomial rings

Status: **written proof, not independently audited.**

Question. Hilbert's tenth problem over C[z] (coefficients in Q̄[z]) is decidable for systems whose generic fibre over C(z) has dimension ≤ 1 (now unconditionally: `UnconditionalPolynomialSectionsOfCurveFamilies`) and undecidable in fibre dimension 11 (9 conditional on a preprint). What happens in fibre dimension 2: which classes are decidable, and what blocks the rest?

## Results

| # | Statement | Status |
|---|---|---|
| Thm A | **Degree principle.** If the generic fibre of a component is finite over a product of hyperbolic affine curves and split tori, polynomial points on it have computably bounded degree; existence is decidable, in any fibre dimension | proved (uses the unconditional curve bound) |
| Cor A1 | Decidable in every fibre dimension: subvarieties of split tori (units of C[z] are constants); finite covers of products of hyperbolic curves (e.g. C₁ × C₂, general-type surfaces finite over such a product); hyperbolic curve × G_m | proved |
| Thm B | Two Pell tori plus one divisibility at z = 1: fibre dimension 2, solvable iff a given P(x, y) = 0 has an integer solution | KNOWN in this repository (`ProductsOfPellToriOverPolynomialRings`), restated |
| Cor B1 | Full decidability in fibre dimension 2 would decide integer solvability of two-variable equations, a problem listed as open (Gasarch, arXiv:2104.07220) | proved reduction |
| Thm C | Conditional on an explicit effective function-field Vojta statement (EV2) for log-general-type surfaces, every fibre-dimension-2 component of log general type is decidable; difficulty then lives in log Kodaira dimension ≤ 1 (the Pell products have log Kodaira dimension 0) | CONDITIONAL on (EV2) |
| Thm D | Rank-one tori × G_m^e reduce to one-integer constructible exponential problems ∃n: (n, λ₁ⁿ, …, λ_kⁿ) ∈ E; conversely fibre dimension 1 + e contains every zero problem Σ_{j ≤ e+1} c_j λ_jⁿ = 0 (n ∈ Z) | proved |
| Cor D1 | A second, Skolem-type source of difficulty, independent of the number of free integers; nontrivial only from fibre dimension 3; for order ≥ 5 the one-sided Skolem problem is open | proved embedding; bi-infinite status not claimed |

Not achieved: no lowering of the undecidable bound 9; decidability of rank-one components T × G_m in fibre dimension 2 is left open; abelian-scheme factors not treated.

## Known vs new

Known: Denef's Pell encoding and Theorem B (this repository); the Esnault–Viehweg height bound; Skolem-problem status; Corvaja–Zannier's function-field case of Vojta's conjecture. New here (not found in the literature, light search): the degree principle and its classes, the conditional log-general-type reduction, and the Skolem-type embedding in rank-one tori with constant parameters.

## Open questions

1. Is H10 over C[z] decidable for components with generic fibre T × G_m (one Pell torus, one split torus), fibre dimension 2?
2. Which twisted 2-tori of rank 1 (non-product) are decidable?
3. Degree-bounded classes from abelian schemes over A¹ (function-field Lang conjecture, effective forms).
4. An undecidable system in fibre dimension < 9 over C[z].

## Credits

J. Denef (Trans. AMS 242, 1978); H. Esnault and E. Viehweg (Compositio Math. 76, 1990); P. Corvaja and U. Zannier (J. Algebraic Geom. 17, 2008); W. Gasarch (arXiv:2104.07220); M. Mignotte, T. N. Shorey and R. Tijdeman, N. K. Vereshchagin, P. Bacik (arXiv:2409.01221) for the Skolem problem; Y. Bilu, F. Luca, J. Nieuwveld, J. Ouaknine, D. Purser and J. Worrell for conditional decidability of Skolem for simple sequences.

Proofs: [Proof.md](Proof.md).
