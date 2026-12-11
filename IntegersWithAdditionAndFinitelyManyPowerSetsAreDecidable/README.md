# The integers with addition and finitely many power sets are decidable

**Summary.** For every computable set L of pairwise multiplicatively independent integers ≥ 2, the first-order theory of (Z, +, (γ^N)_{γ∈L}) is decidable. Examples: (Z, +, 2^N, 3^N, 5^N); (Z, +, p^N for every prime p); (Z, +, n^N for every n ≥ 2); (Z, +, 2^N ∪ 3^N ∪ 5^N) with one predicate. Hieronymi, Reitmeir and Wang gave a complete axiomatization for every L and proved it computable for |L| = 2. For |L| ≥ 3 the only non-computable part was the Mann axiom scheme, the list of non-degenerate solutions of linear equations in powers such as 2^a + 3^b = 5^c + 7^d. These are unit equations in three or more unknowns, and they become effectively solvable through the effective Subspace Theorem announced by Alpöge et al., used as in Hexagon 2612.01090. The same input completes Mariaule's classification of the p-adic field with two cyclic groups: for multiplicatively independent integers α, β ≥ 2, Th(Q_p, +, ·, α^Z, β^Z) is decidable if and only if p does not divide both α and β. Each decidable theory here sits one operation away from an undecidable one: adding the order, or replacing Z by N, makes (Z, +, 2^N, 3^N) undecidable (Hieronymi–Schulz).

## Results

| # | Statement | Status |
|---|---|---|
| A | Th(Z, +, (γ^N)_{γ∈L}) is decidable for every computable pairwise multiplicatively independent L ⊆ Z_{≥2}, uniformly in L | PROVED, using the announced effective Subspace Theorem (via the effective unit theorem (EU)) |
| A.1 | Effective relative quantifier elimination for the same structures | PROVED, same input |
| A′ | Th(Z, +, (n^N)_{n≥2}) is decidable | PROVED, same input |
| A″ | Th(Z, +, ⋃_{γ∈L} γ^N) is decidable for finite L with pairwise distinct radicals, e.g. 2^N ∪ 3^N ∪ 5^N | PROVED, same input |
| B | For multiplicatively independent α, β ≥ 2: Th(Q_p, +, ·, α^Z, β^Z) is decidable iff p ∤ α or p ∤ β; in that case Th(Q_p, α^Zβ^Z) is decidable too | PROVED, same input (undecidable half: Mariaule) |
| Remark 6.2 | Th(Q_p, G) decidable for every finitely generated G ≤ Q^× | not claimed; depends on the hypotheses of Mariaule's general axiomatization, checked only for the groups in B |
| Remark 7 | Th(R, Γ), Th(C, Γ) decidable for finitely generated Γ ≤ Q̄^× | not claimed; depends on a reading of van den Dries–Günaydın we did not recheck |
| Frontier | Th(Z, +, <, 2^N, 3^N) and Th(N, +, 2^N, 3^N) undecidable; (R, +, ·, 2^Z, 3^Z) defines Z; (Q_p, α^Z, β^Z) undecidable when p divides both | KNOWN (Hieronymi–Schulz; Hieronymi; Mariaule), assembled |

Status: written proof, not independently audited. The input (EU) is the effective unit theorem in any number of unknowns. It follows from the effective Subspace Theorem announced by Alpöge et al., used as in Hexagon 2612.01090 (unit equations are decomposable form equations). Everything else is quoted from papers that were opened for the steps used.

## The frontier in one table

| structure | theory |
|---|---|
| (Z, +, γ^N), one base, with or without < | decidable (Büchi) |
| (Z, +, k^N, l^N), no order | decidable (Hieronymi–Reitmeir–Wang) |
| (Z, +, (γ^N)_{γ∈L}), any computable L, no order | **decidable (Theorem A)** |
| (Z, +, <, k^N, l^N), existential fragment | decidable (Karimov–Luca–Nieuwveld–Ouaknine–Worrell) |
| (Z, +, <, (γ^N)_{γ∈L}), existential fragment, \|L\| ≥ 3 | open; single-occurrence fragment in the companion package |
| (Z, +, <, k^N, l^N), three quantifier blocks | undecidable (Hieronymi–Schulz; Karimov et al.) |
| (N, +, k^N, l^N) (order definable on N) | undecidable |
| (Q_p, α^Z, β^Z), p ∤ α or p ∤ β | **decidable (Theorem B)** |
| (Q_p, α^Z, β^Z), p \| α and p \| β, independent | undecidable (Mariaule) |
| (R, +, ·, α^Z, β^Z), independent | defines Z (Hieronymi) |

The pattern: two independent scales are harmless until the ambient structure can compare them (an order, or a valuation that sees both discretely). Before this package the harmless side was only known to be decidable for two scales, because deciding it requires solving unit equations in as many unknowns as there are scales.

## Open questions

1. The existential theory of (Z, +, <, 2^N, 3^N, 5^N) in full. The companion package proves its single-occurrence fragment decidable when the numbers 1/log γ are Q-linearly independent, and shows that this independence for {2, 3, 5} is an open case of the four exponentials conjecture.
2. Complexity: is Th(Z, +, 2^N, 3^N, 5^N) elementary? The decision procedure here enumerates proofs.
3. Remarks 6.2 and 7: check the remaining hypotheses of Mariaule's and van den Dries–Günaydın's axiomatizations to obtain Th(Q_p, G), Th(R, Γ) and Th(C, Γ) for all finitely generated groups of algebraic numbers.
4. Without the announced input: is Th(Z, +, 2^N, 3^N, 5^N) decidable using only Baker's method? The Mann axioms include 2^a + 3^b = 5^c + 7^d-type equations, for which no Baker-type algorithm is known.

## Credits

- P. Hieronymi, M. Reitmeir, X. Wang, Axiomatizations of Presburger arithmetic with predicates for powers, arXiv:2602.19602 (completeness of T(L), Corollary 5.6; relative quantifier elimination, Theorem 5.8; Lemmas 2.3, 3.2, 3.6).
- T. Karimov, F. Luca, J. Nieuwveld, J. Ouaknine, J. Worrell, On the decidability of Presburger arithmetic expanded with powers, arXiv:2407.05191 (SODA 2025).
- P. Hieronymi, C. Schulz, A strong version of Cobham's theorem, arXiv:2110.11858.
- N. Mariaule, Expansions of the p-adic numbers that interprets the ring of integers, arXiv:1905.11146; Model theory of the field of p-adic numbers expanded by a multiplicative subgroup, arXiv:1803.10564.
- L. van den Dries, A. Günaydın, The fields of real and complex numbers with a small multiplicative group, Proc. LMS 93 (2006).
- P. Hieronymi, Defining the set of integers in expansions of the real field by a closed discrete set, PAMS 138 (2010). R. Villemaire (1992); A. Bès (1997); J. R. Büchi.
- J.-H. Evertse, K. Győry, Unit Equations in Diophantine Number Theory (CUP 2015); A. J. van der Poorten, H. P. Schlickewei (1982); J.-H. Evertse (1984).
- Hexagon 2612.01090, D. Goel, Norm Form and Decomposable Form Equations Are Effectively Solvable. Hexagon 2612.01143, D. Goel, Effective Integral Points on Hyperplane Complements and Schmidt Algebraic Approximation. Effective Subspace Theorem announced by Alpöge et al., used as in these works.
- Related repository packages: ComparisonLawForIndependentScales, DiscreteTrapLaw, GrowthAndGapsDoNotDecidePresburgerExpansions, FixedBaseExponentialEquationsAndPellToriDecidability.

Proofs: [Proof.md](Proof.md).
