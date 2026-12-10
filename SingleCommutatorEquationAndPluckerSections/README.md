# One commutator equation, two unknowns: integral points on linear sections of the Grassmannian

Status: informal, not independently audited. Theorems 1 and 3 are proved in full in `Proof.md`; Theorem 2 is proved modulo one published theorem (Diekert–Elder, arXiv 1701.03297, Thm 14.2: systems of equations with rational constraints over finitely generated virtually free groups are decidable). Remark 5.1 (rational case) uses the published undecidability of rank-two rational completion (packages RankTwoRationalMatrixCompletionIsUndecidable and RankTwoGeometricUniversality, with ℤ Diophantine in ℚ by Bhargava–Burungale).

## Why this matters outside logic

Whether a given element is a commutator is a classical question (Ore's conjecture for finite simple groups, Goto and Ree for Lie groups). In a nilpotent group of class two it becomes a question in Plücker geometry: [X, Y] = g asks whether a prescribed affine linear section of the Plücker embedding of the Grassmannian of 2-planes in ℚ^N contains a point coming from an integral pair of vectors. This package locates the exact boundary between decidable and universal for that question, and it shows that the boundary is not where the count of commutators or the rank of the commutator subgroup would put it.

## Setting

For a linear map λ : Λ²ℤ^N → ℤ^k let G_λ be the group on ℤ^N × ℤ^k with product (a, c)(a′, c′) = (a + a′, c + c′ + λ(Σ_{i<j} a_i a′_j e_i∧e_j)). It is a finitely generated (so finitely presented), torsion-free nilpotent group of class ≤ 2, and

  [(a, c), (a′, c′)] = (0, λ(a∧a′)).

So the single equation [X, Y] = (0, c) is solvable in G_λ iff some integral decomposable bivector a∧a′ satisfies λ(a∧a′) = c. More generally, in any class-two group G with G/Z(G) free abelian of rank N, the commutator map factors as Λ²(G/Z(G)) → γ_2(G), and [X, Y] = g is the same question for that linear map (Proof, Lemma 1.2).

## Main results

**Theorem 1 (one equation, two unknowns, universal).** There are N, k, a linear map λ : Λ²ℤ^N → ℤ^k whose coordinate functionals have coefficients in {0, ±1} and at most three nonzero terms, and fixed central elements g_0, h_1, h_2 of G_λ, such that for all e, n ∈ ℕ:

  the single equation [X, Y] = g_0 h_1^e h_2^n has a solution in G_λ  ⟺  n ∈ W_e.

Consequently, for this one equation, "the set of n with a solution is finite" is Σ⁰₂-complete in e, "cofinite" and "decidable" are Σ⁰₃-complete, and every nontrivial property of the answer set is undecidable.

**Theorem 2 (coordinate sections are decidable).** If λ is a coordinate projection (it sends each e_i∧e_j, i < j, either to a distinct basis vector or to 0), then solvability of λ(a∧a′) = c over ℤ is decidable. Equivalently: in every class-two graph nilpotent group N_Γ = ⟨x_1, …, x_N | class 2, [x_i, x_j] = 1 for ij ∉ E(Γ)⟩, the equations [X, Y] = g are decidable, although γ_2(N_Γ) ≅ ℤ^{|E(Γ)|} has arbitrarily large rank.

**Theorem 3 (the dividing line for the single commutator equation).** For [X, Y] = g in finitely generated torsion-free class-two groups:
1. it is decidable when γ_2 is cyclic (Duchin–Liang–Shapiro, arXiv 1401.2471) and, by Theorem 2, whenever the commutator relations are coordinate (graph groups), for every rank of γ_2;
2. it is universal (Theorem 1) for a fixed group whose commutator relations are affine with three-term relations.
So neither the number of commutators in the equation (always one) nor the rank of γ_2 is the controlling invariant. What controls it is whether the defining relations of the commutator lattice are one-term (prescribed Plücker coordinates) or allow linear combinations of Plücker coordinates. This is the one-value versus linear-combination threshold of rank-two bilinear systems, now packed into one equation.

## Corollaries and relation to prior work

| Prior result | Relation |
|---|---|
| Roman'kov, J. Group Theory 19 (2016) 497–514 (a finitely generated class-two nilpotent group in which equations [X_1, X_2] = g are undecidable; as quoted in Levine, arXiv 2009.10651, introduction) | Theorem 1 is a fixed-object form: one group, one equation, the answer sets as two exponents vary are exactly the c.e. sets; the construction is explicit and Plücker-geometric. Undecidability itself is Roman'kov's. |
| Duchin–Liang–Shapiro, arXiv 1401.2471; Levine, arXiv 2009.10651, Thm 4.7 (single equations decidable when γ_2 is virtually cyclic) | Theorem 2 gives a different decidable family, with γ_2 of any rank, for the commutator equation |
| Repin (one-unknown equations decidable in every finitely generated class-two group; as reported in the two introductions above) | With Theorem 1: in class two the smallest universal fixed object is one equation in two unknowns, and this is sharp in the number of unknowns |
| Rank-two integer matrix completion is decidable (public package ManinAIFrontiers/completion; SL_2(ℤ) double cosets and Diekert–Elder) | Theorem 2 is the non-bipartite version of the same argument (one family of vectors in ℤ² with prescribed pairwise determinants) |
| Skew-symmetric rank-two completion | Theorem 2 is exactly integral skew-symmetric rank-≤2 completion: a∧a′ is the skew matrix aa′ᵀ − a′aᵀ |
| Garreta–Miasnikov–Ovchinnikov, arXiv 1805.02573, Thm 1.10 (a ring is e-interpretable in every bilinear structure) | Theorem 1 needs no ring interpretation: the pinning π_01 = 1 plus an SL_2(ℤ) normalisation exposes ℤ directly |

**New corollaries.** (i) One fixed finitely presented torsion-free class-two nilpotent group and one fixed equation [X, Y] = g_0 h_1^e h_2^n whose answer sets run through all c.e. sets. (ii) Class-two graph nilpotent groups: the commutator equation is decidable for every graph. (iii) Integral points on affine linear sections of the cone over Gr(2, N): decidable for coordinate sections, universal for one fixed three-term section.

## Open questions

1. The least k for which some G_λ with γ_2 of rank k has an undecidable commutator equation: Duchin–Liang–Shapiro give k ≥ 2; is k = 2 already undecidable? This is close to the question of deciding pairs of integral quadratic equations, which we have not seen settled.
2. Full single equations (arbitrary words) in graph groups N_Γ: decidable?
3. Higher Grassmannians: decomposable r-vectors in coordinate sections (partial Plücker coordinates of an r × N integer matrix, i.e. prescribed r × r minors). For r = 2 decidable (Theorem 2); for r = 3 we expect universality, since prescribed maximal minors contain rank-three completion data.

## Credits

Duchin, Liang, Shapiro; Levine; Roman'kov; Repin; Diekert, Elder; Garreta, Miasnikov, Ovchinnikov; DPRM; the rank-two completion argument of the package ManinAIFrontiers/completion.
