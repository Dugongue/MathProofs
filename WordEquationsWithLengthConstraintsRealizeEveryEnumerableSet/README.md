# Word equations with length constraints realise every enumerable set

**Status: informal, not independently audited.** Proved modulo S. Gambhir, *Satisfiability of Word Equations with Length Constraints Is Undecidable*, arXiv 2612.13897, Theorems 1 and 4 (with the scale formula of its Section 4, used in its Theorem 5). The added arguments are short; this package records what the new theorem gives once it is read as a definability theorem, and how far it transfers to groups and trace monoids.

## New input and what it is combined with

- **New (arXiv 2612.13897, Gambhir).** Satisfiability of a conjunction of word equations and length equalities over {0, 1} is undecidable (Theorem 5); one word equation plus length equalities suffices (Corollary 6). The proof goes through existential Presburger arithmetic with divisibility and a binary scale predicate (Theorem 1), and every arithmetic variable x is represented by a word X with |X| = x (Theorem 4).
- **Ours.** (i) Fixed-object universality: in our bilinear work, one fixed system has every c.e. set as the answer set of linearly varying named values (ProductReadoutLaw, Result 2.1). (ii) The open "rank-one" cell of CliffordGluingCreatesBilinearHardness: free-group equations glued to an abelian component of shadow rank 1, i.e. free-group equations with linear constraints on one homomorphism to ℤ; recorded elsewhere as "the free-group analogue of word equations with length constraints". (iii) The same cell for groups with first Betti number 1 is Problems 3–4 of Ciobanu–Garreta (arXiv 2204.13946).

## Results

| # | Statement | Status |
|---|---|---|
| Theorem 1 | **DPRM for strings.** S ⊆ ℕ^k is computably enumerable iff S = {(\|w_1\|, …, \|w_k\|)} over the solutions of some conjunction of binary word equations and length equalities in variables X_1, …, X_k, Z̄; one word equation suffices. | proved modulo 2612.13897 |
| Theorem 2 | **One fixed equation.** There is one binary word equation E(X, Z̄) and one finite set C of length equalities such that {n : E ∧ C ∧ \|X\| = n is solvable} is Σ⁰₁-complete. Only one length constant varies. | proved modulo 2612.13897 |
| Corollary 3 | **Length abstractions.** For that E, the length abstraction Λ_E ⊆ ℕ^m, cut by a fixed affine subspace and projected to one coordinate, is Σ⁰₁-complete. So the existential theory of (ℕ; +, Λ_E) is undecidable, and Λ_E is neither definable in an expansion of (ℕ, +) with decidable theory nor existentially definable in one with decidable existential theory. | proved modulo 2612.13897 |
| Theorem 4 | **Free groups.** In F(a, b), equations with constants, positivity constraints x ∈ {a, b}* and linear equations among exponent sums φ(x) = \|x\|_a + \|x\|_b are undecidable. Without the φ-equations the problem is decidable (rational constraints); with two independent exponent sums and no positivity it is undecidable (Ciobanu–Garreta). | proved modulo 2612.13897 |
| Theorem 5 | **Trace monoids.** In every trace monoid with two non-commuting letters a, b, equations with constants plus linear equations on the single functional \|x\|_a + \|x\|_b are undecidable. With the full Parikh map this already follows from Büchi–Senger by the same retraction, which appears to answer Problem 1 of Ciobanu–Garreta. | proved (rank-one form modulo 2612.13897) |
| Theorem 6 | **Criterion for the rank-one group cell.** If a group G with φ : G → ℤ existentially defines (with equations, constants and φ-equations) a free submonoid {u, v}* of rank 2 with φ(u) = φ(v) ≠ 0, then equations in G with φ-constraints are undecidable. | proved modulo 2612.13897 |

## Why it matters

Theorem 1 is the string analogue of the Davis–Putnam–Robinson–Matiyasevich theorem: lengths of solutions of word equations with length constraints are exactly the c.e. sets, and (Theorem 2) one fixed equation carries all of them. Matiyasevich's 1968 programme tried to reach Hilbert's tenth problem through such systems (with length divisibility as well); the new result closes that loop with equal-length constraints only. Corollary 3 is the strongest possible form of the observation of Lin and Majumdar that length abstractions of word equations need not be semilinear. Theorems 4–6 locate exactly what is missing for the open rank-one cases in groups: a Diophantine copy of a free monoid on which the read-out measures length.

## Prior art

Gambhir (2612.13897) proves undecidability; the definability reading (Theorem 1) is implicit in his value-preserving reductions but not stated. Day and Konefal (cited there) build every existential-Presburger-with-divisibility relation from length abstractions; Theorem 1 extends this to all c.e. relations. Büchi and Senger (letter-count constraints) and Ciobanu–Garreta (abelian predicates in free groups, right-angled Artin groups, hyperbolic groups with b₁ ≥ 2) are the rank ≥ 2 precedents. Diekert, Gutiérrez and Hagenah: equations with rational constraints in free groups are decidable.

## Open questions

1. Is the positive monoid {a, b}* (or any free submonoid on which φ is proportional to length) existentially definable in (F(a, b), φ)? By Theorem 6 a yes answer settles our rank-one Clifford cell; for BS(1, 2) the natural candidate is {t, at}*, for the braid group B₃ it is {σ₁², σ₂²}*.
2. A single quadratic word equation with length equalities (open in 2612.13897).
3. An explicit bound on the number of word variables needed for undecidability; two variables are decidable for quadratic equations (Day–Konefal, as cited by Gambhir).
4. Total length (rather than \|·\|_a + \|·\|_b) in trace monoids with more than two letters.

## Credits

S. Gambhir (arXiv 2612.13897: Theorems 1, 4, 5, Corollary 6, Lemmas 2–3); L. Ciobanu and A. Garreta (arXiv 2204.13946); J. R. Büchi and S. Senger; V. Diekert, C. Gutiérrez and C. Hagenah; A. W. Lin and R. Majumdar; J. D. Day and M. Konefal; Yu. Matiyasevich; G. S. Makanin.
