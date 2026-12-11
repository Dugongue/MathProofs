# Crossover of the December 2026 Hexagon works (2612.01079–01192) with the Manin decidability programme: index

We crossed 98 Hexagon works posted on 2612.01079–01192 with the Manin decidability programme. That programme comprises Manin Conjecture 7.2 (Hexagon 2612.00484), the decidability frontier (2612.00860), the analytic hierarchy (2612.00734), Hilbert's tenth problem with few unknowns, and the K₀(Var) results (2612.01162).

Many of these works build on the effective Subspace Theorem and effective Zilber–Pink announced by Alpöge et al. Those announced results, and the Bombieri–Lang theorem announced by Alpöge et al., are used here as named inputs. We also use as proved the theorem of Bhargava–Burungale (2611.16130) that Z is Diophantine in Q.

The packages place famous problems at exact points of the arithmetical hierarchy, or move whole classes across the decidable/undecidable line.

**Status:** written proofs, not independently audited.

## Ranked results

| Rank | Package | Headline | Status | Score |
|---|---|---|---|---|
| 1 | [MazurFinitenessIsSigmaThreeComplete](../MazurFinitenessIsSigmaThreeComplete/) | For projective varieties over Q, Mazur's Conjecture 3 (finitely many components of the real closure of X(Q)) is Σ⁰₃-complete. "At most 2j components" is Π⁰₂-complete. | PROVED (projective, not smooth projective) | 6.5 |
| 2 | [IntegersWithAdditionAndFinitelyManyPowerSetsAreDecidable](../IntegersWithAdditionAndFinitelyManyPowerSetsAreDecidable/) | Th(Z,+,(γ^N)_{γ∈L}) is decidable for every computable set L of multiplicatively independent bases, e.g. (Z,+,2^N,3^N,5^N). Th(Q_p,α^Z,β^Z) is decidable iff p does not divide both α and β. | PROVED via the effective Subspace input | 6 |
| 3 | [DiagonalPaddingDichotomyForHilbertsTenthProblem](../DiagonalPaddingDichotomyForHilbertsTenthProblem/) | Padding an arbitrary equation with a diagonal form D of s ≥ 2k+1 variables: decidable iff D is universal over R and every Q_p, otherwise Σ⁰₁-complete. | PROVED via Hypothesis K* (Hexagon 2612.01182); unconditional for k = 2 and for large s | 6 |
| 4 | [RationalExtensionComplexityIsUndecidable](../RationalExtensionComplexityIsUndecidable/) | xc_Q(P) ≤ r is Σ⁰₁-complete while xc_R is computable, so the gap xc_Q − xc_R is not computable. Rational nonnegative rank ≤ k is decidable for k ≤ 3. | PROVED; the fixed-rank part relies on a uniformity read off Shitov's construction | 6 |
| 5 | [SingleOccurrenceExistentialPresburgerWithPowersIsDecidable](../SingleOccurrenceExistentialPresburgerWithPowersIsDecidable/) | The single-occurrence existential theory of (Z,+,<) with power predicates is decidable under an independence condition on 1/log γ, and "box sentences" encode exactly that transcendence condition. | PROVED given the input; the condition is unconditional for rank ≤ 2 | 5.5 |
| 6 | [RationalPsdRankIsUndecidable](../RationalPsdRankIsUndecidable/) | Rational psd rank ≤ r is Σ⁰₁-complete while real psd rank is computable. | PROVED | 5.5 |
| 7 | [DiagonalSystemsInGeneralPositionAreDecidable](../DiagonalSystemsInGeneralPositionAreDecidable/) | Hasse principle, asymptotic count and decidability for nonzero solutions of diagonal systems with 2k+1 disjoint nonsingular blocks | PROVED via K* (k ≥ 3), unconditional for k = 2 | 4.5 |

Scores are on a 1–10 scale against a list of the programme's 40 strongest results.

## Ruled out

- **Effective consequences already covered by earlier packages:** effective S-unit, norm-form (01090) and Skolem-type decidability; effective Shafarevich (01092, 01120); André–Pink–Zannier (01192).
- **Mazur Program B (01096):** reduces only to ranks of modular abelian varieties.
- **abc via L-functions (01099):** conditional on Lindelöf-type bounds, BSD and Goldfeld–Szpiro, so nothing unconditional follows.
- **Weak approximation for SL₂ (01103), twin primes over F_q[T] (01091), Grunwald (01093), Hilbert irreducibility (01115):** none gives a new decidability result.
- **K₀(Var) in characteristic p:** needs weak factorization in characteristic p.
- **Routine:** F₁ Čech comparison (01181); Hodge for G₂/E₈ motives (01151).
- **Known or folklore:** rational matrix spaces (01101); fusion-ring categorifiability (01122).

## Open questions

- Mazur Σ⁰₃-completeness for smooth projective varieties.
- Padding with s ≤ 2k. The case x³+y³+z³ contains the sums-of-three-cubes problem.
- Q-linear independence of log3·log5, log2·log5, log2·log3.
- The least k for which rational nonnegative rank ≤ k is undecidable (between 4 and k₀).
- Whether rational and real nonnegative rank agree for rank 3.

## Credits

**Hexagon works:**
- 2612.01090, 01119, 01143: effective norm forms, recurrences, hyperplane complements.
- 2612.01092, 01096, 01120, 01144, 01192: effective Shafarevich, Mazur Program B, Campana and Faltings–Siegel, André–Pink–Zannier.
- 2612.01182, 01183: Davidson–Wooley, Bombieri–Lang and Hypothesis K*.
- 2612.01153: rational vs real extension complexity.

**Other sources:**
- Alpöge et al.: announced effective Subspace and Zilber–Pink theorems.
- Bhargava–Burungale, 2611.16130.
- Hieronymi–Reitmeir–Wang, arXiv:2602.19602; Hieronymi–Schulz.
- Mariaule; Shitov; Viray; Poonen.
- Karimov–Luca–Nieuwveld–Ouaknine–Worrell.
- Cohen–Rothblum; Kubjas–Robeva–Sturmfels.
- D. Ganz, Hexagon 2612.00484, 00734, 00860, 01162.
