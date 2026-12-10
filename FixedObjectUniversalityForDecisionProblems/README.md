# Fixed-object universality for decision problems

Status: informal, not independently audited. Theorems 1.2, 2.1, 2.2, 3.1, 4.2, 4.3 are proved in full in `Proof.md`; Theorem 1.3 is proved modulo the compiler of the proof of Manin's Conjecture 7.2 (package BilinearDiophantineUndecidability) and Koymans–Pagano; Corollary 5.5 was corrected on 2026-12-10 (`Correction-5.5.md`): it is now proved in full for weak configurations (prescribed incidences and non-incidences, coincidences allowed); the matroid form claimed via Sturmfels is not established and is open.

## The question

When does ONE fixed geometric or combinatorial object carry a decision problem whose answer sets, as a single integer marking varies, run through every computably enumerable set? Mnëv's universality theorem and Vakil's Murphy's law say that realisation spaces take every shape *as the object varies*. Here the object is fixed and what is universal is the *answer set* of a decision problem.

## Main theorems

A *marked decision problem* is a property P(X, m) of objects X with markings m in a finitely generated abelian group Mark(X). It has a *pinned bilinear interface* for a bilinear map B : U × V → W if every finite pattern Γ of a system of linear equations in values B(u_i, v_j) (both arguments unknown) is realised by an object X_Γ, depending on Γ only, such that the right sides c of the equations enter the marking through a homomorphism λ_Γ, and P(X_Γ, m_Γ + λ_Γ(c)) holds iff the system (Γ, c) is solvable.

**Theorem A (arithmetic core).** For B the standard pairing on ℤ^r (r ≥ 1), or any unimodular pairing, there is one fixed pattern, coefficients 0, ±1, at most three terms per equation, whose system with two right sides equal to e and n is solvable iff n ∈ W_e. The same holds for every integral B with B ⊗ ℚ ≠ 0 (proved modulo the cited compiler).

**Theorem B (fixed-object universality).** If P has a pinned bilinear interface for some B with B ⊗ ℚ ≠ 0, there are one object X* and markings m_0, m_1, m_2 with P(X*, m_0 + e m_1 + n m_2) ⟺ n ∈ W_e. Consequently, for the one fixed object, the sets R_e = {n : P(X*, m_0 + e m_1 + n m_2)} are exactly the W_e, and: R_e = ∅ is Π⁰₁-complete; R_e finite Σ⁰₂-complete; R_e = R_{e′} Π⁰₂-complete; R_e cofinite Σ⁰₃-complete; R_e decidable Σ⁰₃-complete; R_e Turing-complete Σ⁰₄-complete; every nontrivial property of R_e is undecidable (Rice for a fixed object).

**Theorem C (affine ceiling).** If the interface systems are affine in the unknowns, the answer set of every fixed pattern is empty or a coset of a subgroup of ℤ² (integer unknowns), or semilinear (natural-number unknowns); in particular decidable, uniformly. Pairings with one argument fixed are affine. So the minimal mechanism for fixed-object universality is an integral pairing in which both arguments are unknown.

**Theorem D (single entries; matrix completion).** One-term systems for the standard pairing on ℤ^r are integer matrix completion problems with a rank bound. For r = 1 they are decidable. For r = 3 there is one fixed partial integer matrix, all fixed entries in {0, 1}, two entries e and n, which has an integer completion of rank 3 iff n ∈ W_e. (Undecidability of rank-3 completion over ℤ is due to Shitov, arXiv 1611.01559, Thm 7; the fixed-pattern form and the rank-1 algorithm are added here.)

## Corollary table

| Prior or new result | How it is a special case |
|---|---|
| Universal Diophantine equation (Matiyasevich; Jones, J. Symbolic Logic 47 (1982)) | Theorem B with B = multiplication on ℤ, interface the identity |
| Manin, arXiv 2007.10632, Thm 8.1 (extension problem undecidable for targets not rationally H) | Interface: Manin's §8 pair depends on the coefficients only, right sides are degrees on distinguished spheres |
| One fixed CW pair (X, A), fixed target, two degrees (e, n): extendable iff n ∈ W_e (repository PortfolioTop30/ManinExtensions.md §2, sha c5fef31; uniform scaling in ManinExtensionComplexityAndFibrewise, sha 6ef5a65) | Theorem B applied to 5.2 |
| **New:** for one fixed CW pair and fixed target, "the set of extendable degrees is finite / cofinite / decidable / Turing-complete" is Σ⁰₂- / Σ⁰₃- / Σ⁰₃- / Σ⁰₄-complete | Theorem B, index-set part |
| Čadek–Krčál–Matoušek–Vokřínek–Wagner, arXiv 1302.2370, Thm 1.1 (fixed target or fixed source) | Strengthened: source pair, target and all but two degrees fixed |
| **New:** cross-Gram realisation in one fixed unimodular lattice (U, E8, H_3(T⁶; ℤ) with its intersection form): complete data decidable (iff rank ≤ r), partial data universal with one fixed pattern | Theorems A, B, D; Proof §5.3 |
| Shitov, arXiv 1611.01559, Thm 7 (rank-3 completion ≡ polynomial systems) | Theorem D gives the fixed-pattern refinement; **new:** rank 1 decidable; rational rank-3 completion undecidable with a fixed pattern (via Bhargava–Burungale, arXiv 2611.16130) |
| Sturmfels, Bull. AMS 17 (1987) (rational matroid realisability ≡ H10(ℚ)) | **New (proved, see Correction-5.5.md; weak configurations, not matroids):** one fixed planar incidence configuration with two prescribed cross-ratios (e, n) is rationally realisable iff n ∈ W_e |
| Mnëv universality; Vakil, Invent. Math. 164 (2006), Murphy's law | Contrast: universality of solution spaces under varying objects versus universality of answer sets on a fixed object |
| Presburger / Ginsburg–Spanier semilinearity | Theorem C, the affine side of the dividing line |

## What is new

1. The notion of a pinned bilinear interface and Theorem B: a single checkable hypothesis giving fixed-object universality, with exact index-set complexities for natural questions about one fixed object.
2. Theorem C: affine interfaces never give it. The dividing line is "both arguments of an integral pairing unknown".
3. Theorem D: integer matrix completion rank 1 decidable, rank 3 universal with one fixed pattern; rank 2 open.
4. Corollaries for fixed lattices, fixed CW pairs and fixed plane configurations.

## Open questions

1. Integer (or rational) rank-2 matrix completion: decidable?
2. Degree sets: is there one closed manifold N and a computable family M_e with D(M_e, N) = {0} ∪ W_e ∪ (−W_e)? The known realisation (closed 8-manifolds) uses a target depending on the set.
3. Fixed-pattern form of Theorem A over finitely generated base rings with infinite image ideal.
4. A converse: does every fixed-object-universal problem on a class of geometric objects with discrete invariants factor through a pinned bilinear interface after a computable change of markings? (False for arbitrary problems, e.g. word problems; the question is for problems whose markings live in a lattice.)

## Credits

DPRM (Davis, Putnam, Robinson, Matiyasevich); Jones (universal Diophantine equations); Manin (arXiv 2007.10632); Čadek, Krčál, Matoušek, Vokřínek, Wagner (arXiv 1302.2370); Shitov (arXiv 1611.01559); Sturmfels (1987); Mnëv; Vakil; Koymans–Pagano (arXiv 2412.01768); Bhargava–Burungale (arXiv 2611.16130); Garreta–Miasnikov–Ovchinnikov (arXiv 1805.02573); Ginsburg–Spanier; Soare (index sets).
