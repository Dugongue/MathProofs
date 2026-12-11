# Multiple reachability (Hexagon 2612.00955) × the Manin programme: index

**Status:** informal, not independently audited. This index ranks eleven packages. They cross D. Goel, *Multiple reachability is decidable for diagonalizable linear maps of the plane and for rotations in every dimension* (Hexagon 2612.00955), with our decidability, threshold and transcendence results.

Goel's main theorems rest on the effective Subspace theorem announced by Alpöge (2026). Here that statement is a named hypothesis, and results depending on it are marked with an asterisk (*). Everything else is unconditional or proved modulo cited published theorems.

## The problems

Fix M ∈ Q^{d×d} and semialgebraic S, T_j ⊆ R^d. The three problems are:
- OMR_m: ordered visits to T_1, …, T_m;
- MR_m: at least m visits to one target T;
- MR_∞: infinitely many visits to T.

Goel proved OMR_m and MR_m decidable* for diagonalizable M of modulus rank ≤ 1, and for real spectrum of modulus rank ≤ 2 (so for every diagonalizable planar M). He proved MR_∞ decidable, unconditionally, in three cases: unit modulus, real spectrum, and d = 2. His Question 8.1 lists four open cases:
- (1) diag(2, 3, 5);
- (2) diag(2) ⊕ 3R_θ;
- (3) MR_∞ for 2R_θ ⊕ (2);
- (4) non-diagonalizable planar maps.

## Strongest unified statement

For a rational matrix M, view every reachability question as a sentence of the real field expanded by the orbit P_M = {M^n : n ∈ N}. The packages give the following picture.

1. **Logic.** OMR and MR together are exactly the positive existential theory of (R̄, P_M). The full theory is decidable iff M has one modulus scale, torsion arguments and a semisimple invertible part; otherwise it defines Z. In that tame class everything is decidable unconditionally, OMR in exponential space for fixed d. Goel's other cases are decidable fragments of wild structures. Negated orbit atoms add nothing in Goel's classes*.
2. **Non-diagonalizable side.** For quasi-unipotent maps, OMR_m in any dimension d ≥ m is exactly the problem of integer points in semialgebraic subsets of R^m. Consequences:
   - MR_9 is undecidable in dimension 9, for one fixed matrix and a fixed union of nine hyperplanes (previously dimension 10);
   - every fixed object of this kind realises all c.e. sets as answer sets;
   - in the plane, the single shear already contains effective Roth and integral points on plane curves. So Question 8.1(4) at eigenvalue ±1 is as hard as these named problems.
3. **Decidable side, transcendence hinges.** At each open cell the first obstruction is an explicit transcendence statement, encoded by explicit box instances:
   - real rank 3 (diag(2, 3, 5), d = m = 3): all instances positive iff 1/log 2, 1/log 3, 1/log 5 are Q-independent. This is the same condition (C) as for the monadic theory of (N, <, 2^N, 3^N, 5^N), and as for single-occurrence Presburger arithmetic with powers;
   - complex rank 2 (diag(2) ⊕ 3R_θ, m = 2): θ/π ∉ Q + Q·log 3/log 2;
   - deeper in rank 3: a geometric failure of Goel's Lemma 6.1 that no transcendence conjecture repairs, together with zero tests for Σ log p·log β_p.
4. **The wall is archimedean.** Over C, with constructible data, every diagonalizable M is decidable* at every modulus rank. Over Q_p the modulus rank carries no information, yet the transcendence wall arrives earlier, at d = 2 and m = 1: 2×2 p-adic logarithm determinants.
5. **Infinitely many visits.** MR_∞ is decidable unconditionally in four cases:
   - every diagonalizable M of argument rank ≤ 1 and any modulus rank, which answers Question 8.1(3) and covers all diagonalizable maps with d ≤ 3;
   - every map with torsion arguments, Jordan blocks included;
   - every algebraic target, beyond an explicit m_0;
   - the planar shear.

   On quasi-unipotent maps the undecidability lives only in the exact finite counts.

## Ranked packages

| Rank | Package | Headline | Status | Score |
|---|---|---|---|---|
| 1 | [InfinitelyManyVisitsAreDecidableForArgumentRankOne](../InfinitelyManyVisitsAreDecidableForArgumentRankOne/) | MR_∞ is decidable for every diagonalizable M whose arguments λ/\|λ\| generate a group of rank ≤ 1, at any modulus rank. This answers Goel's Question 8.1(3) (2R_θ ⊕ (2)) and settles MR_∞ for all diagonalizable maps in d ≤ 3 | PROVED, unconditional (Wilkie cited for one selection step) | 6 |
| 2 | [PadicMultipleReachabilityMeetsFourExponentials](../PadicMultipleReachabilityMeetsFourExponentials/) | Over Q_p, a 2×2 diagonal map with a one-point source has visit counts equivalent to the non-vanishing of 2×2 p-adic log determinants (p-adic four exponentials). Unit spectrum with p-adic log rank ≤ 1 is decidable unconditionally | PROVED; one corollary modulo the p-adic Four Exponentials Conjecture | 5.5 |
| 3 | [OneScaleMultipleReachabilityIsUnconditionallyDecidable](../OneScaleMultipleReachabilityIsUnconditionallyDecidable/) | Th(R̄, {M^n}) is decidable iff one modulus scale, torsion arguments and semisimple invertible part; otherwise it defines Z. In that class OMR, MR, MR_∞ and every first-order orbit property are decidable without the announced input, OMR in ExpSpace for fixed d | PROVED modulo van den Dries / Avigad–Yin, Hieronymi, Gallego-Hernández–Mansutti | 5.5 |
| 4 | [UnipotentMultipleReachabilityIsIntegerPointsOnSemialgebraicSets](../UnipotentMultipleReachabilityIsIntegerPointsOnSemialgebraicSets/) | For quasi-unipotent maps, OMR_m (d ≥ m) ≡ integer points in semialgebraic subsets of R^m. MR_9 is undecidable in dimension 9 for J_2 ⊕ I_7 with nine fixed hyperplanes (KKOW: 10). A single hyperplane needs d ≥ m+1 | PROVED (H10 with 9 unknowns as stated by KKOW) | 5.5 |
| 5 | [BoxSentencesAreRankThreeReachabilityInstances](../BoxSentencesAreRankThreeReachabilityInstances/) | For diag(2, 3, 5), with a ray source and three axis slabs (d = m = 3), all instances are positive iff 1/log 2, 1/log 3, 1/log 5 are Q-independent. This is the same hinge as monadic (N, <, 2^N, 3^N, 5^N) and as single-occurrence Presburger with powers | PROVED, no input | 5 |
| 6 | [ComplexRankTwoBoxInstancesEncodeFourExponentials](../ComplexRankTwoBoxInstancesEncodeFourExponentials/) | For diag(λ) ⊕ rR_θ (Question 8.1(2)), MR_2 box instances are all positive iff θ/π ∉ Q + Q·log r/log λ, a four-exponentials instance mixing angle and logarithms | PROVED, unconditional | 5 |
| 7 | [RankThreeReachabilityNeedsZeroTestsForProductsOfLogarithms](../RankThreeReachabilityNeedsZeroTestsForProductsOfLogarithms/) | Goel's transcendental-slope Lemma 6.1 has no rank-three analogue under any hypothesis: the Koszul pencil of (log 2, log 3, log 5) has irrational span. OMR_5 box instances for diag(2, 3, 5) ⊕ I_15 decide zero tests for Σ log p·log β_p | PROVED, unconditional | 5 |
| 8 | [ComplexMultipleReachabilityIgnoresModulusRank](../ComplexMultipleReachabilityIgnoresModulusRank/) | Over C, with constructible data, visit-tuple sets are computable Presburger sets for every diagonalizable M*. Real algebraic data are as hard as semialgebraic data. Algebraic targets: MR_m = MR_∞ beyond m_0. A fixed object realises all c.e. answer sets | Thm 1*; rank-1 case and Thms 2–5 PROVED | 5 |
| 9 | [MultipleReachabilityIsTheExistentialTheoryOfAnOrbit](../MultipleReachabilityIsTheExistentialTheoryOfAnOrbit/) | OMR ≡ MR ≡ positive existential theory of (R̄, {M^n}), by reductions preserving diagonalizability and modulus rank with linear targets. Negated orbit atoms are eliminable in Goel's classes*. A Jordan block makes the positive existential theory Σ⁰₁-complete. Tier table for Figure 1 | Thms 1, 3 PROVED; Thm 2* | 4.5 |
| 10 | [PlanarShearReachabilityEncodesRothAndSiegel](../PlanarShearReachabilityEncodesRothAndSiegel/) | For the planar shear J and one source ray, MR_2 contains effective Roth at every exponent > 2 and Hilbert's tenth problem for plane curves. This is a barrier answer to Question 8.1(4) at eigenvalue ±1 | PROVED (reductions; barrier force cited) | 4.5 |
| 11 | [InfiniteReachabilityForRealSpectrumAndVisitCountTiers](../InfiniteReachabilityForRealSpectrumAndVisitCountTiers/) | MR_∞ is decidable for every map with torsion arguments, Jordan blocks included. For quasi-unipotent maps the unbounded-count problem is decidable, while the exact count is left-c.e. and not computable | PROVED | 4 |

Scores: 10 = famous problem settled; 7–8 = standing question many would cite; 5–6 = named specialist question.

## Status of Goel's Question 8.1 after this run

| case | status |
|---|---|
| (1) MR_m, diag(2, 3, 5) | OPEN. Contains the transcendence hinge 1/log 2, 1/log 3, 1/log 5 Q-independent at d = m = 3 (rank 5). At d = 18 it needs a zero test for Σ log p·log β_p, and Lemma 6.1 fails geometrically (rank 7). Decidable over C* (rank 8) |
| (2) MR_m, diag(2) ⊕ 3R_θ | OPEN. Hinge θ/π ∉ Q + Q·log 3/log 2 at m = 2 (rank 6). Decidable over C* |
| (3) MR_∞, 2R_θ ⊕ (2) | **SOLVED: decidable**, unconditionally (rank 1). The structure (R̄, {M^n}) defines Z here (rank 3), so this is a decidable ∃∀∃ fragment of a wild structure |
| (4) non-diagonalizable planar, m ≥ 2 | OPEN. At eigenvalue ±1 it is equivalent to integer points in plane semialgebraic sets, and contains effective Roth and algorithmic Siegel (ranks 4, 10). MR_∞ for the shear is decidable (ranks 10, 11). λJ with \|λ\| ≠ 1 is untouched |

## Ruled out or superseded within the run

- d = 9 with a degree-10 hypersurface target (rank 9, §4): superseded by the hyperplane version (rank 4).
- A rank-three analogue of Lemma 6.1 under Schanuel: ruled out (rank 7).
- A modulus-rank wall over C: none exists* (rank 8). Over Q_p the modulus rank is uninformative (rank 2).
- Decidability of the full theory as a route to Goel's harder cases: impossible, since those structures define Z (rank 3).

## Remaining gaps

1. Question 8.1(1),(2) proper. The transcendence hinges are necessary, but nothing shows they suffice, even under Schanuel plus the announced input. The frozen-base problem is in rank 7.
2. Undecidability below dimension 9: integer points on semialgebraic sets of dimension ≤ 8 (2 ≤ m ≤ 8 is exactly that problem for quasi-unipotent maps).
3. Non-diagonalizable maps with non-root-of-unity eigenvalues, e.g. 2J_2 in the plane, which mixes F(x, y, 2^y) = 0.
4. The full theory of (R̄, {M^n}) for rotations (modulus rank 0, non-torsion).
5. MR_∞ at argument rank 2 with a non-unit modulus (Goel Remark 7.4; Liouville-type starting points).
6. Complexity of Goel's Theorems 1.1 and 1.2 in general. The only explicit bound is ExpSpace for the tame class (rank 3).
7. p-adic: an upper bound under the p-adic four exponentials conjecture alone; non-unit spectrum; p = 2. Number-field (all places) version.
8. Manin side: only a formal parallel was found. A fixed object has Σ⁰₃-complete cofiniteness of its answer sets (rank 8), like Mazur finiteness (MazurFinitenessIsSigmaThreeComplete). No geometric transfer.

## Credits

D. Goel (Hexagon 2612.00955). T. Karimov, E. Kelmendi, J. Ouaknine, J. Worrell (arXiv:2403.06515). S. Almagor, J. Ouaknine, J. Worrell. P. Hieronymi (arXiv:0906.4972); P. Hieronymi, E. Walsberg, S. Xu (arXiv:1809.02273). L. van den Dries; J. Avigad, Y. Yin (arXiv:cs/0610117). J. Gallego-Hernández, A. Mansutti (STACS 2025). V. Berthé, T. Karimov, J. Nieuwveld, J. Ouaknine, M. Vahanwala, J. Worrell (arXiv:2405.07953); J. Nieuwveld, J. Ouaknine (arXiv:2507.16581). M. Laurent; W. M. Schmidt; A. Baker, G. Wüstholz; D. Masser; Yu. Matiyasevich, J. P. Jones; A. O. Gelfond, Th. Schneider; M. Waldschmidt. L. Alpöge, announced effective Subspace theorem, used as a named hypothesis. Earlier packages: SingleOccurrenceExistentialPresburgerWithPowersIsDecidable, IntegersWithAdditionAndFinitelyManyPowerSetsAreDecidable, FixedObjectUniversalityForDecisionProblems, MazurFinitenessIsSigmaThreeComplete.

Summary of the logical picture: [Proof.md](Proof.md).
