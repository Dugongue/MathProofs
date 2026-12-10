# Fixed universal systems in SL_n(ℤ), the right transfer principle, and minimal universal objects

Status: informal, not independently audited. Theorems 1, 2 and Propositions 4, 5, 6 are proved in full in `Proof.md`; Theorem 2 uses Theorem 1.2 / Corollary 3.2 of FixedObjectUniversalityForDecisionProblems (proved there in full). Statements about other groups (Proposition 3) cite published theorems as indicated.

## Why this matters outside logic

SL_2(ℤ) and SL_3(ℤ) are the first two cases of the most studied family of arithmetic groups, and almost every rigidity phenomenon (property (T), bounded generation, the congruence subgroup property, superrigidity) switches on between them. The same switch governs equations: SL_2(ℤ) is virtually free and its equations are decidable, while one fixed system of equations over SL_3(ℤ) already has every computably enumerable set as its answer set. This is the group-theoretic twin of integer matrix completion, where rank two is decidable (through SL_2(ℤ)) and rank three is universal.

## Main results

**Theorem 1 (an explicit Heisenberg subgroup defined by equations).** Let n ≥ 3, G = SL_n(ℤ) or GL_n(ℤ), E_ij = I + e_ij. The set

  X_n = { x ∈ G : [x, E_1n] = 1 and, for 2 ≤ j ≤ n − 1, x E_1j x^{−1} E_1j^{−1} = t_j for some t_j with [t_j, E_1k] = [t_j, E_kn] = 1 (2 ≤ k ≤ n − 1) }

equals {±I}·H (only +I when G = SL_n(ℤ), n odd), where H = {I + Σ_{k} r_k e_1k + Σ_k w_k e_kn + c e_1n} ≅ H_{2n−3}(ℤ) is the Heisenberg group with [h, h′] = E_1n^{r·w′ − r′·w}.

**Theorem 2 (one fixed system over SL_n(ℤ), n ≥ 3).** There is one fixed finite system of equations over SL_n(ℤ) (and over GL_n(ℤ)), with constants among the elementary matrices E_ij, in which two constants are E_1n^e and E_1n^n and all others are fixed, such that the system is solvable iff n ∈ W_e. Hence for one fixed system: "finitely many n" is Σ⁰₂-complete, "cofinitely many" and "a decidable set of n" are Σ⁰₃-complete. For SL_2(ℤ) every system is decidable, uniformly in the constants.

**Proposition 3 (where the commutator interface exists, and the right transfer).** (a) Containing H_3(ℤ) does not transfer undecidability: H_3(ℤ) ≤ SL_3(ℤ) ≤ SL_3(ℝ_c) (computable reals), and equations over SL_3(ℝ_c) with coefficients in a finitely generated subgroup are decidable (Myasnikov–Sohrabi, Thm 7.9). What transfers is an *equationally definable* copy (Theorem 1) or a retract. (b) No hyperbolic group, CAT(0) group, right-angled Artin group, mapping class group or braid group contains H_3(ℤ). (c) Among closed 3-manifold groups, the non-virtually-abelian nilpotent ones are virtually Nil lattices ⟨a, b, z | [a, b] = z^d, z central⟩; these lattices carry a fixed universal system.

**Proposition 4 (one fixed value is never enough).** For every c ∈ ℤ and r ≥ 3, a partial integer matrix whose prescribed entries all equal c except two entries e, n has an integer completion of rank ≤ r for every (e, n). For c = 0 this holds already for r = 2. Hence a universal fixed completion pattern needs two distinct fixed values, and {0, 1} suffices (FixedObjectUniversalityForDecisionProblems, Thm 4.3).

**Proposition 5 (parameters).** One varying entry suffices for a Σ⁰₁-complete fixed family; with no varying entry a fixed object is a single yes/no question.

**Proposition 6 (smallest universal equation shapes).**
- H_3(ℤ): no single equation is universal (single equations are decidable, Duchin–Liang–Shapiro); a fixed system is.
- Class two in general: one equation in two unknowns suffices (SingleCommutatorEquationAndPluckerSections, Thm 1), and one unknown never does (Repin).
- SL_n(ℤ), n ≥ 3: fixed systems are universal (Theorem 2); whether one fixed single equation is universal is open.

## Relation to prior work

| Prior result | Relation |
|---|---|
| Myasnikov–Sohrabi, *The Diophantine problem in the classical matrix groups*, Thm 4.1 (root subgroups T_km are Diophantine in large subgroups of GL_n(R), n ≥ 3) and Thm 7.1 (DP of GL_n(ℤ), SL_n(ℤ), T_n(ℤ), UT_n(ℤ), n ≥ 3, Karp-equivalent to H10(ℤ)) | Undecidability is theirs. Added: a three-line explicit definition of a Heisenberg subgroup (Theorem 1) and the fixed-system, two-parameter form with index sets (Theorem 2) |
| Garreta–Miasnikov–Ovchinnikov, Bull. Math. Sci. 10 (2020) (DP undecidable in GL(3,ℤ), SL(3,ℤ), T(3,ℤ); abstract) | Same |
| Diekert–Elder, arXiv 1701.03297, Thm 14.2 and Cor 15.1 (equations with rational constraints in virtually free groups; PSPACE for SL(2,ℤ)) | SL_2(ℤ) side of Theorem 2 |
| Duchin–Liang–Shapiro, arXiv 1401.2471; Gray–Levine, arXiv 2512.07690 (Seifert 3-manifold groups: Nil-type equations undecidable, single equations decidable; abstract) | Proposition 3(c) adds the fixed-system form for Nil lattices |
| Birman–Lubotzky–McCarthy (solvable subgroups of mapping class groups are virtually abelian); solvable subgroup theorem for CAT(0) groups; Baudisch (two-generator subgroups of right-angled Artin groups are free or free abelian) | Proposition 3(b) |

## Open questions

1. A finitely generated group with decidable Diophantine problem that contains H_3(ℤ). (Proposition 3(a) uses a countable, not finitely generated, ambient group.)
2. Sp_{2g}(ℤ), g ≥ 2, and other arithmetic groups of ℚ-rank ≥ 2: the unipotent radical of a suitable parabolic is a Heisenberg group; we expect the definition of Theorem 1 to adapt (conjecture with evidence).
3. SL_2(ℤ[1/p]) and Bianchi groups SL_2(O_K) (not virtually free, no H_3(ℤ) subgroup): decidable equations? These are exactly the rings where the rank-two completion threshold is open.
4. Is there one fixed single equation over SL_3(ℤ) with two exponent parameters that is universal?

## Credits

Myasnikov, Sohrabi; Garreta, Miasnikov, Ovchinnikov; Diekert, Elder; Duchin, Liang, Shapiro; Gray, Levine; Repin; Birman, Lubotzky, McCarthy; Baudisch; DPRM.
